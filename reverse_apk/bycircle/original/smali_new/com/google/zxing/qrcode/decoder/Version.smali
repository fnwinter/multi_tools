.class public final Lcom/google/zxing/qrcode/decoder/Version;
.super Ljava/lang/Object;
.source "Version.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/qrcode/decoder/Version$ECB;,
    Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
  }
.end annotation

.field private final static VERSIONS:[Lcom/google/zxing/qrcode/decoder/Version;

.field private final static VERSION_DECODE_INFO:[I

.field private final alignmentPatternCenters:[I

.field private final ecBlocks:[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;

.field private final totalCodewords:I

.field private final versionNumber:I

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 34
  .line 33
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/qrcode/decoder/Version;->VERSION_DECODE_INFO:[I
  .line 43
    invoke-static { }, Lcom/google/zxing/qrcode/decoder/Version;->buildVersions()[Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/qrcode/decoder/Version;->VERSIONS:[Lcom/google/zxing/qrcode/decoder/Version;
    return-void
  :L0
  .array-data 4
    -108t 124t 0t 0t
    -68t -123t 0t 0t
    -103t -102t 0t 0t
    -45t -92t 0t 0t
    -10t -69t 0t 0t
    98t -57t 0t 0t
    71t -40t 0t 0t
    13t -26t 0t 0t
    40t -7t 0t 0t
    120t 11t 1t 0t
    93t 20t 1t 0t
    23t 42t 1t 0t
    50t 53t 1t 0t
    -90t 73t 1t 0t
    -125t 86t 1t 0t
    -55t 104t 1t 0t
    -20t 119t 1t 0t
    -60t -114t 1t 0t
    -31t -111t 1t 0t
    -85t -81t 1t 0t
    -114t -80t 1t 0t
    26t -52t 1t 0t
    63t -45t 1t 0t
    117t -19t 1t 0t
    80t -14t 1t 0t
    -43t 9t 2t 0t
    -16t 22t 2t 0t
    -70t 40t 2t 0t
    -97t 55t 2t 0t
    11t 75t 2t 0t
    46t 84t 2t 0t
    100t 106t 2t 0t
    65t 117t 2t 0t
    105t -116t 2t 0t
  .end array-data
.end method

.method private varargs constructor <init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
  .registers 8
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 53
    iput p1, p0, Lcom/google/zxing/qrcode/decoder/Version;->versionNumber:I
  .line 54
    iput-object p2, p0, Lcom/google/zxing/qrcode/decoder/Version;->alignmentPatternCenters:[I
  .line 55
    iput-object p3, p0, Lcom/google/zxing/qrcode/decoder/Version;->ecBlocks:[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 p1, 0
  .line 57
    aget-object p2, p3, p1
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;->getECCodewordsPerBlock()I
    move-result p2
  .line 58
    aget-object p3, p3, p1
    invoke-virtual { p3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;->getECBlocks()[Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-result-object p3
  .line 59
    array-length v0, p3
    move v1, p1
  :L0
    if-ge p1, v0, :L1
    aget-object v2, p3, p1
  .line 60
    invoke-virtual { v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;->getCount()I
    move-result v3
    invoke-virtual { v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;->getDataCodewords()I
    move-result v2
    add-int/2addr v2, p2
    mul-int/2addr v3, v2
    add-int/2addr v1, v3
    add-int/lit8 p1, p1, 1
    goto :L0
  :L1
  .line 62
    iput v1, p0, Lcom/google/zxing/qrcode/decoder/Version;->totalCodewords:I
    return-void
.end method

.method private static buildVersions()[Lcom/google/zxing/qrcode/decoder/Version;
  .registers 62
  .line 245
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v0, 0
    new-array v2, v0, [I
    const/4 v3, 4
    new-array v4, v3, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v6, 1
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v9, 19
    invoke-direct { v8, v6, v9 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v7, v0
    const/4 v8, 7
    invoke-direct { v5, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v4, v0
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v11, 16
    invoke-direct { v10, v6, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v10, v7, v0
    const/16 v10, 10
    invoke-direct { v5, v10, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v4, v6
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 13
    invoke-direct { v10, v6, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v10, v7, v0
    invoke-direct { v5, v12, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v7, 2
    aput-object v5, v4, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 9
    invoke-direct { v13, v6, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v10, v0
    const/16 v13, 17
    invoke-direct { v5, v13, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v10, 3
    aput-object v5, v4, v10
    invoke-direct { v1, v6, v2, v4 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v4, 18
    const/4 v5, 6
    filled-new-array { v5, v4 }, [I
    move-result-object v4
    new-array v14, v3, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v16, v0
    new-array v0, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v9, 34
    invoke-direct { v8, v6, v9 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v0, v16
    const/16 v8, 10
    invoke-direct { v15, v8, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v15, v14, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 28
    invoke-direct { v9, v6, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v9, v8, v16
    invoke-direct { v0, v11, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v14, v6
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v19, v10
    const/16 v10, 22
    invoke-direct { v9, v6, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v9, v8, v16
    invoke-direct { v0, v10, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v14, v7
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    invoke-direct { v9, v6, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v9, v8, v16
    invoke-direct { v0, v15, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v14, v19
    invoke-direct { v2, v7, v4, v14 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    filled-new-array { v5, v10 }, [I
    move-result-object v4
    new-array v8, v3, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v14, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v11, 55
    invoke-direct { v15, v6, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v14, v16
    const/16 v11, 15
    invoke-direct { v9, v11, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v9, v8, v16
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v14, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v11, 44
    invoke-direct { v15, v6, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v14, v16
    const/16 v11, 26
    invoke-direct { v9, v11, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v9, v8, v6
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v14, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    invoke-direct { v15, v7, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v14, v16
    const/16 v15, 18
    invoke-direct { v9, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v9, v8, v7
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v14, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    invoke-direct { v15, v7, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v14, v16
    invoke-direct { v9, v10, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v9, v8, v19
    move/from16 v9, v19
    invoke-direct { v0, v9, v4, v8 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version;
    filled-new-array { v5, v11 }, [I
    move-result-object v8
    new-array v9, v3, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v15, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 80
    invoke-direct { v13, v6, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v15, v16
    const/16 v12, 20
    invoke-direct { v14, v12, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v14, v9, v16
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v13, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 32
    invoke-direct { v14, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v13, v16
    const/16 v14, 18
    invoke-direct { v12, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v12, v9, v6
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v13, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 24
    invoke-direct { v14, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v13, v16
    invoke-direct { v12, v11, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v12, v9, v7
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v13, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v10, 9
    invoke-direct { v14, v3, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v13, v16
    const/16 v10, 16
    invoke-direct { v12, v10, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v12, v9, v19
    invoke-direct { v4, v3, v8, v9 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v9, 30
    filled-new-array { v5, v9 }, [I
    move-result-object v10
    new-array v12, v3, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v14, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v3, 108
    invoke-direct { v9, v6, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v9, v14, v16
    invoke-direct { v13, v11, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v13, v12, v16
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v9, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 43
    invoke-direct { v13, v7, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v9, v16
    invoke-direct { v3, v15, v9 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v12, v6
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v9, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 15
    invoke-direct { v13, v7, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v9, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 16
    invoke-direct { v13, v7, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v9, v6
    const/16 v13, 18
    invoke-direct { v3, v13, v9 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v12, v7
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v9, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 11
    invoke-direct { v13, v7, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v9, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 12
    invoke-direct { v13, v7, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v9, v6
    const/16 v13, 22
    invoke-direct { v3, v13, v9 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v3, v12, v19
    const/4 v3, 5
    invoke-direct { v8, v3, v10, v12 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v10, 34
    filled-new-array { v5, v10 }, [I
    move-result-object v10
    const/4 v12, 4
    new-array v13, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v14, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v11, 68
    invoke-direct { v3, v7, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v3, v14, v16
    const/16 v3, 18
    invoke-direct { v12, v3, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v12, v13, v16
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 27
    move/from16 v30, v7
    const/4 v7, 4
    invoke-direct { v12, v7, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v11, v16
    const/16 v14, 16
    invoke-direct { v3, v14, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v13, v6
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 19
    invoke-direct { v12, v7, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v11, v16
    invoke-direct { v3, v15, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v13, v30
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 15
    invoke-direct { v12, v7, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v11, v16
    const/16 v12, 28
    invoke-direct { v3, v12, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v3, v13, v19
    invoke-direct { v9, v5, v10, v13 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v10, 38
    const/16 v13, 22
    filled-new-array { v5, v13, v10 }, [I
    move-result-object v10
    new-array v11, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v12, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 78
    move/from16 v5, v30
    invoke-direct { v13, v5, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    const/16 v5, 20
    invoke-direct { v7, v5, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v11, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 31
    const/4 v14, 4
    invoke-direct { v12, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v7, v16
    const/16 v12, 18
    invoke-direct { v5, v12, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v11, v6
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v12, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 14
    invoke-direct { v13, v7, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v6
    const/16 v6, 15
    const/4 v15, 4
    invoke-direct { v13, v15, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v33
    const/16 v6, 18
    invoke-direct { v5, v6, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v11, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v6, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 13
    invoke-direct { v7, v15, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v6, v16
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v12, v33
    invoke-direct { v7, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v6, v12
    const/16 v7, 26
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v5, v11, v19
    const/4 v5, 7
    invoke-direct { v3, v5, v10, v11 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    move-object v5, v8
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v6, 42
    const/4 v7, 6
    const/16 v10, 24
    filled-new-array { v7, v10, v6 }, [I
    move-result-object v6
    new-array v7, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v13, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 97
    const/4 v14, 2
    invoke-direct { v12, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v13, v16
    invoke-direct { v11, v10, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v11, v7, v16
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 38
    invoke-direct { v12, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v11, v16
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 39
    invoke-direct { v12, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v13, 1
    aput-object v12, v11, v13
    const/16 v12, 22
    invoke-direct { v10, v12, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v10, v7, v13
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v13
    const/16 v13, 18
    const/4 v12, 4
    invoke-direct { v15, v12, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v11, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 19
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v11, v33
    const/16 v13, 22
    invoke-direct { v10, v13, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v10, v7, v14
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 14
    invoke-direct { v13, v12, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v11, v16
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 15
    invoke-direct { v12, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v11, v33
    const/16 v12, 26
    invoke-direct { v10, v12, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v10, v7, v19
    const/16 v10, 8
    invoke-direct { v8, v10, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    move-object v6, v9
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v7, 46
    const/4 v10, 6
    filled-new-array { v10, v12, v7 }, [I
    move-result-object v11
    const/4 v12, 4
    new-array v10, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v13, v33
    new-array v14, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 116
    const/4 v7, 2
    invoke-direct { v13, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v14, v16
    const/16 v13, 30
    invoke-direct { v12, v13, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v12, v10, v16
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v13, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 36
    const/4 v7, 3
    invoke-direct { v14, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v13, v16
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 37
    const/4 v15, 2
    invoke-direct { v7, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v7, v13, v33
    const/16 v7, 22
    invoke-direct { v12, v7, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v12, v10, v33
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v12, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v15
    const/4 v14, 4
    const/16 v15, 16
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 17
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v33
    const/16 v13, 20
    invoke-direct { v7, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v10, v30
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v15, v30
    new-array v12, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 12
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 13
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v13, v12, v33
    const/16 v13, 24
    invoke-direct { v7, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v7, v10, v19
    const/16 v7, 9
    invoke-direct { v9, v7, v11, v10 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v7, 50
    const/4 v11, 6
    const/16 v12, 28
    filled-new-array { v11, v12, v7 }, [I
    move-result-object v7
    new-array v11, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v15, 2
    new-array v13, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v36, v0
    const/16 v0, 68
    invoke-direct { v14, v15, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v13, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 69
    invoke-direct { v0, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v0, v13, v33
    const/16 v0, 18
    invoke-direct { v12, v0, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v12, v11, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v12, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 43
    const/4 v15, 4
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 44
    const/4 v15, 1
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v15
    const/16 v13, 26
    invoke-direct { v0, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v11, v15
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v14, 2
    new-array v12, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v15
    const/4 v14, 6
    const/16 v15, 19
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 20
    const/4 v14, 2
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v33
    const/16 v13, 24
    invoke-direct { v0, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v11, v14
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v12, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 15
    const/4 v15, 6
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 16
    const/4 v15, 2
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v33
    const/16 v13, 28
    invoke-direct { v0, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v11, v19
    const/16 v0, 10
    invoke-direct { v10, v0, v7, v11 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v0, 54
    const/4 v7, 6
    const/16 v13, 30
    filled-new-array { v7, v13, v0 }, [I
    move-result-object v0
    const/4 v12, 4
    new-array v7, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v15, v33
    new-array v14, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v37, v1
    const/16 v1, 81
    invoke-direct { v15, v12, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v14, v16
    const/16 v1, 20
    invoke-direct { v13, v1, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v13, v7, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v15, 2
    new-array v12, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 50
    const/4 v15, 1
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 51
    move/from16 v33, v15
    const/4 v15, 4
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v33
    const/16 v13, 30
    invoke-direct { v1, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v7, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v14, 2
    new-array v12, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v14
    const/16 v14, 22
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 23
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v33
    const/16 v13, 28
    invoke-direct { v1, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v7, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v15, v30
    new-array v12, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 12
    const/4 v15, 3
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 8
    move/from16 v19, v15
    const/16 v15, 13
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v13, v12, v33
    const/16 v13, 24
    invoke-direct { v1, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v7, v19
    const/16 v1, 11
    invoke-direct { v11, v1, v0, v7 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v0, 32
    const/16 v1, 58
    const/4 v7, 6
    filled-new-array { v7, v0, v1 }, [I
    move-result-object v0
    const/4 v15, 4
    new-array v1, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v15, 2
    new-array v13, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v38, v2
    const/16 v2, 92
    invoke-direct { v14, v15, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v13, v16
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 93
    invoke-direct { v2, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v2, v13, v33
    const/16 v2, 24
    invoke-direct { v7, v2, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v1, v16
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 36
    const/4 v15, 6
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v7, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 37
    const/4 v15, 2
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v14, 1
    aput-object v13, v7, v14
    const/16 v13, 22
    invoke-direct { v2, v13, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v14
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v14
    const/16 v14, 20
    move/from16 v30, v15
    const/4 v15, 4
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v7, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 21
    const/4 v15, 6
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v7, v33
    const/16 v13, 26
    invoke-direct { v2, v13, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v30
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v15, v30
    new-array v7, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v14, 7
    const/16 v15, 14
    invoke-direct { v13, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v7, v16
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 15
    const/4 v15, 4
    invoke-direct { v13, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v7, v33
    const/16 v13, 28
    invoke-direct { v2, v13, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v2, v1, v19
    const/16 v2, 12
    invoke-direct { v12, v2, v0, v1 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v0, 34
    const/16 v1, 62
    const/4 v7, 6
    filled-new-array { v7, v0, v1 }, [I
    move-result-object v0
    new-array v1, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v14, v33
    new-array v7, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v39, v3
    const/16 v3, 107
    invoke-direct { v14, v15, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v7, v16
    const/16 v3, 26
    invoke-direct { v2, v3, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v16
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v15, 2
    new-array v3, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 8
    const/16 v15, 37
    invoke-direct { v7, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v3, v16
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 38
    const/4 v15, 1
    invoke-direct { v7, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v3, v15
    const/16 v7, 22
    invoke-direct { v2, v7, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v15
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v14, 2
    new-array v3, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v15
    const/16 v15, 8
    move/from16 v30, v14
    const/16 v14, 20
    invoke-direct { v7, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v3, v16
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 21
    const/4 v15, 4
    invoke-direct { v7, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v3, v33
    const/16 v7, 24
    invoke-direct { v2, v7, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v30
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v15, v30
    new-array v3, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 12
    const/16 v15, 11
    invoke-direct { v7, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v3, v16
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v15, 4
    invoke-direct { v7, v15, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v7, v3, v33
    const/16 v7, 22
    invoke-direct { v2, v7, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v7, 3
    aput-object v2, v1, v7
    const/16 v2, 13
    invoke-direct { v13, v2, v0, v1 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v0, 66
    const/4 v1, 6
    const/16 v2, 46
    const/16 v3, 26
    filled-new-array { v1, v3, v2, v0 }, [I
    move-result-object v0
    new-array v1, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v15, 2
    new-array v3, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v40, v4
    const/16 v4, 115
    invoke-direct { v15, v7, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 116
    const/4 v15, 1
    invoke-direct { v4, v15, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v15
    const/16 v4, 30
    invoke-direct { v2, v4, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v16
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v15, 2
    new-array v3, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 40
    const/4 v15, 4
    invoke-direct { v4, v15, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 41
    const/4 v15, 5
    invoke-direct { v4, v15, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v4, v3, v33
    const/16 v7, 24
    invoke-direct { v2, v7, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v33
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v7
    const/16 v7, 11
    const/16 v15, 16
    invoke-direct { v4, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v7, 5
    const/16 v15, 17
    invoke-direct { v4, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v33
    const/16 v4, 20
    invoke-direct { v2, v4, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v30
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v15, v30
    new-array v3, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 11
    const/16 v15, 12
    invoke-direct { v4, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v7, 5
    const/16 v15, 13
    invoke-direct { v4, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v4, v3, v33
    const/16 v7, 24
    invoke-direct { v2, v7, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v2, v1, v19
    const/16 v15, 14
    invoke-direct { v14, v15, v0, v1 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v0, 48
    const/16 v1, 70
    const/16 v3, 26
    const/4 v7, 6
    filled-new-array { v7, v3, v0, v1 }, [I
    move-result-object v0
    const/4 v7, 4
    new-array v1, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 87
    move-object/from16 v41, v5
    const/4 v5, 5
    invoke-direct { v4, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 88
    const/4 v7, 1
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v7
    const/16 v7, 22
    invoke-direct { v2, v7, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v16
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 41
    const/4 v7, 5
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 42
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v4, v3, v33
    const/16 v4, 24
    invoke-direct { v2, v4, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v33
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v3, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v5
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    invoke-direct { v5, v7, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 25
    const/4 v7, 7
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v33
    const/16 v4, 30
    invoke-direct { v2, v4, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v1, v30
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 11
    const/16 v5, 12
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v5, 7
    const/16 v7, 13
    invoke-direct { v4, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v4, v3, v33
    const/16 v7, 24
    invoke-direct { v2, v7, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v2, v1, v19
    const/16 v2, 15
    invoke-direct { v15, v2, v0, v1 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v1, 50
    const/16 v2, 74
    const/16 v3, 26
    const/4 v7, 6
    filled-new-array { v7, v3, v1, v2 }, [I
    move-result-object v1
    const/4 v7, 4
    new-array v2, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 98
    move-object/from16 v42, v6
    const/4 v6, 5
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 99
    const/4 v7, 1
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v7
    const/16 v5, 24
    invoke-direct { v3, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v2, v16
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v7
    const/16 v7, 45
    const/4 v5, 7
    invoke-direct { v6, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 46
    const/4 v7, 3
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v3, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v2, v33
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 19
    const/16 v7, 15
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 20
    const/4 v7, 2
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 24
    invoke-direct { v3, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v2, v7
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 15
    const/4 v7, 3
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v19, v7
    const/16 v6, 16
    const/16 v7, 13
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v3, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v2, v19
    invoke-direct { v0, v6, v1, v2 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 54
    const/16 v3, 78
    const/4 v7, 6
    filled-new-array { v7, v5, v2, v3 }, [I
    move-result-object v2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 107
    move-object/from16 v43, v0
    const/4 v0, 1
    invoke-direct { v6, v0, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 108
    move/from16 v33, v0
    const/4 v0, 5
    invoke-direct { v6, v0, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v33
    const/16 v0, 28
    invoke-direct { v4, v0, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 46
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 47
    move/from16 v7, v33
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v7
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v7
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 22
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 23
    const/16 v7, 15
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v4, v30
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 14
    invoke-direct { v5, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 17
    const/16 v7, 15
    invoke-direct { v4, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v33
    const/16 v4, 28
    invoke-direct { v0, v4, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    invoke-direct { v1, v5, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 56
    const/16 v3, 82
    const/16 v4, 30
    const/4 v7, 6
    filled-new-array { v7, v4, v2, v3 }, [I
    move-result-object v2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 120
    move-object/from16 v44, v1
    const/4 v1, 5
    invoke-direct { v6, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 121
    const/4 v7, 1
    invoke-direct { v1, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v1, v5, v7
    const/16 v1, 30
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 9
    const/16 v7, 43
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 44
    const/4 v7, 4
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v5, v4, v7
    const/16 v5, 26
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v7
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v5
    const/16 v5, 17
    const/16 v7, 22
    invoke-direct { v6, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    const/4 v7, 1
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v7
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v4, v30
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v7
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 14
    invoke-direct { v7, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v6, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 19
    const/16 v7, 15
    invoke-direct { v4, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v1, 18
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 58
    const/16 v3, 86
    const/16 v4, 30
    const/4 v7, 6
    filled-new-array { v7, v4, v2, v3 }, [I
    move-result-object v2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 113
    move-object/from16 v45, v0
    const/4 v0, 3
    invoke-direct { v5, v0, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 114
    const/4 v7, 4
    invoke-direct { v0, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v0, v6, v33
    const/16 v5, 28
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 44
    const/4 v7, 3
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 11
    const/16 v7, 45
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 26
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v7
    const/16 v7, 21
    const/16 v5, 17
    invoke-direct { v6, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 22
    const/4 v7, 4
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 26
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 9
    const/16 v5, 13
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v7, 14
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 26
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v5, 19
    invoke-direct { v1, v5, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 62
    const/16 v3, 90
    const/16 v4, 34
    const/4 v7, 6
    filled-new-array { v7, v4, v2, v3 }, [I
    move-result-object v2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 107
    move-object/from16 v46, v1
    const/4 v1, 3
    invoke-direct { v6, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 108
    const/4 v7, 5
    invoke-direct { v1, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v1, v5, v33
    const/16 v1, 28
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 41
    const/4 v7, 3
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 42
    const/16 v7, 13
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 26
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v7
    const/16 v6, 15
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 25
    const/4 v7, 5
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 15
    invoke-direct { v5, v7, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v1, 20
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 72
    const/16 v3, 94
    const/16 v4, 50
    const/4 v7, 6
    filled-new-array { v7, v5, v4, v2, v3 }, [I
    move-result-object v2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v47, v0
    const/16 v0, 116
    invoke-direct { v5, v7, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 117
    invoke-direct { v0, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v0, v6, v7
    const/16 v5, 28
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 42
    move/from16 v33, v7
    const/16 v7, 17
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    const/16 v5, 26
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v5
    const/16 v5, 22
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    const/4 v7, 6
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v5, v30
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 19
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v6, 6
    const/16 v7, 17
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v0, 21
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 74
    const/16 v3, 98
    const/16 v4, 50
    const/16 v5, 26
    filled-new-array { v6, v5, v4, v2, v3 }, [I
    move-result-object v2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v48, v1
    const/16 v1, 111
    invoke-direct { v6, v7, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 112
    const/4 v7, 7
    invoke-direct { v1, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v1, v5, v7
    const/16 v1, 28
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v7
    const/16 v1, 46
    const/16 v7, 17
    invoke-direct { v6, v7, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    const/16 v1, 28
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v7
    const/4 v6, 7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v7, 25
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v33
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 34
    const/16 v7, 13
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    const/16 v7, 24
    invoke-direct { v1, v7, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v7, 22
    invoke-direct { v0, v7, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 78
    const/16 v3, 102
    const/16 v4, 54
    const/16 v5, 30
    const/4 v7, 6
    filled-new-array { v7, v5, v4, v2, v3 }, [I
    move-result-object v2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v49, v0
    const/16 v0, 121
    invoke-direct { v5, v7, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 122
    const/4 v7, 5
    invoke-direct { v0, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v0, v6, v33
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v6, 4
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 48
    const/16 v7, 14
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v5
    const/16 v5, 11
    const/16 v7, 24
    invoke-direct { v6, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 25
    const/16 v7, 14
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v4, v30
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 16
    const/16 v7, 15
    invoke-direct { v4, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 14
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v0, 23
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 80
    const/16 v3, 106
    const/16 v4, 54
    const/16 v5, 28
    const/4 v7, 6
    filled-new-array { v7, v5, v4, v2, v3 }, [I
    move-result-object v2
    const/4 v6, 4
    new-array v3, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v50, v1
    const/16 v1, 117
    invoke-direct { v5, v7, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 118
    const/4 v7, 4
    invoke-direct { v1, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v1, v6, v33
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 45
    const/4 v7, 6
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 46
    const/16 v7, 14
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 11
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v7, 25
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    invoke-direct { v7, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v4, v16
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 17
    const/4 v7, 2
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v7, 24
    invoke-direct { v0, v7, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 84
    const/16 v3, 110
    const/16 v4, 32
    const/16 v5, 58
    const/4 v7, 6
    filled-new-array { v7, v4, v5, v2, v3 }, [I
    move-result-object v2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 8
    move-object/from16 v51, v0
    const/16 v0, 106
    invoke-direct { v5, v7, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 107
    const/4 v7, 4
    invoke-direct { v0, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v0, v6, v33
    const/16 v5, 26
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 8
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 48
    const/16 v7, 13
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v7
    const/4 v6, 7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 25
    const/16 v7, 22
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v4, v30
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 15
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 13
    const/16 v7, 16
    invoke-direct { v4, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v6, 25
    invoke-direct { v1, v6, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 86
    const/16 v3, 114
    const/16 v4, 58
    const/4 v7, 6
    filled-new-array { v7, v5, v4, v2, v3 }, [I
    move-result-object v2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 10
    move-object/from16 v52, v1
    const/16 v1, 114
    invoke-direct { v6, v7, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 115
    const/4 v7, 2
    invoke-direct { v1, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v1, v5, v33
    const/16 v1, 28
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v1, 46
    const/16 v7, 19
    invoke-direct { v6, v7, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 47
    const/4 v7, 4
    invoke-direct { v1, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v1, v5, v33
    const/16 v1, 28
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v33
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v7
    const/16 v7, 22
    invoke-direct { v6, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 23
    const/4 v1, 6
    invoke-direct { v6, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v33
    const/16 v1, 28
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 33
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 17
    const/4 v7, 4
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v5, 26
    invoke-direct { v0, v5, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v2, 90
    const/16 v3, 118
    const/16 v4, 34
    const/16 v5, 62
    const/4 v6, 6
    filled-new-array { v6, v4, v5, v2, v3 }, [I
    move-result-object v2
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 8
    move-object/from16 v53, v0
    const/16 v0, 122
    invoke-direct { v5, v7, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 123
    const/4 v7, 4
    invoke-direct { v0, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v0, v6, v33
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 45
    const/16 v7, 22
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 46
    const/4 v7, 3
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 8
    move/from16 v30, v7
    const/16 v7, 23
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 24
    const/16 v7, 26
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 12
    const/16 v5, 15
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v7, 28
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v7, 3
    aput-object v0, v3, v7
    const/16 v0, 27
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v6, 6
    new-array v2, v6, [I
    fill-array-data v2, :L0
    const/4 v6, 4
    new-array v3, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v54, v1
    const/16 v1, 117
    invoke-direct { v5, v7, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 10
    const/16 v7, 118
    invoke-direct { v1, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v1, v6, v33
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 45
    const/4 v7, 3
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    const/16 v7, 46
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v7
    const/4 v6, 4
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 31
    const/16 v7, 25
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 11
    const/16 v7, 15
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 31
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v5, 28
    invoke-direct { v0, v5, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v7, 6
    new-array v2, v7, [I
    fill-array-data v2, :L1
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 116
    move-object/from16 v55, v0
    const/4 v0, 7
    invoke-direct { v6, v0, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 117
    invoke-direct { v6, v0, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v6, v5, v33
    const/16 v0, 30
    invoke-direct { v4, v0, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 21
    const/16 v7, 45
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v6, 7
    const/16 v7, 46
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v5, v4, v7
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v7
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v5
    const/16 v5, 23
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 37
    move/from16 v33, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 15
    const/16 v7, 19
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v7, 26
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v0, 29
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v7, 6
    new-array v2, v7, [I
    fill-array-data v2, :L2
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 115
    move-object/from16 v56, v1
    const/4 v1, 5
    invoke-direct { v6, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 116
    invoke-direct { v1, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v1, v5, v33
    const/16 v1, 30
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 19
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 48
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v7
    const/16 v6, 15
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 25
    invoke-direct { v5, v7, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v4, v30
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 23
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v7, 25
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v33
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    invoke-direct { v0, v4, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v7, 6
    new-array v2, v7, [I
    fill-array-data v2, :L3
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 115
    move-object/from16 v28, v0
    const/16 v0, 13
    invoke-direct { v6, v0, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 116
    const/4 v7, 3
    invoke-direct { v0, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v0, v5, v7
    const/16 v0, 30
    invoke-direct { v4, v0, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v7
    const/16 v7, 46
    invoke-direct { v6, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 29
    const/16 v5, 47
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 42
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v7, v33
    const/16 v6, 25
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v7
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v4, v30
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 23
    const/16 v5, 15
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v16
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 28
    const/16 v7, 16
    invoke-direct { v4, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v0, 31
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v7, 6
    new-array v2, v7, [I
    fill-array-data v2, :L4
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v33
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 115
    move-object/from16 v57, v1
    const/16 v1, 17
    invoke-direct { v6, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    const/16 v1, 30
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 46
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 35
    const/16 v7, 25
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 15
    const/16 v7, 19
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 35
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v1, 32
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v7, 6
    new-array v2, v7, [I
    fill-array-data v2, :L5
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 115
    move-object/from16 v58, v0
    const/16 v0, 17
    invoke-direct { v6, v0, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 116
    const/4 v7, 1
    invoke-direct { v0, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v0, v5, v7
    const/16 v0, 30
    invoke-direct { v4, v0, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v7
    const/16 v5, 46
    const/16 v7, 14
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 21
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 29
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 19
    const/16 v7, 25
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 11
    const/16 v5, 15
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v7, 46
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v0, 33
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v7, 6
    new-array v2, v7, [I
    fill-array-data v2, :L6
    const/4 v6, 4
    new-array v3, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 115
    move-object/from16 v59, v1
    const/16 v1, 13
    invoke-direct { v5, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 116
    const/4 v7, 6
    invoke-direct { v1, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v1, v6, v7
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v33, v7
    const/16 v5, 46
    const/16 v7, 14
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 44
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v6, 7
    const/16 v7, 25
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 59
    const/16 v5, 16
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v7, v33
    const/16 v6, 17
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v7
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v1, 34
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v6, 7
    new-array v2, v6, [I
    fill-array-data v2, :L7
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 12
    move-object/from16 v60, v0
    const/16 v0, 121
    invoke-direct { v6, v7, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 122
    const/4 v7, 7
    invoke-direct { v0, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v0, v5, v33
    const/16 v0, 30
    invoke-direct { v4, v0, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 12
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 48
    const/16 v7, 26
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 39
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 25
    const/16 v7, 14
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 15
    const/16 v7, 22
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 41
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v0, 35
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v6, 7
    new-array v2, v6, [I
    fill-array-data v2, :L8
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 121
    move-object/from16 v29, v1
    const/4 v1, 6
    invoke-direct { v6, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 122
    const/16 v1, 14
    invoke-direct { v6, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v6, v5, v33
    const/16 v1, 30
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 47
    const/4 v7, 6
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 34
    const/16 v7, 48
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move/from16 v30, v7
    const/16 v6, 24
    const/16 v7, 46
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 25
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 15
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 64
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v1, 36
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v6, 7
    new-array v2, v6, [I
    fill-array-data v2, :L9
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 122
    move-object/from16 v61, v0
    const/16 v0, 17
    invoke-direct { v5, v0, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 123
    const/4 v7, 4
    invoke-direct { v0, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v0, v6, v33
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 29
    const/16 v7, 46
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 47
    const/16 v7, 14
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 49
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 25
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 24
    const/16 v7, 15
    invoke-direct { v6, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 46
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v0, 37
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v6, 7
    new-array v2, v6, [I
    fill-array-data v2, :L10
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v23, v1
    const/16 v1, 122
    invoke-direct { v5, v7, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 18
    const/16 v7, 123
    invoke-direct { v1, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v1, v6, v33
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 13
    const/16 v7, 46
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 32
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 48
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 25
    const/16 v7, 14
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 42
    const/16 v7, 15
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 32
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v1, 38
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v6, 7
    new-array v2, v6, [I
    fill-array-data v2, :L11
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 20
    move-object/from16 v24, v0
    const/16 v0, 117
    invoke-direct { v5, v7, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 118
    const/4 v7, 4
    invoke-direct { v0, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v0, v6, v33
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 40
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 48
    const/4 v7, 7
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v33
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 43
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 25
    const/16 v7, 22
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v3, v30
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 15
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 67
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v0, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v0, v3, v19
    const/16 v0, 39
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v6, 7
    new-array v2, v6, [I
    fill-array-data v2, :L12
    const/4 v7, 4
    new-array v3, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 118
    move-object/from16 v17, v1
    const/16 v1, 19
    invoke-direct { v6, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 119
    const/4 v7, 6
    invoke-direct { v1, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v1, v5, v33
    const/16 v1, 30
    invoke-direct { v4, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v16
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 18
    const/16 v7, 47
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 31
    const/16 v7, 48
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 28
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v33
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 34
    move/from16 v30, v7
    const/16 v7, 24
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 25
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v30
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move/from16 v7, v30
    new-array v4, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 20
    const/16 v7, 15
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v16
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 61
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/16 v33, 1
    aput-object v5, v4, v33
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/16 v19, 3
    aput-object v1, v3, v19
    const/16 v1, 40
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    move-object/from16 v30, v28
    move-object/from16 v35, v29
    move-object/from16 v3, v36
    move-object/from16 v1, v37
    move-object/from16 v2, v38
    move-object/from16 v7, v39
    move-object/from16 v4, v40
    move-object/from16 v5, v41
    move-object/from16 v6, v42
    move-object/from16 v16, v43
    move-object/from16 v18, v45
    move-object/from16 v19, v46
    move-object/from16 v20, v47
    move-object/from16 v21, v48
    move-object/from16 v22, v49
    move-object/from16 v25, v52
    move-object/from16 v26, v53
    move-object/from16 v27, v54
    move-object/from16 v28, v55
    move-object/from16 v29, v56
    move-object/from16 v31, v57
    move-object/from16 v32, v58
    move-object/from16 v33, v59
    move-object/from16 v34, v60
    move-object/from16 v36, v61
    move-object/from16 v40, v0
    move-object/from16 v39, v17
    move-object/from16 v37, v23
    move-object/from16 v38, v24
    move-object/from16 v17, v44
    move-object/from16 v23, v50
    move-object/from16 v24, v51
    filled-new-array/range { v1 .. v40 }, [Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v0
    return-object v0
  :L0
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    50t 0t 0t 0t
    74t 0t 0t 0t
    98t 0t 0t 0t
    122t 0t 0t 0t
  .end array-data
  :L1
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    54t 0t 0t 0t
    78t 0t 0t 0t
    102t 0t 0t 0t
    126t 0t 0t 0t
  .end array-data
  :L2
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    52t 0t 0t 0t
    78t 0t 0t 0t
    104t 0t 0t 0t
    -126t 0t 0t 0t
  .end array-data
  :L3
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    56t 0t 0t 0t
    82t 0t 0t 0t
    108t 0t 0t 0t
    -122t 0t 0t 0t
  .end array-data
  :L4
  .array-data 4
    6t 0t 0t 0t
    34t 0t 0t 0t
    60t 0t 0t 0t
    86t 0t 0t 0t
    112t 0t 0t 0t
    -118t 0t 0t 0t
  .end array-data
  :L5
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    58t 0t 0t 0t
    86t 0t 0t 0t
    114t 0t 0t 0t
    -114t 0t 0t 0t
  .end array-data
  :L6
  .array-data 4
    6t 0t 0t 0t
    34t 0t 0t 0t
    62t 0t 0t 0t
    90t 0t 0t 0t
    118t 0t 0t 0t
    -110t 0t 0t 0t
  .end array-data
  :L7
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    54t 0t 0t 0t
    78t 0t 0t 0t
    102t 0t 0t 0t
    126t 0t 0t 0t
    -106t 0t 0t 0t
  .end array-data
  :L8
  .array-data 4
    6t 0t 0t 0t
    24t 0t 0t 0t
    50t 0t 0t 0t
    76t 0t 0t 0t
    102t 0t 0t 0t
    -128t 0t 0t 0t
    -102t 0t 0t 0t
  .end array-data
  :L9
  .array-data 4
    6t 0t 0t 0t
    28t 0t 0t 0t
    54t 0t 0t 0t
    80t 0t 0t 0t
    106t 0t 0t 0t
    -124t 0t 0t 0t
    -98t 0t 0t 0t
  .end array-data
  :L10
  .array-data 4
    6t 0t 0t 0t
    32t 0t 0t 0t
    58t 0t 0t 0t
    84t 0t 0t 0t
    110t 0t 0t 0t
    -120t 0t 0t 0t
    -94t 0t 0t 0t
  .end array-data
  :L11
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    54t 0t 0t 0t
    82t 0t 0t 0t
    110t 0t 0t 0t
    -118t 0t 0t 0t
    -90t 0t 0t 0t
  .end array-data
  :L12
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    58t 0t 0t 0t
    86t 0t 0t 0t
    114t 0t 0t 0t
    -114t 0t 0t 0t
    -86t 0t 0t 0t
  .end array-data
.end method

.method static decodeVersionInformation(I)Lcom/google/zxing/qrcode/decoder/Version;
  .registers 6
    const v0, 2147483647
    const/4 v1, 0
    move v2, v1
  :L0
  .line 113
    sget-object v3, Lcom/google/zxing/qrcode/decoder/Version;->VERSION_DECODE_INFO:[I
    array-length v4, v3
    if-ge v1, v4, :L3
  .line 114
    aget v3, v3, v1
    if-ne v3, p0, :L1
    add-int/lit8 v1, v1, 7
  .line 117
    invoke-static { v1 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object p0
    return-object p0
  :L1
  .line 121
    invoke-static { p0, v3 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;->numBitsDiffering(II)I
    move-result v3
    if-ge v3, v0, :L2
    add-int/lit8 v0, v1, 7
    move v2, v0
    move v0, v3
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    const/4 p0, 3
    if-gt v0, p0, :L4
  .line 130
    invoke-static { v2 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object p0
    return-object p0
  :L4
    const/4 p0, 0
    return-object p0
.end method

.method public static getProvisionalVersionForDimension(I)Lcom/google/zxing/qrcode/decoder/Version;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L1 } :L2
  .registers 3
  .line 93
    rem-int/lit8 v0, p0, 4
    const/4 v1, 1
    if-ne v0, v1, :L3
    add-int/lit8 p0, p0, -17
  :L0
  .line 97
    div-int/lit8 p0, p0, 4
    invoke-static { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object p0
  :L1
    return-object p0
  :L2
  .line 99
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L3
  .line 94
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method public static getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
  .registers 3
    const/4 v0, 1
    if-lt p0, v0, :L0
    const/16 v1, 40
    if-gt p0, v1, :L0
  .line 107
    sget-object v1, Lcom/google/zxing/qrcode/decoder/Version;->VERSIONS:[Lcom/google/zxing/qrcode/decoder/Version;
    sub-int/2addr p0, v0
    aget-object p0, v1, p0
    return-object p0
  :L0
  .line 105
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
.end method

.method buildFunctionPattern()Lcom/google/zxing/common/BitMatrix;
  .registers 11
  .line 140
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getDimensionForVersion()I
    move-result v0
  .line 141
    new-instance v1, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v1, v0 }, Lcom/google/zxing/common/BitMatrix;-><init>(I)V
    const/4 v2, 0
    const/16 v3, 9
  .line 144
    invoke-virtual { v1, v2, v2, v3, v3 }, Lcom/google/zxing/common/BitMatrix;->setRegion(IIII)V
    add-int/lit8 v4, v0, -8
    const/16 v5, 8
  .line 146
    invoke-virtual { v1, v4, v2, v5, v3 }, Lcom/google/zxing/common/BitMatrix;->setRegion(IIII)V
  .line 148
    invoke-virtual { v1, v2, v4, v3, v5 }, Lcom/google/zxing/common/BitMatrix;->setRegion(IIII)V
  .line 151
    iget-object v4, p0, Lcom/google/zxing/qrcode/decoder/Version;->alignmentPatternCenters:[I
    array-length v4, v4
    move v5, v2
  :L0
    if-ge v5, v4, :L6
  .line 153
    iget-object v6, p0, Lcom/google/zxing/qrcode/decoder/Version;->alignmentPatternCenters:[I
    aget v6, v6, v5
    add-int/lit8 v6, v6, -2
    move v7, v2
  :L1
    if-ge v7, v4, :L5
    if-nez v5, :L2
    if-eqz v7, :L4
    add-int/lit8 v8, v4, -1
    if-eq v7, v8, :L4
  :L2
    add-int/lit8 v8, v4, -1
    if-ne v5, v8, :L3
    if-eqz v7, :L4
  :L3
  .line 156
    iget-object v8, p0, Lcom/google/zxing/qrcode/decoder/Version;->alignmentPatternCenters:[I
    aget v8, v8, v7
    add-int/lit8 v8, v8, -2
    const/4 v9, 5
    invoke-virtual { v1, v8, v6, v9, v9 }, Lcom/google/zxing/common/BitMatrix;->setRegion(IIII)V
  :L4
    add-int/lit8 v7, v7, 1
    goto :L1
  :L5
    add-int/lit8 v5, v5, 1
    goto :L0
  :L6
    add-int/lit8 v4, v0, -17
    const/4 v5, 6
    const/4 v6, 1
  .line 163
    invoke-virtual { v1, v5, v3, v6, v4 }, Lcom/google/zxing/common/BitMatrix;->setRegion(IIII)V
  .line 165
    invoke-virtual { v1, v3, v5, v4, v6 }, Lcom/google/zxing/common/BitMatrix;->setRegion(IIII)V
  .line 167
    iget v3, p0, Lcom/google/zxing/qrcode/decoder/Version;->versionNumber:I
    if-le v3, v5, :L7
    add-int/lit8 v0, v0, -11
    const/4 v3, 3
  .line 169
    invoke-virtual { v1, v0, v2, v3, v5 }, Lcom/google/zxing/common/BitMatrix;->setRegion(IIII)V
  .line 171
    invoke-virtual { v1, v2, v0, v5, v3 }, Lcom/google/zxing/common/BitMatrix;->setRegion(IIII)V
  :L7
    return-object v1
.end method

.method public getAlignmentPatternCenters()[I
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/Version;->alignmentPatternCenters:[I
    return-object v0
.end method

.method public getDimensionForVersion()I
  .registers 2
  .line 78
    iget v0, p0, Lcom/google/zxing/qrcode/decoder/Version;->versionNumber:I
    mul-int/lit8 v0, v0, 4
    add-int/lit8 v0, v0, 17
    return v0
.end method

.method public getECBlocksForLevel(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
  .registers 3
  .line 82
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/Version;->ecBlocks:[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;->ordinal()I
    move-result p1
    aget-object p1, v0, p1
    return-object p1
.end method

.method public getTotalCodewords()I
  .registers 2
  .line 74
    iget v0, p0, Lcom/google/zxing/qrcode/decoder/Version;->totalCodewords:I
    return v0
.end method

.method public getVersionNumber()I
  .registers 2
  .line 66
    iget v0, p0, Lcom/google/zxing/qrcode/decoder/Version;->versionNumber:I
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 238
    iget v0, p0, Lcom/google/zxing/qrcode/decoder/Version;->versionNumber:I
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
