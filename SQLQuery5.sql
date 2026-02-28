USE [dbDRS]
GO
/****** Object:  UserDefinedTableType [dbo].[TVP_DRS_Attachment]    Script Date: 12-02-2026 10:54:33 ******/
CREATE TYPE [dbo].[TVP_DRS_Attachment] AS TABLE(
	[FileName] [nvarchar](200) NULL,
	[FilePath] [nvarchar](500) NULL,
	[ContentType] [nvarchar](150) NULL
)
GO
/****** Object:  UserDefinedTableType [dbo].[TVP_DRS_Item]    Script Date: 12-02-2026 10:54:33 ******/
CREATE TYPE [dbo].[TVP_DRS_Item] AS TABLE(
	[IDDRSItem] [int] NULL,
	[Size] [nvarchar](50) NULL,
	[Description] [nvarchar](200) NULL,
	[Requirement] [nvarchar](150) NULL,
	[Material] [nvarchar](50) NULL,
	[ItemStatus] [nvarchar](20) NULL
)
GO
/****** Object:  UserDefinedTableType [dbo].[TVP_DRS_Task_Save]    Script Date: 12-02-2026 10:54:33 ******/
CREATE TYPE [dbo].[TVP_DRS_Task_Save] AS TABLE(
	[IDTask] [int] NULL,
	[TaskTitle] [nvarchar](150) NULL,
	[TaskDescription] [nvarchar](300) NULL,
	[AssignedToID] [int] NULL,
	[AssignedToName] [nvarchar](150) NULL,
	[SLATargetHours] [int] NULL,
	[DeliveryDateByHod] [date] NULL
)
GO
/****** Object:  UserDefinedTableType [dbo].[TVP_Int]    Script Date: 12-02-2026 10:54:33 ******/
CREATE TYPE [dbo].[TVP_Int] AS TABLE(
	[Value] [int] NULL
)
GO
/****** Object:  Table [dbo].[Master_Company]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Master_Company](
	[IDCompany] [int] IDENTITY(1,1) NOT NULL,
	[CompanyName] [nvarchar](200) NOT NULL,
	[E_Date] [datetime2](0) NOT NULL,
	[E_By] [nvarchar](100) NULL,
	[U_Date] [datetime2](0) NULL,
	[U_By] [nvarchar](100) NULL,
	[IsDeleted] [bit] NOT NULL,
	[D_Date] [datetime2](0) NULL,
	[D_By] [nvarchar](100) NULL,
	[CompanyAddress] [nvarchar](500) NULL,
	[ContactNo] [nvarchar](20) NULL,
	[Email] [nvarchar](150) NULL,
	[FormNo] [nvarchar](50) NULL,
	[RevNo] [nvarchar](20) NULL,
	[RevDate] [date] NULL,
	[PageNo] [nvarchar](20) NULL,
	[LogoPath] [nvarchar](300) NULL,
	[LogoFileName] [nvarchar](150) NULL,
PRIMARY KEY CLUSTERED 
(
	[IDCompany] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Master_Division]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Master_Division](
	[IDDivision] [int] IDENTITY(1,1) NOT NULL,
	[IDCompany] [int] NULL,
	[DivisionCode] [nvarchar](20) NULL,
	[DivisionName] [nvarchar](100) NOT NULL,
	[IDHod] [int] NULL,
	[E_Date] [datetime] NOT NULL,
	[E_By] [nvarchar](100) NULL,
	[U_Date] [datetime] NULL,
	[U_By] [nvarchar](100) NULL,
	[IsDeleted] [bit] NOT NULL,
	[D_Date] [datetime] NULL,
	[D_By] [nvarchar](100) NULL,
 CONSTRAINT [PK__Master_D__46D0C6606D077966] PRIMARY KEY CLUSTERED 
(
	[IDDivision] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Master_Location]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Master_Location](
	[IDLocation] [int] IDENTITY(1,1) NOT NULL,
	[IDCompany] [int] NOT NULL,
	[LocationName] [varchar](200) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[E_Date] [datetime] NOT NULL,
	[E_By] [nvarchar](100) NULL,
	[U_Date] [datetime] NULL,
	[U_By] [nvarchar](100) NULL,
	[IsDeleted] [bit] NOT NULL,
	[D_Date] [datetime] NULL,
	[D_By] [nvarchar](100) NULL,
 CONSTRAINT [PK__Master_L__C2B75277037C8533] PRIMARY KEY CLUSTERED 
(
	[IDLocation] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Master_User]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Master_User](
	[IDUser] [int] IDENTITY(1,1) NOT NULL,
	[IDCompany] [int] NULL,
	[IDLocation] [int] NULL,
	[UserName] [nvarchar](50) NOT NULL,
	[Password] [nvarchar](100) NOT NULL,
	[FullName] [nvarchar](150) NOT NULL,
	[Email] [nvarchar](150) NULL,
	[Mobile] [nvarchar](15) NULL,
	[RoleName] [nvarchar](30) NOT NULL,
	[IDTDR] [int] NULL,
	[IDHod] [int] NULL,
	[Department] [nvarchar](50) NULL,
	[E_Date] [datetime] NOT NULL,
	[E_By] [nvarchar](100) NULL,
	[U_Date] [datetime] NULL,
	[U_By] [nvarchar](100) NULL,
	[IsDeleted] [bit] NOT NULL,
	[D_Date] [datetime] NULL,
	[D_By] [nvarchar](100) NULL,
 CONSTRAINT [PK__Master_U__EAE6D9DF366A9C72] PRIMARY KEY CLUSTERED 
(
	[IDUser] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transaction_DRS]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transaction_DRS](
	[IDDRS] [int] IDENTITY(1,1) NOT NULL,
	[SlipNo] [nvarchar](30) NOT NULL,
	[IDDivision] [int] NOT NULL,
	[SlipDate] [date] NOT NULL,
	[Purpose] [nvarchar](500) NULL,
	[DRSType] [nvarchar](50) NULL,
	[DeliveryDate] [date] NULL,
	[RMSStatus] [nvarchar](20) NOT NULL,
	[AssignedTdrId] [int] NULL,
	[TDRStatus] [nvarchar](20) NOT NULL,
	[DRSStatus] [nvarchar](20) NOT NULL,
	[AssignedHodId] [int] NULL,
	[IsCreatedByUser] [bit] NULL,
	[IsCreatedByHod] [bit] NULL,
	[IsCreatedByTdr] [bit] NULL,
	[CreatedByRoleName] [nvarchar](50) NULL,
	[E_Date] [datetime] NOT NULL,
	[E_By] [nvarchar](100) NOT NULL,
	[E_ById] [int] NULL,
	[U_Date] [datetime] NULL,
	[U_By] [nvarchar](100) NULL,
	[U_ById] [int] NULL,
	[IsDeleted] [bit] NOT NULL,
	[D_Date] [datetime] NULL,
	[D_By] [nvarchar](100) NULL,
	[IsEditable] [bit] NOT NULL,
	[IDCompany] [int] NULL,
	[IDLocation] [int] NULL,
 CONSTRAINT [PK__Transact__93E681CEBDBDA41D] PRIMARY KEY CLUSTERED 
(
	[IDDRS] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transaction_DRS_ApprovalLog]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transaction_DRS_ApprovalLog](
	[IDApprovalLog] [int] IDENTITY(1,1) NOT NULL,
	[IDDRS] [int] NOT NULL,
	[ApprovalStage] [nvarchar](10) NOT NULL,
	[ApprovalAction] [nvarchar](20) NOT NULL,
	[ActionByID] [int] NOT NULL,
	[ActionByName] [nvarchar](150) NOT NULL,
	[ActionOn] [datetime] NOT NULL,
	[Remarks] [nvarchar](300) NULL,
	[AssignedToID] [int] NULL,
	[AssignedToName] [nvarchar](50) NULL,
	[AssignedHodId] [int] NULL,
	[AssignedHodName] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[IDApprovalLog] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transaction_DRS_Attachment]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transaction_DRS_Attachment](
	[IDAttachment] [int] IDENTITY(1,1) NOT NULL,
	[IDDRS] [int] NOT NULL,
	[FileName] [nvarchar](200) NOT NULL,
	[FilePath] [nvarchar](500) NOT NULL,
	[UploadedByID] [int] NOT NULL,
	[UploadedByName] [nvarchar](150) NOT NULL,
	[UploadedOn] [datetime] NOT NULL,
	[ContentType] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[IDAttachment] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transaction_DRS_Item]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transaction_DRS_Item](
	[IDDRSItem] [int] IDENTITY(1,1) NOT NULL,
	[IDDRS] [int] NOT NULL,
	[Size] [nvarchar](50) NULL,
	[Description] [nvarchar](200) NOT NULL,
	[Requirement] [nvarchar](150) NULL,
	[Material] [nvarchar](50) NULL,
	[ItemStatus] [nvarchar](20) NOT NULL,
	[RejectReason] [nvarchar](300) NULL,
	[E_Date] [datetime] NOT NULL,
	[E_By] [nvarchar](100) NOT NULL,
	[U_Date] [datetime] NULL,
	[U_By] [nvarchar](100) NULL,
	[IsDeleted] [bit] NOT NULL,
	[D_Date] [datetime] NULL,
	[D_By] [nvarchar](100) NULL,
	[DesignDecision] [nvarchar](20) NULL,
	[DesignDecisionByID] [int] NULL,
	[DesignDecisionByName] [nvarchar](150) NULL,
	[DesignDecisionOn] [datetime] NULL,
	[SLAStartTime] [datetime] NULL,
	[SLAExpectedEndTime] [datetime] NULL,
	[SLAStatus] [nvarchar](20) NULL,
	[FinalStatus] [nvarchar](20) NOT NULL,
	[TasksCompletedOn] [datetime] NULL,
 CONSTRAINT [PK__Transact__FE55A912873BF0B7] PRIMARY KEY CLUSTERED 
(
	[IDDRSItem] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transaction_DRS_ItemActionLog]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transaction_DRS_ItemActionLog](
	[IDItemActionLog] [int] IDENTITY(1,1) NOT NULL,
	[IDDRSItem] [int] NOT NULL,
	[Action] [nvarchar](20) NOT NULL,
	[ActionByID] [int] NOT NULL,
	[ActionByName] [nvarchar](150) NOT NULL,
	[ActionOn] [datetime] NOT NULL,
	[Remarks] [nvarchar](300) NULL,
PRIMARY KEY CLUSTERED 
(
	[IDItemActionLog] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transaction_DRS_Task]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transaction_DRS_Task](
	[IDTask] [int] IDENTITY(1,1) NOT NULL,
	[IDDRSItem] [int] NOT NULL,
	[TaskTitle] [nvarchar](150) NULL,
	[TaskDescription] [nvarchar](300) NULL,
	[DeliveryDateByHod] [date] NULL,
	[AssignedToID] [int] NOT NULL,
	[AssignedToName] [nvarchar](150) NOT NULL,
	[AssignedByID] [int] NOT NULL,
	[AssignedByName] [nvarchar](150) NOT NULL,
	[AssignedOn] [datetime] NOT NULL,
	[AcceptedOn] [datetime] NULL,
	[StartedOn] [datetime] NULL,
	[CompletedOn] [datetime] NULL,
	[IsComplete] [bit] NULL,
	[SLATargetHours] [int] NOT NULL,
	[SLAExpectedEndTime] [datetime] NULL,
	[SLAStatus] [nvarchar](20) NULL,
	[TaskStatus] [nvarchar](20) NOT NULL,
	[ActualHoursSpent] [decimal](5, 2) NULL,
	[E_Date] [datetime] NULL,
	[E_By] [nvarchar](50) NULL,
	[DependsOnTaskID] [int] NULL,
 CONSTRAINT [PK__Transact__BCC3A1F908DE1924] PRIMARY KEY CLUSTERED 
(
	[IDTask] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transaction_DRS_Task_ReAssignLog]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transaction_DRS_Task_ReAssignLog](
	[IDLog] [int] IDENTITY(1,1) NOT NULL,
	[IDTask] [int] NOT NULL,
	[IDDRSItem] [int] NOT NULL,
	[OldAssignedToID] [int] NULL,
	[OldAssignedToName] [nvarchar](100) NULL,
	[NewAssignedToID] [int] NOT NULL,
	[NewAssignedToName] [nvarchar](100) NULL,
	[ReAssignedByID] [int] NOT NULL,
	[ReAssignedByName] [nvarchar](100) NULL,
	[ReAssignReason] [nvarchar](300) NULL,
	[ReAssignedOn] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IDLog] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transaction_DRS_TaskDailyLog]    Script Date: 12-02-2026 10:54:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transaction_DRS_TaskDailyLog](
	[IDTaskDailyLog] [int] IDENTITY(1,1) NOT NULL,
	[IDTask] [int] NOT NULL,
	[IDDesigner] [int] NOT NULL,
	[LogDate] [date] NOT NULL,
	[WorkDescription] [nvarchar](max) NOT NULL,
	[HoursSpent] [decimal](5, 2) NULL,
	[CreatedOn] [datetime] NOT NULL,
	[CreatedBy] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IDTaskDailyLog] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Master_Company] ON 
GO
INSERT [dbo].[Master_Company] ([IDCompany], [CompanyName], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [CompanyAddress], [ContactNo], [Email], [FormNo], [RevNo], [RevDate], [PageNo], [LogoPath], [LogoFileName]) VALUES (1, N'Aira euro automation pvt. ltd.', CAST(N'2025-12-25T14:52:01.0000000' AS DateTime2), N'Mitul Modi', CAST(N'2026-02-09T12:25:04.0000000' AS DateTime2), N'System Administrator', 0, NULL, NULL, NULL, NULL, NULL, N'F-DSG-01-10', N'00', CAST(N'2016-09-01' AS Date), NULL, N'/Uploads/Company/e11936a80ab640cca9baa8fc4d9855ae.png', N'e11936a80ab640cca9baa8fc4d9855ae.png')
GO
INSERT [dbo].[Master_Company] ([IDCompany], [CompanyName], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [CompanyAddress], [ContactNo], [Email], [FormNo], [RevNo], [RevDate], [PageNo], [LogoPath], [LogoFileName]) VALUES (2, N'AIRMAX', CAST(N'2025-12-26T15:21:20.0000000' AS DateTime2), N'Mitul Modi', CAST(N'2026-01-18T21:35:00.0000000' AS DateTime2), N'System Administrator', 0, CAST(N'2026-01-18T22:23:21.0000000' AS DateTime2), N'System Administrator', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Master_Company] OFF
GO
SET IDENTITY_INSERT [dbo].[Master_Division] ON 
GO
INSERT [dbo].[Master_Division] ([IDDivision], [IDCompany], [DivisionCode], [DivisionName], [IDHod], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (1, 1, NULL, N'BFV', 0, CAST(N'2026-01-19T00:13:15.467' AS DateTime), N'System Administrator', CAST(N'2026-01-26T12:02:59.260' AS DateTime), N'System Administrator', 0, NULL, NULL)
GO
INSERT [dbo].[Master_Division] ([IDDivision], [IDCompany], [DivisionCode], [DivisionName], [IDHod], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (4, 1, NULL, N'ISD', 0, CAST(N'2026-01-19T00:23:17.280' AS DateTime), N'System Administrator', CAST(N'2026-01-26T12:02:55.147' AS DateTime), N'System Administrator', 0, NULL, NULL)
GO
INSERT [dbo].[Master_Division] ([IDDivision], [IDCompany], [DivisionCode], [DivisionName], [IDHod], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (5, 1, NULL, N'BALL VALVE', 0, CAST(N'2026-01-19T00:23:49.370' AS DateTime), N'System Administrator', CAST(N'2026-01-26T12:03:01.877' AS DateTime), N'System Administrator', 0, NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Master_Division] OFF
GO
SET IDENTITY_INSERT [dbo].[Master_Location] ON 
GO
INSERT [dbo].[Master_Location] ([IDLocation], [IDCompany], [LocationName], [IsActive], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (1, 1, N'AIRA - 3', 1, CAST(N'2026-01-26T20:19:50.603' AS DateTime), N'System Administrator', CAST(N'2026-01-26T20:20:08.327' AS DateTime), N'System Administrator', 0, NULL, NULL)
GO
INSERT [dbo].[Master_Location] ([IDLocation], [IDCompany], [LocationName], [IsActive], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (2, 1, N'AIRA HO', 1, CAST(N'2026-01-26T20:20:00.670' AS DateTime), N'System Administrator', NULL, NULL, 0, NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Master_Location] OFF
GO
SET IDENTITY_INSERT [dbo].[Master_User] ON 
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (1, 1, NULL, N'admin', N'admin', N'System Administrator', N'admin@drs.com', N'7567456566', N'Admin', NULL, NULL, NULL, CAST(N'2026-01-18T16:17:21.743' AS DateTime), N'SYSTEM', NULL, NULL, 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (2, 1, 1, N'rms1', N'123456', N'RMS User 1', N'rms1@drs.com', N'7567456566', N'RMS', NULL, 0, N'', CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', CAST(N'2026-01-26T21:23:46.910' AS DateTime), N'admin', 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (3, 1, 1, N'rms2', N'123456', N'RMS User 2', N'rms2@drs.com', N'7567456566', N'RMS', NULL, 0, N'', CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', CAST(N'2026-01-26T21:23:29.257' AS DateTime), N'admin', 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (4, 1, 2, N'rms3', N'123456', N'RMS User 3', N'rms3@drs.com', N'7567456566', N'RMS', NULL, 0, N'', CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', CAST(N'2026-01-26T21:23:36.237' AS DateTime), N'admin', 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (5, 1, 1, N'tdr1', N'123456', N'TDR User 1', N'tdr1@drs.com', N'7567456566', N'TDR', NULL, 0, N'Automation', CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', CAST(N'2026-01-26T21:04:16.210' AS DateTime), N'admin', 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (6, 1, 1, N'tdr2', N'123456', N'TDR User 2', N'tdr2@drs.com', N'7567456566', N'TDR', NULL, 0, N'', CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', CAST(N'2026-01-26T21:23:53.730' AS DateTime), N'admin', 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (7, 1, 1, N'tdr3', N'123456', N'TDR User 3', N'tdr3@drs.com', N'7567456566', N'TDR', NULL, 0, N'', CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', CAST(N'2026-01-26T21:23:57.747' AS DateTime), N'admin', 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (8, 1, 0, N'hod', N'hod', N'Design Head', N'designhod@drs.com', N'7567456566', N'HOD', NULL, 0, N'QC', CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', CAST(N'2026-01-28T21:09:52.650' AS DateTime), N'admin', 0, CAST(N'2026-01-18T23:23:03.647' AS DateTime), N'admin')
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (9, 1, NULL, N'designer1', N'123456', N'Designer 1', N'designer1@drs.com', N'7567456566', N'Design', NULL, NULL, NULL, CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', CAST(N'2026-01-18T23:22:56.130' AS DateTime), N'admin', 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (10, 1, 1, N'designer2', N'123456', N'Designer 2', N'designer2@drs.com', N'7567456566', N'Design', NULL, 8, N'', CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', CAST(N'2026-01-26T21:10:29.770' AS DateTime), N'admin', 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (11, 1, 1, N'user1', N'123456', N'Normal User', N'user1@drs.com', N'7567456566', N'User', NULL, NULL, N'SDV', CAST(N'2026-01-18T16:17:21.750' AS DateTime), N'SYSTEM', NULL, NULL, 0, NULL, NULL)
GO
INSERT [dbo].[Master_User] ([IDUser], [IDCompany], [IDLocation], [UserName], [Password], [FullName], [Email], [Mobile], [RoleName], [IDTDR], [IDHod], [Department], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By]) VALUES (12, 1, 1, N'a', N'AUs807#', N'A', N'AKCHEMICALS1BHAVIK@GMAIL.COM', N'7567456566', N'User', NULL, 0, N'A', CAST(N'2026-01-28T21:10:28.883' AS DateTime), N'admin', CAST(N'2026-02-08T18:17:37.760' AS DateTime), N'admin', 0, NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Master_User] OFF
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS] ON 
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (1, N'DRS-20260119-C494', 5, CAST(N'2026-01-19' AS Date), N'Design / drawing requisition for modification and development of actuator mounting and valve accessories as per customer site requirement.', N'New Work', CAST(N'2026-01-26' AS Date), N'PENDING', 5, N'PENDING', N'HOD_SENT_BACK', 8, NULL, NULL, 0, NULL, CAST(N'2026-01-19T21:10:53.263' AS DateTime), N'System Administrator', 11, CAST(N'2026-01-19T23:56:06.790' AS DateTime), N'System Administrator', 1, 0, NULL, NULL, 1, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (2, N'DRS-20260119-6E99', 5, CAST(N'2026-01-19' AS Date), N'Design and development of new actuator accessories for customer trial and validation.', N'New Work', CAST(N'2026-01-26' AS Date), N'SENT_BACK', 0, N'PENDING', N'RMS_SENT_BACK', 8, NULL, NULL, 0, NULL, CAST(N'2026-01-19T21:11:38.137' AS DateTime), N'System Administrator', 11, CAST(N'2026-01-19T21:19:21.087' AS DateTime), N'System Administrator', 1, 0, NULL, NULL, 1, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (3, N'DRS-20260119-C485', 1, CAST(N'2026-01-20' AS Date), N'Design and drawing requisition for development, modification, and standardization of valve and actuator components for ongoing EPC and OEM projects.', N'New Work', CAST(N'2026-01-26' AS Date), N'PENDING', 0, N'SENT_BACK', N'TDR_SENT_BACK', 0, NULL, NULL, 0, NULL, CAST(N'2026-01-19T23:59:28.990' AS DateTime), N'System Administrator', 11, NULL, NULL, NULL, 0, NULL, NULL, 1, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (4, N'DRS-20260120-9D94', 4, CAST(N'2026-01-21' AS Date), N'New design development for high-pressure valve components.', N'New Work', CAST(N'2026-01-26' AS Date), N'PENDING', 5, N'SENT_BACK', N'TDR_SENT_BACK', 8, NULL, NULL, 0, NULL, CAST(N'2026-01-20T00:07:16.673' AS DateTime), N'System Administrator', 11, NULL, NULL, NULL, 0, NULL, NULL, 1, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (5, N'DRS-20260120-6C7B', 1, CAST(N'2026-01-21' AS Date), N'New actuator–valve assembly for customer field trial and validation.', N'New Work', CAST(N'2026-01-26' AS Date), N'APPROVED', 5, N'APPROVED', N'DESIGN_PENDING', 8, NULL, NULL, 0, NULL, CAST(N'2026-01-20T00:11:21.603' AS DateTime), N'System Administrator', 11, CAST(N'2026-01-25T13:11:33.040' AS DateTime), N'Design Head', 11, 0, NULL, NULL, 0, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (6, N'DRS-20260120-9F07', 5, CAST(N'2026-01-20' AS Date), N'New development', N'New Work', CAST(N'2026-01-26' AS Date), N'PENDING', 0, N'SENT_BACK', N'TDR_SENT_BACK', 0, NULL, NULL, 0, NULL, CAST(N'2026-01-20T16:17:31.360' AS DateTime), N'Normal User', 11, CAST(N'2026-01-20T23:50:22.940' AS DateTime), N'Normal User', 11, 0, NULL, NULL, 1, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (7, N'DRS-20260120-60BC', 4, CAST(N'2026-01-20' AS Date), N'As per M.O cover reference', N'Revision', CAST(N'2026-01-27' AS Date), N'APPROVED', 5, N'APPROVED', N'DESIGN_PENDING', 8, NULL, NULL, 0, NULL, CAST(N'2026-01-20T16:22:05.203' AS DateTime), N'Normal User', 11, CAST(N'2026-01-20T20:04:14.533' AS DateTime), N'Normal User', 11, 0, NULL, NULL, 0, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (8, N'DRS-20260126-2119', 4, CAST(N'2026-01-26' AS Date), N'Use for butterfly 15 mm UPVC slu RBV BLR', N'New Work', CAST(N'2026-02-04' AS Date), N'APPROVED', NULL, N'APPROVED', N'DESIGN_PENDING', 8, 0, 1, 0, N'HOD', CAST(N'2026-01-26T15:35:41.277' AS DateTime), N'Design Head', 11, NULL, NULL, NULL, 0, NULL, NULL, 1, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (9, N'DRS-20260127-21D7', 5, CAST(N'2026-01-27' AS Date), N'Drawing', N'New Work', CAST(N'2026-02-13' AS Date), N'PENDING', 5, N'APPROVED', N'HOD_SENT_BACK', 8, 1, 0, 0, N'User', CAST(N'2026-01-27T14:24:39.803' AS DateTime), N'Normal User', 11, CAST(N'2026-01-28T10:53:09.157' AS DateTime), N'Design Head', 11, 0, NULL, NULL, 1, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (10, N'DRS-20260207-B90E', 5, CAST(N'2026-02-07' AS Date), N'Full package', N'New Work', CAST(N'2026-02-17' AS Date), N'APPROVED', 5, N'APPROVED', N'DESIGN_PENDING', 8, 1, 0, 0, N'User', CAST(N'2026-02-07T22:08:13.710' AS DateTime), N'Normal User', 11, CAST(N'2026-02-07T22:15:45.550' AS DateTime), N'Normal User', 11, 0, NULL, NULL, 0, 1, 1)
GO
INSERT [dbo].[Transaction_DRS] ([IDDRS], [SlipNo], [IDDivision], [SlipDate], [Purpose], [DRSType], [DeliveryDate], [RMSStatus], [AssignedTdrId], [TDRStatus], [DRSStatus], [AssignedHodId], [IsCreatedByUser], [IsCreatedByHod], [IsCreatedByTdr], [CreatedByRoleName], [E_Date], [E_By], [E_ById], [U_Date], [U_By], [U_ById], [IsDeleted], [D_Date], [D_By], [IsEditable], [IDCompany], [IDLocation]) VALUES (11, N'DRS-20260208-25EA', 1, CAST(N'2026-02-08' AS Date), N'Full package', N'Revision', CAST(N'2026-02-17' AS Date), N'APPROVED', 5, N'APPROVED', N'DESIGN_PENDING', 8, 0, 0, 1, N'TDR', CAST(N'2026-02-08T18:35:54.050' AS DateTime), N'TDR User 1', 5, NULL, NULL, NULL, 0, NULL, NULL, 0, 1, 1)
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS] OFF
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_ApprovalLog] ON 
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (1, 7, N'RMS', N'APPROVE', 2, N'RMS User 1', CAST(N'2026-01-20T22:01:32.073' AS DateTime), NULL, 5, N'TDR User 1', NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (2, 6, N'RMS', N'SEND_BACK', 2, N'RMS User 1', CAST(N'2026-01-20T22:05:48.520' AS DateTime), N'Documents are not proper provide proper', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (3, 5, N'RMS', N'APPROVE', 2, N'RMS User 1', CAST(N'2026-01-20T22:06:48.727' AS DateTime), NULL, 5, N'TDR User 1', NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (4, 4, N'RMS', N'APPROVE', 2, N'RMS User 1', CAST(N'2026-01-20T22:06:53.803' AS DateTime), NULL, 5, N'TDR User 1', NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (5, 3, N'RMS', N'APPROVE', 2, N'RMS User 1', CAST(N'2026-01-20T22:06:59.927' AS DateTime), NULL, 5, N'TDR User 1', NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (6, 2, N'RMS', N'SEND_BACK', 2, N'RMS User 1', CAST(N'2026-01-20T22:07:14.310' AS DateTime), N'Not Enough Data', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (7, 1, N'RMS', N'APPROVE', 2, N'RMS User 1', CAST(N'2026-01-20T22:07:19.543' AS DateTime), NULL, 5, N'TDR User 1', NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (8, 7, N'TDR', N'APPROVE', 5, N'TDR User 1', CAST(N'2026-01-20T22:50:13.887' AS DateTime), NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (9, 5, N'TDR', N'APPROVE', 5, N'TDR User 1', CAST(N'2026-01-20T22:56:14.940' AS DateTime), NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (10, 4, N'TDR', N'SEND_BACK', 5, N'TDR User 1', CAST(N'2026-01-20T22:56:31.103' AS DateTime), N'Need Corrections not proper', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (11, 6, N'USER', N'RESUBMITTED', 11, N'Normal User', CAST(N'2026-01-20T23:50:22.943' AS DateTime), N'Updated by user as per sent-back remarks and resubmitted', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (12, 6, N'RMS', N'APPROVE', 2, N'RMS User 1', CAST(N'2026-01-26T12:34:40.230' AS DateTime), NULL, 5, N'TDR User 1', 8, N'Design Head')
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (13, 9, N'RMS', N'SEND_BACK', 2, N'RMS User 1', CAST(N'2026-01-27T14:29:21.860' AS DateTime), N'Not Proper', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (14, 9, N'USER', N'RESUBMITTED', 11, N'Normal User', CAST(N'2026-01-27T14:30:46.910' AS DateTime), N'Updated by user as per sent-back remarks and resubmitted', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (15, 9, N'RMS', N'APPROVE', 2, N'RMS User 1', CAST(N'2026-01-27T14:33:42.157' AS DateTime), NULL, 5, N'TDR User 1', NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (16, 9, N'TDR', N'APPROVE', 5, N'TDR User 1', CAST(N'2026-01-27T15:41:34.300' AS DateTime), NULL, NULL, NULL, 8, N'Design Head')
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (17, 9, N'HOD', N'SEND_BACK', 8, N'Design Head', CAST(N'2026-01-28T12:15:52.263' AS DateTime), N'not matching details provide 1 more item with 3 items only', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (18, 10, N'RMS', N'APPROVE', 2, N'RMS User 1', CAST(N'2026-02-07T23:13:34.930' AS DateTime), NULL, 5, N'TDR User 1', NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (19, 10, N'RMS', N'APPROVE', 2, N'RMS User 1', CAST(N'2026-02-07T23:15:04.667' AS DateTime), NULL, 5, N'TDR User 1', NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (20, 10, N'TDR', N'APPROVE', 5, N'TDR User 1', CAST(N'2026-02-07T23:23:33.190' AS DateTime), NULL, NULL, NULL, 8, N'Design Head')
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (21, 6, N'TDR', N'SEND_BACK', 5, N'TDR User 1', CAST(N'2026-02-07T23:59:39.757' AS DateTime), N'Correction need changes', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (22, 3, N'TDR', N'SEND_BACK', 5, N'TDR User 1', CAST(N'2026-02-08T00:01:21.133' AS DateTime), N'Need more corrections', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (23, 1, N'TDR', N'APPROVE', 5, N'TDR User 1', CAST(N'2026-02-08T18:08:28.427' AS DateTime), NULL, NULL, NULL, 8, N'Design Head')
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (24, 1, N'HOD', N'SEND_BACK', 8, N'Design Head', CAST(N'2026-02-08T18:09:46.520' AS DateTime), N'Attach documents proper', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Transaction_DRS_ApprovalLog] ([IDApprovalLog], [IDDRS], [ApprovalStage], [ApprovalAction], [ActionByID], [ActionByName], [ActionOn], [Remarks], [AssignedToID], [AssignedToName], [AssignedHodId], [AssignedHodName]) VALUES (25, 11, N'TDR', N'APPROVE', 5, N'TDR User 1', CAST(N'2026-02-08T18:38:27.477' AS DateTime), NULL, NULL, NULL, 8, N'Design Head')
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_ApprovalLog] OFF
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_Attachment] ON 
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (6, 2, N'c156f7e97650494c909d1df13041ad8d.pdf', N'/Uploads/drs/c156f7e97650494c909d1df13041ad8d.pdf', 1, N'System Administrator', CAST(N'2026-01-19T21:19:21.087' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (7, 1, N'928907a120d946e0957c4702e6cdc039.pdf', N'/Uploads/drs/928907a120d946e0957c4702e6cdc039.pdf', 1, N'System Administrator', CAST(N'2026-01-19T23:56:06.793' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (8, 3, N'420352cfac94412c8a75aa91a555aec7.pdf', N'/Uploads/drs/420352cfac94412c8a75aa91a555aec7.pdf', 1, N'System Administrator', CAST(N'2026-01-19T23:59:28.990' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (9, 4, N'6056cb678eed4042bab079a06c0111eb.pdf', N'/Uploads/drs/6056cb678eed4042bab079a06c0111eb.pdf', 1, N'System Administrator', CAST(N'2026-01-20T00:07:16.683' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (10, 4, N'ff91149e73844d30b7f2e589f6b0c8e1.pdf', N'/Uploads/drs/ff91149e73844d30b7f2e589f6b0c8e1.pdf', 1, N'System Administrator', CAST(N'2026-01-20T00:07:16.683' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (15, 7, N'd44847d3b4a445c9b2b7b1d17efe03c7.pdf', N'/Uploads/drs/d44847d3b4a445c9b2b7b1d17efe03c7.pdf', 11, N'Normal User', CAST(N'2026-01-20T20:04:14.533' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (16, 5, N'321b961511e54eb4ab6c8605340e2602.pdf', N'/Uploads/drs/321b961511e54eb4ab6c8605340e2602.pdf', 11, N'Normal User', CAST(N'2026-01-20T20:04:39.270' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (17, 6, N'4a497810ab8d45b0bd44786a8ce19798.pdf', N'/Uploads/drs/4a497810ab8d45b0bd44786a8ce19798.pdf', 11, N'Normal User', CAST(N'2026-01-20T23:50:17.990' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (18, 8, N'0327eb6a2df44cb7955b6d8df7e14e57.pdf', N'/Uploads/drs/0327eb6a2df44cb7955b6d8df7e14e57.pdf', 8, N'Design Head', CAST(N'2026-01-26T15:35:41.330' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (19, 8, N'6c678012bba34964b40f5f54726165e8.pdf', N'/Uploads/drs/6c678012bba34964b40f5f54726165e8.pdf', 8, N'Design Head', CAST(N'2026-01-26T15:35:41.330' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (20, 8, N'6f8f99a9f3e14945b3ca89179d7b3543.jpg', N'/Uploads/drs/6f8f99a9f3e14945b3ca89179d7b3543.jpg', 8, N'Design Head', CAST(N'2026-01-26T15:35:41.330' AS DateTime), N'image/jpeg')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (21, 8, N'594022b1241a4fab88f60f1e431d5fe4.pdf', N'/Uploads/drs/594022b1241a4fab88f60f1e431d5fe4.pdf', 8, N'Design Head', CAST(N'2026-01-26T15:35:41.330' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (22, 8, N'ef217256bf09435b8ea030f0884a104b.pdf', N'/Uploads/drs/ef217256bf09435b8ea030f0884a104b.pdf', 8, N'Design Head', CAST(N'2026-01-26T15:35:41.330' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (23, 8, N'bfb265d753bf4de0b9fefe8763b4e488.jpeg', N'/Uploads/drs/bfb265d753bf4de0b9fefe8763b4e488.jpeg', 8, N'Design Head', CAST(N'2026-01-26T15:35:41.330' AS DateTime), N'image/jpeg')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (26, 9, N'd751fc0a3cf64d10815d5c6e4f1afd77.jpeg', N'/Uploads/drs/d751fc0a3cf64d10815d5c6e4f1afd77.jpeg', 11, N'Normal User', CAST(N'2026-01-27T14:30:42.840' AS DateTime), N'image/jpeg')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (27, 9, N'5ba7f236aa3a4c999f26a8a2a68e5f9a.jpeg', N'/Uploads/drs/5ba7f236aa3a4c999f26a8a2a68e5f9a.jpeg', 11, N'Normal User', CAST(N'2026-01-27T14:30:42.840' AS DateTime), N'image/jpeg')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (32, 10, N'187ea514d7c1470588da9f1f5e977202.pdf', N'/Uploads/drs/187ea514d7c1470588da9f1f5e977202.pdf', 11, N'Normal User', CAST(N'2026-02-07T22:15:45.550' AS DateTime), N'application/pdf')
GO
INSERT [dbo].[Transaction_DRS_Attachment] ([IDAttachment], [IDDRS], [FileName], [FilePath], [UploadedByID], [UploadedByName], [UploadedOn], [ContentType]) VALUES (33, 11, N'36962253740c46008be8df3c24eb9936.pdf', N'/Uploads/drs/36962253740c46008be8df3c24eb9936.pdf', 5, N'TDR User 1', CAST(N'2026-02-08T18:35:54.060' AS DateTime), N'application/pdf')
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_Attachment] OFF
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_Item] ON 
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (1, 1, N'DN15', N'Actuator mounting bracket – compact series', N'New design for space constraint', N'MS (Powder Coat)', N'NEW', NULL, CAST(N'2026-01-19T21:10:53.367' AS DateTime), N'System Administrator', CAST(N'2026-01-19T23:56:06.867' AS DateTime), N'System Administrator', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (2, 1, N'DN25', N'Valve stem extension with keyway', N'Length modification (as per site feedback)', N'SS 304', N'NEW', NULL, CAST(N'2026-01-19T21:10:53.367' AS DateTime), N'System Administrator', CAST(N'2026-01-19T23:56:06.867' AS DateTime), N'System Administrator', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (3, 1, N'DN32', N'Coupling adaptor for pneumatic actuator', N'Redesign to avoid slippage', N'EN8', N'NEW', NULL, CAST(N'2026-01-19T21:10:53.367' AS DateTime), N'System Administrator', CAST(N'2026-01-19T23:56:06.867' AS DateTime), N'System Administrator', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (4, 2, N'DN25', N'Pneumatic actuator mounting bracket', N'New design with weight reduction', N'MS (Powder Coat)', N'NEW', NULL, CAST(N'2026-01-19T21:11:38.153' AS DateTime), N'System Administrator', NULL, NULL, 1, CAST(N'2026-01-19T21:11:54.120' AS DateTime), N'System Administrator', NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (5, 2, N'DN40', N'Valve stem extension drawing', N'Modify existing design', N'SS 304', N'NEW', NULL, CAST(N'2026-01-19T21:11:38.153' AS DateTime), N'System Administrator', NULL, NULL, 1, CAST(N'2026-01-19T21:11:54.120' AS DateTime), N'System Administrator', NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (6, 2, N'DN50', N'Limit switch box base plate', N'New development', N'Aluminium', N'NEW', NULL, CAST(N'2026-01-19T21:11:38.153' AS DateTime), N'System Administrator', NULL, NULL, 1, CAST(N'2026-01-19T21:11:54.120' AS DateTime), N'System Administrator', NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (10, 3, N'1/2"', N'Ball valve body – 2 piece', N'New drawing as per ASME B16.34', N'CF8M (SS 316)', N'NEW', NULL, CAST(N'2026-01-19T23:59:29.010' AS DateTime), N'System Administrator', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (11, 3, N'3/4"', N'Ball valve stem', N'Redesign for higher cycle life', N'SS 316', N'NEW', NULL, CAST(N'2026-01-19T23:59:29.010' AS DateTime), N'System Administrator', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (12, 3, N'1"', N'PTFE seat insert', N'Thickness optimization', N'PTFE', N'NEW', NULL, CAST(N'2026-01-19T23:59:29.010' AS DateTime), N'System Administrator', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (13, 3, N'1½"', N'Floating ball', N'Material change', N'CF8M', N'NEW', NULL, CAST(N'2026-01-19T23:59:29.010' AS DateTime), N'System Administrator', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (14, 4, N'2"', N'Forged steel gate valve body', N'New casting & machining drawing', N'A105N', N'NEW', NULL, CAST(N'2026-01-20T00:07:16.743' AS DateTime), N'System Administrator', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (15, 4, N'4"', N'Pressure seal bonnet', N'Design for Class 1500 application', N'A105N', N'NEW', NULL, CAST(N'2026-01-20T00:07:16.743' AS DateTime), N'System Administrator', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (16, 4, N'DN100', N'Gear operator mounting plate', N'New interface design', N'MS', N'NEW', NULL, CAST(N'2026-01-20T00:07:16.743' AS DateTime), N'System Administrator', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (17, 4, N'DN150', N'Valve support saddle', N'Structural stability for pipeline', N'Structural Steel', N'NEW', NULL, CAST(N'2026-01-20T00:07:16.743' AS DateTime), N'System Administrator', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (18, 5, N'1/2"', N'Pneumatic Actuator – Double Acting', N'2 Nos', N'Aluminum', N'APPROVED', NULL, CAST(N'2026-01-20T00:11:21.690' AS DateTime), N'System Administrator', CAST(N'2026-01-25T18:59:09.307' AS DateTime), N'Design Head', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (19, 5, N'1"', N'Ball Valve – Flanged End', N'5', N'SS316', N'TASK_ASSIGNED', NULL, CAST(N'2026-01-20T00:11:21.690' AS DateTime), N'System Administrator', CAST(N'2026-01-25T13:11:33.040' AS DateTime), N'Design Head', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (20, 6, N'ARA 50', N'66 V Series Actuator Shaft', N'DRG', N'EN8', N'NEW', NULL, CAST(N'2026-01-20T16:17:31.413' AS DateTime), N'Normal User', CAST(N'2026-01-20T23:50:18.077' AS DateTime), N'Normal User', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (21, 6, N'ARA 60', N'66 V Series Actuator Shaft', N'DRG', N'EN8', N'NEW', NULL, CAST(N'2026-01-20T16:17:31.413' AS DateTime), N'Normal User', CAST(N'2026-01-20T23:50:18.077' AS DateTime), N'Normal User', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (22, 6, N'ARA 90', N'66 V Series Actuator Shaft', N'DRG', N'EN8', N'NEW', NULL, CAST(N'2026-01-20T16:17:31.413' AS DateTime), N'Normal User', CAST(N'2026-01-20T23:50:18.077' AS DateTime), N'Normal User', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (23, 7, N'5.5', N'SS Round Plate for 5.5 M.O Cover', N'New Drawing', N'SS304', N'TASK_ASSIGNED', NULL, CAST(N'2026-01-20T16:22:05.237' AS DateTime), N'Normal User', CAST(N'2026-01-28T21:26:26.287' AS DateTime), N'Design Head', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (24, 8, N'STD', N'UPVC Adapter', N'New Development', N'SS 304', N'APPROVED', NULL, CAST(N'2026-01-26T15:35:41.490' AS DateTime), N'Design Head', CAST(N'2026-02-08T17:59:18.777' AS DateTime), N'Design Head', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (25, 8, N'STD', N'UPVC Stem Plug', N'New Development', N'CS 204', N'APPROVED', NULL, CAST(N'2026-01-26T15:35:41.490' AS DateTime), N'Design Head', CAST(N'2026-02-08T17:59:26.450' AS DateTime), N'Design Head', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (26, 9, N'80MM', N'Companion Flange Drawing with Fasteners', N'600#', N'STD', N'NEW', NULL, CAST(N'2026-01-27T14:24:39.870' AS DateTime), N'Normal User', CAST(N'2026-01-27T14:30:42.880' AS DateTime), N'Normal User', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (27, 9, N'100MM', N'Companion Flange Drawing with Fasteners', N'600#', N'STD', N'NEW', NULL, CAST(N'2026-01-27T14:24:39.870' AS DateTime), N'Normal User', CAST(N'2026-01-27T14:30:42.880' AS DateTime), N'Normal User', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (28, 9, N'200MM', N'Companion Flange Drawing with Fasteners', N'300#', N'STD', N'NEW', NULL, CAST(N'2026-01-27T14:24:39.870' AS DateTime), N'Normal User', CAST(N'2026-01-27T14:30:42.880' AS DateTime), N'Normal User', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (29, 9, N'50MM', N'Secondary seat drawing', N'150#', N'STD', N'REJECTED', N'This is not possible', CAST(N'2026-01-27T14:24:39.870' AS DateTime), N'Normal User', CAST(N'2026-01-28T10:53:09.157' AS DateTime), N'Design Head', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (30, 10, N'4000MM', N'Fabricated as per AWWA C516', N'All drawing with calculation and package', N'STD', N'TASK_ASSIGNED', NULL, CAST(N'2026-02-07T22:08:13.820' AS DateTime), N'Normal User', CAST(N'2026-02-08T11:46:56.007' AS DateTime), N'Design Head', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (31, 10, N'5000MM', N'Fabricated as per AWWA C516', N'All drawing with calculation and package', N'STD', N'TASK_ASSIGNED', NULL, CAST(N'2026-02-07T22:08:13.820' AS DateTime), N'Normal User', CAST(N'2026-02-08T11:52:50.617' AS DateTime), N'Design Head', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
INSERT [dbo].[Transaction_DRS_Item] ([IDDRSItem], [IDDRS], [Size], [Description], [Requirement], [Material], [ItemStatus], [RejectReason], [E_Date], [E_By], [U_Date], [U_By], [IsDeleted], [D_Date], [D_By], [DesignDecision], [DesignDecisionByID], [DesignDecisionByName], [DesignDecisionOn], [SLAStartTime], [SLAExpectedEndTime], [SLAStatus], [FinalStatus], [TasksCompletedOn]) VALUES (32, 11, N'4000MM', N'Fabricated as per AWWA C516', N'All drawing with calculation and package', N'STD', N'NEW', NULL, CAST(N'2026-02-08T18:35:54.123' AS DateTime), N'TDR User 1', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'PENDING', NULL)
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_Item] OFF
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_ItemActionLog] ON 
GO
INSERT [dbo].[Transaction_DRS_ItemActionLog] ([IDItemActionLog], [IDDRSItem], [Action], [ActionByID], [ActionByName], [ActionOn], [Remarks]) VALUES (1, 18, N'APPROVE', 8, N'Design Head', CAST(N'2026-01-25T18:59:09.297' AS DateTime), NULL)
GO
INSERT [dbo].[Transaction_DRS_ItemActionLog] ([IDItemActionLog], [IDDRSItem], [Action], [ActionByID], [ActionByName], [ActionOn], [Remarks]) VALUES (2, 29, N'REJECT', 8, N'Design Head', CAST(N'2026-01-28T10:53:09.150' AS DateTime), N'This is not possible')
GO
INSERT [dbo].[Transaction_DRS_ItemActionLog] ([IDItemActionLog], [IDDRSItem], [Action], [ActionByID], [ActionByName], [ActionOn], [Remarks]) VALUES (3, 24, N'APPROVE', 8, N'Design Head', CAST(N'2026-02-08T17:59:18.767' AS DateTime), NULL)
GO
INSERT [dbo].[Transaction_DRS_ItemActionLog] ([IDItemActionLog], [IDDRSItem], [Action], [ActionByID], [ActionByName], [ActionOn], [Remarks]) VALUES (4, 25, N'APPROVE', 8, N'Design Head', CAST(N'2026-02-08T17:59:26.450' AS DateTime), NULL)
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_ItemActionLog] OFF
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_Task] ON 
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (1, 18, N'Product Concept Sketch', N'', CAST(N'2026-01-26' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-01-22T20:46:53.917' AS DateTime), CAST(N'2026-01-23T22:19:19.470' AS DateTime), CAST(N'2026-01-23T22:19:19.470' AS DateTime), CAST(N'2026-01-23T23:29:34.647' AS DateTime), 1, 8, NULL, NULL, N'Completed', CAST(1.17 AS Decimal(5, 2)), CAST(N'2026-01-22T20:46:53.917' AS DateTime), N'Design Head', NULL)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (2, 18, N'Detailed CAD Drawing', N'', CAST(N'2026-01-30' AS Date), 10, N'Designer 2', 8, N'Design Head', CAST(N'2026-01-22T20:46:53.917' AS DateTime), CAST(N'2026-01-25T11:51:29.460' AS DateTime), CAST(N'2026-01-25T11:51:29.460' AS DateTime), CAST(N'2026-01-25T11:51:32.640' AS DateTime), 1, 8, NULL, NULL, N'Completed', CAST(0.00 AS Decimal(5, 2)), CAST(N'2026-01-22T20:46:53.917' AS DateTime), N'Design Head', 1)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (3, 18, N'Material & Color Finalization', N'', CAST(N'2026-02-03' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-01-22T20:46:53.917' AS DateTime), CAST(N'2026-01-25T11:52:15.620' AS DateTime), CAST(N'2026-01-25T11:52:15.620' AS DateTime), CAST(N'2026-01-25T18:58:34.240' AS DateTime), 1, 8, NULL, NULL, N'Completed', CAST(7.10 AS Decimal(5, 2)), CAST(N'2026-01-22T20:46:53.917' AS DateTime), N'Design Head', 2)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (4, 19, N'Initial Drawing', N'', CAST(N'2026-01-27' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-01-22T20:45:29.867' AS DateTime), CAST(N'2026-01-25T11:52:09.077' AS DateTime), CAST(N'2026-01-25T11:52:09.077' AS DateTime), NULL, 0, 8, CAST(N'2026-01-25T19:52:09.077' AS DateTime), NULL, N'Accepted', NULL, CAST(N'2026-01-25T13:11:33.037' AS DateTime), N'Design Head', NULL)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (5, 19, N'Task1', N'', CAST(N'2026-01-31' AS Date), 10, N'Designer 2', 8, N'Design Head', CAST(N'2026-01-25T13:11:33.037' AS DateTime), NULL, NULL, NULL, 0, 8, NULL, NULL, N'Assigned', NULL, CAST(N'2026-01-25T13:11:33.037' AS DateTime), N'Design Head', 4)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (6, 19, N'Task2', N'', CAST(N'2026-02-05' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-01-25T13:11:33.037' AS DateTime), NULL, NULL, NULL, 0, 8, NULL, NULL, N'Assigned', NULL, CAST(N'2026-01-25T13:11:33.037' AS DateTime), N'Design Head', 5)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (7, 23, N'All Drawing', N'', CAST(N'2026-02-02' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-01-28T21:26:26.247' AS DateTime), CAST(N'2026-01-28T21:41:26.950' AS DateTime), CAST(N'2026-01-28T21:41:26.950' AS DateTime), CAST(N'2026-02-08T12:50:32.137' AS DateTime), 1, 8, CAST(N'2026-01-29T05:41:26.950' AS DateTime), N'COMPLETED_LATE', N'Completed', CAST(255.15 AS Decimal(5, 2)), CAST(N'2026-01-28T21:26:26.247' AS DateTime), N'Design Head', NULL)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (8, 23, N'ALL CALCULATION', N'', CAST(N'2026-02-04' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-01-28T21:26:26.247' AS DateTime), CAST(N'2026-02-08T14:24:52.737' AS DateTime), CAST(N'2026-02-08T14:24:52.737' AS DateTime), CAST(N'2026-02-08T14:25:14.293' AS DateTime), 1, 8, CAST(N'2026-02-08T22:24:52.737' AS DateTime), N'COMPLETED_ON_TIME', N'Completed', CAST(0.02 AS Decimal(5, 2)), CAST(N'2026-02-08T14:21:50.173' AS DateTime), N'Design Head', 7)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (9, 23, N'PACKAGE', N'', CAST(N'2026-02-07' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-02-08T14:21:50.173' AS DateTime), CAST(N'2026-02-08T14:26:18.830' AS DateTime), CAST(N'2026-02-08T14:26:18.830' AS DateTime), CAST(N'2026-02-08T14:26:34.127' AS DateTime), 1, 8, CAST(N'2026-02-08T22:26:18.830' AS DateTime), N'COMPLETED_ON_TIME', N'Completed', CAST(0.00 AS Decimal(5, 2)), CAST(N'2026-02-08T14:21:50.173' AS DateTime), N'Design Head', 8)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (10, 24, N'Initial Drawing', N'', CAST(N'2026-01-30' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-01-28T21:37:56.747' AS DateTime), CAST(N'2026-01-28T21:41:19.420' AS DateTime), CAST(N'2026-01-28T21:41:19.420' AS DateTime), CAST(N'2026-02-08T12:50:00.287' AS DateTime), 1, 8, CAST(N'2026-01-29T05:41:19.420' AS DateTime), N'COMPLETED_LATE', N'Completed', CAST(255.15 AS Decimal(5, 2)), CAST(N'2026-01-28T21:37:56.747' AS DateTime), N'Design Head', NULL)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (11, 24, N'Design Review', N'', CAST(N'2026-01-31' AS Date), 10, N'Designer 2', 8, N'Design Head', CAST(N'2026-01-28T21:37:56.747' AS DateTime), CAST(N'2026-02-08T12:56:40.233' AS DateTime), CAST(N'2026-02-08T12:56:40.233' AS DateTime), CAST(N'2026-02-08T12:56:45.680' AS DateTime), 1, 8, CAST(N'2026-02-08T20:56:40.233' AS DateTime), N'COMPLETED_ON_TIME', N'Completed', CAST(0.00 AS Decimal(5, 2)), CAST(N'2026-01-28T21:37:56.747' AS DateTime), N'Design Head', 10)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (12, 24, N'Detailed Drawing', N'', CAST(N'2026-02-02' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-01-28T21:37:56.747' AS DateTime), CAST(N'2026-02-08T12:58:16.030' AS DateTime), CAST(N'2026-02-08T12:58:16.030' AS DateTime), CAST(N'2026-02-08T12:58:18.683' AS DateTime), 1, 8, CAST(N'2026-02-08T20:58:16.030' AS DateTime), N'COMPLETED_ON_TIME', N'Completed', CAST(0.00 AS Decimal(5, 2)), CAST(N'2026-01-28T21:37:56.747' AS DateTime), N'Design Head', 11)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (13, 25, N'Initial Drawing', N'', CAST(N'2026-01-29' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-01-28T21:40:52.060' AS DateTime), CAST(N'2026-02-08T12:58:22.703' AS DateTime), CAST(N'2026-02-08T12:58:22.703' AS DateTime), CAST(N'2026-02-08T12:58:24.010' AS DateTime), 1, 8, CAST(N'2026-02-08T20:58:22.703' AS DateTime), N'COMPLETED_ON_TIME', N'Completed', CAST(0.00 AS Decimal(5, 2)), CAST(N'2026-01-28T21:40:52.060' AS DateTime), N'Design Head', NULL)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (14, 30, N'Initial Drawing', N'', CAST(N'2026-02-11' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-02-08T11:46:55.980' AS DateTime), CAST(N'2026-02-08T12:50:56.283' AS DateTime), CAST(N'2026-02-08T12:50:56.283' AS DateTime), CAST(N'2026-02-08T12:53:26.233' AS DateTime), 1, 8, CAST(N'2026-02-08T20:50:56.283' AS DateTime), N'COMPLETED_ON_TIME', N'Completed', CAST(0.05 AS Decimal(5, 2)), CAST(N'2026-02-08T11:50:45.467' AS DateTime), N'Design Head', NULL)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (15, 30, N'Drawing Hard', N'', CAST(N'2026-02-11' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-02-08T11:48:14.277' AS DateTime), CAST(N'2026-02-08T14:27:13.353' AS DateTime), CAST(N'2026-02-08T14:27:13.353' AS DateTime), NULL, 0, 8, CAST(N'2026-02-08T22:27:13.353' AS DateTime), N'IN_PROGRESS', N'In_Progress', NULL, CAST(N'2026-02-08T11:50:45.467' AS DateTime), N'Design Head', 14)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (16, 30, N'Task2', N'', CAST(N'2026-02-13' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-02-08T11:49:11.580' AS DateTime), NULL, NULL, NULL, 0, 8, NULL, NULL, N'Assigned', NULL, CAST(N'2026-02-08T11:50:45.467' AS DateTime), N'Design Head', 15)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (17, 30, N'Task3', N'', CAST(N'2026-02-16' AS Date), 10, N'Designer 2', 8, N'Design Head', CAST(N'2026-02-08T11:50:45.460' AS DateTime), NULL, NULL, NULL, 0, 8, NULL, NULL, N'Assigned', NULL, CAST(N'2026-02-08T11:50:45.460' AS DateTime), N'Design Head', 16)
GO
INSERT [dbo].[Transaction_DRS_Task] ([IDTask], [IDDRSItem], [TaskTitle], [TaskDescription], [DeliveryDateByHod], [AssignedToID], [AssignedToName], [AssignedByID], [AssignedByName], [AssignedOn], [AcceptedOn], [StartedOn], [CompletedOn], [IsComplete], [SLATargetHours], [SLAExpectedEndTime], [SLAStatus], [TaskStatus], [ActualHoursSpent], [E_Date], [E_By], [DependsOnTaskID]) VALUES (18, 31, N'Initial Drawing', N'', CAST(N'2026-02-13' AS Date), 9, N'Designer 1', 8, N'Design Head', CAST(N'2026-02-08T11:52:50.607' AS DateTime), CAST(N'2026-02-08T12:48:57.443' AS DateTime), CAST(N'2026-02-08T12:48:57.443' AS DateTime), CAST(N'2026-02-08T12:49:26.847' AS DateTime), 1, 8, CAST(N'2026-02-08T20:48:57.443' AS DateTime), N'COMPLETED_ON_TIME', N'Completed', CAST(0.02 AS Decimal(5, 2)), CAST(N'2026-02-08T11:52:50.607' AS DateTime), N'Design Head', NULL)
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_Task] OFF
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_Task_ReAssignLog] ON 
GO
INSERT [dbo].[Transaction_DRS_Task_ReAssignLog] ([IDLog], [IDTask], [IDDRSItem], [OldAssignedToID], [OldAssignedToName], [NewAssignedToID], [NewAssignedToName], [ReAssignedByID], [ReAssignedByName], [ReAssignReason], [ReAssignedOn]) VALUES (1, 5, 19, 9, N'Designer 1', 10, N'Designer 2', 8, N'Design Head', NULL, CAST(N'2026-01-25T13:11:33.040' AS DateTime))
GO
INSERT [dbo].[Transaction_DRS_Task_ReAssignLog] ([IDLog], [IDTask], [IDDRSItem], [OldAssignedToID], [OldAssignedToName], [NewAssignedToID], [NewAssignedToName], [ReAssignedByID], [ReAssignedByName], [ReAssignReason], [ReAssignedOn]) VALUES (2, 6, 19, 10, N'Designer 2', 9, N'Designer 1', 8, N'Design Head', NULL, CAST(N'2026-01-25T13:11:33.040' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_Task_ReAssignLog] OFF
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_TaskDailyLog] ON 
GO
INSERT [dbo].[Transaction_DRS_TaskDailyLog] ([IDTaskDailyLog], [IDTask], [IDDesigner], [LogDate], [WorkDescription], [HoursSpent], [CreatedOn], [CreatedBy]) VALUES (2, 4, 9, CAST(N'2026-01-30' AS Date), N'Day - 1', CAST(8.00 AS Decimal(5, 2)), CAST(N'2026-01-23T22:00:38.750' AS DateTime), 9)
GO
INSERT [dbo].[Transaction_DRS_TaskDailyLog] ([IDTaskDailyLog], [IDTask], [IDDesigner], [LogDate], [WorkDescription], [HoursSpent], [CreatedOn], [CreatedBy]) VALUES (3, 4, 9, CAST(N'2026-01-30' AS Date), N'Day - 2', CAST(8.00 AS Decimal(5, 2)), CAST(N'2026-01-23T22:00:56.607' AS DateTime), 9)
GO
INSERT [dbo].[Transaction_DRS_TaskDailyLog] ([IDTaskDailyLog], [IDTask], [IDDesigner], [LogDate], [WorkDescription], [HoursSpent], [CreatedOn], [CreatedBy]) VALUES (4, 1, 9, CAST(N'2026-01-30' AS Date), N'Reviewed customer requirement and reference drawings.
Prepared rough concept sketch for actuator assembly.
Discussed initial approach with team lead.', CAST(8.00 AS Decimal(5, 2)), CAST(N'2026-01-25T23:08:22.447' AS DateTime), 9)
GO
INSERT [dbo].[Transaction_DRS_TaskDailyLog] ([IDTaskDailyLog], [IDTask], [IDDesigner], [LogDate], [WorkDescription], [HoursSpent], [CreatedOn], [CreatedBy]) VALUES (5, 1, 9, CAST(N'2026-01-30' AS Date), N'Updated concept sketch based on feedback.
Worked on dimensioning and layout adjustments.
Shared revised sketch for internal review.', CAST(8.00 AS Decimal(5, 2)), CAST(N'2026-01-25T23:08:22.450' AS DateTime), 9)
GO
INSERT [dbo].[Transaction_DRS_TaskDailyLog] ([IDTaskDailyLog], [IDTask], [IDDesigner], [LogDate], [WorkDescription], [HoursSpent], [CreatedOn], [CreatedBy]) VALUES (6, 1, 9, CAST(N'2026-01-30' AS Date), N'Finalized concept sketch.
Incorporated last-minute changes suggested by HOD.
Prepared files for next stage (CAD drawing).', CAST(8.00 AS Decimal(5, 2)), CAST(N'2026-01-25T23:08:22.450' AS DateTime), 9)
GO
INSERT [dbo].[Transaction_DRS_TaskDailyLog] ([IDTaskDailyLog], [IDTask], [IDDesigner], [LogDate], [WorkDescription], [HoursSpent], [CreatedOn], [CreatedBy]) VALUES (7, 3, 9, CAST(N'2026-01-30' AS Date), N'Reviewed approved material specifications.
Shortlisted suitable material options.', CAST(8.00 AS Decimal(5, 2)), CAST(N'2026-01-25T23:11:41.647' AS DateTime), 9)
GO
INSERT [dbo].[Transaction_DRS_TaskDailyLog] ([IDTaskDailyLog], [IDTask], [IDDesigner], [LogDate], [WorkDescription], [HoursSpent], [CreatedOn], [CreatedBy]) VALUES (8, 3, 9, CAST(N'2026-01-30' AS Date), N'Finalized material grade as per requirement.
Checked availability with procurement team.', CAST(8.00 AS Decimal(5, 2)), CAST(N'2026-01-25T23:11:41.647' AS DateTime), 9)
GO
INSERT [dbo].[Transaction_DRS_TaskDailyLog] ([IDTaskDailyLog], [IDTask], [IDDesigner], [LogDate], [WorkDescription], [HoursSpent], [CreatedOn], [CreatedBy]) VALUES (9, 3, 9, CAST(N'2026-01-30' AS Date), N'Reviewed color options and surface finish.
Matched color with reference samples.', CAST(8.00 AS Decimal(5, 2)), CAST(N'2026-01-25T23:11:41.647' AS DateTime), 9)
GO
SET IDENTITY_INSERT [dbo].[Transaction_DRS_TaskDailyLog] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Master_U__C9F284563853DB68]    Script Date: 12-02-2026 10:54:33 ******/
ALTER TABLE [dbo].[Master_User] ADD  CONSTRAINT [UQ__Master_U__C9F284563853DB68] UNIQUE NONCLUSTERED 
(
	[UserName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Transact__1B2EB74BB4318E5C]    Script Date: 12-02-2026 10:54:33 ******/
ALTER TABLE [dbo].[Transaction_DRS] ADD  CONSTRAINT [UQ__Transact__1B2EB74BB4318E5C] UNIQUE NONCLUSTERED 
(
	[SlipNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Master_Company] ADD  DEFAULT (getdate()) FOR [E_Date]
GO
ALTER TABLE [dbo].[Master_Company] ADD  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [dbo].[Master_Division] ADD  CONSTRAINT [DF__Master_Di__E_Dat__38996AB5]  DEFAULT (getdate()) FOR [E_Date]
GO
ALTER TABLE [dbo].[Master_Division] ADD  CONSTRAINT [DF__Master_Di__IsDel__398D8EEE]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [dbo].[Master_Location] ADD  CONSTRAINT [DF__Master_Lo__IsAct__7FEAFD3E]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Master_Location] ADD  CONSTRAINT [DF_Master_Location_E_Date]  DEFAULT (getdate()) FOR [E_Date]
GO
ALTER TABLE [dbo].[Master_Location] ADD  CONSTRAINT [DF_Master_Location_IsDeleted1]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [dbo].[Master_User] ADD  CONSTRAINT [DF__Master_Us__E_Dat__3D5E1FD2]  DEFAULT (getdate()) FOR [E_Date]
GO
ALTER TABLE [dbo].[Master_User] ADD  CONSTRAINT [DF__Master_Us__IsDel__3E52440B]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [dbo].[Transaction_DRS] ADD  CONSTRAINT [DF__Transacti__SlipD__4222D4EF]  DEFAULT (CONVERT([date],getdate())) FOR [SlipDate]
GO
ALTER TABLE [dbo].[Transaction_DRS] ADD  CONSTRAINT [DF__Transacti__RMSSt__4316F928]  DEFAULT ('PENDING') FOR [RMSStatus]
GO
ALTER TABLE [dbo].[Transaction_DRS] ADD  CONSTRAINT [DF__Transacti__TDRSt__440B1D61]  DEFAULT ('PENDING') FOR [TDRStatus]
GO
ALTER TABLE [dbo].[Transaction_DRS] ADD  CONSTRAINT [DF__Transacti__DRSSt__44FF419A]  DEFAULT ('SUBMITTED') FOR [DRSStatus]
GO
ALTER TABLE [dbo].[Transaction_DRS] ADD  CONSTRAINT [DF_Transaction_DRS_IsCreatedByTdr]  DEFAULT ((0)) FOR [IsCreatedByTdr]
GO
ALTER TABLE [dbo].[Transaction_DRS] ADD  CONSTRAINT [DF__Transacti__E_Dat__45F365D3]  DEFAULT (getdate()) FOR [E_Date]
GO
ALTER TABLE [dbo].[Transaction_DRS] ADD  CONSTRAINT [DF__Transacti__IsDel__46E78A0C]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [dbo].[Transaction_DRS] ADD  CONSTRAINT [DF_Transaction_DRS_IsEditable]  DEFAULT ((1)) FOR [IsEditable]
GO
ALTER TABLE [dbo].[Transaction_DRS_ApprovalLog] ADD  DEFAULT (getdate()) FOR [ActionOn]
GO
ALTER TABLE [dbo].[Transaction_DRS_Attachment] ADD  DEFAULT (getdate()) FOR [UploadedOn]
GO
ALTER TABLE [dbo].[Transaction_DRS_Item] ADD  CONSTRAINT [DF__Transacti__ItemS__49C3F6B7]  DEFAULT ('PENDING') FOR [ItemStatus]
GO
ALTER TABLE [dbo].[Transaction_DRS_Item] ADD  CONSTRAINT [DF_Transaction_DRS_Item_E_Date]  DEFAULT (getdate()) FOR [E_Date]
GO
ALTER TABLE [dbo].[Transaction_DRS_Item] ADD  CONSTRAINT [DF_Transaction_DRS_Item_IsDeleted]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [dbo].[Transaction_DRS_Item] ADD  CONSTRAINT [DF_Transaction_DRS_Item_FinalStatus]  DEFAULT ('PENDING') FOR [FinalStatus]
GO
ALTER TABLE [dbo].[Transaction_DRS_ItemActionLog] ADD  DEFAULT (getdate()) FOR [ActionOn]
GO
ALTER TABLE [dbo].[Transaction_DRS_Task] ADD  CONSTRAINT [DF_Transaction_DRS_Task_AssignedOn]  DEFAULT (getdate()) FOR [AssignedOn]
GO
ALTER TABLE [dbo].[Transaction_DRS_Task] ADD  CONSTRAINT [DF_Transaction_DRS_Task_IsComplete]  DEFAULT ((0)) FOR [IsComplete]
GO
ALTER TABLE [dbo].[Transaction_DRS_Task_ReAssignLog] ADD  DEFAULT (getdate()) FOR [ReAssignedOn]
GO
ALTER TABLE [dbo].[Transaction_DRS_TaskDailyLog] ADD  DEFAULT (getdate()) FOR [CreatedOn]
GO
/****** Object:  StoredProcedure [dbo].[Dashboard_HOD]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[Dashboard_HOD]
(
    @IDHOD INT
)
AS
BEGIN
    SET NOCOUNT ON;

    /* =========================================================
       1. PENDING DRS – ALL
       ---------------------------------------------------------
       DRS waiting at HOD level
    ========================================================= */
    SELECT
        D.IDDRS,
        D.SlipNo,
        D.SlipDate,
        DV.DivisionName,
        U.FullName AS CreatedBy,
        D.DRSStatus,
        TotalItems = COUNT(I.IDDRSItem),
        PendingDays = DATEDIFF(DAY, D.E_Date, GETDATE())
    FROM Transaction_DRS D
    JOIN Transaction_DRS_Item I ON I.IDDRS = D.IDDRS
    JOIN Master_Division DV ON DV.IDDivision = D.IDDivision
    JOIN Master_User U ON U.IDUser = D.E_ById
    WHERE
        D.IsDeleted = 0
        AND D.AssignedHodId = @IDHOD
        --AND D.DRSStatus IN ('TDR_APPROVED', 'HOD_PENDING')
    GROUP BY
        D.IDDRS, D.SlipNo, D.SlipDate, DV.DivisionName,
        U.FullName, D.DRSStatus, D.E_Date
    ORDER BY D.E_Date;


    /* =========================================================
       2. WHAT WORK IS ASSIGNED TO WHOM (CURRENT WORK)
       ---------------------------------------------------------
       Running tasks with item + task
    ========================================================= */
    SELECT
        D.IDDRS,
        D.SlipNo,
        I.IDDRSItem,
        I.Description as 'ItemDescription',
        T.IDTask,
        T.TaskTitle,
        T.AssignedToName,
        T.StartedOn,
        T.SLAExpectedEndTime
    FROM Transaction_DRS D
    JOIN Transaction_DRS_Item I ON I.IDDRS = D.IDDRS
    JOIN Transaction_DRS_Task T ON T.IDDRSItem = I.IDDRSItem
    WHERE
        D.IsDeleted = 0
        AND D.AssignedHodId = @IDHOD
        AND T.TaskStatus = 'In_Progress'
    ORDER BY T.SLAExpectedEndTime;


    /* =========================================================
       3. DAILY REPORTING (TODAY)
       ---------------------------------------------------------
       Auto daily productivity
    ========================================================= */
    SELECT
        T.AssignedToName AS Designer,
        TasksStartedToday =
            SUM(CASE
                WHEN CAST(T.StartedOn AS DATE) = CAST(GETDATE() AS DATE)
                THEN 1 ELSE 0 END),

        TasksCompletedToday =
            SUM(CASE
                WHEN CAST(T.CompletedOn AS DATE) = CAST(GETDATE() AS DATE)
                THEN 1 ELSE 0 END),

        TasksInProgress =
            SUM(CASE
                WHEN T.TaskStatus = 'In_Progress'
                THEN 1 ELSE 0 END)
    FROM Transaction_DRS_Task T
    JOIN Transaction_DRS_Item I ON I.IDDRSItem = T.IDDRSItem
    JOIN Transaction_DRS D ON D.IDDRS = I.IDDRS
    WHERE
        D.AssignedHodId = @IDHOD
    GROUP BY
        T.AssignedToName
    ORDER BY Designer;


    /* =========================================================
       4. KRI / KOI (AGGREGATED METRICS)
    ========================================================= */
    SELECT
        -- KRI
        SLA_Breached_Tasks =
            SUM(CASE
                WHEN T.TaskStatus = 'In_Progress'
                 AND GETDATE() > T.SLAExpectedEndTime
                THEN 1 ELSE 0 END),

        DRS_With_Overdue =
            COUNT(DISTINCT CASE
                WHEN GETDATE() > T.SLAExpectedEndTime
                THEN D.IDDRS END),

        Avg_SLA_Delay_Hours =
            AVG(CASE
                WHEN GETDATE() > T.SLAExpectedEndTime
                THEN DATEDIFF(MINUTE, T.SLAExpectedEndTime, GETDATE()) / 60.0
            END),

        -- KOI
        SLA_Compliance_Percent =
            100.0 * SUM(CASE
                WHEN T.TaskStatus = 'Completed'
                 AND T.CompletedOn <= T.SLAExpectedEndTime
                THEN 1 ELSE 0 END)
            / NULLIF(SUM(CASE WHEN T.TaskStatus = 'Completed' THEN 1 END), 0),

        Avg_Task_Completion_Hours =
            AVG(CASE
                WHEN T.TaskStatus = 'Completed'
                THEN DATEDIFF(MINUTE, T.StartedOn, T.CompletedOn) / 60.0
            END)

    FROM Transaction_DRS_Task T
    JOIN Transaction_DRS_Item I ON I.IDDRSItem = T.IDDRSItem
    JOIN Transaction_DRS D ON D.IDDRS = I.IDDRS
    WHERE
        D.AssignedHodId = @IDHOD;


    /* =========================================================
       5. OVERDUE DATA (TASK LEVEL)
       ---------------------------------------------------------
       Critical SLA breaches
    ========================================================= */
    SELECT
        D.IDDRS,
        D.SlipNo,
        I.Description as 'ItemDescription',
        T.TaskTitle,
        T.AssignedToName,
        T.SLAExpectedEndTime,
        DelayHours =
            DATEDIFF(MINUTE, T.SLAExpectedEndTime, GETDATE()) / 60.0
    FROM Transaction_DRS D
    JOIN Transaction_DRS_Item I ON I.IDDRS = D.IDDRS
    JOIN Transaction_DRS_Task T ON T.IDDRSItem = I.IDDRSItem
    WHERE
        D.IsDeleted = 0
        AND D.AssignedHodId = @IDHOD
        AND T.TaskStatus = 'In_Progress'
        AND GETDATE() > T.SLAExpectedEndTime
    ORDER BY DelayHours DESC;

END;
GO
/****** Object:  StoredProcedure [dbo].[Dashboard_TaskRunning]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[Dashboard_TaskRunning]
(
    @UserRole     NVARCHAR(20), -- HOD | RMS | TDR | USER
    @UserId       INT,
    @IDCompany    INT = NULL,   -- RMS only
    @IDLocation   INT = NULL    -- RMS only
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Today DATE = CAST(GETDATE() AS DATE);

    SELECT
        -- =====================================================
        -- DRS HEADER
        -- =====================================================
        DRS.IDDRS,
        DRS.SlipNo           AS DRSNo,
        DRS.SlipDate         AS DRSDate,
        DRS.DeliveryDate     AS DRSDeliveryDate,

        -- =====================================================
        -- ITEM
        -- =====================================================
        IT.IDDRSItem,
        IT.Description       AS ItemName,
        IT.Size,
        IT.Requirement,
        IT.Material,

        -- =====================================================
        -- TASK
        -- =====================================================
        T.IDTask,
        T.TaskTitle,
        T.TaskDescription,
        T.TaskStatus,
        T.DeliveryDateByHod  AS TaskDeliveryDate,

        -- =====================================================
        -- DESIGNER
        -- =====================================================
        T.AssignedToID,
        T.AssignedToName     AS DesignerName,

        -- =====================================================
        -- SLA CORE
        -- =====================================================
        T.StartedOn,
        T.SLATargetHours,

        -- Expected finish DATE (date only, SLA based)
        CASE
            WHEN T.StartedOn IS NULL THEN NULL
            ELSE CAST(
                DATEADD(HOUR, T.SLATargetHours, T.StartedOn)
                AS DATE
            )
        END AS ExpectedFinishTime,

        -- =====================================================
        -- REMAINING (DATE BASED)
        -- =====================================================
        CASE
            WHEN T.StartedOn IS NULL THEN NULL
            ELSE DATEDIFF(
                DAY,
                @Today,
                CAST(DATEADD(HOUR, T.SLATargetHours, T.StartedOn) AS DATE)
            )
        END AS RemainingHours,

        -- =====================================================
        -- SLA STATUS (DATE BASED – CORRECT)
        -- =====================================================
        CASE
            WHEN T.StartedOn IS NULL
                THEN 'NOT_STARTED'

            WHEN CAST(DATEADD(HOUR, T.SLATargetHours, T.StartedOn) AS DATE) < @Today
                THEN 'BREACHED'

            WHEN CAST(DATEADD(HOUR, T.SLATargetHours, T.StartedOn) AS DATE) = @Today
                THEN 'NEAR_BREACH'

            ELSE 'RUNNING'
        END AS SLAStatus,

        -- =====================================================
        -- META
        -- =====================================================
        T.E_By AS DrsRequestBy

    FROM dbo.Transaction_DRS_Task T
    INNER JOIN dbo.Transaction_DRS_Item IT
        ON T.IDDRSItem = IT.IDDRSItem
    INNER JOIN dbo.Transaction_DRS DRS
        ON IT.IDDRS = DRS.IDDRS

    WHERE
        -- =====================================================
        -- ACTIVE TASKS ONLY
        -- =====================================================
        ISNULL(T.IsComplete, 0) = 0
        AND T.TaskStatus IN ('Assigned', 'In_Progress')
        AND DRS.IsDeleted = 0

        -- =====================================================
        -- ROLE BASED VISIBILITY
        -- =====================================================
        AND
        (
            -- ---------- HOD ----------
            (@UserRole = 'HOD'
                AND DRS.AssignedHodId = @UserId)

            -- ---------- TDR ----------
            OR (
                @UserRole = 'TDR'
                AND DRS.AssignedTdrId = @UserId
                AND ISNULL(DRS.IsCreatedByUser, 1) = 1
                AND ISNULL(DRS.IsCreatedByHod, 0) = 0
            )

            -- ---------- USER ----------
            OR (
                @UserRole = 'User'
                AND DRS.E_ById = @UserId
                AND ISNULL(DRS.IsCreatedByUser, 1) = 1
                AND ISNULL(DRS.IsCreatedByHod, 0) = 0
            )

            -- ---------- RMS ----------
            OR (
                @UserRole = 'RMS'
                AND DRS.IDCompany = @IDCompany
                AND DRS.IDLocation = @IDLocation
                AND ISNULL(DRS.IsCreatedByUser, 1) = 1
                AND ISNULL(DRS.IsCreatedByHod, 0) = 0
            )
        )

    -- =====================================================
    -- ORDERING
    -- =====================================================
    ORDER BY
        CASE WHEN T.StartedOn IS NOT NULL THEN 0 ELSE 1 END,
        ExpectedFinishTime ASC;
END
GO
/****** Object:  StoredProcedure [dbo].[Dashboard_TDR_HOD_DailyReporting]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[Dashboard_TDR_HOD_DailyReporting]
(
    @UserRole   VARCHAR(20),
    @UserId     INT
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Today DATE = CAST(GETDATE() AS DATE);

    /* ===============================
       ROLE FILTERED DRS
    =============================== */
    CREATE TABLE #RoleFilteredDRS (IDDRS INT PRIMARY KEY);

    INSERT INTO #RoleFilteredDRS
    SELECT DISTINCT DRS.IDDRS
    FROM Transaction_DRS DRS
    WHERE
    (
        (@UserRole = 'HOD' AND DRS.AssignedHodId = @UserId)
        OR (@UserRole = 'TDR' AND DRS.AssignedTdrId = @UserId)
    );

    /* ===============================
       DAILY LOG REPORT (DESIGNER ENTRY)
    =============================== */
    SELECT
        d.SlipNo,
        di.Description as 'ItemName',
        di.Size,
        di.Material,
        t.TaskTitle,

        u.FullName                 AS DesignerName,
        dl.WorkDescription         AS TodayWork,
        dl.HoursSpent,             -- can be NULL
        dl.LogDate,                -- IMPORTANT (daily log date)
        dl.CreatedOn               AS EntryTime

    FROM #RoleFilteredDRS r
    JOIN Transaction_DRS d 
        ON r.IDDRS = d.IDDRS

    JOIN Transaction_DRS_Item di 
        ON d.IDDRS = di.IDDRS

    JOIN Transaction_DRS_Task t 
        ON di.IDDRSItem = t.IDDRSItem

    JOIN Transaction_DRS_TaskDailyLog dl 
        ON t.IDTask = dl.IDTask

    JOIN Master_User u 
        ON dl.IDDesigner = u.IDUser

    WHERE dl.LogDate = @Today
    ORDER BY dl.CreatedOn DESC;

    DROP TABLE #RoleFilteredDRS;
END
GO
/****** Object:  StoredProcedure [dbo].[Dashboard_TDR_HOD_KPI_Cards]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[Dashboard_TDR_HOD_KPI_Cards]
(
    @UserRole   VARCHAR(20),
    @UserId     INT
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Today DATE = CAST(GETDATE() AS DATE);

    /* =====================================================
       TEMP TABLE FOR ROLE FILTERED DRS
    ===================================================== */
    CREATE TABLE #RoleFilteredDRS
    (
        IDDRS INT PRIMARY KEY
    );

    INSERT INTO #RoleFilteredDRS (IDDRS)
    SELECT DISTINCT DRS.IDDRS
    FROM Transaction_DRS DRS
    WHERE
    (
        -- ---------- HOD ----------
        (@UserRole = 'HOD'
            AND DRS.AssignedHodId = @UserId)

        -- ---------- TDR ----------
        OR (
            @UserRole = 'TDR'
            AND DRS.AssignedTdrId = @UserId
            AND ISNULL(DRS.IsCreatedByUser, 1) = 1
            AND ISNULL(DRS.IsCreatedByHod, 0) = 0
        )
    );

    /* =====================================================
       KPI VARIABLES
    ===================================================== */
    DECLARE 
        @PendingDRS     INT = 0,
        @RunningTasks   INT = 0,
        @CompletedToday INT = 0,
        @OverdueTasks   INT = 0,
        @AtRiskTasks    INT = 0;

    /* ===============================
       1️⃣ Pending DRS
    =============================== */
    SELECT @PendingDRS = COUNT(DISTINCT d.IDDRS)
    FROM #RoleFilteredDRS d
    INNER JOIN Transaction_DRS_Item di ON d.IDDRS = di.IDDRS
    INNER JOIN Transaction_DRS_Task t ON di.IDDRSItem = t.IDDRSItem
    WHERE t.TaskStatus <> 'Completed';

    /* ===============================
       2️⃣ Running Tasks
    =============================== */
    SELECT @RunningTasks = COUNT(*)
    FROM #RoleFilteredDRS d
    INNER JOIN Transaction_DRS_Item di ON d.IDDRS = di.IDDRS
    INNER JOIN Transaction_DRS_Task t ON di.IDDRSItem = t.IDDRSItem
    WHERE t.TaskStatus IN ('Assigned', 'In_Progress');

    /* ===============================
       3️⃣ Completed Today
    =============================== */
    SELECT @CompletedToday = COUNT(*)
    FROM #RoleFilteredDRS d
    INNER JOIN Transaction_DRS_Item di ON d.IDDRS = di.IDDRS
    INNER JOIN Transaction_DRS_Task t ON di.IDDRSItem = t.IDDRSItem
    WHERE t.TaskStatus = 'Completed'
      AND CAST(t.CompletedOn AS DATE) = @Today;

    /* ===============================
       4️⃣ Overdue Tasks (DATE BASED SLA)
    =============================== */
    SELECT @OverdueTasks = COUNT(*)
    FROM #RoleFilteredDRS d
    INNER JOIN Transaction_DRS_Item di ON d.IDDRS = di.IDDRS
    INNER JOIN Transaction_DRS_Task t ON di.IDDRSItem = t.IDDRSItem
    WHERE t.TaskStatus <> 'Completed'
      AND CAST(t.SLAExpectedEndTime AS DATE) < @Today;

    /* ===============================
       5️⃣ At Risk Tasks (Due Today)
    =============================== */
    SELECT @AtRiskTasks = COUNT(*)
    FROM #RoleFilteredDRS d
    INNER JOIN Transaction_DRS_Item di ON d.IDDRS = di.IDDRS
    INNER JOIN Transaction_DRS_Task t ON di.IDDRSItem = t.IDDRSItem
    WHERE t.TaskStatus <> 'Completed'
      AND CAST(t.SLAExpectedEndTime AS DATE) = @Today;

    /* ===============================
       FINAL OUTPUT
    =============================== */
    SELECT
        @PendingDRS     AS PendingDRS,
        @RunningTasks   AS RunningTasks,
        @CompletedToday AS CompletedToday,
        @OverdueTasks   AS OverdueTasks,
        @AtRiskTasks    AS AtRiskTasks;

    DROP TABLE #RoleFilteredDRS;
END
GO
/****** Object:  StoredProcedure [dbo].[Dashboard_TDR_HOD_OverdueTasks]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[Dashboard_TDR_HOD_OverdueTasks]
(
    @UserRole VARCHAR(20),
    @UserId   INT
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Today DATE = CAST(GETDATE() AS DATE);

    CREATE TABLE #RoleFilteredDRS (IDDRS INT PRIMARY KEY);

    INSERT INTO #RoleFilteredDRS
    SELECT DISTINCT IDDRS
    FROM Transaction_DRS
    WHERE
    (
        (@UserRole='HOD' AND AssignedHodId=@UserId)
        OR (@UserRole='TDR' AND AssignedTdrId=@UserId)
    );

    SELECT
        d.SlipNo,
        di.Description as 'ItemName',
        t.TaskTitle,
        di.Size,
        u.FullName AS AssignedTo,
        t.SLAExpectedEndTime
    FROM #RoleFilteredDRS r
    JOIN Transaction_DRS d ON r.IDDRS = d.IDDRS
    JOIN Transaction_DRS_Item di ON d.IDDRS = di.IDDRS
    JOIN Transaction_DRS_Task t ON di.IDDRSItem = t.IDDRSItem
    JOIN Master_User u ON t.AssignedToID = u.IDUser
    WHERE t.TaskStatus <> 'COMPLETED'
      AND CAST(t.SLAExpectedEndTime AS DATE) < @Today
    ORDER BY t.SLAExpectedEndTime;

    DROP TABLE #RoleFilteredDRS;
END
GO
/****** Object:  StoredProcedure [dbo].[Dashboard_TDR_HOD_PendingDRS]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[Dashboard_TDR_HOD_PendingDRS]
(
    @UserRole   VARCHAR(20),
    @UserId     INT
)
AS
BEGIN
    SET NOCOUNT ON;

    /* ===============================
       ROLE FILTERED DRS
    =============================== */
    CREATE TABLE #RoleFilteredDRS (IDDRS INT PRIMARY KEY);

    INSERT INTO #RoleFilteredDRS
    SELECT DISTINCT DRS.IDDRS
    FROM Transaction_DRS DRS
    WHERE
    (
        -- HOD
        (@UserRole = 'HOD'
            AND DRS.AssignedHodId = @UserId)

        -- TDR
        OR (
            @UserRole = 'TDR'
            AND DRS.AssignedTdrId = @UserId
            AND ISNULL(DRS.IsCreatedByHod, 0) = 0
        )

    );

    /* ===============================
       PENDING DRS (NO TASK CREATED)
    =============================== */
    SELECT
        d.SlipNo,
        di.Description as 'ItemName',
        di.Size,
        di.Material,
        d.E_Date AS CreatedOn
    FROM #RoleFilteredDRS r
    JOIN Transaction_DRS d ON r.IDDRS = d.IDDRS
    JOIN Transaction_DRS_Item di ON d.IDDRS = di.IDDRS
    LEFT JOIN Transaction_DRS_Task t 
        ON di.IDDRSItem = t.IDDRSItem
    WHERE t.IDTask IS NULL
    ORDER BY d.E_Date DESC;

    DROP TABLE #RoleFilteredDRS;
END
GO
/****** Object:  StoredProcedure [dbo].[Dashboard_TDR_HOD_WorkAssigned]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[Dashboard_TDR_HOD_WorkAssigned]
(
    @UserRole VARCHAR(20),
    @UserId   INT
)
AS
BEGIN
    SET NOCOUNT ON;

    CREATE TABLE #RoleFilteredDRS (IDDRS INT PRIMARY KEY);

    INSERT INTO #RoleFilteredDRS
    SELECT DISTINCT IDDRS
    FROM Transaction_DRS
    WHERE
    (
        (@UserRole='HOD' AND AssignedHodId=@UserId)
        OR (@UserRole='TDR' AND AssignedTdrId=@UserId)
    );

    SELECT
        d.SlipNo,
        di.Description as 'ItemName',
        t.TaskTitle,
        u.FullName AS AssignedTo,
        t.TaskStatus,
        t.SLAExpectedEndTime
    FROM #RoleFilteredDRS r
    JOIN Transaction_DRS d ON r.IDDRS = d.IDDRS
    JOIN Transaction_DRS_Item di ON d.IDDRS = di.IDDRS
    JOIN Transaction_DRS_Task t ON di.IDDRSItem = t.IDDRSItem
    JOIN Master_User u ON t.AssignedToID = u.IDUser
    WHERE t.TaskStatus IN ('Assigned','In_Progress')
    ORDER BY u.FullName;

    DROP TABLE #RoleFilteredDRS;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Company_Delete]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_Company_Delete]
(
    @IDCompany INT,
    @DeletedBy NVARCHAR(100)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        UPDATE dbo.Master_Company
        SET
            IsDeleted = 1,
            D_Date = GETDATE(),
            D_By = @DeletedBy
        WHERE IDCompany = @IDCompany
          AND IsDeleted = 0;

        IF @@ROWCOUNT = 0
        BEGIN
            SELECT
                Result = -1,
                Message = 'Company not found or already deleted',
                NewId = NULL,
                ErrorCode = 'NOT_FOUND';
            RETURN;
        END

        SELECT
            Result = 1,
            Message = 'Company deleted successfully',
            NewId = @IDCompany,
            ErrorCode = '';

    END TRY
    BEGIN CATCH
        SELECT
            Result = -1,
            Message = ERROR_MESSAGE(),
            NewId = NULL,
            ErrorCode = 'SQL_ERROR';
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Company_Save]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Master_Company_Save]
(
    @IDCompany        INT = 0,
    @CompanyName      NVARCHAR(200),
    @CompanyAddress   NVARCHAR(500) = NULL,
    @ContactNo        NVARCHAR(20)  = NULL,
    @Email            NVARCHAR(150) = NULL,
    @FormNo           NVARCHAR(50)  = NULL,
    @RevNo            NVARCHAR(20)  = NULL,
    @RevDate          DATE          = NULL,
    @PageNo           NVARCHAR(20)  = NULL,
    @LogoPath         NVARCHAR(300) = NULL,
    @LogoFileName     NVARCHAR(150) = NULL,
    @UserName         NVARCHAR(100)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        /* ===============================
           DUPLICATE CHECK (ACTIVE ONLY)
        ================================*/
        IF EXISTS (
            SELECT 1
            FROM dbo.Master_Company
            WHERE CompanyName = @CompanyName
              AND IsDeleted = 0
              AND IDCompany <> @IDCompany
        )
        BEGIN
            SELECT
                Result = -1,
                Message = 'Company name already exists',
                NewId = NULL,
                ErrorCode = 'DUPLICATE';
            RETURN;
        END

        /* ===============================
           INSERT
        ================================*/
        IF @IDCompany = 0
        BEGIN
            INSERT INTO dbo.Master_Company
            (
                CompanyName,
                CompanyAddress,
                ContactNo,
                Email,
                FormNo,
                RevNo,
                RevDate,
                PageNo,
                LogoPath,
                LogoFileName,
                E_Date,
                E_By,
                IsDeleted
            )
            VALUES
            (
                @CompanyName,
                @CompanyAddress,
                @ContactNo,
                @Email,
                @FormNo,
                @RevNo,
                @RevDate,
                @PageNo,
                @LogoPath,
                @LogoFileName,
                GETDATE(),
                @UserName,
                0
            );

            DECLARE @NewId INT = SCOPE_IDENTITY();

            SELECT
                Result = 1,
                Message = 'Company created successfully',
                NewId = @NewId,
                ErrorCode = '';
            RETURN;
        END

        /* ===============================
           UPDATE
        ================================*/
        UPDATE dbo.Master_Company
        SET
            CompanyName    = @CompanyName,
            CompanyAddress = @CompanyAddress,
            ContactNo      = @ContactNo,
            Email          = @Email,
            FormNo         = @FormNo,
            RevNo          = @RevNo,
            RevDate        = @RevDate,
            PageNo         = @PageNo,
            LogoPath       = ISNULL(@LogoPath, LogoPath),
            LogoFileName   = @LogoFileName,
            U_Date         = GETDATE(),
            U_By           = @UserName
        WHERE IDCompany = @IDCompany
          AND IsDeleted = 0;

        IF @@ROWCOUNT = 0
        BEGIN
            SELECT
                Result = -1,
                Message = 'Company not found or already deleted',
                NewId = NULL,
                ErrorCode = 'NOT_FOUND';
            RETURN;
        END

        SELECT
            Result = 1,
            Message = 'Company updated successfully',
            NewId = @IDCompany,
            ErrorCode = '';

    END TRY
    BEGIN CATCH
        SELECT
            Result = -1,
            Message = ERROR_MESSAGE(),
            NewId = NULL,
            ErrorCode = 'SQL_ERROR';
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Company_Select]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_Company_Select]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        IDCompany,
        CompanyName,
        E_Date,
        E_By
    FROM dbo.Master_Company
    WHERE IsDeleted = 0
    ORDER BY CompanyName;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Company_SelectById]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_Company_SelectById]
(
    @IDCompany INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
       *
    FROM dbo.Master_Company
    WHERE IDCompany = @IDCompany
      AND IsDeleted = 0;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Division_Delete]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_Division_Delete]
(
    @IDDivision INT,
    @UserName   NVARCHAR(100)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        UPDATE dbo.Master_Division
        SET
            IsDeleted = 1,
            D_Date = GETDATE(),
            D_By = @UserName
        WHERE IDDivision = @IDDivision
          AND IsDeleted = 0;

        IF @@ROWCOUNT = 0
        BEGIN
            SELECT
                Result = -1,
                Message = 'Division not found or already deleted',
                NewId = NULL,
                ErrorCode = 'NOT_FOUND';
            RETURN;
        END

        SELECT
            Result = 1,
            Message = 'Division deleted successfully',
            NewId = @IDDivision,
            ErrorCode = '';

    END TRY
    BEGIN CATCH
        SELECT
            Result = -1,
            Message = ERROR_MESSAGE(),
            NewId = NULL,
            ErrorCode = 'SQL_ERROR';
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Division_Save]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_Division_Save]
(
    @IDDivision   INT = 0,
    @DivisionName NVARCHAR(200),
    @IDHod INT,
    @IDCompany    INT,
    @UserName     NVARCHAR(100)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        /* ===============================
           DUPLICATE CHECK (ACTIVE ONLY)
        ================================*/
        IF EXISTS (
            SELECT 1
            FROM dbo.Master_Division
            WHERE DivisionName = @DivisionName
              AND IsDeleted = 0
              AND IDCompany = @IDCompany
              AND IDDivision <> @IDDivision
        )
        BEGIN
            SELECT
                Result = -1,
                Message = 'Division name already exists',
                NewId = NULL,
                ErrorCode = 'DUPLICATE';
            RETURN;
        END

        /* ===============================
           INSERT
        ================================*/
        IF @IDDivision = 0
        BEGIN
            INSERT INTO dbo.Master_Division
            (
                DivisionName, IDCompany, IDHod,
                E_Date, E_By,
                IsDeleted
            )
            VALUES
            (
                @DivisionName, @IDCompany, @IDHod,
                GETDATE(), @UserName,
                0
            );

            SELECT
                Result = 1,
                Message = 'Division created successfully',
                NewId = SCOPE_IDENTITY(),
                ErrorCode = '';
            RETURN;
        END

        /* ===============================
           UPDATE
        ================================*/
        UPDATE dbo.Master_Division
        SET
            DivisionName = @DivisionName,
            IDHod = @IDHod,
            IDCompany = @IDCompany,
            U_Date = GETDATE(),
            U_By = @UserName
        WHERE IDDivision = @IDDivision
          AND IsDeleted = 0;

        IF @@ROWCOUNT = 0
        BEGIN
            SELECT
                Result = -1,
                Message = 'Division not found or already deleted',
                NewId = NULL,
                ErrorCode = 'NOT_FOUND';
            RETURN;
        END

        SELECT
            Result = 1,
            Message = 'Division updated successfully',
            NewId = @IDDivision,
            ErrorCode = '';

    END TRY
    BEGIN CATCH
        SELECT
            Result = -1,
            Message = ERROR_MESSAGE(),
            NewId = NULL,
            ErrorCode = 'SQL_ERROR';
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Division_Select]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_Division_Select]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        IDDivision,
        DivisionName,
        C.CompanyName,
        D.IDHod,
        ISNULL(U.FullName,'') as 'HodName',
        D.E_Date
    FROM dbo.Master_Division D
    Left join dbo.Master_Company C on D.IDCompany = C.IDCompany
    Left join dbo.Master_User U ON D.IDHod = U.IDUser
    WHERE D.IsDeleted = 0
    ORDER BY DivisionName;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Division_SelectById]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_Division_SelectById]
(
    @IDDivision INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        IDDivision,
        DivisionName,
        IDHod,
        IDCompany
    FROM dbo.Master_Division
    WHERE IDDivision = @IDDivision
      AND IsDeleted = 0;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Location_Delete]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[usp_Master_Location_Delete]
(
    @IDLocation INT,
    @UserName   NVARCHAR(100)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        UPDATE dbo.Master_Location
        SET
            IsDeleted   = 1,
            D_Date = GETDATE(),
            D_By   = @UserName
        WHERE IDLocation = @IDLocation
          AND ISNULL(IsDeleted, 0) = 0;

        IF @@ROWCOUNT = 0
        BEGIN
            SELECT
                Result    = -1,
                Message   = 'Location not found or already deleted',
                NewId     = NULL,
                ErrorCode = 'NOT_FOUND';
            RETURN;
        END

        SELECT
            Result    = 1,
            Message   = 'Location deleted successfully',
            NewId     = @IDLocation,
            ErrorCode = '';

    END TRY
    BEGIN CATCH
        SELECT
            Result    = -1,
            Message   = ERROR_MESSAGE(),
            NewId     = NULL,
            ErrorCode = 'SQL_ERROR';
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Location_Save]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[usp_Master_Location_Save]
(
    @IDLocation     INT = 0,
    @IDCompany      INT,
    @LocationName   VARCHAR(200),
    @IsActive       BIT,
    @UserName       NVARCHAR(100)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        /* ===============================
           DUPLICATE CHECK (NOT DELETED)
        ================================*/
        IF EXISTS
        (
            SELECT 1
            FROM dbo.Master_Location
            WHERE LocationName = @LocationName
              AND IDCompany = @IDCompany
              AND IsDeleted = 0
              AND IDLocation <> @IDLocation
        )
        BEGIN
            SELECT
                Result    = -1,
                Message   = 'Location name already exists',
                NewId     = NULL,
                ErrorCode = 'DUPLICATE';
            RETURN;
        END

        /* ===============================
           INSERT
        ================================*/
        IF @IDLocation = 0
        BEGIN
            INSERT INTO dbo.Master_Location
            (
                IDCompany,
                LocationName,
                IsActive,
                E_Date,
                E_By,
                IsDeleted
            )
            VALUES
            (
                @IDCompany,
                @LocationName,
                @IsActive,
                GETDATE(),
                @UserName,
                0
            );

            SELECT
                Result    = 1,
                Message   = 'Location created successfully',
                NewId     = SCOPE_IDENTITY(),
                ErrorCode = '';
            RETURN;
        END

        /* ===============================
           UPDATE
        ================================*/
        UPDATE dbo.Master_Location
        SET
            IDCompany    = @IDCompany,
            LocationName = @LocationName,
            IsActive     = @IsActive,
            U_Date       = GETDATE(),
            U_By         = @UserName
        WHERE IDLocation = @IDLocation
          AND IsDeleted = 0;

        IF @@ROWCOUNT = 0
        BEGIN
            SELECT
                Result    = -1,
                Message   = 'Location not found or already deleted',
                NewId     = NULL,
                ErrorCode = 'NOT_FOUND';
            RETURN;
        END

        SELECT
            Result    = 1,
            Message   = 'Location updated successfully',
            NewId     = @IDLocation,
            ErrorCode = '';

    END TRY
    BEGIN CATCH
        SELECT
            Result    = -1,
            Message   = ERROR_MESSAGE(),
            NewId     = NULL,
            ErrorCode = 'SQL_ERROR';
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Location_SelectAll]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Master_Location_SelectAll]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT x.IDLocation,mc.CompanyName,x.IDCompany,x.LocationName,x.IsActive,x.E_Date
    FROM Master_Location x
    Left join dbo.Master_Company mc on x.IDCompany = mc.IDCompany
    WHERE ISNULL(x.IsDeleted,0) = 0
    ORDER BY LocationName;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Location_SelectByCompanyId]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_Location_SelectByCompanyId]
(
    @IDCompany INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT IDLocation, LocationName
    FROM Master_Location
    WHERE IDCompany = @IDCompany
      AND IsActive = 1
    ORDER BY LocationName;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_Location_SelectById]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Master_Location_SelectById]
(
    @IDLocation INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM Master_Location
    WHERE IDLocation = @IDLocation;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_User_Delete]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_User_Delete]
(
    @IDUser   INT,
    @ActionBy NVARCHAR(100)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        UPDATE dbo.Master_User
        SET
            IsDeleted = 1,
            D_Date = GETDATE(),
            D_By = @ActionBy
        WHERE IDUser = @IDUser
          AND IsDeleted = 0;

        IF @@ROWCOUNT = 0
        BEGIN
            SELECT
                Result = -1,
                Message = 'User not found or already deleted',
                NewId = NULL,
                ErrorCode = 'NOT_FOUND';
            RETURN;
        END

        SELECT
            Result = 1,
            Message = 'User deleted successfully',
            NewId = @IDUser,
            ErrorCode = '';

    END TRY
    BEGIN CATCH
        SELECT
            Result = -1,
            Message = ERROR_MESSAGE(),
            NewId = NULL,
            ErrorCode = 'SQL_ERROR';
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_User_Login]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_User_Login]
(
    @UserName NVARCHAR(50),
    @Password NVARCHAR(100)
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        IDUser,
        UserName,
        FullName,
        U.Email,
        Mobile,
        RoleName,
        U.IDCompany,
        U.IDLocation,
        C.CompanyName,
        L.LocationName
    FROM dbo.Master_User U
    Left join dbo.Master_Company C on U.IDCompany = C.IDCompany
    Left join dbo.Master_Location L on U.IDLocation = L.IDLocation
    WHERE UserName = @UserName
      AND Password = @Password
      AND U.IsDeleted = 0;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_User_Save]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_User_Save]
(
    @IDUser    INT = 0,
    @IDCompany INT,
    @IDLocation INT,
    @UserName  NVARCHAR(50),
    @Password  NVARCHAR(100),
    @FullName  NVARCHAR(150),
    @Email     NVARCHAR(150) = NULL,
    @Mobile    NVARCHAR(15)  = NULL,
    @RoleName  NVARCHAR(30),
    @ActionBy  NVARCHAR(100),
    @IDTDR     INT = 0,
    @Department NVARCHAR(50),
    @IDHod int = 0
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        /* ===============================
           DUPLICATE USERNAME CHECK
        ================================*/
        IF EXISTS (
            SELECT 1
            FROM dbo.Master_User
            WHERE UserName = @UserName
              AND IsDeleted = 0
              AND IDUser <> @IDUser
        )
        BEGIN
            SELECT
                Result = -1,
                Message = 'Username already exists',
                NewId = NULL,
                ErrorCode = 'DUPLICATE';
            RETURN;
        END

        /* ===============================
           INSERT
        ================================*/
        IF @IDUser = 0
        BEGIN
            INSERT INTO dbo.Master_User
            (
                IDCompany,
                IDLocation,
                UserName,
                Password,
                FullName,
                Email,
                Mobile,
                RoleName,
                IDTDR,
                Department,
                IDHod,
                E_Date,
                E_By,
                IsDeleted
            )
            VALUES
            (
                @IDCompany,
                @IDLocation,
                @UserName,
                @Password,
                @FullName,
                @Email,
                @Mobile,
                @RoleName,
                @IDTDR,
                @Department,
                @IDHod,
                GETDATE(),
                @ActionBy,
                0
            );

            SELECT
                Result = 1,
                Message = 'User created successfully',
                NewId = SCOPE_IDENTITY(),
                ErrorCode = '';
            RETURN;
        END

        /* ===============================
           UPDATE
        ================================*/
        UPDATE dbo.Master_User
        SET
            IDCompany = @IDCompany,
            IDLocation = @IDLocation,
            UserName = @UserName,
            Password = @Password,
            FullName = @FullName,
            Email    = @Email,
            Mobile   = @Mobile,
            RoleName = @RoleName,
            IDTDR    = @IDTDR,
            Department = @Department,
            IDHod = @IDHod,
            U_Date   = GETDATE(),
            U_By     = @ActionBy
        WHERE IDUser = @IDUser
          AND IsDeleted = 0;

        IF @@ROWCOUNT = 0
        BEGIN
            SELECT
                Result = -1,
                Message = 'User not found or deleted',
                NewId = NULL,
                ErrorCode = 'NOT_FOUND';
            RETURN;
        END

        SELECT
            Result = 1,
            Message = 'User updated successfully',
            NewId = @IDUser,
            ErrorCode = '';

    END TRY
    BEGIN CATCH
        SELECT
            Result = -1,
            Message = ERROR_MESSAGE(),
            NewId = NULL,
            ErrorCode = 'SQL_ERROR';
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_User_Select]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_User_Select]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        IDUser,
        UserName,
        FullName,
        Email,
        Mobile,
        RoleName
    FROM dbo.Master_User
    WHERE IsDeleted = 0
    ORDER BY FullName;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_User_SelectById]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_User_SelectById]
(
    @IDUser INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
       *
    FROM dbo.Master_User
    WHERE IDUser = @IDUser
      AND IsDeleted = 0;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_User_SelectByRole]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Master_User_SelectByRole]
(
    @RoleName NVARCHAR(50)
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        IDUser,
        FullName,Mobile
    FROM dbo.Master_User
    WHERE RoleName = @RoleName
      AND IsDeleted = 0;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Master_User_SelectByRoleLocationCompany]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[usp_Master_User_SelectByRoleLocationCompany]
(
    @RoleName NVARCHAR(50),
    @IDCompany INT,
    @IDLocation INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        IDUser,
        FullName,
        Mobile
    FROM dbo.Master_User
    WHERE RoleName = @RoleName AND IDCompany = @IDCompany and IDLocation = @IDLocation
      AND IsDeleted = 0;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Action]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Action]
(
    @IDDRS           INT,
    @ApprovalStage   NVARCHAR(10),   -- RMS / TDR / FINAL
    @ApprovalAction  NVARCHAR(20),   -- APPROVE / REJECT
    @Remarks         NVARCHAR(300) = NULL,
    @ActionByID      INT,
    @ActionByName    NVARCHAR(150)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        /* ===============================
           VALIDATION
        ================================*/
        IF NOT EXISTS (
            SELECT 1 FROM dbo.Transaction_DRS WHERE IDDRS = @IDDRS
        )
        BEGIN
            SELECT -1 AS Result, 'DRS not found' AS Message, NULL AS NewId, 'NOT_FOUND' AS ErrorCode;
            RETURN;
        END

        IF @ApprovalStage NOT IN ('RMS', 'TDR', 'FINAL')
        BEGIN
            SELECT -1 AS Result, 'Invalid approval stage' AS Message, NULL AS NewId, 'INVALID_STAGE' AS ErrorCode;
            RETURN;
        END

        IF @ApprovalAction NOT IN ('APPROVE', 'REJECT')
        BEGIN
            SELECT -1 AS Result, 'Invalid approval action' AS Message, NULL AS NewId, 'INVALID_ACTION' AS ErrorCode;
            RETURN;
        END

        /* ===============================
           PREVENT DUPLICATE APPROVAL
        ================================*/
        IF EXISTS (
            SELECT 1
            FROM dbo.Transaction_DRS_ApprovalLog
            WHERE IDDRS = @IDDRS
              AND ApprovalStage = @ApprovalStage
        )
        BEGIN
            SELECT -1 AS Result, 'Action already taken for this stage' AS Message, NULL AS NewId, 'ALREADY_ACTIONED' AS ErrorCode;
            RETURN;
        END

        /* ===============================
           INSERT APPROVAL LOG
        ================================*/
        INSERT INTO dbo.Transaction_DRS_ApprovalLog
        (
            IDDRS,
            ApprovalStage,
            ApprovalAction,
            ActionByID,
            ActionByName,
            ActionOn,
            Remarks
        )
        VALUES
        (
            @IDDRS,
            @ApprovalStage,
            @ApprovalAction,
            @ActionByID,
            @ActionByName,
            GETDATE(),
            @Remarks
        );

        /* ===============================
           UPDATE MAIN DRS STATUS
        ================================*/
        UPDATE dbo.Transaction_DRS
        SET
            RMSStatus = CASE
                WHEN @ApprovalStage = 'RMS'
                    THEN CASE WHEN @ApprovalAction = 'APPROVE' THEN 'APPROVED' ELSE 'REJECTED' END
                ELSE RMSStatus
            END,
            TDRStatus = CASE
                WHEN @ApprovalStage = 'TDR'
                    THEN CASE WHEN @ApprovalAction = 'APPROVE' THEN 'APPROVED' ELSE 'REJECTED' END
                ELSE TDRStatus
            END,
            DRSStatus = CASE
                WHEN @ApprovalStage = 'FINAL'
                    THEN CASE WHEN @ApprovalAction = 'APPROVE' THEN 'APPROVED' ELSE 'REJECTED' END
                ELSE DRSStatus
            END
        WHERE IDDRS = @IDDRS;

        SELECT
            1 AS Result,
            'DRS approval action recorded successfully' AS Message,
            @IDDRS AS NewId,
            '' AS ErrorCode;

    END TRY
    BEGIN CATCH
        SELECT
            -1 AS Result,
            ERROR_MESSAGE() AS Message,
            NULL AS NewId,
            'SQL_ERROR' AS ErrorCode;
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Action_HOD]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Action_HOD]
(
    @IDDRS        INT,
    @Remarks      NVARCHAR(300),
    @ActionByID   INT,
    @ActionByName NVARCHAR(150)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        -- Validate stage
        IF NOT EXISTS
        (
            SELECT 1
            FROM Transaction_DRS
            WHERE IDDRS = @IDDRS
              AND DRSStatus = 'DESIGN_PENDING'
              AND TDRStatus = 'APPROVED'
        )
        BEGIN
            SELECT -1 AS Result, 'DRS not in HOD pending stage' AS Message;
            RETURN;
        END

        -- 🚫 Block if any task exists
        IF EXISTS
        (
            SELECT 1
            FROM Transaction_DRS_Task t
            JOIN Transaction_DRS_Item i ON t.IDDRSItem = i.IDDRSItem
            WHERE i.IDDRS = @IDDRS
        )
        BEGIN
            SELECT -2 AS Result,
                   'Send back not allowed. Task already created for this DRS.' AS Message;
            RETURN;
        END

        -- Log
        INSERT INTO Transaction_DRS_ApprovalLog
        (
            IDDRS, ApprovalStage, ApprovalAction,
            ActionByID, ActionByName, ActionOn, Remarks
        )
        VALUES
        (
            @IDDRS, 'HOD', 'SEND_BACK',
            @ActionByID, @ActionByName, GETDATE(), @Remarks
        );

        -- Apply flow
        UPDATE Transaction_DRS
        SET
            DRSStatus  = 'HOD_SENT_BACK',
            RMSStatus  = 'PENDING',
            TDRStatus = 'PENDING',
            IsEditable = 1
        WHERE IDDRS = @IDDRS;

        SELECT 1 AS Result, 'HOD send back completed' AS Message;

    END TRY
    BEGIN CATCH
        SELECT -1 AS Result, ERROR_MESSAGE() AS Message;
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Action_RMS]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Action_RMS]
(
    @IDDRS        INT,
    @Action       NVARCHAR(20),   -- APPROVE / SEND_BACK
    @Remarks      NVARCHAR(300) = NULL,
    @ActionByID   INT,
    @ActionByName NVARCHAR(150),
    @AssignedTdrId INT
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        
        DECLARE @AssignedTdrName NVARCHAR(150) = NULL;

        /* ===============================
           VALIDATION – ONLY RMS CAN ACT
        ================================*/
        IF NOT EXISTS
        (
            SELECT 1
            FROM Transaction_DRS
            WHERE IDDRS = @IDDRS
              AND DRSStatus = 'RMS_PENDING'
        )
        BEGIN
            SELECT -1 AS Result, 'DRS not in RMS pending stage' AS Message;
            RETURN;
        END

        SELECT @AssignedTdrName = U.FullName FROM Master_User U WHERE U.IDUser = @AssignedTdrId

        /* ===============================
           LOG RMS ACTION (AUDIT)
        ================================*/
        INSERT INTO Transaction_DRS_ApprovalLog
        (
            IDDRS,
            ApprovalStage,
            ApprovalAction,
            ActionByID,
            ActionByName,
            ActionOn,
            Remarks,
            AssignedToID,
            AssignedToName
        )
        VALUES
        (
            @IDDRS,
            'RMS',
            @Action,
            @ActionByID,
            @ActionByName,
            GETDATE(),
            @Remarks,
            @AssignedTdrId,
            @AssignedTdrName
        );

        /* ===============================
           APPLY FLOW RULE
        ================================*/
        IF @Action = 'APPROVE'
        BEGIN
            -- Move forward to TDR
            UPDATE Transaction_DRS
            SET
                RMSStatus = 'APPROVED',
                TDRStatus = 'PENDING',
                DRSStatus = 'TDR_PENDING',
                IsEditable = 0,
                AssignedTdrId = @AssignedTdrId
            WHERE IDDRS = @IDDRS;
        END
        ELSE
        BEGIN
            -- SEND BACK → USER → RESTART FROM RMS
            UPDATE Transaction_DRS
            SET
                RMSStatus = 'SENT_BACK',
                TDRStatus = 'PENDING',
                DRSStatus = 'RMS_SENT_BACK',     -- USER EDIT MODE
                IsEditable = 1,
                AssignedTdrId = 0,
                AssignedHodId = 0
            WHERE IDDRS = @IDDRS;
        END

        SELECT 1 AS Result, 'RMS action saved' AS Message;

    END TRY
    BEGIN CATCH
        SELECT -1 AS Result, ERROR_MESSAGE() AS Message;
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Action_TDR]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Action_TDR]
(
    @IDDRS        INT,
    @Action       NVARCHAR(20),   -- APPROVE / SEND_BACK
    @Remarks      NVARCHAR(300) = NULL,
    @ActionByID   INT,
    @ActionByName NVARCHAR(150),
    @AssignedHodId INT
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

         DECLARE @AssignedHodName NVARCHAR(150) = NULL;

        /* ===============================
           VALIDATION – ONLY TDR CAN ACT
        ================================*/
        IF NOT EXISTS
        (
            SELECT 1
            FROM Transaction_DRS
            WHERE IDDRS = @IDDRS
              AND DRSStatus = 'TDR_PENDING'
              AND RMSStatus = 'APPROVED'
        )
        BEGIN
            SELECT -1 AS Result, 'DRS not in TDR pending stage' AS Message;
            RETURN;
        END

        SELECT @AssignedHodName = U.FullName FROM Master_User U WHERE U.IDUser = @AssignedHodId

        /* ===============================
           LOG TDR ACTION (AUDIT)
        ================================*/
        INSERT INTO Transaction_DRS_ApprovalLog
        (
            IDDRS,
            ApprovalStage,
            ApprovalAction,
            ActionByID,
            ActionByName,
            ActionOn,
            Remarks,
            AssignedHodId,
            AssignedHodName
        )
        VALUES
        (
            @IDDRS,
            'TDR',
            @Action,
            @ActionByID,
            @ActionByName,
            GETDATE(),
            @Remarks,
            @AssignedHodId,
            @AssignedHodName
        );

        /* ===============================
           APPLY FLOW RULE
        ================================*/
        IF @Action = 'APPROVE'
        BEGIN
            -- Move forward to Design
            UPDATE Transaction_DRS
            SET
                TDRStatus = 'APPROVED',
                DRSStatus = 'DESIGN_PENDING',
                IsEditable = 0,
                AssignedHodId = @AssignedHodId
            WHERE IDDRS = @IDDRS;
        END
        ELSE
        BEGIN
            -- SEND BACK → USER → RESTART FROM RMS
            UPDATE Transaction_DRS
            SET
                TDRStatus = 'SENT_BACK',
                RMSStatus = 'PENDING',          -- reset RMS for next cycle
                DRSStatus = 'TDR_SENT_BACK',    -- USER EDIT MODE (labelled)
                IsEditable = 1,
                AssignedHodId = 0,
                AssignedTdrId = 0
            WHERE IDDRS = @IDDRS;
        END

        SELECT 1 AS Result, 'TDR action saved' AS Message;

    END TRY
    BEGIN CATCH
        SELECT -1 AS Result, ERROR_MESSAGE() AS Message;
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Attachment_SelectByDrs]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[usp_Transaction_DRS_Attachment_SelectByDrs]
(
    @IDDrs INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        A.IDAttachment,
        A.IDDRS,
        A.FileName,
        A.FilePath,
        A.ContentType,
        A.UploadedOn,
        A.UploadedByID,
        A.UploadedByName
    FROM dbo.Transaction_DRS_Attachment A
    WHERE A.IDDRS = @IDDRS
    ORDER BY A.IDAttachment;
    
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Closed_WhatsAppData]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Closed_WhatsAppData]
(
    @IDDRSItem INT
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @IDDRS INT;

    ----------------------------------------------------
    -- STEP 1: Resolve DRS ID from Item
    ----------------------------------------------------
    SELECT
        @IDDRS = IDDRS
    FROM dbo.Transaction_DRS_Item
    WHERE IDDRSItem = @IDDRSItem;

    IF @IDDRS IS NULL
        RETURN;

    ----------------------------------------------------
    -- STEP 2: Ensure ALL items are approved
    ----------------------------------------------------
    IF EXISTS (
        SELECT 1
        FROM dbo.Transaction_DRS_Item
        WHERE IDDRS = @IDDRS
          AND ItemStatus <> 'APPROVED'
    )
    BEGIN
        RETURN; -- DRS not yet closed
    END

    ----------------------------------------------------
    -- STEP 3: Resolve RMS from Approval Log (LATEST)
    ----------------------------------------------------
    DECLARE @RMSUserID INT;

    SELECT TOP 1
        @RMSUserID = ActionByID
    FROM dbo.Transaction_DRS_ApprovalLog
    WHERE IDDRS = @IDDRS
      AND ApprovalStage = 'RMS'
      AND ApprovalAction = 'APPROVE'
    ORDER BY ActionOn DESC;

    ----------------------------------------------------
    -- STEP 4: Return WhatsApp Data
    ----------------------------------------------------
    SELECT
        d.SlipNo                               AS DRSNo,        -- {{1}}
        div.DivisionName                       AS DivisionName, -- {{2}}
        CONVERT(VARCHAR(20), GETDATE(), 113)  AS ClosedOn,     -- {{3}}

        -- Contacts (NO HOD)
        rms.Mobile       AS RMSMobile,
        tdr.Mobile       AS TDRMobile,
        creator.Mobile   AS CreatedByMobile

    FROM dbo.Transaction_DRS d

    LEFT JOIN dbo.Master_Division div
        ON div.IDDivision = d.IDDivision

    -- RMS (from approval log)
    LEFT JOIN dbo.Master_User rms
        ON rms.IDUser = @RMSUserID

    -- TDR (assigned during RMS approve)
    LEFT JOIN dbo.Master_User tdr
        ON tdr.IDUser = d.AssignedTdrId

    -- DRS creator
    LEFT JOIN dbo.Master_User creator
        ON creator.IDUser = d.E_ById

    WHERE d.IDDRS = @IDDRS;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Item_Action]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[usp_Transaction_DRS_Item_Action]
(
    @IDDRSItem     INT,
    @Action        NVARCHAR(20),   -- APPROVE / REJECT
    @Remarks       NVARCHAR(300) = NULL,
    @ActionByID    INT,
    @ActionByName  NVARCHAR(150),
    @RoleName      NVARCHAR(30)
)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRAN;

        /* ===============================
           VALIDATIONS
        ================================*/

        -- Only HOD can act
        IF UPPER(@RoleName) <> 'HOD'
        BEGIN
            SELECT -1 AS Result, 'Only HOD can approve or reject items' AS Message, 'ROLE_DENIED' AS ErrorCode;
            ROLLBACK; RETURN;
        END

        -- Item must exist
        IF NOT EXISTS (
            SELECT 1 FROM dbo.Transaction_DRS_Item WHERE IDDRSItem = @IDDRSItem
        )
        BEGIN
            SELECT -1 AS Result, 'Item not found' AS Message, 'NOT_FOUND' AS ErrorCode;
            ROLLBACK; RETURN;
        END

        -- Item already finalized
        IF EXISTS (
            SELECT 1
            FROM dbo.Transaction_DRS_Item
            WHERE IDDRSItem = @IDDRSItem
              AND ItemStatus IN ('HOD_APPROVED','HOD_REJECTED')
        )
        BEGIN
            SELECT -1 AS Result, 'Item already finalized' AS Message, 'ITEM_FINAL' AS ErrorCode;
            ROLLBACK; RETURN;
        END

        -- Validate action
        IF @Action NOT IN ('APPROVE','REJECT')
        BEGIN
            SELECT -1 AS Result, 'Invalid action' AS Message, 'INVALID_ACTION' AS ErrorCode;
            ROLLBACK; RETURN;
        END

        -- Prevent approval if any task pending
        IF @Action = 'APPROVE'
        AND EXISTS (
            SELECT 1
            FROM dbo.Transaction_DRS_Task
            WHERE IDDRSItem = @IDDRSItem
              AND CompletedOn IS NULL
        )
        BEGIN
            SELECT -1 AS Result, 'All tasks must be completed before approval' AS Message, 'TASKS_PENDING' AS ErrorCode;
            ROLLBACK; RETURN;
        END

        /* ===============================
           INSERT ACTION LOG
        ================================*/
        INSERT INTO dbo.Transaction_DRS_ItemActionLog
        (
            IDDRSItem,
            Action,
            ActionByID,
            ActionByName,
            ActionOn,
            Remarks
        )
        VALUES
        (
            @IDDRSItem,
            @Action,
            @ActionByID,
            @ActionByName,
            GETDATE(),
            @Remarks
        );

        /* ===============================
           UPDATE ITEM STATUS
        ================================*/
        UPDATE dbo.Transaction_DRS_Item
        SET
            ItemStatus =
                CASE
                    WHEN @Action = 'APPROVE' THEN 'APPROVED'
                    ELSE 'REJECTED'
                END,
            RejectReason =
                CASE
                    WHEN @Action = 'REJECT' THEN @Remarks
                    ELSE NULL
                END,
            U_Date = GETDATE(),
            U_By   = @ActionByName
        WHERE IDDRSItem = @IDDRSItem;

        /* ===============================
           UPDATE MAIN DRS STATUS (AGGREGATE)
        ================================*/
        DECLARE @IDDRS INT;

        SELECT @IDDRS = IDDRS
        FROM dbo.Transaction_DRS_Item
        WHERE IDDRSItem = @IDDRSItem;

        -- If ALL items approved → DRS approved
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.Transaction_DRS_Item
            WHERE IDDRS = @IDDRS
              AND ItemStatus <> 'HOD_APPROVED'
        )
        BEGIN
            UPDATE dbo.Transaction_DRS
            SET
                DRSStatus = 'HOD_APPROVED',
                U_Date = GETDATE(),
                U_By = @ActionByName
            WHERE IDDRS = @IDDRS;
        END

        COMMIT;

        SELECT
            1 AS Result,
            'Item action recorded successfully' AS Message,
            @IDDRSItem AS NewId,
            '' AS ErrorCode;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;

        SELECT
            -1 AS Result,
            ERROR_MESSAGE() AS Message,
            'SQL_ERROR' AS ErrorCode;
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Item_Completion_GetWhatsAppData]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Item_Completion_GetWhatsAppData]
(
    @IDTask INT
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE 
        @IDDrsItem INT;

    ----------------------------------------------------
    -- STEP 1: Get Item ID from Task
    ----------------------------------------------------
    SELECT 
        @IDDrsItem = t.IDDrsItem
    FROM dbo.Transaction_DRS_Task t
    WHERE t.IDTask = @IDTask;

    IF (@IDDrsItem IS NULL)
        RETURN;

    ----------------------------------------------------
    -- STEP 2: Check if ALL tasks completed
    ----------------------------------------------------
    IF EXISTS (
        SELECT 1
        FROM dbo.Transaction_DRS_Task
        WHERE IDDrsItem = @IDDrsItem
          AND ISNULL(TaskStatus,'') <> 'Completed'
    )
    BEGIN
        -- ❌ Not all tasks completed → no message
        RETURN;
    END

    ----------------------------------------------------
    -- STEP 3: Return WhatsApp-ready data
    ----------------------------------------------------
    SELECT
        -- DRS
        d.IDDRS,
        d.SlipNo                             AS DRSNo,

        -- ITEM
        i.IDDrsItem,
        i.Description                       AS ItemName,
        i.Size                              AS ItemSize,

        -- BUILT ITEM NAME (single param)
        CONCAT(
            i.Description,
            CASE 
                WHEN i.Size IS NOT NULL AND i.Size <> ''
                THEN ' (Size: ' + i.Size + ')'
                ELSE ''
            END
        )                                   AS ItemWithSize,

        -- DESIGNER (who completed last task)
        u.FullName                          AS CompletedByDesigner,

        -- CONTACTS
        hod.Mobile                       AS HodMobileNo,
        creator.Mobile                   AS DrsCreatedByMobileNo,

        -- META
        GETDATE()                           AS CompletedOn

    FROM dbo.Transaction_DRS_Item i
    INNER JOIN dbo.Transaction_DRS d
        ON d.IDDRS = i.IDDRS

    -- Last completed task (for designer name)
    INNER JOIN dbo.Transaction_DRS_Task t
        ON t.IDDrsItem = i.IDDrsItem
       AND t.IDTask = @IDTask

    LEFT JOIN dbo.Master_User u
        ON u.IDUser = t.AssignedToID

    LEFT JOIN dbo.Master_User hod
        ON hod.IDUser = d.AssignedHodId

    LEFT JOIN dbo.Master_User creator
        ON creator.IDUser = d.E_ById;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Item_Delete]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Item_Delete]
(
    @DeletedIds dbo.TVP_Int READONLY
)
AS
BEGIN
    DELETE FROM Transaction_DRS_Item
    WHERE IDDRSItem IN (SELECT Value FROM @DeletedIds);
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Item_Save]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Transaction_DRS_Item_Save]
(
    @IDDRS     INT,
    @ItemList  dbo.TVP_DRS_Item READONLY,
    @UserID    INT,
    @UserName  NVARCHAR(100)
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        /* ===============================
           UPDATE EXISTING ITEMS
        =============================== */
        UPDATE I
        SET
            I.Size        = T.Size,
            I.Description = T.Description,
            I.Requirement = T.Requirement,
            I.Material    = T.Material,
            I.ItemStatus  = T.ItemStatus,
            I.U_Date      = GETDATE(),
            I.U_By        = @UserName
        FROM dbo.Transaction_DRS_Item I
        INNER JOIN @ItemList T
            ON I.IDDRSItem = T.IDDRSItem
        WHERE
            T.IDDRSItem > 0
            AND I.IDDRS = @IDDRS
            AND I.IsDeleted = 0;

        /* ===============================
           INSERT NEW ITEMS
        =============================== */
        INSERT INTO dbo.Transaction_DRS_Item
        (
            IDDRS,
            Size,
            Description,
            Requirement,
            Material,
            ItemStatus,
            E_Date,
            E_By,
            IsDeleted
        )
        SELECT
            @IDDRS,
            T.Size,
            T.Description,
            T.Requirement,
            T.Material,
            T.ItemStatus,
            GETDATE(),
            @UserName,
            0
        FROM @ItemList T
        WHERE T.IDDRSItem = 0;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Print]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Print]
(
    @IDDRS  INT
)
AS
BEGIN
    SET NOCOUNT ON;

    /* ===============================
       1) DRS HEADER + SENT BACK INFO
    =============================== */
    SELECT
        D.IDDRS,
        D.SlipNo,
        D.IDDivision,
        MD.DivisionName,
        D.SlipDate,
        D.Purpose,
        D.DRSType,
        D.DeliveryDate,
        D.RMSStatus,
        D.TDRStatus,
        D.DRSStatus,
        D.IsEditable,
       
        C.CompanyName,
        C.CompanyAddress,
        C.ContactNo,
        C.LogoPath,
        C.LogoFileName,
        C.FormNo,
        C.RevNo,
        C.RevDate

    FROM dbo.Transaction_DRS D
    LEFT JOIN dbo.Master_Division MD
        ON MD.IDDivision = D.IDDivision
    Left join dbo.Master_Company C on D.IDCompany = C.IDCompany
    WHERE D.IDDRS = @IDDRS
      AND D.IsDeleted = 0;

    /* ===============================
       2) DRS ITEMS
    =============================== */
    SELECT
        I.IDDRSItem,
        I.IDDRS,
        I.Size,
        I.Description,
        I.Requirement,
        I.Material,
        I.ItemStatus,
        I.RejectReason
    FROM dbo.Transaction_DRS_Item I
    WHERE I.IDDRS = @IDDRS
    ORDER BY I.IDDRSItem;

END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Resubmit]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Resubmit]
(
    @IDDRS      INT,
    @UserID     INT,
    @UserName   NVARCHAR(100),
    @Remarks    NVARCHAR(300) = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        -- Validation
        IF NOT EXISTS (
            SELECT 1
            FROM Transaction_DRS
            WHERE IDDRS = @IDDRS
              AND IsEditable = 1
              AND DRSStatus IN ('RMS_SENT_BACK', 'TDR_SENT_BACK')
        )
        BEGIN
            RAISERROR ('DRS is not eligible for resubmission.', 16, 1);
        END

        -- Reset workflow
        UPDATE Transaction_DRS
        SET
            RMSStatus  = 'PENDING',
            TDRStatus  = 'PENDING',
            DRSStatus  = 'RMS_PENDING',
            IsEditable = 0,
            U_Date     = GETDATE(),
            U_By       = @UserName,
            U_ById     = @UserID
        WHERE IDDRS = @IDDRS;

        -- Audit log
        INSERT INTO Transaction_DRS_ApprovalLog
        (
            IDDRS,
            ApprovalStage,
            ApprovalAction,
            ActionByID,
            ActionByName,
            ActionOn,
            Remarks
        )
        VALUES
        (
            @IDDRS,
            'USER',
            'RESUBMITTED',
            @UserID,
            @UserName,
            GETDATE(),
            ISNULL(@Remarks, 'Resubmitted after correction')
        );

        COMMIT;

        SELECT 1 AS Result, 'DRS resubmitted successfully' AS Message;

    END TRY
    BEGIN CATCH
        ROLLBACK;
        SELECT -1 AS Result, ERROR_MESSAGE() AS Message;
    END CATCH
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Save]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[usp_Transaction_DRS_Save]
(
    @IDDRS           INT = 0,
    @IDDivision      INT,
    @SlipDate        DATE,
    @Purpose         NVARCHAR(500),
    @DeliveryDate    DATE = NULL,
    @DRSType         NVARCHAR(50),
    @AttachmentList  dbo.TVP_DRS_Attachment READONLY,
    @UserID          INT,
    @UserName        NVARCHAR(100),
    @IDCompany       INT = 1,
    @IDLocation      INT = 1,
    @RoleName        NVARCHAR(50)
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SlipNo NVARCHAR(30);
   
    BEGIN TRY
        BEGIN TRANSACTION;

        IF @IDDRS = 0
        BEGIN
            SET @SlipNo = 'DRS-' 
                        + FORMAT(GETDATE(), 'yyyyMMdd') 
                        + '-' 
                        + LEFT(NEWID(), 4);

             DECLARE 
                @IsCreatedByUser BIT = 0,
                @IsCreatedByHod  BIT = 0,
                @IsCreatedByTdr  BIT = 0,
                @AssignedHodId   INT = NULL,
                @AssignedTdrId   INT = NULL,
                @RMSStatus       NVARCHAR(20),
                @TDRStatus       NVARCHAR(20),
                @DRSStatus       NVARCHAR(20);


            IF UPPER(@RoleName) = 'HOD'
            BEGIN
                SET @IsCreatedByHod  = 1;
                SET @IsCreatedByUser = 0;
                SET @IsCreatedByTdr  = 0; 
                SET @AssignedTdrId   = 0;
                SET @AssignedHodId   = @UserID;

                -- Auto approvals
                SET @RMSStatus = 'APPROVED';
                SET @TDRStatus = 'APPROVED';
                SET @DRSStatus = 'DESIGN_PENDING';
            END
            IF UPPER(@RoleName) = 'TDR'
            BEGIN
                SET @IsCreatedByHod  = 0;
                SET @IsCreatedByUser = 0;
                SET @IsCreatedByTdr  = 1; 
                SET @AssignedTdrId   = @UserID;
                SET @AssignedHodId   = NULL;

                -- Auto approvals
                SET @RMSStatus = 'APPROVED';
                SET @TDRStatus = 'PENDING';
                SET @DRSStatus = 'TDR_PENDING';
            END
            ELSE
            BEGIN
                SET @IsCreatedByUser = 1;
                SET @IsCreatedByHod  = 0;
                SET @IsCreatedByTdr  = 0; 
                SET @AssignedHodId   = NULL;
                SET @AssignedTdrId   = NULL

                SET @RMSStatus = 'PENDING';
                SET @TDRStatus = 'PENDING';
                SET @DRSStatus = 'RMS_PENDING';
            END


            INSERT INTO dbo.Transaction_DRS
            (
                SlipNo,
                IDDivision,
                SlipDate,
                Purpose,
                DRSType,
                DeliveryDate,

                RMSStatus,
                TDRStatus,
                DRSStatus,
                AssignedHodId,
                IsCreatedByUser,
                IsCreatedByHod,
                IsCreatedByTdr,
                AssignedTdrId,
                CreatedByRoleName,
                IsEditable,
                E_Date,
                E_By,
                E_ById,
                IsDeleted,
                IDCompany,
                IDLocation
            )
            VALUES
            (
                @SlipNo,
                @IDDivision,
                @SlipDate,
                @Purpose,
                @DRSType,
                @DeliveryDate,

                @RMSStatus,
                @TDRStatus,
                @DRSStatus,
                @AssignedHodId,
                @IsCreatedByUser,
                @IsCreatedByHod,
                @IsCreatedByTdr,
                @AssignedTdrId,
                @RoleName,
                1,
                GETDATE(),
                @UserName,
                @UserID,
                0,
                @IDCompany,
                @IDLocation
            );


            SET @IDDRS = SCOPE_IDENTITY();
        END
        ELSE
        BEGIN
            SELECT @SlipNo = SlipNo
            FROM dbo.Transaction_DRS
            WHERE IDDRS = @IDDRS;

            IF EXISTS
            (
                SELECT 1
                FROM dbo.Transaction_DRS
                WHERE IDDRS = @IDDRS
                  AND IsEditable = 0
            )
            BEGIN
                RAISERROR ('DRS is locked and cannot be edited.', 16, 1);
            END

            UPDATE dbo.Transaction_DRS
            SET
                IDDivision   = @IDDivision,
                SlipDate     = @SlipDate,
                Purpose      = @Purpose,
                DRSType      = @DRSType,
                DeliveryDate = @DeliveryDate,
                U_Date       = GETDATE(),
                U_By         = @UserName,
                U_ById       = @UserID
            WHERE IDDRS = @IDDRS;
        END

        DELETE
        FROM dbo.Transaction_DRS_Attachment
        WHERE IDDRS = @IDDRS;

        INSERT INTO dbo.Transaction_DRS_Attachment
        (
            IDDRS,
            FileName,
            FilePath,
            ContentType,
            UploadedByID,
            UploadedByName,
            UploadedOn
        )
        SELECT
            @IDDRS,
            FileName,
            FilePath,
            ContentType,
            @UserID,
            @UserName,
            GETDATE()
        FROM @AttachmentList;

        COMMIT TRANSACTION;

        SELECT
            1        AS Result,
            'DRS saved successfully' AS Message,
            @IDDRS   AS NewId,
            @SlipNo  AS RefNo,
            NULL     AS ErrorCode;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;

        SELECT
            -1             AS Result,
            ERROR_MESSAGE() AS Message,
            NULL           AS NewId,
            NULL           AS RefNo,
            ERROR_NUMBER() AS ErrorCode;
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Select_ByUser]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Select_ByUser]
(
    @CreatedByID INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        d.IDDRS,
        d.SlipNo,
        d.SlipDate,
        d.DRSStatus,
        d.RMSStatus,
        d.TDRStatus
    FROM dbo.Transaction_DRS d
    WHERE d.E_ById = @CreatedByID
      AND d.IsDeleted = 0
    ORDER BY d.SlipDate DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Select_ForHod]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[usp_Transaction_DRS_Select_ForHod]
(
    @IDHOD INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        D.IDDRS ,
        D.SlipNo,
        D.SlipDate,
        D.Purpose,
        D.DRSType,
        D.DeliveryDate,

        DV.DivisionName,

        D.RMSStatus,
        D.TDRStatus,
        D.DRSStatus,

        CASE
            WHEN D.DRSStatus IN ('SENT_BACK_RMS', 'SENT_BACK_TDR')
                THEN CAST(1 AS BIT)
            ELSE CAST(0 AS BIT)
        END AS CanEdit,

        D.E_Date            AS EntryDate,
        D.IsEditable,
         U.FullName as 'CreatedBy',
         U.Department

    FROM dbo.Transaction_DRS D
    Left JOIN dbo.Master_Division DV ON DV.IDDivision = D.IDDivision
    INNER JOIN dbo.Master_User U ON D.E_ById = U.IDUser
    WHERE
        D.IsDeleted = 0
        AND D.AssignedHodId = @IDHOD

    ORDER BY
        D.E_Date DESC;
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Select_ForRMS]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[usp_Transaction_DRS_Select_ForRMS]
(
    @IDCompany INT,
    @IDLocation INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        D.IDDRS ,
        D.SlipNo,
        D.SlipDate,
        D.Purpose,
        D.DRSType,
        D.DeliveryDate,

        DV.DivisionName,

        D.RMSStatus,
        D.TDRStatus,
        D.DRSStatus,

        CASE
            WHEN D.DRSStatus IN ('SENT_BACK_RMS', 'SENT_BACK_TDR')
                THEN CAST(1 AS BIT)
            ELSE CAST(0 AS BIT)
        END AS CanEdit,

        D.E_Date            AS EntryDate,
        D.IsEditable,
        U.FullName as 'CreatedBy',
        U.Department

    FROM dbo.Transaction_DRS D
    INNER JOIN dbo.Master_Division DV
        ON DV.IDDivision = D.IDDivision
    Left JOIN dbo.Master_User U ON D.E_ById = U.IDUser
    WHERE
        D.IsDeleted = 0
        AND D.IDCompany = @IDCompany
        AND D.IDLocation = @IDLocation
        AND ISNULL(D.IsCreatedByUser,1) = 1 and ISNULL(D.IsCreatedByHod,0) = 0

    ORDER BY
        D.E_Date DESC;
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Select_ForTDR]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Select_ForTDR]
(
    @IDTDR INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        D.IDDRS ,
        D.SlipNo,
        D.SlipDate,
        D.Purpose,
        D.DRSType,
        D.DeliveryDate,

        DV.DivisionName,

        D.RMSStatus,
        D.TDRStatus,
        D.DRSStatus,

        CASE
            WHEN D.DRSStatus IN ('SENT_BACK_RMS', 'SENT_BACK_TDR')
                THEN CAST(1 AS BIT)
            ELSE CAST(0 AS BIT)
        END AS CanEdit,

        D.E_Date            AS EntryDate,
        D.IsEditable,
        U.FullName as 'CreatedBy',
        U.Department

    FROM dbo.Transaction_DRS D
    INNER JOIN dbo.Master_Division DV
        ON DV.IDDivision = D.IDDivision
    Left JOIN dbo.Master_User U ON D.E_ById = U.IDUser
    WHERE
        D.IsDeleted = 0
        AND D.AssignedTdrId = @IDTDR

    ORDER BY
        D.E_Date DESC;
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Select_ForUser]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Select_ForUser]
(
    @IDUser INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        D.IDDRS ,
        D.SlipNo,
        D.SlipDate,
        D.Purpose,
        D.DRSType,
        D.DeliveryDate,

        DV.DivisionName,

        D.RMSStatus,
        D.TDRStatus,
        D.DRSStatus,

        CASE
            WHEN D.DRSStatus IN ('SENT_BACK_RMS', 'SENT_BACK_TDR')
                THEN CAST(1 AS BIT)
            ELSE CAST(0 AS BIT)
        END AS CanEdit,

        D.E_Date            AS EntryDate,
        D.IsEditable

    FROM dbo.Transaction_DRS D
    INNER JOIN dbo.Master_Division DV
        ON DV.IDDivision = D.IDDivision

    WHERE
        D.IsDeleted = 0
        AND D.E_ById = @IDUser

    ORDER BY
        D.E_Date DESC;
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_SelectById]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Transaction_DRS_SelectById]
(
    @IDDRS  INT
)
AS
BEGIN
    SET NOCOUNT ON;

    /* ===============================
       SENT BACK INFO (LATEST)
    =============================== */
    DECLARE
        @SentBackStage   NVARCHAR(10),
        @SentBackByName  NVARCHAR(150),
        @SentBackRemarks NVARCHAR(300),
        @SentBackOn      DATETIME;

    SELECT TOP 1
        @SentBackStage   = L.ApprovalStage,
        @SentBackByName  = L.ActionByName,
        @SentBackRemarks = L.Remarks,
        @SentBackOn      = L.ActionOn
    FROM dbo.Transaction_DRS_ApprovalLog L
    WHERE L.IDDRS = @IDDRS
      AND L.ApprovalAction = 'SEND_BACK'
    ORDER BY L.ActionOn DESC;

    /* ===============================
       1) DRS HEADER + SENT BACK INFO
    =============================== */
    SELECT
        D.IDDRS,
        D.SlipNo,
        D.IDDivision,
        MD.DivisionName,
        D.SlipDate,
        D.Purpose,
        D.DRSType,
        D.DeliveryDate,
        D.RMSStatus,
        D.TDRStatus,
        D.DRSStatus,
        D.IsEditable,

        -- SENT BACK DETAILS (NULL if not applicable)
        @SentBackStage   AS SentBackStage,
        @SentBackByName  AS SentBackByName,
        @SentBackRemarks AS SentBackRemarks,
        @SentBackOn      AS SentBackOn,

        D.E_Date,
        D.E_By,
        D.E_ById,
        U.Mobile AS 'DRSCreateByMobileNo'
    FROM dbo.Transaction_DRS D
    LEFT JOIN dbo.Master_Division MD
        ON MD.IDDivision = D.IDDivision
    LEFT JOIN dbo.Master_User U 
        ON D.E_ById = U.IDUser
    WHERE D.IDDRS = @IDDRS
      AND D.IsDeleted = 0;

    /* ===============================
       2) DRS ITEMS
    =============================== */
    SELECT
        I.IDDRSItem,
        I.IDDRS,
        I.Size,
        I.Description,
        I.Requirement,
        I.Material,
        I.ItemStatus,
        I.RejectReason
    FROM dbo.Transaction_DRS_Item I
    WHERE I.IDDRS = @IDDRS
    ORDER BY I.IDDRSItem;

    /* ===============================
       3) DRS ATTACHMENTS
    =============================== */
    SELECT
        A.IDAttachment,
        A.IDDRS,
        A.FileName,
        A.FilePath,
        A.ContentType,
        A.UploadedOn,
        A.UploadedByID,
        A.UploadedByName
    FROM dbo.Transaction_DRS_Attachment A
    WHERE A.IDDRS = @IDDRS
    ORDER BY A.IDAttachment;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_SelectById_WithProgressNTask]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_SelectById_WithProgressNTask]
(
    @IDDRS INT
)
AS
BEGIN
    SET NOCOUNT ON;

    /* ===============================
       1) DRS HEADER (HOD VIEW)
    =============================== */
    SELECT
        D.IDDRS,
        D.SlipNo,
        D.IDDivision,
        MD.DivisionName,
        D.SlipDate,
        D.Purpose,
        D.DRSType,
        D.DeliveryDate,

        D.RMSStatus,
        D.TDRStatus,
        D.DRSStatus,
        D.IsEditable,

        D.IsCreatedByHod,
        D.IsCreatedByUser,
        D.CreatedByRoleName,

        D.E_Date,
        D.E_By,
        D.E_ById
    FROM dbo.Transaction_DRS D
    LEFT JOIN dbo.Master_Division MD
        ON MD.IDDivision = D.IDDivision
    WHERE D.IDDRS = @IDDRS
      AND D.IsDeleted = 0;


    /* ===============================
   2) DRS ITEMS + TASK SUMMARY + ACTION FLAGS
    =============================== */
    SELECT
    I.IDDRSItem,
    I.IDDRS,
    I.Size,
    I.Description,
    I.Requirement,
    I.Material,
    I.ItemStatus,
    I.RejectReason,

    /* TASK COUNTS */
    COUNT(T.IDTask) AS TotalTasks,

    SUM(CASE WHEN T.CompletedOn IS NOT NULL THEN 1 ELSE 0 END) AS CompletedTasks,

    /* PROGRESS % */
    CASE 
        WHEN COUNT(T.IDTask) = 0 THEN 0
        ELSE CAST(
            (SUM(CASE WHEN T.CompletedOn IS NOT NULL THEN 1 ELSE 0 END) * 100.0)
            / COUNT(T.IDTask)
            AS INT
        )
    END AS ProgressPercent,

    /* ===============================
       ACTION / UI FLAGS
    =============================== */

    /* Any task accepted / started / completed */
    CASE 
        WHEN EXISTS (
            SELECT 1 FROM dbo.Transaction_DRS_Task TT
            WHERE TT.IDDRSItem = I.IDDRSItem
              AND (
                    TT.AcceptedOn IS NOT NULL
                 OR TT.StartedOn  IS NOT NULL
                 OR TT.CompletedOn IS NOT NULL
              )
        ) THEN 1 ELSE 0
    END AS IsItemLocked,

    /* Reject allowed ONLY if ALL tasks are pending */
    CASE 
        WHEN EXISTS (
            SELECT 1 FROM dbo.Transaction_DRS_Task TT
            WHERE TT.IDDRSItem = I.IDDRSItem
              AND (
                    TT.AcceptedOn IS NOT NULL
                 OR TT.StartedOn  IS NOT NULL
                 OR TT.CompletedOn IS NOT NULL
              )
        ) THEN 0 ELSE 1
    END AS CanRejectItem,

    CASE 
    WHEN EXISTS (
        SELECT 1
        FROM dbo.Transaction_DRS_Task TT
        WHERE TT.IDDRSItem = I.IDDRSItem
          AND TT.AcceptedOn IS NULL
          AND TT.StartedOn  IS NULL
          AND TT.CompletedOn IS NULL
    )
    THEN 1 ELSE 0
    END AS CanReAssignItem,

    /* Helper flags (optional but gold) */
    CASE 
        WHEN EXISTS (
            SELECT 1 FROM dbo.Transaction_DRS_Task TT
            WHERE TT.IDDRSItem = I.IDDRSItem
              AND TT.StartedOn IS NOT NULL
              AND TT.CompletedOn IS NULL
        ) THEN 1 ELSE 0
    END AS HasAnyTaskInProgress,

    CASE 
        WHEN EXISTS (
            SELECT 1 FROM dbo.Transaction_DRS_Task TT
            WHERE TT.IDDRSItem = I.IDDRSItem
              AND TT.CompletedOn IS NOT NULL
        ) THEN 1 ELSE 0
    END AS HasAnyTaskCompleted,

    CASE 
    WHEN COUNT(T.IDTask) > 0 
     AND SUM(CASE WHEN T.TaskStatus = 'Completed' THEN 1 ELSE 0 END) = COUNT(T.IDTask)
    THEN 1
    ELSE 0
    END AS CanApproveItem
    ,I.RejectReason


    FROM dbo.Transaction_DRS_Item I
    LEFT JOIN dbo.Transaction_DRS_Task T
        ON T.IDDRSItem = I.IDDRSItem
    WHERE I.IDDRS = @IDDRS
    GROUP BY
        I.IDDRSItem,
        I.IDDRS,
        I.Size,
        I.Description,
        I.Requirement,
        I.Material,
        I.ItemStatus,
        I.RejectReason
    ORDER BY I.IDDRSItem;



    /* ===============================
       3) DRS ATTACHMENTS (UNCHANGED)
    =============================== */
    SELECT
        A.IDAttachment,
        A.IDDRS,
        A.FileName,
        A.FilePath,
        A.ContentType,
        A.UploadedOn,
        A.UploadedByID,
        A.UploadedByName
    FROM dbo.Transaction_DRS_Attachment A
    WHERE A.IDDRS = @IDDRS
    ORDER BY A.IDAttachment;


    /* ===============================
       4) DESIGNERS PER ITEM
       (FOR AVATAR DISPLAY)
    =============================== */
    SELECT DISTINCT
        T.IDDRSItem,
        T.AssignedToID,
        T.AssignedToName
    FROM dbo.Transaction_DRS_Task T
    INNER JOIN dbo.Transaction_DRS_Item I
        ON I.IDDRSItem = T.IDDRSItem
    WHERE I.IDDRS = @IDDRS
      AND T.AssignedToID IS NOT NULL
    ORDER BY T.IDDRSItem, T.AssignedToName;

END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Task_Accept]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Transaction_DRS_Task_Accept]
(
    @IDTask INT
)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @DependsOnTaskID INT;
    DECLARE @DependsOnTaskName NVARCHAR(150);
    DECLARE @SLATargetHours INT;

    /* ===============================
       FETCH TASK DETAILS
    ===============================*/
    SELECT
        @DependsOnTaskID = DependsOnTaskID,
        @SLATargetHours = SLATargetHours
    FROM dbo.Transaction_DRS_Task
    WHERE IDTask = @IDTask;

    /* ===============================
       VALIDATION
    ===============================*/
    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Transaction_DRS_Task
        WHERE IDTask = @IDTask
          AND TaskStatus = 'Assigned'
    )
    BEGIN
        SELECT
            Result = -1,
            Message = 'This task cannot be accepted at the current stage.';
        RETURN;
    END

    /* ===============================
       DEPENDENCY CHECK
    ===============================*/
    IF (@DependsOnTaskID IS NOT NULL)
    BEGIN
        SELECT @DependsOnTaskName = TaskTitle
        FROM dbo.Transaction_DRS_Task
        WHERE IDTask = @DependsOnTaskID;

        IF NOT EXISTS (
            SELECT 1
            FROM dbo.Transaction_DRS_Task
            WHERE IDTask = @DependsOnTaskID
              AND TaskStatus = 'Completed'
        )
        BEGIN
            SELECT
                Result = -1,
                Message = CONCAT(
                    'This task can’t be started yet. Please complete “',
                    ISNULL(@DependsOnTaskName, 'the previous task'),
                    '” first.'
                );
            RETURN;
        END
    END

    /* ===============================
       ACCEPT + START TASK (SLA STARTS HERE)
    ===============================*/
    UPDATE dbo.Transaction_DRS_Task
    SET
        TaskStatus = 'In_Progress',
        AcceptedOn = GETDATE(),
        StartedOn = GETDATE(),
        SLAExpectedEndTime =
            DATEADD(HOUR, ISNULL(@SLATargetHours, 0), GETDATE()),
        SLAStatus = 'IN_PROGRESS'
    WHERE IDTask = @IDTask;

    SELECT
        Result = 1,
        Message = 'Task accepted and work started successfully.';
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Task_Complete]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Transaction_DRS_Task_Complete]
(
    @IDTask INT
)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @Now DATETIME = GETDATE();
    DECLARE @ExpectedEnd DATETIME;
    DECLARE @StartedOn DATETIME;

    /* ===============================
       FETCH TASK DATA
    ===============================*/
    SELECT
        @ExpectedEnd = SLAExpectedEndTime,
        @StartedOn = StartedOn
    FROM dbo.Transaction_DRS_Task
    WHERE IDTask = @IDTask;

    IF (@StartedOn IS NULL)
    BEGIN
        SELECT 
            Result = -1,
            Message = 'Task has not been started or does not exist.';
        RETURN;
    END

    /* ===============================
       COMPLETE TASK
    ===============================*/
    UPDATE dbo.Transaction_DRS_Task
    SET
        TaskStatus = 'Completed',
        CompletedOn = @Now,
        IsComplete = 1,
        ActualHoursSpent =
            ROUND(DATEDIFF(MINUTE, @StartedOn, @Now) / 60.0, 2),
        SLAStatus =
            CASE
                WHEN @ExpectedEnd IS NULL THEN NULL
                WHEN @Now <= @ExpectedEnd THEN 'COMPLETED_ON_TIME'
                ELSE 'COMPLETED_LATE'
            END
    WHERE IDTask = @IDTask
      AND TaskStatus = 'In_Progress'
      AND CompletedOn IS NULL;

    IF (@@ROWCOUNT = 0)
    BEGIN
        SELECT 
            Result = -1,
            Message = 'Task cannot be completed in its current state.';
        RETURN;
    END

    SELECT
        Result = 1,
        Message = 'Task completed successfully.';
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Task_Save]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Transaction_DRS_Task_Save]
(
    @IDDRSItem        INT,
    @AssignedByID     INT,
    @AssignedByName   NVARCHAR(150),
    @TaskList         dbo.TVP_DRS_Task_Save READONLY
)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @NewTaskCount INT = 0;

    BEGIN TRY
        BEGIN TRAN;

        DECLARE @LastTaskID INT;

        SELECT TOP 1 @LastTaskID = IDTask
        FROM dbo.Transaction_DRS_Task
        WHERE IDDRSItem = @IDDRSItem
        ORDER BY IDTask DESC;

        DECLARE @NewTasks TABLE (IDTask INT);

        INSERT INTO dbo.Transaction_DRS_Task
        (
            IDDRSItem,
            TaskTitle,
            TaskDescription,
            DeliveryDateByHod,
            SLATargetHours,

            AssignedToID,
            AssignedToName,
            AssignedByID,
            AssignedByName,
            AssignedOn,

            DependsOnTaskID,
            TaskStatus,

            AcceptedOn,
            StartedOn,
            CompletedOn,
            IsComplete,

            SLAExpectedEndTime,
            SLAStatus,

            E_Date,
            E_By
        )
        OUTPUT INSERTED.IDTask INTO @NewTasks
        SELECT
            @IDDRSItem,
            T.TaskTitle,
            T.TaskDescription,
            T.DeliveryDateByHod,
            T.SLATargetHours,

            T.AssignedToID,
            T.AssignedToName,
            @AssignedByID,
            @AssignedByName,
            GETDATE(),

            NULL,
            'Assigned',

            NULL,
            NULL,
            NULL,
            0,

            NULL,
            NULL,

            GETDATE(),
            @AssignedByName
        FROM @TaskList T
        WHERE ISNULL(T.IDTask, 0) = 0;

        SET @NewTaskCount = @@ROWCOUNT;

        ;WITH Seq AS
        (
            SELECT
                IDTask,
                ROW_NUMBER() OVER (ORDER BY IDTask) AS RN
            FROM @NewTasks
        )
        UPDATE T
        SET DependsOnTaskID =
            CASE
                WHEN S.RN = 1 THEN @LastTaskID
                ELSE P.IDTask
            END
        FROM dbo.Transaction_DRS_Task T
        INNER JOIN Seq S ON T.IDTask = S.IDTask
        LEFT JOIN Seq P ON S.RN = P.RN + 1;

        DECLARE @Reassign TABLE
        (
            IDTask INT,
            IDDRSItem INT,
            StartedOn DATETIME NULL,
            OldAssignedToID INT NULL,
            OldAssignedToName NVARCHAR(150) NULL,
            NewAssignedToID INT NULL,
            NewAssignedToName NVARCHAR(150) NULL
        );

        UPDATE X
        SET
            X.TaskTitle         = T.TaskTitle,
            X.TaskDescription   = T.TaskDescription,
            X.DeliveryDateByHod = T.DeliveryDateByHod,

            X.SLATargetHours    = T.SLATargetHours,

            X.AssignedToID      = T.AssignedToID,
            X.AssignedToName    = T.AssignedToName,

            X.AssignedByID      = CASE WHEN ISNULL(X.AssignedToID, 0) <> ISNULL(T.AssignedToID, 0) THEN @AssignedByID   ELSE X.AssignedByID   END,
            X.AssignedByName    = CASE WHEN ISNULL(X.AssignedToID, 0) <> ISNULL(T.AssignedToID, 0) THEN @AssignedByName ELSE X.AssignedByName END,
            X.AssignedOn        = CASE WHEN ISNULL(X.AssignedToID, 0) <> ISNULL(T.AssignedToID, 0) THEN GETDATE()       ELSE X.AssignedOn     END,

            X.TaskStatus        = CASE
                                    WHEN X.CompletedOn IS NOT NULL THEN X.TaskStatus
                                    WHEN X.StartedOn   IS NOT NULL THEN X.TaskStatus
                                    WHEN X.AcceptedOn  IS NOT NULL THEN X.TaskStatus
                                    ELSE 'Assigned'
                                  END,

            X.SLAExpectedEndTime = CASE
                                     WHEN X.StartedOn IS NOT NULL
                                          AND (X.SLAExpectedEndTime IS NULL OR ISNULL(X.SLATargetHours,0) <> ISNULL(T.SLATargetHours,0))
                                     THEN DATEADD(HOUR, ISNULL(T.SLATargetHours,0), X.StartedOn)
                                     ELSE X.SLAExpectedEndTime
                                   END,

            X.E_Date            = GETDATE(),
            X.E_By              = @AssignedByName
        OUTPUT
            deleted.IDTask,
            deleted.IDDRSItem,
            deleted.StartedOn,
            deleted.AssignedToID,
            deleted.AssignedToName,
            inserted.AssignedToID,
            inserted.AssignedToName
        INTO @Reassign
        (
            IDTask,
            IDDRSItem,
            StartedOn,
            OldAssignedToID,
            OldAssignedToName,
            NewAssignedToID,
            NewAssignedToName
        )
        FROM dbo.Transaction_DRS_Task X
        INNER JOIN @TaskList T ON X.IDTask = T.IDTask
        WHERE T.IDTask > 0
          AND X.IDDRSItem = @IDDRSItem
          AND X.CompletedOn IS NULL;

        INSERT INTO dbo.Transaction_DRS_Task_ReAssignLog
        (
            IDTask,
            IDDRSItem,
            OldAssignedToID,
            OldAssignedToName,
            NewAssignedToID,
            NewAssignedToName,
            ReAssignedByID,
            ReAssignedByName,
            ReAssignReason,
            ReAssignedOn
        )
        SELECT
            R.IDTask,
            R.IDDRSItem,
            R.OldAssignedToID,
            R.OldAssignedToName,
            R.NewAssignedToID,
            R.NewAssignedToName,
            @AssignedByID,
            @AssignedByName,
            NULL,
            GETDATE()
        FROM @Reassign R
        WHERE ISNULL(R.OldAssignedToID, 0) <> ISNULL(R.NewAssignedToID, 0) AND R.StartedOn IS NOT NULL;

        UPDATE dbo.Transaction_DRS_Item
            SET
                ItemStatus = 'TASK_ASSIGNED',
                U_Date = GETDATE(),
                U_By = @AssignedByName
            WHERE IDDRSItem = @IDDRSItem
              AND ItemStatus = 'NEW';

        --UPDATE D
        --SET
        --    D.DRSStatus = CASE WHEN D.DRSStatus IN ('TDR_APPROVED', 'DESIGN_TASK_ASSIGNED') THEN 'DESIGN_TASK_ASSIGNED' ELSE D.DRSStatus END,
        --    D.U_Date = GETDATE(),
        --    D.U_By = @AssignedByName
        --FROM dbo.Transaction_DRS D
        --INNER JOIN dbo.Transaction_DRS_Item I
        --    ON D.IDDRS = I.IDDRS
        --WHERE I.IDDRSItem = @IDDRSItem;

        COMMIT;

        SELECT
            1 AS Result,
            'Tasks saved successfully.' AS Message,
            @NewTaskCount AS NewId,
            NULL AS RefNo,
            NULL AS ErrorCode,
            NULL AS Extra;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;

        SELECT
            -1 AS Result,
            ERROR_MESSAGE() AS Message,
            NULL AS NewId,
            NULL AS RefNo,
            ERROR_NUMBER() AS ErrorCode,
            NULL AS Extra;
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Task_Save_old]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Task_Save_old]
(
    @IDDRSItem        INT,
    @AssignedByID     INT,
    @AssignedByName   NVARCHAR(150),
    @TaskList         dbo.TVP_DRS_Task_Save READONLY
)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @NewTaskCount INT = 0;

    BEGIN TRY
        BEGIN TRAN;

        DECLARE @LastTaskID INT;

        /* =====================================
           Get last task for auto dependency
        ====================================== */
        SELECT TOP 1 @LastTaskID = IDTask
        FROM dbo.Transaction_DRS_Task
        WHERE IDDRSItem = @IDDRSItem
        ORDER BY IDTask DESC;


        /* =====================================
           Insert new tasks
        ====================================== */
        DECLARE @NewTasks TABLE (IDTask INT);

        INSERT INTO dbo.Transaction_DRS_Task
        (
            IDDRSItem,
            TaskTitle,
            TaskDescription,

            AssignedToID,
            AssignedToName,
            AssignedByID,
            AssignedByName,
            AssignedOn,

            SLATargetHours,
            DeliveryDateByHod,
            DependsOnTaskID,

            TaskStatus,
            E_Date,
            E_By
        )
        OUTPUT INSERTED.IDTask INTO @NewTasks
        SELECT
            @IDDRSItem,
            T.TaskTitle,
            T.TaskDescription,

            T.AssignedToID,
            T.AssignedToName,
            @AssignedByID,
            @AssignedByName,
            GETDATE(),

            T.SLATargetHours,
            T.DeliveryDateByHod,
            NULL,                  -- temp, auto-set below

            'Assigned',
            GETDATE(),
            @AssignedByName
        FROM @TaskList T
        WHERE ISNULL(T.IDTask, 0) = 0;

        SET @NewTaskCount = @@ROWCOUNT;


        /* =====================================
           Auto dependency linking
        ====================================== */
        ;WITH Seq AS
        (
            SELECT
                IDTask,
                ROW_NUMBER() OVER (ORDER BY IDTask) AS RN
            FROM @NewTasks
        )
        UPDATE T
        SET DependsOnTaskID =
            CASE
                WHEN S.RN = 1 THEN @LastTaskID
                ELSE P.IDTask
            END
        FROM dbo.Transaction_DRS_Task T
        INNER JOIN Seq S ON T.IDTask = S.IDTask
        LEFT JOIN Seq P ON S.RN = P.RN + 1;


        /* =====================================
           Update existing tasks (safe)
        ====================================== */
        UPDATE X
        SET
            X.TaskTitle          = T.TaskTitle,
            X.TaskDescription    = T.TaskDescription,
            X.AssignedToID       = T.AssignedToID,
            X.AssignedToName     = T.AssignedToName,
            X.SLATargetHours     = T.SLATargetHours,
            X.DeliveryDateByHod  = T.DeliveryDateByHod,

            X.AssignedByID       = @AssignedByID,
            X.AssignedByName     = @AssignedByName,
            X.AssignedOn         = GETDATE(),

            X.TaskStatus         = 'Assigned',
            X.AcceptedOn         = NULL,
            X.StartedOn          = NULL,
            X.SLAExpectedEndTime = NULL,
            X.SLAStatus          = NULL,

            X.E_Date             = GETDATE(),
            X.E_By               = @AssignedByName
        FROM dbo.Transaction_DRS_Task X
        INNER JOIN @TaskList T ON X.IDTask = T.IDTask
        WHERE T.IDTask > 0
          AND X.TaskStatus = 'Assigned';

        /* =====================================
           Update ITEM status (Design task planned)
        ====================================== */
        UPDATE dbo.Transaction_DRS_Item
        SET
            ItemStatus = 'TASK_ASSIGNED',
            U_Date = GETDATE(),
            U_By = @AssignedByName
        WHERE IDDRSItem = @IDDRSItem
          AND ItemStatus IN ('NEW', 'TASK_ASSIGNED');


        /* =====================================
           Update MAIN DRS status (if not already in progress)
        ====================================== */
        UPDATE D
        SET
            D.DRSStatus = 'DESIGN_TASK_ASSIGNED',
            D.U_Date = GETDATE(),
            D.U_By = @AssignedByName
        FROM dbo.Transaction_DRS D
        INNER JOIN dbo.Transaction_DRS_Item I
            ON D.IDDRS = I.IDDRS
        WHERE I.IDDRSItem = @IDDRSItem
          AND D.DRSStatus IN ('TDR_APPROVED', 'DESIGN_TASK_ASSIGNED');


        COMMIT;

        /* =====================================
           SUCCESS RESULT (SaveResult)
        ====================================== */
        SELECT
            1                AS Result,
            'Tasks saved successfully.' AS Message,
            @NewTaskCount    AS NewId,
            NULL             AS RefNo,
            NULL             AS ErrorCode,
            NULL             AS Extra;

    END TRY
    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK;

        SELECT
            -1                           AS Result,
            ERROR_MESSAGE()              AS Message,
            NULL                         AS NewId,
            NULL                         AS RefNo,
            ERROR_NUMBER()               AS ErrorCode,
            NULL                         AS Extra;
    END CATCH
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Task_SelectByDesigner]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Task_SelectByDesigner]
(
    @DesignerID INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        -- DRS
        D.IDDRS,
        D.SlipNo,
        D.SlipDate,
        MD.DivisionName,

        -- Item
        I.IDDRSItem,
        I.Description AS ItemDescription,
        I.Size as 'ItemSize',
        I.Material as 'ItemMaterial',
        I.Requirement as 'ItemRequirement',
        I.FinalStatus AS ItemStatus,

        -- Task
        T.IDTask,
        T.TaskTitle,
        T.TaskDescription,
        T.TaskStatus,

        T.DeliveryDateByHod,

        T.StartedOn,
        T.CompletedOn,

        T.SLATargetHours,
        T.SLAExpectedEndTime,
        T.SLAStatus,

        T.DependsOnTaskID,

        -- 🔥 CAN START LOGIC
        CASE
            WHEN T.TaskStatus = 'Assigned'
             AND (
                    T.DependsOnTaskID IS NULL
                    OR EXISTS
                    (
                        SELECT 1
                        FROM dbo.Transaction_DRS_Task P
                        WHERE P.IDTask = T.DependsOnTaskID
                          AND P.TaskStatus = 'Completed'
                    )
                )
            THEN CAST(1 AS BIT)
            ELSE CAST(0 AS BIT)
        END AS CanStart,
        U.FullName as 'DrsCreatedBy',
        T.AcceptedOn,
        H.Mobile as 'AssignedByMobileNo'

    FROM dbo.Transaction_DRS_Task T
    INNER JOIN dbo.Transaction_DRS_Item I
        ON T.IDDRSItem = I.IDDRSItem
    INNER JOIN dbo.Transaction_DRS D
        ON I.IDDRS = D.IDDRS
    Left JOIN dbo.Master_Division MD 
        ON D.IDDivision = MD.IDDivision
    Inner join dbo.Master_User U ON D.E_ById = U.IDUser
    Inner join dbo.Master_User H ON T.AssignedByID = H.IDUser
    WHERE T.AssignedToID = @DesignerID

    ORDER BY
        D.IDDRS DESC,
        I.IDDRSItem,
        T.IDTask;
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Task_SelectByItem]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_Task_SelectByItem]
(
    @IDDRSItem INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        T.IDTask,
        T.IDDRSItem,

        T.TaskTitle,
        T.TaskDescription,

        T.AssignedToID,
        T.AssignedToName,

        T.DeliveryDateByHod,

        T.TaskStatus,
        T.DependsOnTaskID,

        T.StartedOn,
        T.CompletedOn,

        T.SLATargetHours,
        T.SLAExpectedEndTime,
        T.SLAStatus,

        T.ActualHoursSpent
    FROM dbo.Transaction_DRS_Task T
    WHERE T.IDDRSItem = @IDDRSItem
    ORDER BY T.IDTask;
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_Task_SelectByItem_WithSLA]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Transaction_DRS_Task_SelectByItem_WithSLA]
(
    @IDDRSItem INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        T.IDTask,
        T.IDDRSItem,

        -- Task Info
        T.TaskTitle,
        T.TaskDescription,
        T.TaskStatus,
        T.IsComplete,

        -- Assignment
        T.AssignedToID,
        T.AssignedToName,
        T.AssignedByID,
        T.AssignedByName,
        T.AssignedOn,

        -- Dates
        T.AcceptedOn,
        T.StartedOn,
        T.CompletedOn,
        T.DeliveryDateByHod,

        -- SLA Config
        T.SLATargetHours,

        -- SLA Expected End
        SLAExpectedEndTime =
            CASE
                WHEN T.StartedOn IS NOT NULL
                THEN DATEADD(HOUR, ISNULL(T.SLATargetHours,0), T.StartedOn)
                ELSE NULL
            END,

        -- Actual Hours
        ActualHoursSpent =
            CASE
                WHEN T.StartedOn IS NULL THEN NULL
                WHEN T.CompletedOn IS NOT NULL
                    THEN DATEDIFF(MINUTE, T.StartedOn, T.CompletedOn) / 60.0
                ELSE
                    DATEDIFF(MINUTE, T.StartedOn, GETDATE()) / 60.0
            END,

        -- SLA Status
        SLAStatus =
            CASE
                -- Not started
                WHEN T.StartedOn IS NULL
                    THEN 'PENDING'

                -- In progress, before or on due date
                WHEN T.CompletedOn IS NULL
                     AND T.DeliveryDateByHod IS NOT NULL
                     AND CAST(GETDATE() AS DATE) <= CAST(T.DeliveryDateByHod AS DATE)
                    THEN 'ON_TRACK'

                -- In progress, overdue
                WHEN T.CompletedOn IS NULL
                     AND T.DeliveryDateByHod IS NOT NULL
                     AND CAST(GETDATE() AS DATE) > CAST(T.DeliveryDateByHod AS DATE)
                    THEN 'BREACHED'

                -- Completed on or before due date
                WHEN T.CompletedOn IS NOT NULL
                     AND T.DeliveryDateByHod IS NOT NULL
                     AND CAST(T.CompletedOn AS DATE) <= CAST(T.DeliveryDateByHod AS DATE)
                    THEN 'COMPLETED_ON_TIME'

                -- Completed late
                WHEN T.CompletedOn IS NOT NULL
                     AND T.DeliveryDateByHod IS NOT NULL
                     AND CAST(T.CompletedOn AS DATE) > CAST(T.DeliveryDateByHod AS DATE)
                    THEN 'COMPLETED_LATE'

                ELSE 'PENDING'
            END,


        T.DependsOnTaskID,
        T.E_Date,
        T.E_By

    FROM dbo.Transaction_DRS_Task T
    WHERE T.IDDRSItem = @IDDRSItem
    ORDER BY
        COALESCE(T.DependsOnTaskID, T.IDTask),
        T.IDTask;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_TaskDailyLog_Save]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Transaction_DRS_TaskDailyLog_Save]
(
    @IDTask          INT,
    @IDDesigner      INT,
    @LogDate         DATE,
    @WorkDescription NVARCHAR(MAX),
    @HoursSpent      DECIMAL(5,2) = NULL
)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    -- Validate task is started and not completed
    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Transaction_DRS_Task
        WHERE IDTask = @IDTask
          AND StartedOn IS NOT NULL
          AND CompletedOn IS NULL
    )
    BEGIN
        SELECT Result = -1,
               Message = 'Daily log allowed only for active (started) tasks.';
        RETURN;
    END
    

    -- Insert or update same-day log
    IF EXISTS (
        SELECT 1
        FROM dbo.Transaction_DRS_TaskDailyLog
        WHERE IDTask = @IDTask
          AND LogDate = @LogDate
    )
    BEGIN
        UPDATE dbo.Transaction_DRS_TaskDailyLog
        SET
            WorkDescription = @WorkDescription,
            HoursSpent = @HoursSpent
        WHERE IDTask = @IDTask
          AND LogDate = @LogDate

        SELECT Result = 1, Message = 'Daily log updated successfully.';
    END
    ELSE
    BEGIN
        INSERT INTO dbo.Transaction_DRS_TaskDailyLog
        (
            IDTask, IDDesigner, LogDate,
            WorkDescription, HoursSpent,
            CreatedBy
        )
        VALUES
        (
            @IDTask, @IDDesigner, @LogDate,
            @WorkDescription, @HoursSpent,
            @IDDesigner
        );

        SELECT Result = 1, Message = 'Daily log added successfully.';
    END
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_TaskDailyLog_SelectByDrsItem]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Transaction_DRS_TaskDailyLog_SelectByDrsItem]
(
    @IDDRSItem INT
)
AS
BEGIN
    SET NOCOUNT ON;

    /*
        HOD OFF-CANVAS VIEW
        Item → Tasks → Daily Logs
    */

    SELECT
        -- Task Info
        T.IDTask,
        T.TaskTitle,
        T.TaskStatus,
        T.DeliveryDateByHod,
        T.StartedOn,
        T.CompletedOn,

        -- SLA (already corrected logic)
        SLAStatus =
            CASE
                WHEN T.StartedOn IS NULL
                    THEN 'PENDING'

                WHEN T.CompletedOn IS NULL
                     AND CAST(GETDATE() AS DATE) <= CAST(T.DeliveryDateByHod AS DATE)
                    THEN 'ON_TRACK'

                WHEN T.CompletedOn IS NULL
                     AND CAST(GETDATE() AS DATE) > CAST(T.DeliveryDateByHod AS DATE)
                    THEN 'BREACHED'

                WHEN T.CompletedOn IS NOT NULL
                     AND CAST(T.CompletedOn AS DATE) <= CAST(T.DeliveryDateByHod AS DATE)
                    THEN 'COMPLETED_ON_TIME'

                WHEN T.CompletedOn IS NOT NULL
                     AND CAST(T.CompletedOn AS DATE) > CAST(T.DeliveryDateByHod AS DATE)
                    THEN 'COMPLETED_LATE'

                ELSE 'PENDING'
            END,

        -- Daily Log Info
        DL.IDTaskDailyLog,
        DL.LogDate,
        DL.HoursSpent,
        DL.WorkDescription,
        DL.CreatedOn,
        DL.CreatedBy,
        U.FullName as 'DesignerName'

    FROM dbo.Transaction_DRS_TaskDailyLog DL
    INNER JOIN Transaction_DRS_Task T  ON T.IDTask = DL.IDTask
    Left join dbo.Master_User U on T.AssignedToID = U.IDUser

    WHERE T.IDDRSItem = @IDDRSItem

    ORDER BY
        T.IDTask,
        DL.LogDate DESC,
        DL.CreatedOn DESC;
END;
GO
/****** Object:  StoredProcedure [dbo].[usp_Transaction_DRS_TaskDailyLog_SelectByTask]    Script Date: 12-02-2026 10:54:34 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_Transaction_DRS_TaskDailyLog_SelectByTask]
(
    @IDTask INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        dl.IDTaskDailyLog,
        dl.IDTask,
        dl.LogDate,
        dl.WorkDescription,
        dl.HoursSpent,
        dl.CreatedOn,

        u.FullName AS DesignerName

    FROM dbo.Transaction_DRS_TaskDailyLog dl
    INNER JOIN dbo.Master_User u
        ON dl.IDDesigner = u.IDUser

    WHERE dl.IDTask = @IDTask

    ORDER BY dl.LogDate DESC, dl.CreatedOn DESC;
END;
GO
