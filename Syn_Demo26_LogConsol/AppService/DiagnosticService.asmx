<%@ WebService Language="VB" Class="ISWIFT.Sys.ServiceErrorHandler" %>

Imports System.Web.Services
Imports System.Collections.Generic

<WebService(Namespace:="http://tempuri.org/")> _
<WebServiceBinding(ConformsTo:=WsiProfiles.BasicProfile1_1)> _
<Global.System.Web.Script.Services.ScriptService()> _
Public Class ServiceErrorHandler
    Inherits WebService

    <WebMethod()> _
    Public Function CheckConnection() As Dictionary(Of String, String)
        Dim result As New Dictionary(Of String, String)
        Try
            ' Test database connection
            Using conn As New System.Data.SqlClient.SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings("appConnectionString").ConnectionString)
                conn.Open()
                result("status") = "ok"
                result("database") = "Connected successfully"
            End Using
        Catch ex As Exception
            result("status") = "error"
            result("database") = "Connection failed: " & ex.Message
        End Try
        
        Return result
    End Function

    <WebMethod()> _
    Public Function GetSystemInfo() As Dictionary(Of String, String)
        Dim result As New Dictionary(Of String, String)
        Try
            result("status") = "ok"
            result("server") = System.Net.Dns.GetHostName()
            result("appVersion") = System.Reflection.Assembly.GetExecutingAssembly().GetName().Version.ToString()
            result("dotnetVersion") = System.Runtime.InteropServices.RuntimeEnvironment.GetSystemVersion()
            result("timestamp") = Now.ToString("yyyy-MM-dd HH:mm:ss")
        Catch ex As Exception
            result("status") = "error"
            result("message") = ex.Message
        End Try
        
        Return result
    End Function

End Class
