
CREATE TABLE [dbo].[GEN_QM_mst](
	[site_ref] [dbo].[SiteType] NOT NULL,
	[Item] [dbo].[ItemType] NOT NULL,
	[Description] [dbo].[DescriptionType] NULL,
	[ForecastDate] [dbo].[DateType] NOT NULL,
	[Qty] [dbo].[QtyUnitType] NOT NULL,
	[RecordDate] [dbo].[CurrentDateType] NOT NULL,
	[RowPointer] [dbo].[RowPointerType] NOT NULL,
	[CreatedBy] [dbo].[UsernameType] NOT NULL,
	[UpdatedBy] [dbo].[UsernameType] NOT NULL,
	[CreateDate] [dbo].[CurrentDateType] NOT NULL
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[GEN_QM_mst] ADD  CONSTRAINT [DF_GEN_QM_mst_site_ref]  DEFAULT (rtrim(CONVERT([nvarchar](8),context_info(),(0)))) FOR [site_ref]
GO

ALTER TABLE [dbo].[GEN_QM_mst] ADD  CONSTRAINT [DF_GEN_QM_mst_Qty]  DEFAULT ((0)) FOR [Qty]
GO

ALTER TABLE [dbo].[GEN_QM_mst] ADD  CONSTRAINT [DF_GEN_QM_mst_RecordDate]  DEFAULT (getdate()) FOR [RecordDate]
GO

ALTER TABLE [dbo].[GEN_QM_mst] ADD  CONSTRAINT [DF_GEN_QM_mst_RowPointer]  DEFAULT (newid()) FOR [RowPointer]
GO

ALTER TABLE [dbo].[GEN_QM_mst] ADD  CONSTRAINT [DF_GEN_QM_mst_CreatedBy]  DEFAULT (suser_sname()) FOR [CreatedBy]
GO

ALTER TABLE [dbo].[GEN_QM_mst] ADD  CONSTRAINT [DF_GEN_QM_mst_UpdatedBy]  DEFAULT (suser_sname()) FOR [UpdatedBy]
GO

ALTER TABLE [dbo].[GEN_QM_mst] ADD  CONSTRAINT [DF_GEN_QM_mst_CreateDate]  DEFAULT (getdate()) FOR [CreateDate]
GO


