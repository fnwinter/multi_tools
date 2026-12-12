.class final Lcom/google/zxing/common/MinimalECIInput$InputEdge;
.super Ljava/lang/Object;
.source "MinimalECIInput.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/common/MinimalECIInput;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "InputEdge"
.end annotation

.field private final c:C

.field private final cachedTotalSize:I

.field private final encoderIndex:I

.field private final previous:Lcom/google/zxing/common/MinimalECIInput$InputEdge;

.method private constructor <init>(CLcom/google/zxing/common/ECIEncoderSet;ILcom/google/zxing/common/MinimalECIInput$InputEdge;I)V
  .registers 7
  .line 325
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 1000
    if-ne p1, p5, :L0
    move p5, v0
    goto :L1
  :L0
    move p5, p1
  :L1
  .line 326
    iput-char p5, p0, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->c:C
  .line 327
    iput p3, p0, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->encoderIndex:I
  .line 328
    iput-object p4, p0, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->previous:Lcom/google/zxing/common/MinimalECIInput$InputEdge;
    if-ne p5, v0, :L2
    const/4 p1, 1
    goto :L3
  :L2
  .line 330
    invoke-virtual { p2, p1, p3 }, Lcom/google/zxing/common/ECIEncoderSet;->encode(CI)[B
    move-result-object p1
    array-length p1, p1
  :L3
    if-nez p4, :L4
    const/4 p2, 0
    goto :L5
  :L4
  .line 331
    iget p2, p4, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->encoderIndex:I
  :L5
    if-eq p2, p3, :L6
    add-int/lit8 p1, p1, 3
  :L6
    if-eqz p4, :L7
  .line 336
    iget p2, p4, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->cachedTotalSize:I
    add-int/2addr p1, p2
  :L7
  .line 338
    iput p1, p0, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->cachedTotalSize:I
    return-void
.end method

.method synthetic constructor <init>(CLcom/google/zxing/common/ECIEncoderSet;ILcom/google/zxing/common/MinimalECIInput$InputEdge;ILcom/google/zxing/common/MinimalECIInput$1;)V
  .registers 7
  .line 319
    invoke-direct/range { p0 .. p5 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;-><init>(CLcom/google/zxing/common/ECIEncoderSet;ILcom/google/zxing/common/MinimalECIInput$InputEdge;I)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
  .registers 1
  .line 319
    iget p0, p0, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->encoderIndex:I
    return p0
.end method

.method static synthetic access$100(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
  .registers 1
  .line 319
    iget p0, p0, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->cachedTotalSize:I
    return p0
.end method

.method static synthetic access$300(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)C
  .registers 1
  .line 319
    iget-char p0, p0, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->c:C
    return p0
.end method

.method static synthetic access$400(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)Lcom/google/zxing/common/MinimalECIInput$InputEdge;
  .registers 1
  .line 319
    iget-object p0, p0, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->previous:Lcom/google/zxing/common/MinimalECIInput$InputEdge;
    return-object p0
.end method

.method isFNC1()Z
  .registers 3
  .line 342
    iget-char v0, p0, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->c:C
    const/16 v1, 1000
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method
