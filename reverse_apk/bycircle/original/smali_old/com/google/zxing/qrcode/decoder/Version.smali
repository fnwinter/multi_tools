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
  .registers 50
  .line 245
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version;
    move-object v0, v1
    const/4 v15, 0
    new-array v2, v15, [I
    const/4 v14, 4
    new-array v3, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v13, 1
    new-array v5, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 19
    invoke-direct { v6, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v15
    const/4 v11, 7
    invoke-direct { v4, v11, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v15
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v10, 16
    invoke-direct { v6, v13, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v15
    const/16 v6, 10
    invoke-direct { v4, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v13
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v9, 13
    invoke-direct { v6, v13, v9 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v15
    invoke-direct { v4, v9, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v8, 2
    aput-object v4, v3, v8
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 9
    invoke-direct { v6, v13, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v15
    const/16 v7, 17
    invoke-direct { v4, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v6, 3
    aput-object v4, v3, v6
    invoke-direct { v1, v13, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version;
    move-object v1, v2
    const/16 v3, 18
    const/4 v5, 6
    filled-new-array { v5, v3 }, [I
    move-result-object v3
    new-array v4, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v12, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 34
    invoke-direct { v9, v13, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v9, v12, v15
    const/16 v7, 10
    invoke-direct { v11, v7, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v11, v4, v15
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v9, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 28
    invoke-direct { v11, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v9, v15
    invoke-direct { v7, v10, v9 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v4, v13
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v9, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 22
    invoke-direct { v11, v13, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v9, v15
    invoke-direct { v7, v14, v9 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v4, v8
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v9, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    invoke-direct { v11, v13, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v9, v15
    invoke-direct { v7, v12, v9 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v4, v6
    invoke-direct { v2, v8, v3, v4 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version;
    move-object v2, v3
    filled-new-array { v5, v14 }, [I
    move-result-object v4
    const/4 v7, 4
    new-array v9, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v10, 55
    invoke-direct { v12, v13, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v11, v15
    const/16 v12, 15
    invoke-direct { v7, v12, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v9, v15
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 44
    invoke-direct { v11, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v10, v15
    const/16 v12, 26
    invoke-direct { v7, v12, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v9, v13
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 17
    invoke-direct { v11, v8, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v10, v15
    const/16 v11, 18
    invoke-direct { v7, v11, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v9, v8
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 13
    invoke-direct { v11, v8, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v10, v15
    invoke-direct { v7, v14, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v9, v6
    invoke-direct { v3, v6, v4, v9 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version;
    move-object v3, v4
    const/4 v5, 6
    filled-new-array { v5, v12 }, [I
    move-result-object v7
    const/4 v5, 4
    new-array v9, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 80
    invoke-direct { v11, v13, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v10, v15
    const/16 v11, 20
    invoke-direct { v5, v11, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v9, v15
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 32
    invoke-direct { v11, v8, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v10, v15
    const/16 v11, 18
    invoke-direct { v5, v11, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v9, v13
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 24
    invoke-direct { v11, v8, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v10, v15
    invoke-direct { v5, v12, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v9, v8
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 9
    const/4 v8, 4
    invoke-direct { v11, v8, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v10, v15
    const/16 v11, 16
    invoke-direct { v5, v11, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v9, v6
    invoke-direct { v4, v8, v7, v9 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version;
    move-object v4, v5
    const/16 v14, 30
    const/4 v7, 6
    filled-new-array { v7, v14 }, [I
    move-result-object v9
    new-array v10, v8, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 108
    invoke-direct { v7, v13, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v11, v15
    invoke-direct { v8, v12, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v8, v10, v15
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 43
    const/4 v12, 2
    invoke-direct { v11, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v8, v15
    const/16 v11, 24
    invoke-direct { v7, v11, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v10, v13
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 15
    invoke-direct { v11, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v8, v15
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 16
    invoke-direct { v11, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v8, v13
    const/16 v11, 18
    invoke-direct { v7, v11, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v10, v12
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 11
    invoke-direct { v11, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v8, v15
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 12
    invoke-direct { v11, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v8, v13
    const/16 v11, 22
    invoke-direct { v7, v11, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v7, v10, v6
    const/4 v14, 5
    invoke-direct { v5, v14, v9, v10 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v8, 17
    const/4 v12, 6
    move-object v5, v7
    const/16 v9, 34
    filled-new-array { v12, v9 }, [I
    move-result-object v9
    const/4 v10, 4
    new-array v11, v10, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 68
    const/4 v6, 2
    invoke-direct { v14, v6, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v8, v15
    const/16 v6, 18
    invoke-direct { v10, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v10, v11, v15
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 27
    const/4 v14, 4
    invoke-direct { v10, v14, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v10, v8, v15
    const/16 v10, 16
    invoke-direct { v6, v10, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v6, v11, v13
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 19
    invoke-direct { v10, v14, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v10, v8, v15
    const/16 v10, 24
    invoke-direct { v6, v10, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v8, 2
    aput-object v6, v11, v8
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 15
    invoke-direct { v10, v14, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v10, v8, v15
    const/16 v10, 28
    invoke-direct { v6, v10, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v8, 3
    aput-object v6, v11, v8
    const/4 v10, 6
    invoke-direct { v7, v10, v9, v11 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version;
    move v12, v8
    move-object v6, v7
    const/16 v8, 38
    const/16 v9, 22
    filled-new-array { v10, v9, v8 }, [I
    move-result-object v8
    new-array v9, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 78
    const/4 v13, 2
    invoke-direct { v14, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v11, v15
    const/16 v12, 20
    invoke-direct { v10, v12, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v10, v9, v15
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v11, 1
    new-array v12, v11, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 31
    const/4 v11, 4
    invoke-direct { v13, v11, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v12, v15
    const/16 v11, 18
    invoke-direct { v10, v11, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v11, 1
    aput-object v10, v9, v11
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v12, 2
    new-array v13, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v11, 14
    invoke-direct { v14, v12, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v13, v15
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v11, 4
    const/16 v15, 15
    invoke-direct { v14, v11, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v15, 1
    aput-object v14, v13, v15
    const/16 v14, 18
    invoke-direct { v10, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v10, v9, v12
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v13, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 13
    invoke-direct { v12, v11, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v11, 0
    aput-object v12, v13, v11
    new-instance v11, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 14
    invoke-direct { v11, v15, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v11, v13, v15
    const/16 v11, 26
    invoke-direct { v10, v11, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v11, 3
    aput-object v10, v9, v11
    const/4 v11, 7
    invoke-direct { v7, v11, v8, v9 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version;
    const/16 v14, 17
    move-object v7, v8
    const/16 v9, 42
    const/4 v10, 6
    const/16 v12, 24
    filled-new-array { v10, v12, v9 }, [I
    move-result-object v9
    const/4 v10, 4
    new-array v13, v10, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 97
    const/4 v12, 2
    invoke-direct { v15, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v14, 0
    aput-object v15, v11, v14
    const/16 v15, 24
    invoke-direct { v10, v15, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v10, v13, v14
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-object/from16 v40, v0
    const/16 v0, 38
    invoke-direct { v15, v12, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v11, v14
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 39
    invoke-direct { v0, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v14, 1
    aput-object v0, v11, v14
    const/16 v0, 22
    invoke-direct { v10, v0, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v10, v13, v14
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v0, 18
    const/4 v14, 4
    invoke-direct { v15, v14, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v0, 0
    aput-object v15, v11, v0
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v0, 19
    invoke-direct { v15, v12, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v0, 1
    aput-object v15, v11, v0
    const/16 v15, 22
    invoke-direct { v10, v15, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v10, v13, v12
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v11, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v0, 14
    invoke-direct { v15, v14, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v14, 0
    aput-object v15, v11, v14
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 15
    invoke-direct { v14, v12, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v15, 1
    aput-object v14, v11, v15
    const/16 v14, 26
    invoke-direct { v10, v14, v11 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v11, 3
    aput-object v10, v13, v11
    const/16 v10, 8
    invoke-direct { v8, v10, v9, v13 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Version;
    move v13, v12
    move-object v8, v9
    const/16 v12, 46
    const/4 v10, 6
    filled-new-array { v10, v14, v12 }, [I
    move-result-object v11
    const/4 v10, 4
    new-array v14, v10, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v0, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 116
    invoke-direct { v15, v13, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v12, 0
    aput-object v15, v0, v12
    const/16 v15, 30
    invoke-direct { v10, v15, v0 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v10, v14, v12
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 36
    move-object/from16 v41, v1
    const/4 v1, 3
    invoke-direct { v15, v1, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v10, v12
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 37
    const/4 v15, 2
    invoke-direct { v1, v15, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v13, 1
    aput-object v1, v10, v13
    const/16 v1, 22
    invoke-direct { v0, v1, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v0, v14, v13
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v1, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 16
    const/4 v15, 4
    invoke-direct { v10, v15, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v10, v1, v12
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 17
    invoke-direct { v10, v15, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v12, 1
    aput-object v10, v1, v12
    const/16 v10, 20
    invoke-direct { v0, v10, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v1, 2
    aput-object v0, v14, v1
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v10, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 12
    invoke-direct { v1, v15, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v12, 0
    aput-object v1, v10, v12
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 13
    invoke-direct { v1, v15, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v13, 1
    aput-object v1, v10, v13
    const/16 v1, 24
    invoke-direct { v0, v1, v10 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v1, 3
    aput-object v0, v14, v1
    const/16 v0, 9
    invoke-direct { v9, v0, v11, v14 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move v1, v12
    move-object v9, v0
    const/16 v10, 50
    const/4 v11, 6
    const/16 v12, 28
    filled-new-array { v11, v12, v10 }, [I
    move-result-object v10
    new-array v11, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v13, 2
    new-array v14, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v1, 68
    invoke-direct { v15, v13, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v1, 0
    aput-object v15, v14, v1
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v1, 69
    invoke-direct { v15, v13, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v1, 1
    aput-object v15, v14, v1
    const/16 v1, 18
    invoke-direct { v12, v1, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v1, 0
    aput-object v12, v11, v1
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v14, v13, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 43
    move-object/from16 v42, v2
    const/4 v2, 4
    invoke-direct { v13, v2, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v13, v14, v1
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 44
    const/4 v15, 1
    invoke-direct { v2, v15, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v2, v14, v15
    const/16 v2, 26
    invoke-direct { v12, v2, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v12, v11, v15
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v12, 2
    new-array v13, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v12, 6
    const/16 v15, 19
    invoke-direct { v14, v12, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v14, v13, v1
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 20
    const/4 v1, 2
    invoke-direct { v14, v1, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v15, 1
    aput-object v14, v13, v15
    const/16 v14, 24
    invoke-direct { v2, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v11, v1
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v13, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 15
    invoke-direct { v14, v12, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v12, 0
    aput-object v14, v13, v12
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 16
    invoke-direct { v12, v1, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v1, 1
    aput-object v12, v13, v1
    const/16 v12, 28
    invoke-direct { v2, v12, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v12, 3
    aput-object v2, v11, v12
    const/16 v2, 10
    invoke-direct { v0, v2, v10, v11 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move v2, v14
    move-object v10, v0
    const/16 v11, 54
    const/4 v12, 6
    const/16 v13, 30
    filled-new-array { v12, v13, v11 }, [I
    move-result-object v11
    const/4 v12, 4
    new-array v13, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v15, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v2, 81
    invoke-direct { v1, v12, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 0
    aput-object v1, v15, v2
    const/16 v1, 20
    invoke-direct { v14, v1, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v14, v13, v2
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v12, 2
    new-array v14, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 50
    move-object/from16 v43, v3
    const/4 v3, 1
    invoke-direct { v12, v3, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v14, v2
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 51
    const/4 v2, 4
    invoke-direct { v12, v2, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v14, v3
    const/16 v12, 30
    invoke-direct { v1, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v13, v3
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v12, 2
    new-array v14, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 22
    invoke-direct { v15, v2, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v12, 0
    aput-object v15, v14, v12
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 23
    invoke-direct { v12, v2, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v14, v3
    const/16 v2, 28
    invoke-direct { v1, v2, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v2, 2
    aput-object v1, v13, v2
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 12
    const/4 v14, 3
    invoke-direct { v2, v14, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v12, 0
    aput-object v2, v3, v12
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 8
    const/16 v15, 13
    invoke-direct { v2, v12, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v12, 1
    aput-object v2, v3, v12
    const/16 v2, 24
    invoke-direct { v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v13, v14
    const/16 v1, 11
    invoke-direct { v0, v1, v11, v13 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    const/4 v1, 7
    const/16 v2, 14
    move-object v11, v0
    const/16 v3, 32
    const/16 v12, 58
    const/4 v13, 6
    filled-new-array { v13, v3, v12 }, [I
    move-result-object v3
    const/4 v12, 4
    new-array v13, v12, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v14, 2
    new-array v15, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v2, 92
    invoke-direct { v1, v14, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 0
    aput-object v1, v15, v2
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v2, 93
    invoke-direct { v1, v14, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 1
    aput-object v1, v15, v2
    const/16 v1, 24
    invoke-direct { v12, v1, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v1, 0
    aput-object v12, v13, v1
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v12, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 36
    move-object/from16 v44, v4
    const/4 v4, 6
    invoke-direct { v15, v4, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v12, v1
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 37
    const/4 v14, 2
    invoke-direct { v1, v14, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 1
    aput-object v1, v12, v4
    const/16 v1, 22
    invoke-direct { v2, v1, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v13, v4
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v2, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 20
    const/4 v14, 4
    invoke-direct { v12, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v14, 0
    aput-object v12, v2, v14
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 21
    const/4 v14, 6
    invoke-direct { v12, v14, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v12, v2, v4
    const/16 v12, 26
    invoke-direct { v1, v12, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v2, 2
    aput-object v1, v13, v2
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v15, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v12, 7
    const/16 v14, 14
    invoke-direct { v2, v12, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v12, 0
    aput-object v2, v15, v12
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v12, 15
    const/4 v14, 4
    invoke-direct { v2, v14, v12 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v2, v15, v4
    const/16 v2, 28
    invoke-direct { v1, v2, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v13, v4
    const/16 v1, 12
    invoke-direct { v0, v1, v3, v13 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move v15, v12
    const/16 v1, 46
    const/4 v3, 6
    const/16 v13, 26
    move/from16 v49, v4
    move v4, v2
    move/from16 v2, v49
    move-object v12, v0
    const/16 v4, 34
    const/16 v15, 62
    filled-new-array { v3, v4, v15 }, [I
    move-result-object v4
    new-array v15, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v3, 1
    new-array v2, v3, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 107
    invoke-direct { v3, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v13, 0
    aput-object v3, v2, v13
    const/16 v3, 26
    invoke-direct { v1, v3, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v15, v13
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v2, 2
    new-array v14, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v3, 8
    move-object/from16 v45, v5
    const/16 v5, 37
    invoke-direct { v2, v3, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v2, v14, v13
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v3, 38
    const/4 v5, 1
    invoke-direct { v2, v5, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v2, v14, v5
    const/16 v2, 22
    invoke-direct { v1, v2, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v15, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v2, 2
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v14, 8
    const/16 v2, 20
    invoke-direct { v13, v14, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 0
    aput-object v13, v3, v2
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 21
    const/4 v14, 4
    invoke-direct { v2, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v2, v3, v5
    const/16 v2, 24
    invoke-direct { v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v2, 2
    aput-object v1, v15, v2
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 12
    const/16 v14, 11
    invoke-direct { v5, v13, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v13, 0
    aput-object v5, v3, v13
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v13, 12
    const/4 v14, 4
    invoke-direct { v5, v14, v13 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v13, 1
    aput-object v5, v3, v13
    const/16 v5, 22
    invoke-direct { v1, v5, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v3, 3
    aput-object v1, v15, v3
    const/16 v1, 13
    invoke-direct { v0, v1, v4, v15 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move v1, v13
    const/16 v4, 26
    move-object v13, v0
    const/16 v15, 66
    const/16 v1, 46
    const/4 v5, 6
    filled-new-array { v5, v4, v1, v15 }, [I
    move-result-object v15
    new-array v1, v14, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v14, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v2, 115
    invoke-direct { v4, v3, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 0
    aput-object v4, v14, v2
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 116
    const/4 v2, 1
    invoke-direct { v3, v2, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v3, v14, v2
    const/16 v2, 30
    invoke-direct { v5, v2, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v3, 0
    aput-object v5, v1, v3
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v14, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v2, 40
    move-object/from16 v46, v6
    const/4 v6, 4
    invoke-direct { v5, v6, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v14, v3
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v3, 41
    const/4 v5, 5
    invoke-direct { v2, v5, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v3, 1
    aput-object v2, v14, v3
    const/16 v2, 24
    invoke-direct { v4, v2, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v1, v3
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v14, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 11
    const/16 v3, 16
    invoke-direct { v6, v4, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v3, 0
    aput-object v6, v14, v3
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 17
    invoke-direct { v3, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v3, v14, v5
    const/16 v3, 20
    invoke-direct { v2, v3, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v3, 2
    aput-object v2, v1, v3
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v3, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 11
    const/16 v14, 12
    invoke-direct { v3, v6, v14 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v3, v5, v6
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 13
    const/4 v14, 5
    invoke-direct { v3, v14, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v3, v5, v6
    const/16 v3, 24
    invoke-direct { v2, v3, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 3
    aput-object v2, v1, v5
    const/16 v2, 14
    invoke-direct { v0, v2, v15, v1 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move v2, v4
    move v5, v14
    const/4 v1, 4
    const/16 v6, 30
    move v4, v3
    const/16 v3, 22
    move-object v14, v0
    const/16 v15, 48
    const/16 v2, 70
    const/16 v4, 26
    const/4 v6, 6
    filled-new-array { v6, v4, v15, v2 }, [I
    move-result-object v2
    new-array v4, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v15, 2
    new-array v1, v15, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v3, 87
    invoke-direct { v15, v5, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v3, 0
    aput-object v15, v1, v3
    new-instance v15, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 88
    const/4 v3, 1
    invoke-direct { v15, v3, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v15, v1, v3
    const/16 v3, 22
    invoke-direct { v6, v3, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v1, 0
    aput-object v6, v4, v1
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 41
    move-object/from16 v47, v7
    const/4 v7, 5
    invoke-direct { v5, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v1
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v15, 42
    invoke-direct { v5, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v15, 1
    aput-object v5, v6, v15
    const/16 v5, 24
    invoke-direct { v3, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v4, v15
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v6, 2
    new-array v15, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    invoke-direct { v6, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v15, v1
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 25
    const/4 v6, 7
    invoke-direct { v1, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v1, v15, v6
    const/16 v1, 30
    invoke-direct { v3, v1, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v1, 2
    aput-object v3, v4, v1
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v6, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 11
    const/16 v15, 12
    invoke-direct { v1, v7, v15 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v1, v6, v7
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 13
    const/4 v15, 7
    invoke-direct { v1, v15, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v1, v6, v7
    const/16 v1, 24
    invoke-direct { v3, v1, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v1, 3
    aput-object v3, v4, v1
    const/16 v1, 15
    invoke-direct { v0, v1, v2, v4 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move v2, v1
    const/4 v1, 0
    move-object v15, v0
    const/16 v3, 50
    const/16 v4, 74
    const/4 v6, 6
    const/16 v7, 26
    filled-new-array { v6, v7, v3, v4 }, [I
    move-result-object v3
    const/4 v4, 4
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v7, 2
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v2, 98
    move-object/from16 v48, v8
    const/4 v8, 5
    invoke-direct { v7, v8, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v5, v1
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 99
    const/4 v8, 1
    invoke-direct { v2, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v2, v5, v8
    const/16 v2, 24
    invoke-direct { v4, v2, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v6, v1
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 45
    const/4 v8, 7
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v5, v1
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v7, 3
    const/16 v8, 46
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 28
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v6, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 15
    const/16 v7, 19
    invoke-direct { v8, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v5, v1
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 20
    const/4 v1, 2
    invoke-direct { v7, v1, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v8, 1
    aput-object v7, v5, v8
    const/16 v7, 24
    invoke-direct { v2, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v6, v1
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v7, 3
    invoke-direct { v1, v7, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v1, v5, v4
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 16
    const/16 v7, 13
    invoke-direct { v1, v7, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v1, v5, v8
    const/16 v1, 30
    invoke-direct { v2, v1, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 3
    aput-object v2, v6, v5
    invoke-direct { v0, v4, v3, v6 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v16, v0
    const/16 v2, 54
    const/16 v3, 78
    const/4 v4, 6
    filled-new-array { v4, v1, v2, v3 }, [I
    move-result-object v2
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 107
    const/4 v7, 1
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 108
    const/4 v6, 5
    invoke-direct { v4, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v7
    const/16 v4, 28
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 0
    aput-object v1, v3, v4
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 10
    const/16 v7, 46
    invoke-direct { v5, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v4
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 47
    const/4 v8, 1
    invoke-direct { v5, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v6, v8
    const/16 v5, 28
    invoke-direct { v1, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v8
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v6, 2
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 22
    invoke-direct { v6, v8, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v7, v4
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    const/16 v4, 15
    invoke-direct { v5, v4, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v7, v8
    const/16 v5, 28
    invoke-direct { v1, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v6, 2
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 14
    invoke-direct { v5, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v5, v7, v6
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 17
    invoke-direct { v5, v6, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 1
    aput-object v5, v7, v4
    const/16 v4, 28
    invoke-direct { v1, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    invoke-direct { v0, v6, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v17, v0
    const/16 v1, 56
    const/16 v2, 82
    const/4 v3, 6
    const/16 v4, 30
    filled-new-array { v3, v4, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 120
    const/4 v7, 5
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 121
    const/4 v8, 1
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v8
    const/16 v4, 30
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v3, v6
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 9
    const/16 v8, 43
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 44
    const/4 v8, 4
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 26
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v3, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 17
    const/16 v7, 22
    invoke-direct { v8, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 23
    const/4 v8, 1
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v8
    const/16 v4, 28
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v2, v3, v5
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 14
    invoke-direct { v4, v5, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v7, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 19
    const/16 v6, 15
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v4, v7, v5
    const/16 v4, 28
    invoke-direct { v2, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v2, v3, v4
    const/16 v2, 18
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v18, v0
    const/16 v1, 58
    const/16 v2, 86
    const/4 v3, 6
    const/16 v4, 30
    filled-new-array { v3, v4, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 113
    const/4 v8, 3
    invoke-direct { v5, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v5, v6, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 114
    invoke-direct { v5, v2, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 1
    aput-object v5, v6, v2
    const/16 v2, 28
    invoke-direct { v4, v2, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 44
    const/4 v8, 3
    invoke-direct { v4, v8, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 11
    const/16 v7, 45
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 26
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v3, v6
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 21
    const/16 v4, 17
    invoke-direct { v8, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v8, v7, v4
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 22
    const/4 v8, 4
    invoke-direct { v5, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v7, v6
    const/16 v4, 26
    invoke-direct { v2, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v2, v3, v5
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 9
    const/16 v4, 13
    invoke-direct { v5, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v5, v7, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 16
    const/16 v8, 14
    invoke-direct { v4, v5, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v7, v6
    const/16 v4, 26
    invoke-direct { v2, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v2, v3, v4
    const/16 v2, 19
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v19, v0
    const/16 v1, 62
    const/16 v2, 90
    const/16 v3, 34
    const/4 v4, 6
    filled-new-array { v4, v3, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 107
    const/4 v7, 3
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 108
    const/4 v8, 5
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 28
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v3, v6
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 41
    const/4 v8, 3
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 42
    const/16 v8, 13
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 26
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v3, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 15
    const/16 v7, 24
    invoke-direct { v8, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v5, v6
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 25
    const/4 v8, 5
    invoke-direct { v7, v8, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v7, v5, v6
    const/16 v7, 30
    invoke-direct { v2, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v2, v3, v5
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    invoke-direct { v5, v4, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v5, v7, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 10
    const/16 v8, 16
    invoke-direct { v4, v5, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v7, v6
    const/16 v4, 28
    invoke-direct { v2, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 3
    aput-object v2, v3, v5
    const/16 v2, 20
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v20, v0
    const/16 v1, 72
    const/16 v2, 94
    const/16 v3, 50
    const/4 v5, 6
    filled-new-array { v5, v4, v3, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 116
    invoke-direct { v5, v2, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v5, v6, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 117
    invoke-direct { v5, v2, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 1
    aput-object v5, v6, v2
    const/16 v5, 28
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 42
    const/16 v2, 17
    invoke-direct { v6, v2, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v7
    const/16 v6, 26
    invoke-direct { v4, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 1
    aput-object v4, v3, v5
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v6, 2
    new-array v8, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 22
    invoke-direct { v6, v2, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v8, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 23
    const/4 v6, 6
    invoke-direct { v2, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v2, v8, v5
    const/16 v2, 28
    invoke-direct { v4, v2, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v2, 2
    aput-object v4, v3, v2
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 19
    const/16 v6, 16
    invoke-direct { v2, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v2, v8, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 17
    const/4 v6, 6
    invoke-direct { v2, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v2, v8, v5
    const/16 v2, 30
    invoke-direct { v4, v2, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v2, 3
    aput-object v4, v3, v2
    const/16 v2, 21
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v21, v0
    const/16 v1, 74
    const/16 v2, 98
    const/16 v3, 50
    const/16 v4, 26
    filled-new-array { v6, v4, v3, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 111
    invoke-direct { v6, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v6, v5, v4
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 112
    const/4 v8, 7
    invoke-direct { v6, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v6, v5, v7
    const/16 v6, 28
    invoke-direct { v2, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v3, v4
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 46
    const/16 v7, 17
    invoke-direct { v8, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v5, v4
    const/16 v6, 28
    invoke-direct { v2, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 1
    aput-object v2, v3, v5
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v6, 2
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 24
    const/4 v6, 7
    invoke-direct { v8, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v7, v4
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v8, 25
    invoke-direct { v5, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v5, v7, v6
    const/16 v5, 30
    invoke-direct { v2, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v2, v3, v5
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 34
    const/16 v8, 13
    invoke-direct { v6, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v4
    const/16 v4, 24
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v2, v3, v4
    const/16 v2, 22
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v22, v0
    const/16 v1, 78
    const/16 v2, 102
    const/16 v3, 54
    const/4 v4, 6
    const/16 v5, 30
    filled-new-array { v4, v5, v3, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 121
    invoke-direct { v5, v2, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v5, v6, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 122
    const/4 v2, 5
    invoke-direct { v5, v2, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 1
    aput-object v5, v6, v2
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v2, 47
    const/4 v5, 4
    invoke-direct { v8, v5, v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v6, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 48
    const/16 v7, 14
    invoke-direct { v2, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v2, v6, v5
    const/16 v2, 28
    invoke-direct { v4, v2, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v5
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 11
    const/16 v5, 24
    invoke-direct { v8, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v8, v6, v4
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 25
    invoke-direct { v5, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v8, 1
    aput-object v5, v6, v8
    const/16 v5, 30
    invoke-direct { v2, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v6, 2
    aput-object v2, v3, v6
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 15
    const/16 v8, 16
    invoke-direct { v6, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 14
    invoke-direct { v4, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 30
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v2, v3, v4
    const/16 v2, 23
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v23, v0
    const/16 v1, 80
    const/16 v2, 106
    const/16 v3, 54
    const/4 v4, 6
    const/16 v5, 28
    filled-new-array { v4, v5, v3, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v6, 2
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 117
    invoke-direct { v6, v4, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v6, v7, v4
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 118
    invoke-direct { v6, v2, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 1
    aput-object v6, v7, v2
    const/16 v6, 30
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v3, v4
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v6, 2
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 45
    const/4 v2, 6
    invoke-direct { v8, v2, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v7, v4
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 14
    const/16 v8, 46
    invoke-direct { v2, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v2, v7, v6
    const/16 v2, 28
    invoke-direct { v5, v2, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v5, v3, v6
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 11
    const/16 v6, 24
    invoke-direct { v8, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v7, v4
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v8, 25
    invoke-direct { v5, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v8, 1
    aput-object v5, v7, v8
    const/16 v5, 30
    invoke-direct { v2, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v7, 2
    aput-object v2, v3, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v7, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    invoke-direct { v7, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v8, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v6, 2
    const/16 v7, 17
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v8, v6
    invoke-direct { v2, v5, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v2, v3, v4
    const/16 v2, 24
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v24, v0
    const/16 v1, 84
    const/16 v2, 110
    const/16 v3, 32
    const/16 v4, 58
    const/4 v5, 6
    filled-new-array { v5, v3, v4, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 8
    const/16 v8, 106
    invoke-direct { v5, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v5, v6, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 107
    invoke-direct { v5, v2, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 1
    aput-object v5, v6, v2
    const/16 v2, 26
    invoke-direct { v4, v2, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 8
    const/16 v8, 47
    invoke-direct { v4, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 48
    const/16 v8, 13
    invoke-direct { v4, v8, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 28
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v3, v6
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v4, 7
    const/16 v6, 24
    invoke-direct { v8, v4, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v5, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 22
    const/16 v8, 25
    invoke-direct { v4, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v8, 1
    aput-object v4, v5, v8
    const/16 v4, 30
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v2, v3, v5
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 15
    invoke-direct { v5, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v4, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v7, 13
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v5, v4, v6
    const/16 v5, 30
    invoke-direct { v2, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v2, v3, v4
    const/16 v2, 25
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v25, v0
    const/16 v1, 86
    const/16 v2, 114
    const/16 v3, 58
    const/4 v4, 6
    filled-new-array { v4, v5, v3, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 10
    const/16 v8, 114
    invoke-direct { v6, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v6, v5, v7
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 115
    invoke-direct { v6, v4, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v8, 1
    aput-object v6, v5, v8
    const/16 v6, 28
    invoke-direct { v2, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v3, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 19
    const/16 v8, 46
    invoke-direct { v4, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v6, 4
    const/16 v8, 47
    invoke-direct { v4, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 28
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v2, v3, v6
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v8, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 22
    invoke-direct { v5, v4, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v8, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    const/4 v7, 6
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v5, v8, v6
    invoke-direct { v2, v4, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 2
    aput-object v2, v3, v4
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 33
    const/16 v8, 16
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v4, v5, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v7, 4
    const/16 v8, 17
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    const/16 v4, 30
    invoke-direct { v2, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v2, v3, v4
    const/16 v2, 26
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v26, v0
    const/16 v1, 90
    const/16 v2, 118
    const/16 v3, 34
    const/16 v4, 62
    const/4 v5, 6
    filled-new-array { v5, v3, v4, v1, v2 }, [I
    move-result-object v1
    const/4 v2, 4
    new-array v3, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 8
    const/16 v8, 122
    invoke-direct { v5, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v5, v6, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 123
    invoke-direct { v5, v2, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v2, 1
    aput-object v5, v6, v2
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 45
    const/16 v2, 22
    invoke-direct { v8, v2, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v6, v7
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v5, 3
    const/16 v7, 46
    invoke-direct { v2, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v2, v6, v5
    const/16 v2, 28
    invoke-direct { v4, v2, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v5
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 8
    const/16 v4, 23
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v7, v6, v4
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 24
    const/16 v8, 26
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v6, v5
    const/16 v4, 30
    invoke-direct { v2, v4, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v6, 2
    aput-object v2, v3, v6
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 12
    const/16 v4, 15
    invoke-direct { v6, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v6, v7, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    const/16 v8, 28
    invoke-direct { v4, v8, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v7, v5
    const/16 v4, 30
    invoke-direct { v2, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v2, v3, v4
    const/16 v2, 27
    invoke-direct { v0, v2, v1, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v27, v0
    const/4 v1, 6
    new-array v2, v1, [I
    fill-array-data v2, :L0
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 117
    const/4 v7, 3
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 10
    const/16 v8, 118
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 45
    const/4 v8, 3
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 23
    const/16 v8, 46
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 28
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v7
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v4, 4
    const/16 v7, 24
    invoke-direct { v8, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 31
    const/16 v7, 25
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 2
    aput-object v1, v3, v4
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 11
    const/16 v7, 15
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 31
    const/16 v7, 16
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 28
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v28, v0
    const/4 v1, 6
    new-array v2, v1, [I
    fill-array-data v2, :L1
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 116
    const/4 v7, 7
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 117
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 21
    const/16 v8, 45
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v7, 7
    const/16 v8, 46
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 28
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v7
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 23
    invoke-direct { v8, v7, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 37
    const/16 v6, 24
    invoke-direct { v4, v8, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v1, v3, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 15
    const/16 v8, 19
    invoke-direct { v5, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v5, v6, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 16
    const/16 v8, 26
    invoke-direct { v4, v8, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v6, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 29
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v29, v0
    const/4 v1, 6
    new-array v2, v1, [I
    fill-array-data v2, :L2
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 115
    const/4 v7, 5
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 10
    const/16 v8, 116
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 19
    const/16 v8, 47
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 48
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 28
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 24
    const/16 v8, 15
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v7, v5, v4
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 25
    invoke-direct { v7, v4, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v5, v6
    const/16 v7, 30
    invoke-direct { v1, v7, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v1, v3, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    invoke-direct { v5, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v5, v7, v6
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 16
    invoke-direct { v5, v4, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 1
    aput-object v5, v7, v4
    const/16 v4, 30
    invoke-direct { v1, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 3
    aput-object v1, v3, v5
    invoke-direct { v0, v4, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v30, v0
    const/4 v1, 6
    new-array v2, v1, [I
    fill-array-data v2, :L3
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 115
    const/16 v7, 13
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 116
    const/4 v8, 3
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 46
    invoke-direct { v8, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v5, v6
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 29
    const/16 v8, 47
    invoke-direct { v6, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v6, v5, v7
    const/16 v6, 28
    invoke-direct { v1, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v7
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 42
    const/16 v4, 24
    invoke-direct { v6, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v6, v5, v4
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 25
    invoke-direct { v6, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v6, v5, v7
    const/16 v6, 30
    invoke-direct { v1, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v1, v3, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    const/16 v7, 15
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v5, v8, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 16
    const/16 v6, 28
    invoke-direct { v4, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v4, v8, v5
    const/16 v4, 30
    invoke-direct { v1, v4, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 31
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v31, v0
    const/4 v1, 6
    new-array v2, v1, [I
    fill-array-data v2, :L4
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v4, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 115
    const/16 v7, 17
    invoke-direct { v5, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v5, v4, v6
    const/16 v5, 30
    invoke-direct { v1, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 10
    const/16 v8, 46
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 23
    const/16 v7, 47
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 28
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 10
    const/16 v4, 24
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v7, v5, v4
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 35
    const/16 v4, 25
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v5, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v1, v3, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 15
    const/16 v8, 19
    invoke-direct { v5, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v5, v7, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 35
    const/16 v8, 16
    invoke-direct { v4, v5, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v7, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 32
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v32, v0
    const/4 v1, 6
    new-array v2, v1, [I
    fill-array-data v2, :L5
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 115
    const/16 v7, 17
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 116
    const/4 v8, 1
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v8
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 14
    const/16 v8, 46
    invoke-direct { v7, v4, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 21
    const/16 v7, 47
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 28
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 29
    const/16 v4, 24
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v7, v5, v4
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 25
    const/16 v8, 19
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v5, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v1, v3, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 11
    const/16 v4, 15
    invoke-direct { v5, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v5, v7, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 16
    const/16 v8, 46
    invoke-direct { v4, v8, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v7, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 33
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v33, v0
    const/4 v1, 6
    new-array v2, v1, [I
    fill-array-data v2, :L6
    const/4 v3, 4
    new-array v4, v3, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 115
    const/16 v8, 13
    invoke-direct { v5, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v5, v6, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 116
    invoke-direct { v5, v1, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v1, 1
    aput-object v5, v6, v1
    const/16 v5, 30
    invoke-direct { v3, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v4, v7
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v1, 46
    const/16 v5, 14
    invoke-direct { v8, v5, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v6, v7
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 23
    const/16 v7, 47
    invoke-direct { v1, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v1, v6, v5
    const/16 v1, 28
    invoke-direct { v3, v1, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v4, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v3, 2
    new-array v6, v3, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 44
    const/16 v3, 24
    invoke-direct { v7, v8, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v3, 0
    aput-object v7, v6, v3
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v3, 25
    const/4 v8, 7
    invoke-direct { v7, v8, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v6, v5
    const/16 v3, 30
    invoke-direct { v1, v3, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v6, 2
    aput-object v1, v4, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 59
    const/16 v3, 16
    invoke-direct { v6, v8, v3 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v3, 0
    aput-object v6, v7, v3
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 17
    invoke-direct { v3, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v3, v7, v5
    const/16 v3, 30
    invoke-direct { v1, v3, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v3, 3
    aput-object v1, v4, v3
    const/16 v1, 34
    invoke-direct { v0, v1, v2, v4 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v34, v0
    const/4 v1, 7
    new-array v2, v1, [I
    fill-array-data v2, :L7
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 12
    const/16 v7, 121
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 122
    const/4 v8, 7
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 12
    const/16 v8, 47
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 48
    const/16 v7, 26
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 28
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 39
    const/16 v4, 24
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v7, v5, v4
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 25
    const/16 v8, 14
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v5, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v1, v3, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 15
    const/16 v8, 22
    invoke-direct { v5, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v5, v7, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 41
    const/16 v8, 16
    invoke-direct { v4, v5, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v7, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 35
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v35, v0
    const/4 v1, 7
    new-array v2, v1, [I
    fill-array-data v2, :L8
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 121
    const/4 v7, 6
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 122
    const/16 v7, 14
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/4 v7, 6
    const/16 v8, 47
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 34
    const/16 v7, 48
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 28
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 46
    const/16 v8, 24
    invoke-direct { v7, v4, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v7, v5, v4
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 10
    const/16 v4, 25
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v5, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v5, 2
    aput-object v1, v3, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v7, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 15
    invoke-direct { v8, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v8, v7, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 64
    const/16 v8, 16
    invoke-direct { v4, v5, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v7, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 36
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v36, v0
    const/4 v1, 7
    new-array v2, v1, [I
    fill-array-data v2, :L9
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 122
    const/16 v8, 17
    invoke-direct { v5, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v5, v6, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 123
    invoke-direct { v5, v1, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v1, 1
    aput-object v5, v6, v1
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 29
    const/16 v1, 46
    invoke-direct { v8, v5, v1 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v6, v7
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 14
    const/16 v8, 47
    invoke-direct { v1, v5, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v1, v6, v5
    const/16 v1, 28
    invoke-direct { v4, v1, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 49
    const/16 v5, 24
    invoke-direct { v8, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v6, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 10
    const/16 v7, 25
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v6, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v6, 2
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v8, v6, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v6, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 15
    invoke-direct { v6, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v6, v8, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 16
    const/16 v6, 46
    invoke-direct { v4, v6, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v8, v7
    const/16 v4, 30
    invoke-direct { v1, v4, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 37
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v37, v0
    const/4 v1, 7
    new-array v2, v1, [I
    fill-array-data v2, :L10
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 122
    invoke-direct { v5, v1, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v1, 0
    aput-object v5, v6, v1
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 18
    const/16 v8, 123
    invoke-direct { v5, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v5, v6, v7
    const/16 v5, 30
    invoke-direct { v4, v5, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v1
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 13
    const/16 v7, 46
    invoke-direct { v8, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v8, v6, v1
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v5, 32
    const/16 v7, 47
    invoke-direct { v1, v5, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v5, 1
    aput-object v1, v6, v5
    const/16 v1, 28
    invoke-direct { v4, v1, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v5
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v6, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 48
    const/16 v4, 24
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v7, v6, v4
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 25
    const/16 v8, 14
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v6, v5
    const/16 v4, 30
    invoke-direct { v1, v4, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 2
    aput-object v1, v3, v4
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 42
    const/16 v7, 15
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 32
    const/16 v7, 16
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 38
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v38, v0
    const/4 v1, 7
    new-array v2, v1, [I
    fill-array-data v2, :L11
    const/4 v1, 4
    new-array v3, v1, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v5, 2
    new-array v6, v5, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 20
    const/16 v8, 117
    invoke-direct { v5, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 0
    aput-object v5, v6, v7
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 118
    invoke-direct { v5, v1, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v1, 1
    aput-object v5, v6, v1
    const/16 v1, 30
    invoke-direct { v4, v1, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v4, v3, v7
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 40
    const/16 v8, 47
    invoke-direct { v4, v6, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v7
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 48
    const/4 v7, 7
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 28
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v1, v3, v6
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 43
    const/16 v4, 24
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v7, v5, v4
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v4, 25
    const/16 v8, 22
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v7, v5, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 2
    aput-object v1, v3, v4
    new-instance v1, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 10
    const/16 v7, 15
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 67
    const/16 v7, 16
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 30
    invoke-direct { v1, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v1, v3, v4
    const/16 v1, 39
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Version;
    move-object/from16 v39, v0
    const/4 v1, 7
    new-array v1, v1, [I
    fill-array-data v1, :L12
    const/4 v2, 4
    new-array v2, v2, [Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 118
    const/16 v7, 19
    invoke-direct { v4, v7, v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 119
    const/4 v8, 6
    invoke-direct { v4, v8, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v7, 1
    aput-object v4, v5, v7
    const/16 v4, 30
    invoke-direct { v3, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v2, v6
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 18
    const/16 v8, 47
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 31
    const/16 v7, 48
    invoke-direct { v4, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v4, v5, v6
    const/16 v4, 28
    invoke-direct { v3, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    aput-object v3, v2, v6
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    const/4 v4, 2
    new-array v5, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v8, 34
    const/16 v4, 24
    invoke-direct { v7, v8, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v4, 0
    aput-object v7, v5, v4
    new-instance v4, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v7, 34
    const/16 v8, 25
    invoke-direct { v4, v7, v8 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    aput-object v4, v5, v6
    const/16 v4, 30
    invoke-direct { v3, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 2
    aput-object v3, v2, v4
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    new-array v4, v4, [Lcom/google/zxing/qrcode/decoder/Version$ECB;
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 20
    const/16 v7, 15
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 0
    aput-object v5, v4, v6
    new-instance v5, Lcom/google/zxing/qrcode/decoder/Version$ECB;
    const/16 v6, 61
    const/16 v7, 16
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;-><init>(II)V
    const/4 v6, 1
    aput-object v5, v4, v6
    const/16 v5, 30
    invoke-direct { v3, v5, v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;-><init>(I[Lcom/google/zxing/qrcode/decoder/Version$ECB;)V
    const/4 v4, 3
    aput-object v3, v2, v4
    const/16 v3, 40
    invoke-direct { v0, v3, v1, v2 }, Lcom/google/zxing/qrcode/decoder/Version;-><init>(I[I[Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;)V
    move-object/from16 v0, v40
    move-object/from16 v1, v41
    move-object/from16 v2, v42
    move-object/from16 v3, v43
    move-object/from16 v4, v44
    move-object/from16 v5, v45
    move-object/from16 v6, v46
    move-object/from16 v7, v47
    move-object/from16 v8, v48
    filled-new-array/range { v0 .. v39 }, [Lcom/google/zxing/qrcode/decoder/Version;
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
