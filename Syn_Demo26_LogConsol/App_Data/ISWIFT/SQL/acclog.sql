-- [LOAD_DATA]
SELECT 
    LogID,
    UserID,
    Username,
    ActionDate,
    ActionTimeVal,
    ActionName,
    Description
FROM 
    v_AccountingLog
WHERE 
    ActionTime BETWEEN @txtFromDate AND DATEADD(day, 1, @txtToDate)
    AND (@txtKeyword = '' OR ActionName LIKE '%' + @txtKeyword + '%' OR Description LIKE '%' + @txtKeyword + '%' OR Username LIKE '%' + @txtKeyword + '%')
ORDER BY 
    LogID DESC;