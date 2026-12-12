.class final Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
.super Ljava/lang/Object;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "Edge"
.end annotation

.field private final cachedTotalSize:I

.field private final characterLength:I

.field private final charsetEncoderIndex:I

.field private final fromPosition:I

.field private final mode:Lcom/google/zxing/qrcode/decoder/Mode;

.field private final previous:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;

.field final synthetic this$0:Lcom/google/zxing/qrcode/encoder/MinimalEncoder;

.method private constructor <init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;Lcom/google/zxing/qrcode/decoder/Mode;IIILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;Lcom/google/zxing/qrcode/decoder/Version;)V
  .registers 13
  .line 414
    iput-object p1, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->this$0:Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 415
    iput-object p2, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 416
    iput p3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->fromPosition:I
  .line 417
    sget-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    if-eq p2, v0, :L1
    if-nez p6, :L0
    goto :L1
  :L0
    iget v0, p6, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->charsetEncoderIndex:I
    goto :L2
  :L1
    move v0, p4
  :L2
    iput v0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->charsetEncoderIndex:I
  .line 419
    iput p5, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->characterLength:I
  .line 420
    iput-object p6, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->previous:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
    const/4 v1, 0
    if-eqz p6, :L3
  .line 422
    iget v2, p6, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->cachedTotalSize:I
    goto :L4
  :L3
    move v2, v1
  :L4
  .line 424
    sget-object v3, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    const/4 v4, 1
    if-ne p2, v3, :L5
    if-nez p6, :L5
    if-nez v0, :L6
  :L5
    if-eqz p6, :L7
    iget v3, p6, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->charsetEncoderIndex:I
    if-eq v0, v3, :L7
  :L6
    move v1, v4
  :L7
    const/4 v0, 4
    if-eqz p6, :L8
  .line 428
    iget-object p6, p6, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/qrcode/decoder/Mode;
    if-ne p2, p6, :L8
    if-eqz v1, :L9
  :L8
  .line 429
    invoke-virtual { p2, p7 }, Lcom/google/zxing/qrcode/decoder/Mode;->getCharacterCountBits(Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result p6
    add-int/2addr p6, v0
    add-int/2addr v2, p6
  :L9
  .line 431
    sget-object p6, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result p2
    aget p2, p6, p2
    if-eq p2, v4, :L18
    const/4 p6, 2
    if-eq p2, p6, :L15
    const/4 p7, 3
    if-eq p2, p7, :L11
    if-eq p2, v0, :L10
    goto :L19
  :L10
  .line 442
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->access$600(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Lcom/google/zxing/common/ECIEncoderSet;
    move-result-object p2
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->access$500(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Ljava/lang/String;
    move-result-object p1
    add-int/2addr p5, p3
    invoke-virtual { p1, p3, p5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1, p4 }, Lcom/google/zxing/common/ECIEncoderSet;->encode(Ljava/lang/String;I)[B
    move-result-object p1
    array-length p1, p1
    mul-int/lit8 p1, p1, 8
    add-int/2addr v2, p1
    if-eqz v1, :L19
    add-int/lit8 v2, v2, 12
    goto :L19
  :L11
    if-ne p5, v4, :L12
    goto :L14
  :L12
    if-ne p5, p6, :L13
    const/4 v0, 7
    goto :L14
  :L13
    const/16 v0, 10
  :L14
    add-int/2addr v2, v0
    goto :L19
  :L15
    if-ne p5, v4, :L16
    const/4 p1, 6
    goto :L17
  :L16
    const/16 p1, 11
  :L17
    add-int/2addr v2, p1
    goto :L19
  :L18
    add-int/lit8 v2, v2, 13
  :L19
  .line 449
    iput v2, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->cachedTotalSize:I
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;Lcom/google/zxing/qrcode/decoder/Mode;IIILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;)V
  .registers 9
  .line 405
    invoke-direct/range { p0 .. p7 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;Lcom/google/zxing/qrcode/decoder/Mode;IIILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;Lcom/google/zxing/qrcode/decoder/Version;)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
  .registers 1
  .line 405
    iget p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->characterLength:I
    return p0
.end method

.method static synthetic access$100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
  .registers 1
  .line 405
    iget p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->charsetEncoderIndex:I
    return p0
.end method

.method static synthetic access$200(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
  .registers 1
  .line 405
    iget-object p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->mode:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
.end method

.method static synthetic access$300(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
  .registers 1
  .line 405
    iget p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->cachedTotalSize:I
    return p0
.end method

.method static synthetic access$700(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
  .registers 1
  .line 405
    iget-object p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->previous:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
    return-object p0
.end method

.method static synthetic access$800(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
  .registers 1
  .line 405
    iget p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->fromPosition:I
    return p0
.end method
