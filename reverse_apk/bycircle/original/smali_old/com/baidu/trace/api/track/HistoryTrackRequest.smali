.class public final Lcom/baidu/trace/api/track/HistoryTrackRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Ljava/lang/String;

.field private b:J

.field private c:J

.field private d:Z

.field private e:Lcom/baidu/trace/model/ProcessOption;

.field private f:Lcom/baidu/trace/api/track/SupplementMode;

.field private g:Lcom/baidu/trace/model/SortType;

.field private h:Lcom/baidu/trace/model/CoordType;

.field private i:I

.field private j:I

.field private k:D

.field private l:Lcom/baidu/trace/api/track/SupplementContent;

.field private m:Lcom/baidu/trace/api/track/Extensions;

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseRequest;-><init>()V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->d:Z
    sget-object v0, Lcom/baidu/trace/api/track/SupplementMode;->no_supplement:Lcom/baidu/trace/api/track/SupplementMode;
    iput-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    sget-object v0, Lcom/baidu/trace/model/SortType;->asc:Lcom/baidu/trace/model/SortType;
    iput-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->g:Lcom/baidu/trace/model/SortType;
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->h:Lcom/baidu/trace/model/CoordType;
    sget-object v0, Lcom/baidu/trace/api/track/SupplementContent;->only_distance:Lcom/baidu/trace/api/track/SupplementContent;
    iput-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->l:Lcom/baidu/trace/api/track/SupplementContent;
    sget-object v0, Lcom/baidu/trace/api/track/Extensions;->base:Lcom/baidu/trace/api/track/Extensions;
    iput-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->m:Lcom/baidu/trace/api/track/Extensions;
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    const/4 p1, 0
    iput-boolean p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->d:Z
    sget-object p1, Lcom/baidu/trace/api/track/SupplementMode;->no_supplement:Lcom/baidu/trace/api/track/SupplementMode;
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    sget-object p1, Lcom/baidu/trace/model/SortType;->asc:Lcom/baidu/trace/model/SortType;
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->g:Lcom/baidu/trace/model/SortType;
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->h:Lcom/baidu/trace/model/CoordType;
    sget-object p1, Lcom/baidu/trace/api/track/SupplementContent;->only_distance:Lcom/baidu/trace/api/track/SupplementContent;
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->l:Lcom/baidu/trace/api/track/SupplementContent;
    sget-object p1, Lcom/baidu/trace/api/track/Extensions;->base:Lcom/baidu/trace/api/track/Extensions;
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->m:Lcom/baidu/trace/api/track/Extensions;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;Lcom/baidu/trace/model/SortType;Lcom/baidu/trace/model/CoordType;II)V
  .registers 16
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;-><init>(IJLjava/lang/String;)V
    iput-wide p5, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->b:J
    iput-wide p7, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->c:J
    iput-boolean p9, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->d:Z
    iput-object p10, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    iput-object p11, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    iput-object p12, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->g:Lcom/baidu/trace/model/SortType;
    iput-object p13, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->h:Lcom/baidu/trace/model/CoordType;
    iput p14, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->i:I
    iput p15, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->j:I
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;Lcom/baidu/trace/model/SortType;Lcom/baidu/trace/model/CoordType;IID)V
  .registers 21
    move-object v0, p0
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;-><init>(IJLjava/lang/String;)V
    move-wide v1, p5
    iput-wide v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->b:J
    move-wide v1, p7
    iput-wide v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->c:J
    move v1, p9
    iput-boolean v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->d:Z
    move-object v1, p10
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    move-object v1, p11
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    move-object v1, p12
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->g:Lcom/baidu/trace/model/SortType;
    move-object/from16 v1, p13
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->h:Lcom/baidu/trace/model/CoordType;
    move/from16 v1, p14
    iput v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->i:I
    move/from16 v1, p15
    iput v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->j:I
    move-wide/from16 v1, p16
    iput-wide v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->k:D
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;Lcom/baidu/trace/model/SortType;Lcom/baidu/trace/model/CoordType;IIDLcom/baidu/trace/api/track/SupplementContent;)V
  .registers 22
    move-object v0, p0
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;-><init>(IJLjava/lang/String;)V
    move-wide v1, p5
    iput-wide v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->b:J
    move-wide v1, p7
    iput-wide v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->c:J
    move v1, p9
    iput-boolean v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->d:Z
    move-object v1, p10
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    move-object v1, p11
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    move-object v1, p12
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->g:Lcom/baidu/trace/model/SortType;
    move-object/from16 v1, p13
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->h:Lcom/baidu/trace/model/CoordType;
    move/from16 v1, p14
    iput v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->i:I
    move/from16 v1, p15
    iput v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->j:I
    move-wide/from16 v1, p16
    iput-wide v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->k:D
    move-object/from16 v1, p18
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->l:Lcom/baidu/trace/api/track/SupplementContent;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;Lcom/baidu/trace/model/SortType;Lcom/baidu/trace/model/CoordType;IIDLcom/baidu/trace/api/track/SupplementContent;Lcom/baidu/trace/api/track/Extensions;)V
  .registers 23
    move-object v0, p0
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;-><init>(IJLjava/lang/String;)V
    move-wide v1, p5
    iput-wide v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->b:J
    move-wide v1, p7
    iput-wide v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->c:J
    move v1, p9
    iput-boolean v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->d:Z
    move-object v1, p10
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    move-object v1, p11
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    move-object v1, p12
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->g:Lcom/baidu/trace/model/SortType;
    move-object/from16 v1, p13
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->h:Lcom/baidu/trace/model/CoordType;
    move/from16 v1, p14
    iput v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->i:I
    move/from16 v1, p15
    iput v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->j:I
    move-wide/from16 v1, p16
    iput-wide v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->k:D
    move-object/from16 v1, p18
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->l:Lcom/baidu/trace/api/track/SupplementContent;
    move-object/from16 v1, p19
    iput-object v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->m:Lcom/baidu/trace/api/track/Extensions;
    return-void
.end method

.method public final getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->h:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public final getEndTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->c:J
    return-wide v0
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getExtensions()Lcom/baidu/trace/api/track/Extensions;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->m:Lcom/baidu/trace/api/track/Extensions;
    return-object v0
.end method

.method public final getLowSpeedThreshold()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->k:D
    return-wide v0
.end method

.method public final getPageIndex()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->i:I
    return v0
.end method

.method public final getPageSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->j:I
    return v0
.end method

.method public final getProcessOption()Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    return-object v0
.end method

.method public final getSortType()Lcom/baidu/trace/model/SortType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->g:Lcom/baidu/trace/model/SortType;
    return-object v0
.end method

.method public final getStartTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->b:J
    return-wide v0
.end method

.method public final getSupplementContent()Lcom/baidu/trace/api/track/SupplementContent;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->l:Lcom/baidu/trace/api/track/SupplementContent;
    return-object v0
.end method

.method public final getSupplementMode()Lcom/baidu/trace/api/track/SupplementMode;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    return-object v0
.end method

.method public final isProcessed()Z
  .registers 2
    iget-boolean v0, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->d:Z
    return v0
.end method

.method public final setCoordTypeOutput(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->h:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final setEndTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->c:J
    return-void
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public final setExtensions(Lcom/baidu/trace/api/track/Extensions;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->m:Lcom/baidu/trace/api/track/Extensions;
    return-void
.end method

.method public final setLowSpeedThreshold(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->k:D
    return-void
.end method

.method public final setPageIndex(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->i:I
    return-void
.end method

.method public final setPageSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->j:I
    return-void
.end method

.method public final setProcessOption(Lcom/baidu/trace/model/ProcessOption;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    return-void
.end method

.method public final setProcessed(Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->d:Z
    return-void
.end method

.method public final setSortType(Lcom/baidu/trace/model/SortType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->g:Lcom/baidu/trace/model/SortType;
    return-void
.end method

.method public final setStartTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->b:J
    return-void
.end method

.method public final setSupplementContent(Lcom/baidu/trace/api/track/SupplementContent;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->l:Lcom/baidu/trace/api/track/SupplementContent;
    return-void
.end method

.method public final setSupplementMode(Lcom/baidu/trace/api/track/SupplementMode;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 22
    move-object/from16 v0, p0
    iget v1, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->tag:I
    iget-wide v2, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->serviceId:J
    iget-object v4, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->a:Ljava/lang/String;
    iget-wide v5, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->b:J
    iget-wide v7, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->c:J
    iget-boolean v9, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->d:Z
    iget-object v10, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    iget-object v11, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    iget-object v12, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->g:Lcom/baidu/trace/model/SortType;
    iget-object v13, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->h:Lcom/baidu/trace/model/CoordType;
    iget v14, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->i:I
    iget v15, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->j:I
    move/from16 v16, v14
    move/from16 v17, v15
    iget-wide v14, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->k:D
    move-wide/from16 v18, v14
    iget-object v14, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->l:Lcom/baidu/trace/api/track/SupplementContent;
    iget-object v15, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;->m:Lcom/baidu/trace/api/track/Extensions;
    new-instance v0, Ljava/lang/StringBuilder;
    move-object/from16 v20, v15
    const-string v15, "HistoryTrackRequest [tag="
    invoke-direct { v0, v15 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", serviceId="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", entityName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", startTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", endTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7, v8 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isProcessed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", processOption="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", supplementMode="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", sortType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", coordTypeOutput="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageIndex="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move/from16 v1, v16
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageSize="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move/from16 v1, v17
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "lowSpeedThreshold="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-wide/from16 v1, v18
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "supplementContent="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "extensions="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v20
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
