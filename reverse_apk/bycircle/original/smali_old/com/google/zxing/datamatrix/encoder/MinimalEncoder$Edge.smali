.class final Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
.super Ljava/lang/Object;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Edge"
.end annotation

.field final static synthetic $assertionsDisabled:Z

.field private final static allCodewordCapacities:[I

.field private final static rectangularCodewordCapacities:[I

.field private final static squareCodewordCapacities:[I

.field private final cachedTotalSize:I

.field private final characterLength:I

.field private final fromPosition:I

.field private final input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;

.field private final mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;

.field private final previous:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;

.method static constructor <clinit>()V
  .registers 1
  .line 480
    const-class v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;
    const/16 v0, 28
  .line 481
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->allCodewordCapacities:[I
    const/16 v0, 24
  .line 483
    new-array v0, v0, [I
    fill-array-data v0, :L1
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->squareCodewordCapacities:[I
    const/4 v0, 6
  .line 485
    new-array v0, v0, [I
    fill-array-data v0, :L2
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->rectangularCodewordCapacities:[I
    return-void
  :L0
  .array-data 4
    3t 0t 0t 0t
    5t 0t 0t 0t
    8t 0t 0t 0t
    10t 0t 0t 0t
    12t 0t 0t 0t
    16t 0t 0t 0t
    18t 0t 0t 0t
    22t 0t 0t 0t
    30t 0t 0t 0t
    32t 0t 0t 0t
    36t 0t 0t 0t
    44t 0t 0t 0t
    49t 0t 0t 0t
    62t 0t 0t 0t
    86t 0t 0t 0t
    114t 0t 0t 0t
    -112t 0t 0t 0t
    -82t 0t 0t 0t
    -52t 0t 0t 0t
    24t 1t 0t 0t
    112t 1t 0t 0t
    -56t 1t 0t 0t
    64t 2t 0t 0t
    -72t 2t 0t 0t
    48t 3t 0t 0t
    26t 4t 0t 0t
    24t 5t 0t 0t
    22t 6t 0t 0t
  .end array-data
  :L1
  .array-data 4
    3t 0t 0t 0t
    5t 0t 0t 0t
    8t 0t 0t 0t
    12t 0t 0t 0t
    18t 0t 0t 0t
    22t 0t 0t 0t
    30t 0t 0t 0t
    36t 0t 0t 0t
    44t 0t 0t 0t
    62t 0t 0t 0t
    86t 0t 0t 0t
    114t 0t 0t 0t
    -112t 0t 0t 0t
    -82t 0t 0t 0t
    -52t 0t 0t 0t
    24t 1t 0t 0t
    112t 1t 0t 0t
    -56t 1t 0t 0t
    64t 2t 0t 0t
    -72t 2t 0t 0t
    48t 3t 0t 0t
    26t 4t 0t 0t
    24t 5t 0t 0t
    22t 6t 0t 0t
  .end array-data
  :L2
  .array-data 4
    5t 0t 0t 0t
    10t 0t 0t 0t
    16t 0t 0t 0t
    33t 0t 0t 0t
    32t 0t 0t 0t
    49t 0t 0t 0t
  .end array-data
.end method

.method private constructor <init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  .registers 10
  .line 493
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 494
    iput-object p1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
  .line 495
    iput-object p2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .line 496
    iput p3, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
  .line 497
    iput p4, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
  .line 498
    iput-object p5, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->previous:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    const/4 p4, 0
    if-eqz p5, :L0
  .line 501
    iget p5, p5, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->cachedTotalSize:I
    goto :L1
  :L0
    move p5, p4
  :L1
  .line 503
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getPreviousMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v0
  .line 519
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    invoke-virtual { p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v2
    aget v1, v1, v2
    packed-switch v1, :L25
    goto/16 :L24
  :L2
    add-int/lit8 p1, p5, 3
  .line 566
    sget-object p2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p2, :L6
    sget-object p2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->B256:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v0, p2, :L3
    goto :L6
  :L3
  .line 568
    sget-object p2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p2, :L5
    sget-object p2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p2, :L5
    sget-object p2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v0, p2, :L4
    goto :L5
  :L4
    move p5, p1
    goto/16 :L24
  :L5
    add-int/lit8 p5, p5, 5
    goto/16 :L24
  :L6
    add-int/lit8 p5, p5, 4
    goto/16 :L24
  :L7
  .line 549
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne p2, v1, :L8
    add-int/lit8 p5, p5, 2
    goto :L10
  :L8
    const/4 v1, 1
  .line 552
    new-array v2, v1, [I
  .line 553
    sget-object v3, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne p2, v3, :L9
    move p4, v1
  :L9
    invoke-static { p1, p3, p4, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->getNumberOfC40Words(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;IZ[I)I
    move-result p1
    mul-int/lit8 p1, p1, 2
    add-int/2addr p5, p1
  :L10
  .line 556
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p1, :L23
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->B256:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v0, p1, :L11
    goto/16 :L23
  :L11
    if-eq v0, p2, :L24
  .line 558
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p1, :L18
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p1, :L18
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v0, p1, :L24
    goto :L18
  :L12
    add-int/lit8 p1, p5, 1
  .line 533
    sget-object p2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->B256:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p2, :L14
  :L13
    add-int/lit8 p5, p5, 2
    goto :L16
  :L14
  .line 535
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getB256Size()I
    move-result p2
    const/16 p3, 250
    if-ne p2, p3, :L15
    goto :L13
  :L15
    move p5, p1
  :L16
  .line 538
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v0, p1, :L17
    goto :L23
  :L17
  .line 540
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p1, :L18
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p1, :L18
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v0, p1, :L24
  :L18
    add-int/lit8 p5, p5, 2
    goto :L24
  :L19
    add-int/lit8 p2, p5, 1
  .line 522
    invoke-virtual { p1, p3 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->isECI(I)Z
    move-result p4
    if-nez p4, :L21
    invoke-virtual { p1, p3 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result p3
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result p1
    invoke-static { p3, p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isExtendedASCII(CI)Z
    move-result p1
    if-eqz p1, :L20
    goto :L21
  :L20
    move p5, p2
    goto :L22
  :L21
    add-int/lit8 p5, p5, 2
  :L22
  .line 525
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p1, :L23
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, p1, :L23
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v0, p1, :L24
  :L23
    add-int/lit8 p5, p5, 1
  :L24
  .line 575
    iput p5, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->cachedTotalSize:I
    return-void
  :L25
  .packed-switch 1
    :L19
    :L12
    :L7
    :L7
    :L7
    :L2
  .end packed-switch
.end method

.method synthetic constructor <init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;)V
  .registers 7
  .line 480
    invoke-direct/range { p0 .. p5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;IILcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
    return-void
.end method

.method static synthetic access$100(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)I
  .registers 1
  .line 480
    iget p0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    return p0
.end method

.method static synthetic access$1000(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
  .registers 1
  .line 480
    iget-object p0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    return-object p0
.end method

.method static synthetic access$1100(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .registers 1
  .line 480
    iget-object p0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-object p0
.end method

.method static synthetic access$1200(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
  .registers 1
  .line 480
    iget-object p0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->previous:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    return-object p0
.end method

.method static synthetic access$200(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)I
  .registers 1
  .line 480
    iget p0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
    return p0
.end method

.method static synthetic access$300(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)I
  .registers 1
  .line 480
    iget p0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->cachedTotalSize:I
    return p0
.end method

.method static getBytes(I)[B
  .registers 3
    int-to-byte p0, p0
    const/4 v0, 1
  .line 714
    new-array v0, v0, [B
    const/4 v1, 0
    aput-byte p0, v0, v1
    return-object v0
.end method

.method static getBytes(II)[B
  .registers 4
    int-to-byte p0, p0
    int-to-byte p1, p1
    const/4 v0, 2
  .line 721
    new-array v0, v0, [B
    const/4 v1, 0
    aput-byte p0, v0, v1
    const/4 p0, 1
    aput-byte p1, v0, p0
    return-object v0
.end method

.method private static getC40Value(ZICI)I
  .registers 13
    if-ne p2, p3, :L0
    const/16 p0, 27
    return p0
  :L0
    const/16 p3, 127
    const/16 v0, 95
    const/16 v1, 90
    const/16 v2, 57
    const/16 v3, 47
    const/16 v4, 32
    const/16 v5, 31
    const/16 v6, 64
    const/4 v7, 3
    if-eqz p0, :L9
    if-gt p2, v5, :L1
    goto :L8
  :L1
    if-ne p2, v4, :L2
    move p2, v7
    goto :L8
  :L2
    if-gt p2, v3, :L3
    add-int/lit8 p2, p2, -33
    goto :L8
  :L3
    if-gt p2, v2, :L4
    add-int/lit8 p2, p2, -44
    goto :L8
  :L4
    if-gt p2, v6, :L5
    add-int/lit8 p2, p2, -43
    goto :L8
  :L5
    if-gt p2, v1, :L6
    add-int/lit8 p2, p2, -51
    goto :L8
  :L6
    if-gt p2, v0, :L7
    add-int/lit8 p2, p2, -69
    goto :L8
  :L7
    if-gt p2, p3, :L8
    add-int/lit8 p2, p2, -96
  :L8
    return p2
  :L9
    const/4 p0, 0
    if-nez p2, :L11
  :L10
    move p2, p0
    goto/16 :L22
  :L11
    if-nez p1, :L12
    if-gt p2, v7, :L12
    add-int/lit8 p2, p2, -1
    goto :L22
  :L12
    const/4 v8, 1
    if-ne p1, v8, :L13
    if-gt p2, v5, :L13
    goto :L22
  :L13
    if-ne p2, v4, :L14
    move p2, v7
    goto :L22
  :L14
    const/16 p1, 33
    if-lt p2, p1, :L15
    if-gt p2, v3, :L15
    add-int/lit8 p2, p2, -33
    goto :L22
  :L15
    const/16 p1, 48
    if-lt p2, p1, :L16
    if-gt p2, v2, :L16
    add-int/lit8 p2, p2, -44
    goto :L22
  :L16
    const/16 p1, 58
    if-lt p2, p1, :L17
    if-gt p2, v6, :L17
    add-int/lit8 p2, p2, -43
    goto :L22
  :L17
    const/16 p1, 65
    if-lt p2, p1, :L18
    if-gt p2, v1, :L18
    add-int/lit8 p2, p2, -64
    goto :L22
  :L18
    const/16 p1, 91
    if-lt p2, p1, :L19
    if-gt p2, v0, :L19
    add-int/lit8 p2, p2, -69
    goto :L22
  :L19
    const/16 p1, 96
    if-ne p2, p1, :L20
    goto :L10
  :L20
    const/16 p0, 97
    if-lt p2, p0, :L21
    const/16 p0, 122
    if-gt p2, p0, :L21
    add-int/lit8 p2, p2, -83
    goto :L22
  :L21
    const/16 p0, 123
    if-lt p2, p0, :L22
    if-gt p2, p3, :L22
    add-int/lit8 p2, p2, -96
  :L22
    return p2
.end method

.method static getShiftValue(CZI)I
  .registers 4
    if-eqz p1, :L0
  .line 752
    invoke-static { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->access$600(C)Z
    move-result v0
    if-nez v0, :L1
  :L0
    if-nez p1, :L2
  .line 753
    invoke-static { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->access$700(C)Z
    move-result v0
    if-eqz v0, :L2
  :L1
    const/4 p0, 0
    goto :L6
  :L2
    if-eqz p1, :L3
  .line 754
    invoke-static { p0, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->access$800(CI)Z
    move-result v0
    if-nez v0, :L4
  :L3
    if-nez p1, :L5
  .line 755
    invoke-static { p0, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->access$900(CI)Z
    move-result p0
    if-eqz p0, :L5
  :L4
    const/4 p0, 1
    goto :L6
  :L5
    const/4 p0, 2
  :L6
    return p0
.end method

.method private static getX12Value(C)I
  .registers 2
    const/16 v0, 13
    if-ne p0, v0, :L0
    const/4 p0, 0
    goto :L5
  :L0
    const/16 v0, 42
    if-ne p0, v0, :L1
    const/4 p0, 1
    goto :L5
  :L1
    const/16 v0, 62
    if-ne p0, v0, :L2
    const/4 p0, 2
    goto :L5
  :L2
    const/16 v0, 32
    if-ne p0, v0, :L3
    const/4 p0, 3
    goto :L5
  :L3
    const/16 v0, 48
    if-lt p0, v0, :L4
    const/16 v0, 57
    if-gt p0, v0, :L4
    add-int/lit8 p0, p0, -44
    goto :L5
  :L4
    const/16 v0, 65
    if-lt p0, v0, :L5
    const/16 v0, 90
    if-gt p0, v0, :L5
    add-int/lit8 p0, p0, -51
  :L5
    return p0
.end method

.method static setC40Word([BIIII)V
  .registers 5
    and-int/lit16 p2, p2, 255
    mul-int/lit16 p2, p2, 1600
    and-int/lit16 p3, p3, 255
    mul-int/lit8 p3, p3, 40
    add-int/2addr p2, p3
    and-int/lit16 p3, p4, 255
    add-int/2addr p2, p3
    add-int/lit8 p2, p2, 1
  .line 727
    div-int/lit16 p3, p2, 256
    int-to-byte p3, p3
    aput-byte p3, p0, p1
    add-int/lit8 p1, p1, 1
  .line 728
    rem-int/lit16 p2, p2, 256
    int-to-byte p2, p2
    aput-byte p2, p0, p1
    return-void
.end method

.method getB256Size()I
  .registers 5
    const/4 v0, 0
    move-object v1, p0
  :L0
    if-eqz v1, :L1
  .line 582
    iget-object v2, v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    sget-object v3, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->B256:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v2, v3, :L1
    const/16 v2, 250
    if-gt v0, v2, :L1
    add-int/lit8 v0, v0, 1
  .line 584
    iget-object v1, v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->previous:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    goto :L0
  :L1
    return v0
.end method

.method getC40Words(ZI)[B
  .registers 10
  .line 789
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 0
    move v2, v1
  :L0
  .line 790
    iget v3, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
    if-ge v2, v3, :L9
  .line 791
    iget-object v3, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    add-int/2addr v4, v2
    invoke-virtual { v3, v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v3
    if-eqz p1, :L1
  .line 792
    invoke-static { v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeC40(C)Z
    move-result v4
    if-nez v4, :L2
  :L1
    if-nez p1, :L3
    invoke-static { v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeText(C)Z
    move-result v4
    if-eqz v4, :L3
  :L2
  .line 793
    invoke-static { p1, v1, v3, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getC40Value(ZICI)I
    move-result v3
    int-to-byte v3, v3
    invoke-static { v3 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto/16 :L8
  :L3
  .line 794
    invoke-static { v3, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isExtendedASCII(CI)Z
    move-result v4
    if-nez v4, :L4
  .line 795
    invoke-static { v3, p1, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getShiftValue(CZI)I
    move-result v4
    int-to-byte v5, v4
  .line 796
    invoke-static { v5 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v5
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 797
    invoke-static { p1, v4, v3, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getC40Value(ZICI)I
    move-result v3
    int-to-byte v3, v3
    invoke-static { v3 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L8
  :L4
    and-int/lit16 v3, v3, 255
    add-int/lit8 v3, v3, -128
    int-to-char v3, v3
    const/16 v4, 30
    const/4 v5, 1
    if-eqz p1, :L5
  .line 800
    invoke-static { v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeC40(C)Z
    move-result v6
    if-nez v6, :L6
  :L5
    if-nez p1, :L7
  .line 801
    invoke-static { v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeText(C)Z
    move-result v6
    if-eqz v6, :L7
  :L6
  .line 802
    invoke-static { v5 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v5
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 803
    invoke-static { v4 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v4
    invoke-interface { v0, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 804
    invoke-static { p1, v1, v3, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getC40Value(ZICI)I
    move-result v3
    int-to-byte v3, v3
    invoke-static { v3 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L8
  :L7
  .line 806
    invoke-static { v5 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v5
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 807
    invoke-static { v4 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v4
    invoke-interface { v0, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 808
    invoke-static { v3, p1, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getShiftValue(CZI)I
    move-result v4
    int-to-byte v5, v4
  .line 809
    invoke-static { v5 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v5
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 810
    invoke-static { p1, v4, v3, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getC40Value(ZICI)I
    move-result v3
    int-to-byte v3, v3
    invoke-static { v3 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L8
    add-int/lit8 v2, v2, 1
    goto/16 :L0
  :L9
  .line 815
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p1
    rem-int/lit8 p1, p1, 3
    if-eqz p1, :L10
  .line 817
    invoke-static { v1 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L10
  .line 820
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p1
    div-int/lit8 p1, p1, 3
    mul-int/lit8 p1, p1, 2
    new-array p1, p1, [B
    move p2, v1
  :L11
  .line 822
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    if-ge v1, v2, :L12
  .line 823
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Byte;
    invoke-virtual { v2 }, Ljava/lang/Byte;->byteValue()B
    move-result v2
    and-int/lit16 v2, v2, 255
    add-int/lit8 v3, v1, 1
    invoke-interface { v0, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Byte;
    invoke-virtual { v3 }, Ljava/lang/Byte;->byteValue()B
    move-result v3
    and-int/lit16 v3, v3, 255
    add-int/lit8 v4, v1, 2
    invoke-interface { v0, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Byte;
    invoke-virtual { v4 }, Ljava/lang/Byte;->byteValue()B
    move-result v4
    and-int/lit16 v4, v4, 255
    invoke-static { p1, p2, v2, v3, v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->setC40Word([BIIII)V
    add-int/lit8 p2, p2, 2
    add-int/lit8 v1, v1, 3
    goto :L11
  :L12
    return-object p1
.end method

.method getCodewordsRemaining(I)I
  .registers 3
  .line 709
    invoke-virtual { p0, p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getMinSymbolSize(I)I
    move-result v0
    sub-int/2addr v0, p1
    return v0
.end method

.method getDataBytes()[B
  .registers 5
  .line 900
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    iget-object v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 0
    const/4 v2, 1
    packed-switch v0, :L10
  .line 925
    new-array v0, v1, [B
    return-object v0
  :L0
  .line 922
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getEDFBytes()[B
    move-result-object v0
    return-object v0
  :L1
  .line 920
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getX12Words()[B
    move-result-object v0
    return-object v0
  :L2
  .line 918
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v0
    invoke-virtual { p0, v1, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getC40Words(ZI)[B
    move-result-object v0
    return-object v0
  :L3
  .line 916
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v0
    invoke-virtual { p0, v2, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getC40Words(ZI)[B
    move-result-object v0
    return-object v0
  :L4
  .line 914
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L5
  .line 902
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->isECI(I)Z
    move-result v0
    if-eqz v0, :L6
  .line 903
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getECIValue(I)I
    move-result v0
    add-int/2addr v0, v2
    const/16 v1, 241
    invoke-static { v1, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(II)[B
    move-result-object v0
    return-object v0
  :L6
  .line 904
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    iget-object v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v1
    invoke-static { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isExtendedASCII(CI)Z
    move-result v0
    if-eqz v0, :L7
  .line 905
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    add-int/lit8 v0, v0, -127
    const/16 v1, 235
    invoke-static { v1, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(II)[B
    move-result-object v0
    return-object v0
  :L7
  .line 906
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
    const/4 v1, 2
    if-ne v0, v1, :L8
  .line 907
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    add-int/lit8 v0, v0, -48
    mul-int/lit8 v0, v0, 10
    iget-object v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v3, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    add-int/2addr v3, v2
    invoke-virtual { v1, v3 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v1
    add-int/2addr v0, v1
    add-int/lit8 v0, v0, 82
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L8
  .line 908
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->isFNC1(I)Z
    move-result v0
    if-eqz v0, :L9
    const/16 v0, 232
  .line 909
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L9
  .line 911
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    add-int/2addr v0, v2
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L10
  .packed-switch 1
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method getEDFBytes()[B
  .registers 13
  .line 830
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
    int-to-double v0, v0
    const-wide/high16 v2, 16400
    div-double/2addr v0, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
    mul-int/lit8 v1, v0, 3
  .line 831
    new-array v1, v1, [B
  .line 832
    iget v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
  .line 833
    iget v3, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
    add-int/2addr v3, v2
    const/4 v4, 1
    sub-int/2addr v3, v4
    iget-object v5, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->length()I
    move-result v5
    sub-int/2addr v5, v4
    invoke-static { v3, v5 }, Ljava/lang/Math;->min(II)I
    move-result v3
    const/4 v5, 0
    move v6, v5
  :L0
    if-ge v6, v0, :L7
    const/4 v7, 4
  .line 835
    new-array v8, v7, [I
    move v9, v5
  :L1
    if-ge v9, v7, :L6
    if-gt v2, v3, :L2
  .line 838
    iget-object v10, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    add-int/lit8 v11, v2, 1
    invoke-virtual { v10, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v2
    and-int/lit8 v2, v2, 63
    aput v2, v8, v9
    move v2, v11
    goto :L5
  :L2
    add-int/lit8 v10, v3, 1
    if-ne v2, v10, :L3
    const/16 v10, 31
    goto :L4
  :L3
    move v10, v5
  :L4
  .line 840
    aput v10, v8, v9
  :L5
    add-int/lit8 v9, v9, 1
    goto :L1
  :L6
  .line 843
    aget v7, v8, v5
    shl-int/lit8 v7, v7, 18
  .line 844
    aget v9, v8, v4
    shl-int/lit8 v9, v9, 12
    or-int/2addr v7, v9
    const/4 v9, 2
  .line 845
    aget v9, v8, v9
    shl-int/lit8 v9, v9, 6
    or-int/2addr v7, v9
    const/4 v9, 3
  .line 846
    aget v8, v8, v9
    or-int/2addr v7, v8
    shr-int/lit8 v8, v7, 16
    and-int/lit16 v8, v8, 255
    int-to-byte v8, v8
  .line 847
    aput-byte v8, v1, v6
    add-int/lit8 v8, v6, 1
    shr-int/lit8 v9, v7, 8
    and-int/lit16 v9, v9, 255
    int-to-byte v9, v9
  .line 848
    aput-byte v9, v1, v8
    add-int/lit8 v8, v6, 2
    and-int/lit16 v7, v7, 255
    int-to-byte v7, v7
  .line 849
    aput-byte v7, v1, v8
    add-int/lit8 v6, v6, 3
    goto :L0
  :L7
    return-object v1
.end method

.method getEndMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .registers 3
  .line 604
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->EDF:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v0, v1, :L1
  .line 605
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
    const/4 v1, 4
    if-ge v0, v1, :L0
  .line 606
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-object v0
  :L0
  .line 608
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getLastASCII()I
    move-result v0
    if-lez v0, :L1
  .line 609
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->cachedTotalSize:I
    add-int/2addr v1, v0
    invoke-virtual { p0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getCodewordsRemaining(I)I
    move-result v1
    rsub-int/lit8 v0, v0, 2
    if-gt v1, v0, :L1
  .line 610
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-object v0
  :L1
  .line 613
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, v1, :L2
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v0, v1, :L2
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v0, v1, :L4
  :L2
  .line 618
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
    add-int/2addr v0, v1
    iget-object v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->length()I
    move-result v1
    if-lt v0, v1, :L3
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->cachedTotalSize:I
    invoke-virtual { p0, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getCodewordsRemaining(I)I
    move-result v0
    if-nez v0, :L3
  .line 619
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-object v0
  :L3
  .line 621
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getLastASCII()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L4
  .line 622
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->cachedTotalSize:I
    add-int/2addr v0, v1
    invoke-virtual { p0, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getCodewordsRemaining(I)I
    move-result v0
    if-nez v0, :L4
  .line 623
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-object v0
  :L4
  .line 626
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-object v0
.end method

.method getLastASCII()I
  .registers 8
  .line 638
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->length()I
    move-result v0
  .line 639
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    iget v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
    add-int/2addr v1, v2
    sub-int v2, v0, v1
    const/4 v3, 4
    const/4 v4, 0
    if-gt v2, v3, :L10
    if-lt v1, v0, :L0
    goto/16 :L10
  :L0
    const/4 v0, 1
    if-ne v2, v0, :L2
  .line 644
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v2, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v1
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v2
    invoke-static { v1, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isExtendedASCII(CI)Z
    move-result v1
    if-eqz v1, :L1
    return v4
  :L1
    return v0
  :L2
    const/4 v3, 2
    if-ne v2, v3, :L6
  .line 650
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v2, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v2
    iget-object v5, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v5
    invoke-static { v2, v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isExtendedASCII(CI)Z
    move-result v2
    if-nez v2, :L5
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    add-int/lit8 v5, v1, 1
    invoke-virtual { v2, v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v2
    iget-object v6, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
  .line 651
    invoke-virtual { v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v6
  .line 650
    invoke-static { v2, v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isExtendedASCII(CI)Z
    move-result v2
    if-eqz v2, :L3
    goto :L5
  :L3
  .line 654
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v2, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v1
    invoke-static { v1 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v1
    if-eqz v1, :L4
    iget-object v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v1, v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v1
    invoke-static { v1 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v1
    if-eqz v1, :L4
    return v0
  :L4
    return v3
  :L5
    return v4
  :L6
    const/4 v0, 3
    if-ne v2, v0, :L9
  .line 660
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v0
    if-eqz v0, :L7
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    add-int/lit8 v2, v1, 1
    invoke-virtual { v0, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v0
    if-eqz v0, :L7
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    add-int/lit8 v2, v1, 2
  .line 661
    invoke-virtual { v0, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v2
    invoke-static { v0, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isExtendedASCII(CI)Z
    move-result v0
    if-nez v0, :L7
    return v3
  :L7
  .line 664
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    add-int/lit8 v2, v1, 1
    invoke-virtual { v0, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v0
    if-eqz v0, :L8
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    add-int/lit8 v2, v1, 2
    invoke-virtual { v0, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v0
    if-eqz v0, :L8
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
  .line 665
    invoke-virtual { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    iget-object v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v1
    invoke-static { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->isExtendedASCII(CI)Z
    move-result v0
    if-nez v0, :L8
    return v3
  :L8
    return v4
  :L9
  .line 670
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-virtual { v2, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v2
    if-eqz v2, :L10
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    add-int/lit8 v5, v1, 1
    invoke-virtual { v2, v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v2
    if-eqz v2, :L10
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    add-int/lit8 v5, v1, 2
  .line 671
    invoke-virtual { v2, v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v2
    if-eqz v2, :L10
    iget-object v2, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    add-int/2addr v1, v0
    invoke-virtual { v2, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v0
    if-eqz v0, :L10
    return v3
  :L10
    return v4
.end method

.method getLatchBytes()[B
  .registers 8
  .line 855
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getPreviousMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/16 v1, 240
    const/16 v2, 238
    const/16 v3, 239
    const/16 v4, 230
    const/16 v5, 231
    packed-switch v0, :L14
    goto :L13
  :L0
  .line 874
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getPreviousMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v6
    if-eq v0, v6, :L13
  .line 875
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    iget-object v6, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v6
    aget v0, v0, v6
    const/16 v6, 254
    packed-switch v0, :L15
    goto :L13
  :L1
  .line 887
    invoke-static { v6, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(II)[B
    move-result-object v0
    return-object v0
  :L2
  .line 885
    invoke-static { v6, v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(II)[B
    move-result-object v0
    return-object v0
  :L3
  .line 883
    invoke-static { v6, v3 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(II)[B
    move-result-object v0
    return-object v0
  :L4
  .line 881
    invoke-static { v6, v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(II)[B
    move-result-object v0
    return-object v0
  :L5
  .line 879
    invoke-static { v6, v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(II)[B
    move-result-object v0
    return-object v0
  :L6
  .line 877
    invoke-static { v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L7
  .line 858
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    iget-object v6, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v6
    aget v0, v0, v6
    const/4 v6, 2
    if-eq v0, v6, :L12
    const/4 v5, 3
    if-eq v0, v5, :L11
    const/4 v4, 4
    if-eq v0, v4, :L10
    const/4 v3, 5
    if-eq v0, v3, :L9
    const/4 v2, 6
    if-eq v0, v2, :L8
    goto :L13
  :L8
  .line 868
    invoke-static { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L9
  .line 866
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L10
  .line 864
    invoke-static { v3 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L11
  .line 862
    invoke-static { v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L12
  .line 860
    invoke-static { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    return-object v0
  :L13
    const/4 v0, 0
  .line 895
    new-array v0, v0, [B
    return-object v0
  :L14
  .packed-switch 1
    :L7
    :L7
    :L0
    :L0
    :L0
    :L13
  .end packed-switch
  :L15
  .packed-switch 1
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
  .end packed-switch
.end method

.method getMinSymbolSize(I)I
  .registers 8
  .line 681
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$SymbolShapeHint:[I
    iget-object v1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    invoke-static { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->access$500(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;)Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 0
    const/4 v2, 1
    if-eq v0, v2, :L3
    const/4 v3, 2
    if-eq v0, v3, :L0
    goto :L6
  :L0
  .line 690
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->rectangularCodewordCapacities:[I
    array-length v3, v0
    move v4, v1
  :L1
    if-ge v4, v3, :L6
    aget v5, v0, v4
    if-lt v5, p1, :L2
    return v5
  :L2
    add-int/lit8 v4, v4, 1
    goto :L1
  :L3
  .line 683
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->squareCodewordCapacities:[I
    array-length v3, v0
    move v4, v1
  :L4
    if-ge v4, v3, :L6
    aget v5, v0, v4
    if-lt v5, p1, :L5
    return v5
  :L5
    add-int/lit8 v4, v4, 1
    goto :L4
  :L6
  .line 697
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->allCodewordCapacities:[I
    array-length v3, v0
  :L7
    if-ge v1, v3, :L9
    aget v4, v0, v1
    if-lt v4, p1, :L8
    return v4
  :L8
    add-int/lit8 v1, v1, 1
    goto :L7
  :L9
  .line 702
    sget-object p1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->allCodewordCapacities:[I
    array-length v0, p1
    sub-int/2addr v0, v2
    aget p1, p1, v0
    return p1
.end method

.method getMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .registers 2
  .line 630
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    return-object v0
.end method

.method getPreviousMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .registers 2
  .line 594
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->previous:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    if-nez v0, :L0
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    goto :L1
  :L0
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getEndMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v0
  :L1
    return-object v0
.end method

.method getPreviousStartMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  .registers 2
  .line 590
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->previous:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    if-nez v0, :L0
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    goto :L1
  :L0
    iget-object v0, v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
  :L1
    return-object v0
.end method

.method getX12Words()[B
  .registers 9
  .line 742
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->characterLength:I
    div-int/lit8 v0, v0, 3
    mul-int/lit8 v0, v0, 2
    new-array v1, v0, [B
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L1
  .line 744
    iget-object v3, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    div-int/lit8 v5, v2, 2
    mul-int/lit8 v5, v5, 3
    add-int/2addr v4, v5
    invoke-virtual { v3, v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v3
    invoke-static { v3 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getX12Value(C)I
    move-result v3
    iget-object v4, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v6, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    add-int/2addr v6, v5
    add-int/lit8 v6, v6, 1
  .line 745
    invoke-virtual { v4, v6 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v4
    invoke-static { v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getX12Value(C)I
    move-result v4
    iget-object v6, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->input:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    iget v7, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->fromPosition:I
    add-int/2addr v7, v5
    add-int/lit8 v7, v7, 2
  .line 746
    invoke-virtual { v6, v7 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->charAt(I)C
    move-result v5
    invoke-static { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getX12Value(C)I
    move-result v5
  .line 744
    invoke-static { v1, v2, v3, v4, v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->setC40Word([BIIII)V
    add-int/lit8 v2, v2, 2
    goto :L0
  :L1
    return-object v1
.end method
