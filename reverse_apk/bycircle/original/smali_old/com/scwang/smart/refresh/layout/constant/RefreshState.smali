.class public final enum Lcom/scwang/smart/refresh/layout/constant/RefreshState;
.super Ljava/lang/Enum;
.source "RefreshState.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/scwang/smart/refresh/layout/constant/RefreshState;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum LoadFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum LoadReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum PullDownCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum PullDownToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum PullUpCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum PullUpToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum RefreshFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum RefreshReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum ReleaseToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum ReleaseToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum ReleaseToTwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum TwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum TwoLevelFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final static enum TwoLevelReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field public final isDragging:Z

.field public final isFinishing:Z

.field public final isFooter:Z

.field public final isHeader:Z

.field public final isOpening:Z

.field public final isReleaseToOpening:Z

.field public final isTwoLevel:Z

.method static constructor <clinit>()V
  .registers 50
  .line 8
    new-instance v10, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object v9, v10
    const/4 v7, 0
    const/4 v8, 0
    const-string v1, "None"
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    move-object v0, v10
    invoke-direct/range { v0 .. v8 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v10, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 9
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object v10, v0
    const/16 v18, 0
    const/16 v19, 0
    const-string v12, "PullDownToRefresh"
    const/4 v13, 1
    const/4 v14, 1
    const/4 v15, 1
    const/16 v16, 0
    const/16 v17, 0
    move-object v11, v0
    invoke-direct/range { v11 .. v19 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object v11, v0
    const/16 v27, 0
    const/16 v28, 0
    const-string v21, "PullUpToLoad"
    const/16 v22, 2
    const/16 v23, 2
    const/16 v24, 1
    const/16 v25, 0
    const/16 v26, 0
    move-object/from16 v20, v0
    invoke-direct/range { v20 .. v28 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 10
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object v12, v0
    const/16 v36, 0
    const/16 v37, 0
    const-string v30, "PullDownCanceled"
    const/16 v31, 3
    const/16 v32, 1
    const/16 v33, 0
    const/16 v34, 0
    const/16 v35, 0
    move-object/from16 v29, v0
    invoke-direct/range { v29 .. v37 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object v13, v0
    const/16 v21, 0
    const/16 v22, 0
    const-string v15, "PullUpCanceled"
    const/16 v16, 4
    const/16 v17, 2
    const/16 v20, 0
    move-object v14, v0
    invoke-direct/range { v14 .. v22 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 11
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object v14, v0
    const/16 v30, 0
    const/16 v31, 1
    const-string v24, "ReleaseToRefresh"
    const/16 v25, 5
    const/16 v26, 1
    const/16 v27, 1
    const/16 v29, 0
    move-object/from16 v23, v0
    invoke-direct/range { v23 .. v31 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object v15, v0
    const/16 v39, 0
    const/16 v40, 1
    const-string v33, "ReleaseToLoad"
    const/16 v34, 6
    const/16 v35, 2
    const/16 v36, 1
    const/16 v38, 0
    move-object/from16 v32, v0
    invoke-direct/range { v32 .. v40 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 12
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v16, v0
    const/16 v24, 1
    const/16 v25, 1
    const-string v18, "ReleaseToTwoLevel"
    const/16 v19, 7
    const/16 v20, 1
    const/16 v21, 1
    const/16 v23, 0
    move-object/from16 v17, v0
    invoke-direct/range { v17 .. v25 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToTwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v17, v0
    const/16 v33, 1
    const/16 v34, 0
    const-string v27, "TwoLevelReleased"
    const/16 v28, 8
    const/16 v29, 1
    const/16 v31, 0
    const/16 v32, 0
    move-object/from16 v26, v0
    invoke-direct/range { v26 .. v34 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->TwoLevelReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 13
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v18, v0
    const/16 v42, 0
    const/16 v43, 0
    const-string v36, "RefreshReleased"
    const/16 v37, 9
    const/16 v38, 1
    const/16 v40, 0
    const/16 v41, 0
    move-object/from16 v35, v0
    invoke-direct/range { v35 .. v43 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->RefreshReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v19, v0
    const/16 v27, 0
    const/16 v28, 0
    const-string v21, "LoadReleased"
    const/16 v22, 10
    const/16 v23, 2
    const/16 v24, 0
    const/16 v25, 0
    const/16 v26, 0
    move-object/from16 v20, v0
    invoke-direct/range { v20 .. v28 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 14
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v20, v0
    const/16 v36, 0
    const/16 v37, 0
    const-string v30, "Refreshing"
    const/16 v31, 11
    const/16 v32, 1
    const/16 v33, 0
    const/16 v34, 1
    const/16 v35, 0
    move-object/from16 v29, v0
    invoke-direct/range { v29 .. v37 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v21, v0
    const/16 v45, 0
    const/16 v46, 0
    const-string v39, "Loading"
    const/16 v40, 12
    const/16 v41, 2
    const/16 v43, 1
    const/16 v44, 0
    move-object/from16 v38, v0
    invoke-direct/range { v38 .. v46 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v22, v0
    const/16 v30, 1
    const/16 v31, 0
    const-string v24, "TwoLevel"
    const/16 v25, 13
    const/16 v26, 1
    const/16 v28, 1
    const/16 v29, 0
    move-object/from16 v23, v0
    invoke-direct/range { v23 .. v31 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->TwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 15
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v23, v0
    const/16 v39, 0
    const/16 v40, 0
    const-string v33, "RefreshFinish"
    const/16 v34, 14
    const/16 v35, 1
    const/16 v38, 1
    move-object/from16 v32, v0
    invoke-direct/range { v32 .. v40 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->RefreshFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v24, v0
    const/16 v48, 0
    const/16 v49, 0
    const-string v42, "LoadFinish"
    const/16 v43, 15
    const/16 v44, 2
    const/16 v47, 1
    move-object/from16 v41, v0
    invoke-direct/range { v41 .. v49 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-object/from16 v25, v0
    const/16 v33, 1
    const/16 v34, 0
    const-string v27, "TwoLevelFinish"
    const/16 v28, 16
    const/16 v29, 1
    const/16 v30, 0
    const/16 v32, 1
    move-object/from16 v26, v0
    invoke-direct/range { v26 .. v34 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;-><init>(Ljava/lang/String;IIZZZZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->TwoLevelFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 6
    filled-new-array/range { v9 .. v25 }, [Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-result-object v0
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->$VALUES:[Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIZZZZZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IZZZZZ)V"
    }
  .end annotation
  .registers 10
  .line 25
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    const/4 p1, 0
    const/4 p2, 1
    if-ne p3, p2, :L0
    move v0, p2
    goto :L1
  :L0
    move v0, p1
  :L1
  .line 26
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    const/4 v0, 2
    if-ne p3, v0, :L2
    move p1, p2
  :L2
  .line 27
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFooter:Z
  .line 28
    iput-boolean p4, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isDragging:Z
  .line 29
    iput-boolean p5, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isOpening:Z
  .line 30
    iput-boolean p6, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFinishing:Z
  .line 31
    iput-boolean p7, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isTwoLevel:Z
  .line 32
    iput-boolean p8, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isReleaseToOpening:Z
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .registers 2
  .line 6
    const-class v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    return-object p0
.end method

.method public static values()[Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .registers 1
  .line 6
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->$VALUES:[Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v0 }, [Lcom/scwang/smart/refresh/layout/constant/RefreshState;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    return-object v0
.end method

.method public toFooter()Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .registers 3
  .line 36
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isTwoLevel:Z
    if-nez v0, :L0
  .line 37
    invoke-static { }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->values()[Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result v1
    add-int/lit8 v1, v1, 1
    aget-object v0, v0, v1
    return-object v0
  :L0
    return-object p0
.end method

.method public toHeader()Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .registers 3
  .line 43
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFooter:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isTwoLevel:Z
    if-nez v0, :L0
  .line 44
    invoke-static { }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->values()[Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result v1
    add-int/lit8 v1, v1, -1
    aget-object v0, v0, v1
    return-object v0
  :L0
    return-object p0
.end method
