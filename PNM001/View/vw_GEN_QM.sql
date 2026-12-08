

 
CREATE VIEW [dbo].[GEN_QM]
AS SELECT Item, Description, ForecastDate, Qty, RowPointer, RecordDate
FROM [GEN_QM_mst]
           WHERE site_ref = CAST(CONTEXT_INFO() AS NVARCHAR(8))
GO


