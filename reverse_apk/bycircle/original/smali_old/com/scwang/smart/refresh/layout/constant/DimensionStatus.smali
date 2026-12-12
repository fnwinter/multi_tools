.class public Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
.super Ljava/lang/Object;
.source "DimensionStatus.java"

.field public final static CodeExact:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static CodeExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static DeadLock:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static DeadLockUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static Default:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static DefaultUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static XmlExact:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static XmlExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static XmlLayout:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static XmlLayoutUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static XmlWrap:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static XmlWrapUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final static values:[Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field public final notified:Z

.field public final ordinal:I

.method static constructor <clinit>()V
  .registers 15
  .line 10
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/4 v1, 0
    invoke-direct { v0, v1, v1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->DefaultUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 11
    new-instance v2, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/4 v3, 1
    invoke-direct { v2, v3, v3 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v2, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->Default:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 12
    new-instance v4, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/4 v5, 2
    invoke-direct { v4, v5, v1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v4, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlWrapUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 13
    new-instance v5, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/4 v6, 3
    invoke-direct { v5, v6, v3 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v5, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlWrap:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 14
    new-instance v6, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/4 v7, 4
    invoke-direct { v6, v7, v1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v6, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 15
    new-instance v7, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/4 v8, 5
    invoke-direct { v7, v8, v3 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v7, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlExact:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 16
    new-instance v8, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/4 v9, 6
    invoke-direct { v8, v9, v1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v8, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlLayoutUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 17
    new-instance v9, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/4 v10, 7
    invoke-direct { v9, v10, v3 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v9, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlLayout:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 18
    new-instance v10, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/16 v11, 8
    invoke-direct { v10, v11, v1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v10, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->CodeExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 19
    new-instance v11, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/16 v12, 9
    invoke-direct { v11, v12, v3 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v11, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->CodeExact:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 20
    new-instance v12, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/16 v13, 10
    invoke-direct { v12, v13, v1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v12, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->DeadLockUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 21
    new-instance v14, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-direct { v14, v13, v3 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;-><init>(IZ)V
    sput-object v14, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->DeadLock:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    move-object v1, v2
    move-object v2, v4
    move-object v3, v5
    move-object v4, v6
    move-object v5, v7
    move-object v6, v8
    move-object v7, v9
    move-object v8, v10
    move-object v9, v11
    move-object v10, v12
    move-object v11, v14
  .line 26
    filled-new-array/range { v0 .. v11 }, [Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    move-result-object v0
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->values:[Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    return-void
.end method

.method private constructor <init>(IZ)V
  .registers 3
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 42
    iput p1, p0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->ordinal:I
  .line 43
    iput-boolean p2, p0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    return-void
.end method

.method public canReplaceWith(Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
  .registers 4
  .line 78
    iget v0, p0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->ordinal:I
    iget p1, p1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->ordinal:I
    if-lt v0, p1, :L2
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-eqz v1, :L0
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->CodeExact:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    if-ne v1, p0, :L1
  :L0
    if-ne v0, p1, :L1
    goto :L2
  :L1
    const/4 p1, 0
    goto :L3
  :L2
    const/4 p1, 1
  :L3
    return p1
.end method

.method public notified()Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .registers 3
  .line 66
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-nez v0, :L0
  .line 67
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->values:[Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->ordinal:I
    add-int/lit8 v1, v1, 1
    aget-object v0, v0, v1
    return-object v0
  :L0
    return-object p0
.end method

.method public unNotify()Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .registers 3
  .line 51
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-eqz v0, :L1
  .line 52
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->values:[Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->ordinal:I
    add-int/lit8 v1, v1, -1
    aget-object v0, v0, v1
  .line 53
    iget-boolean v1, v0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-nez v1, :L0
    return-object v0
  :L0
  .line 56
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->DefaultUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    return-object v0
  :L1
    return-object p0
.end method
