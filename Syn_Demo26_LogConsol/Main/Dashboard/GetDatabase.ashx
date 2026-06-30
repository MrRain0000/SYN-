<%@ WebHandler Language="VB" Class="GetDatabase" %>
Imports System
Imports System.Web
Imports System.Web.Script.Serialization
Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class GetDatabase
    Implements IHttpHandler

    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

    Public Sub ProcessRequest(ByVal ctx As HttpContext) Implements IHttpHandler.ProcessRequest
        ctx.Response.ContentType = "application/json; charset=utf-8"
        ctx.Response.Cache.SetCacheability(HttpCacheability.NoCache)
        ctx.Response.Cache.SetNoStore()

        Dim q As String = (ctx.Request("q") & "").Trim().ToLower()
        Dim debug As Boolean = ((ctx.Request("debug") & "") = "1")

        ' ---- routes không cần DB ----
        If q = "ping" OrElse q = "" Then
            WriteJson(ctx, New With {.ok = True, .app = "GetDatabase.ashx", .time = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss")})
            Return
        End If

        ' ---- ngày mặc định: đầu tháng -> hôm nay ----
        Dim sd As Date = New Date(Date.Today.Year, Date.Today.Month, 1)
        Dim ed As Date = Date.Today
        Dim tmp As Date
        If Date.TryParse(ctx.Request("sd"), tmp) Then sd = tmp
        If Date.TryParse(ctx.Request("ed"), tmp) Then ed = tmp

        ' Ép khoảng ngày chỉ nằm trong 1 tháng (an toàn phía server)
        EnsureSameMonthRange(sd, ed)

        ' ---- connection string ----
        Dim connStr As String = Nothing
        Dim cs = ConfigurationManager.ConnectionStrings("appConnectionString")
        If Not cs Is Nothing Then connStr = cs.ConnectionString
        If String.IsNullOrEmpty(connStr) Then
            Fail(ctx, 500, "Missing connection string 'appConnectionString' in Web.config", debug, Nothing)
            Return
        End If

        Try
            Using cn As New SqlConnection(connStr)
                cn.Open()

                Select Case q
                    ' ===== Debug =====
                    Case "dbtest"
                        Using cmd As New SqlCommand("SELECT @@SERVERNAME AS server_name, DB_NAME() AS db_name, 1 AS ok", cn)
                            Using r As SqlDataReader = cmd.ExecuteReader()
                                WriteJson(ctx, ReadRows(r))
                            End Using
                        End Using

                    Case "select"
                        Dim sql As String = (ctx.Request("sql") & "").Trim()
                        If sql = "" Then
                            Fail(ctx, 400, "Missing 'sql'", debug, Nothing) : Return
                        End If
                        Dim u As String = sql.Trim().ToUpperInvariant()
                        If Not (u.StartsWith("SELECT ") OrElse u.StartsWith("WITH ") OrElse u.StartsWith(";WITH ")) Then
                            Fail(ctx, 400, "Only SELECT/;WITH allowed in q=select", debug, Nothing) : Return
                        End If
                        If u.Contains(" INSERT ") OrElse u.Contains(" UPDATE ") OrElse u.Contains(" DELETE ") OrElse
                           u.Contains(" DROP ") OrElse u.Contains(" ALTER ") OrElse u.Contains(" TRUNCATE ") OrElse
                           u.Contains(" MERGE ") OrElse u.Contains(" EXEC ") OrElse u.Contains(" EXECUTE ") Then
                            Fail(ctx, 400, "Dangerous keyword detected", debug, Nothing) : Return
                        End If
                        Using cmd As New SqlCommand(sql, cn)
                            cmd.CommandTimeout = 20
                            If sql.IndexOf("@sd", StringComparison.OrdinalIgnoreCase) >= 0 Then
                                cmd.Parameters.Add("@sd", SqlDbType.Date).Value = sd
                            End If
                            If sql.IndexOf("@ed", StringComparison.OrdinalIgnoreCase) >= 0 Then
                                cmd.Parameters.Add("@ed", SqlDbType.Date).Value = ed
                            End If
                            Using r As SqlDataReader = cmd.ExecuteReader()
                                WriteJson(ctx, ReadRows(r))
                            End Using
                        End Using

                    ' ===== Business =====
                    Case "pending"
                        WriteJson(ctx, NormalizeCounts(ExecProcChart(cn, sd, ed, 1)))
                    Case "completed"
                        WriteJson(ctx, NormalizeCounts(ExecProcChart(cn, sd, ed, 2)))
                    Case "revenue"
                        WriteJson(ctx, NormalizeRevenue(ExecProcChart(cn, sd, ed, 4)))
                    Case "conversion"
                        WriteJson(ctx, NormalizeConversion(ExecProcChart(cn, sd, ed, 5)))
                    Case "quotes_by_month"
                        WriteJson(ctx, QueryQuotesByMonth(cn, sd, ed))

                    Case "bundle"
                        Dim bundle As New Dictionary(Of String, Object)
                        bundle("ok") = True
                        bundle("range") = New With {.sd = sd.ToString("yyyy-MM-dd"), .ed = ed.ToString("yyyy-MM-dd")}
                        Try : bundle("pending")   = NormalizeCounts(ExecProcChart(cn, sd, ed, 1))      : Catch ex As Exception : bundle("pending_error") = ErrObj(ex, debug)   : End Try
                        Try : bundle("completed") = NormalizeCounts(ExecProcChart(cn, sd, ed, 2))      : Catch ex As Exception : bundle("completed_error") = ErrObj(ex, debug) : End Try
                        Try : bundle("quotesByMonth") = QueryQuotesByMonth(cn, sd, ed)                  : Catch ex As Exception : bundle("quotes_error") = ErrObj(ex, debug)    : End Try
                        Try : bundle("revenue")   = NormalizeRevenue(ExecProcChart(cn, sd, ed, 4))     : Catch ex As Exception : bundle("revenue_error") = ErrObj(ex, debug)   : End Try
                        Try : bundle("conversion")= NormalizeConversion(ExecProcChart(cn, sd, ed, 5)) : Catch ex As Exception : bundle("conversion_error")= ErrObj(ex, debug)  : End Try
                        WriteJson(ctx, bundle)

                    Case Else
                        Fail(ctx, 400, "Unknown q", debug, Nothing)
                End Select
            End Using
        Catch ex As Exception
            Fail(ctx, 500, "Server error", debug, ex)
        End Try
    End Sub

    ' ----------------- helpers -----------------

    ' Ép khoảng ngày cùng tháng; nếu ed khác tháng thì đặt về cuối tháng của sd
    Private Sub EnsureSameMonthRange(ByRef sd As Date, ByRef ed As Date)
        Dim mStart As Date = New Date(sd.Year, sd.Month, 1)
        Dim mEnd As Date = mStart.AddMonths(1).AddDays(-1)
        If ed < mStart Then ed = mStart
        If ed > mEnd Then ed = mEnd
    End Sub

    Private Function ExecProcChart(ByVal cn As SqlConnection, ByVal sd As Date, ByVal ed As Date, ByVal chartNo As Integer) As List(Of Dictionary(Of String, Object))
        Using cmd As New SqlCommand("EXEC dbo.st_QueryDashboardLogistic @ngay_ct1,@ngay_ct2,@so_chart", cn)
            cmd.Parameters.Add("@ngay_ct1", SqlDbType.Date).Value = sd
            cmd.Parameters.Add("@ngay_ct2", SqlDbType.Date).Value = ed
            cmd.Parameters.Add("@so_chart", SqlDbType.TinyInt).Value = chartNo
            Using r As SqlDataReader = cmd.ExecuteReader()
                Return ReadRows(r)
            End Using
        End Using
    End Function

    Private Function QueryQuotesByMonth(ByVal cn As SqlConnection, ByVal sd As Date, ByVal ed As Date) As List(Of Dictionary(Of String, Object))
        Dim sql As String = "WITH U AS(" &
                            " SELECT ngay_ct FROM s41 WHERE ngay_ct BETWEEN @sd AND @ed " &
                            " UNION ALL SELECT ngay_ct FROM s42 WHERE ngay_ct BETWEEN @sd AND @ed " &
                            " UNION ALL SELECT ngay_ct FROM s43 WHERE ngay_ct BETWEEN @sd AND @ed ) " &
                            "SELECT CONVERT(varchar(7), ngay_ct, 120) AS ym, COUNT(*) AS total " &
                            "FROM U GROUP BY CONVERT(varchar(7), ngay_ct, 120) ORDER BY ym"
        Using cmd As New SqlCommand(sql, cn)
            cmd.Parameters.Add("@sd", SqlDbType.Date).Value = sd
            cmd.Parameters.Add("@ed", SqlDbType.Date).Value = ed
            Using r As SqlDataReader = cmd.ExecuteReader()
                Return ReadRows(r)
            End Using
        End Using
    End Function

    ' ---------- Normalizers ----------
    Private Function HasCols(row As Dictionary(Of String, Object), ParamArray names() As String) As Boolean
        For Each n In names
            If Not row.ContainsKey(n) Then Return False
        Next
        Return True
    End Function

    ' Chuẩn hoá số lượng: trả về {Total, FCL, LCL, AIR}
    Private Function NormalizeCounts(rows As List(Of Dictionary(Of String, Object))) As Dictionary(Of String, Object)
        Dim res As New Dictionary(Of String, Object) From {{"Total", 0}, {"FCL", 0}, {"LCL", 0}, {"AIR", 0}}
        If rows Is Nothing OrElse rows.Count = 0 Then Return res

        ' Nếu đã là 1 dòng có đủ cột → dùng luôn
        If rows.Count = 1 AndAlso HasCols(rows(0), "Total", "FCL", "LCL", "AIR") Then
            Return rows(0)
        End If

        ' Nếu mỗi dòng là 1 dịch vụ: cột có thể là loai_dv/ma_ct + Total (hoặc Cnt)
        For Each r In rows
            Dim cnt As Integer = 0
            If r.ContainsKey("Total") Then cnt = Convert.ToInt32(If(r("Total"), 0))
            If r.ContainsKey("Cnt") Then cnt = Convert.ToInt32(If(r("Cnt"), 0))
            Dim svc As String = ""
            If r.ContainsKey("loai_dv") AndAlso r("loai_dv") IsNot Nothing Then svc = r("loai_dv").ToString().ToUpper()
            If svc = "" AndAlso r.ContainsKey("ma_ct") AndAlso r("ma_ct") IsNot Nothing Then svc = r("ma_ct").ToString().ToUpper()
            Select Case svc
                Case "FCL", "MFC" : res("FCL") = Convert.ToInt32(cnt)
                Case "LCL", "FLC" : res("LCL") = Convert.ToInt32(cnt)
                Case "AIR", "MAI" : res("AIR") = Convert.ToInt32(cnt)
            End Select
        Next
        res("Total") = Convert.ToInt32(res("FCL")) + Convert.ToInt32(res("LCL")) + Convert.ToInt32(res("AIR"))
        Return res
    End Function

    ' Chuẩn hoá doanh thu: {FCL_Profit, LCL_Profit, AIR_Profit, Total_Profit}
    Private Function NormalizeRevenue(rows As List(Of Dictionary(Of String, Object))) As Dictionary(Of String, Object)
        Dim res As New Dictionary(Of String, Object) From {
            {"FCL_Profit", 0D}, {"LCL_Profit", 0D}, {"AIR_Profit", 0D}, {"Total_Profit", 0D}
        }
        If rows Is Nothing OrElse rows.Count = 0 Then Return res
        If rows.Count = 1 AndAlso HasCols(rows(0), "FCL_Profit", "LCL_Profit", "AIR_Profit", "Total_Profit") Then
            Return rows(0)
        End If
        ' Trường hợp mỗi dòng 1 dịch vụ + profit
        For Each r In rows
            Dim svc As String = ""
            If r.ContainsKey("loai_dv") AndAlso r("loai_dv") IsNot Nothing Then svc = r("loai_dv").ToString().ToUpper()
            If svc = "" AndAlso r.ContainsKey("ma_ct") AndAlso r("ma_ct") IsNot Nothing Then svc = r("ma_ct").ToString().ToUpper()

            Dim p As Decimal = 0
            If r.ContainsKey("Profit") Then p = Convert.ToDecimal(If(r("Profit"), 0))
            If r.ContainsKey("tien") Then p = Convert.ToDecimal(If(r("tien"), 0))
            Select Case svc
                Case "FCL", "MFC" : res("FCL_Profit") = p
                Case "LCL", "FLC" : res("LCL_Profit") = p
                Case "AIR", "MAI" : res("AIR_Profit") = p
            End Select
        Next
        res("Total_Profit") = Convert.ToDecimal(res("FCL_Profit")) + Convert.ToDecimal(res("LCL_Profit")) + Convert.ToDecimal(res("AIR_Profit"))
        Return res
    End Function

    ' Chuẩn hoá conversion: {Total_FCL, Total_LCL, Total_AIR}
    Private Function NormalizeConversion(rows As List(Of Dictionary(Of String, Object))) As Dictionary(Of String, Object)
        Dim res As New Dictionary(Of String, Object) From {{"Total_FCL", 0}, {"Total_LCL", 0}, {"Total_AIR", 0}}
        If rows Is Nothing OrElse rows.Count = 0 Then Return res
        If rows.Count = 1 AndAlso (HasCols(rows(0), "Total_FCL", "Total_LCL", "Total_AIR") _
                                   OrElse HasCols(rows(0), "FCL", "LCL", "AIR")) Then
            ' map nếu sp dùng tên cột FCL/LCL/AIR
            Dim r = rows(0)
            If r.ContainsKey("FCL") Then
                res("Total_FCL") = Convert.ToInt32(If(r("FCL"), 0))
                res("Total_LCL") = Convert.ToInt32(If(r("LCL"), 0))
                res("Total_AIR") = Convert.ToInt32(If(r("AIR"), 0))
                Return res
            End If
            Return r
        End If
        ' Nếu mỗi dòng 1 dịch vụ
        For Each r In rows
            Dim svc As String = ""
            If r.ContainsKey("loai_dv") AndAlso r("loai_dv") IsNot Nothing Then svc = r("loai_dv").ToString().ToUpper()
            If svc = "" AndAlso r.ContainsKey("ma_ct") AndAlso r("ma_ct") IsNot Nothing Then svc = r("ma_ct").ToString().ToUpper()
            Dim cnt As Integer = 0
            If r.ContainsKey("Total") Then cnt = Convert.ToInt32(If(r("Total"), 0))
            If r.ContainsKey("Cnt") Then cnt = Convert.ToInt32(If(r("Cnt"), 0))
            Select Case svc
                Case "FCL", "MFC" : res("Total_FCL") = cnt
                Case "LCL", "FLC" : res("Total_LCL") = cnt
                Case "AIR", "MAI" : res("Total_AIR") = cnt
            End Select
        Next
        Return res
    End Function

    ' ---------- Common ----------
    Private Function ReadRows(ByVal r As SqlDataReader) As List(Of Dictionary(Of String, Object))
        Dim rows As New List(Of Dictionary(Of String, Object))()
        Dim fc As Integer = r.FieldCount
        While r.Read()
            Dim d As New Dictionary(Of String, Object)()
            For i As Integer = 0 To fc - 1
                d(r.GetName(i)) = If(r.IsDBNull(i), Nothing, r.GetValue(i))
            Next
            rows.Add(d)
        End While
        Return rows
    End Function

    Private Sub WriteJson(ByVal ctx As HttpContext, ByVal data As Object)
        Dim js As New JavaScriptSerializer()
        js.MaxJsonLength = Integer.MaxValue
        ctx.Response.Write(js.Serialize(data))
    End Sub

    Private Sub Fail(ByVal ctx As HttpContext, ByVal code As Integer, ByVal msg As String, ByVal debug As Boolean, ByVal ex As Exception)
        ctx.Response.StatusCode = code
        Dim o As New Dictionary(Of String, Object)()
        o("error") = msg
        If Not ex Is Nothing Then
            o("detail") = If(debug, ex.ToString(), ex.Message)
        End If
        WriteJson(ctx, o)
    End Sub

    Private Function ErrObj(ByVal ex As Exception, ByVal debug As Boolean) As Object
        Return New With {.error = If(debug, ex.ToString(), ex.Message)}
    End Function
End Class
