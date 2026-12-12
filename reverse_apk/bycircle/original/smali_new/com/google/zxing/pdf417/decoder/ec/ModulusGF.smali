.class public final Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
.super Ljava/lang/Object;
.source "ModulusGF.java"

.field public final static PDF417_GF:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;

.field private final expTable:[I

.field private final logTable:[I

.field private final modulus:I

.field private final one:Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;

.field private final zero:Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;

.method static constructor <clinit>()V
  .registers 3
  .line 29
    new-instance v0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    const/16 v1, 929
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;-><init>(II)V
    sput-object v0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->PDF417_GF:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    return-void
.end method

.method private constructor <init>(II)V
  .registers 8
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    iput p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->modulus:I
  .line 39
    new-array v0, p1, [I
    iput-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->expTable:[I
  .line 40
    new-array v0, p1, [I
    iput-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->logTable:[I
    const/4 v0, 1
    const/4 v1, 0
    move v3, v0
    move v2, v1
  :L0
    if-ge v2, p1, :L1
  .line 43
    iget-object v4, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->expTable:[I
    aput v3, v4, v2
    mul-int/2addr v3, p2
  .line 44
    rem-int/2addr v3, p1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    move p2, v1
  :L2
    add-int/lit8 v2, p1, -1
    if-ge p2, v2, :L3
  .line 47
    iget-object v2, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->logTable:[I
    iget-object v3, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->expTable:[I
    aget v3, v3, p2
    aput p2, v2, v3
    add-int/lit8 p2, p2, 1
    goto :L2
  :L3
  .line 50
    new-instance p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    filled-new-array { v1 }, [I
    move-result-object p2
    invoke-direct { p1, p0, p2 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;[I)V
    iput-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->zero:Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .line 51
    new-instance p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    filled-new-array { v0 }, [I
    move-result-object p2
    invoke-direct { p1, p0, p2 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;[I)V
    iput-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->one:Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    return-void
.end method

.method add(II)I
  .registers 3
    add-int/2addr p1, p2
  .line 76
    iget p2, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->modulus:I
    rem-int/2addr p1, p2
    return p1
.end method

.method buildMonomial(II)Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .registers 4
    if-ltz p1, :L1
    if-nez p2, :L0
  .line 68
    iget-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->zero:Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    return-object p1
  :L0
    add-int/lit8 p1, p1, 1
  .line 70
    new-array p1, p1, [I
    const/4 v0, 0
  .line 71
    aput p2, p1, v0
  .line 72
    new-instance p2, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    invoke-direct { p2, p0, p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;[I)V
    return-object p2
  :L1
  .line 65
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method exp(I)I
  .registers 3
  .line 84
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->expTable:[I
    aget p1, v0, p1
    return p1
.end method

.method getOne()Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->one:Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    return-object v0
.end method

.method getSize()I
  .registers 2
  .line 109
    iget v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->modulus:I
    return v0
.end method

.method getZero()Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .registers 2
  .line 56
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->zero:Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    return-object v0
.end method

.method inverse(I)I
  .registers 5
    if-eqz p1, :L0
  .line 98
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->expTable:[I
    iget v1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->modulus:I
    iget-object v2, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->logTable:[I
    aget p1, v2, p1
    sub-int/2addr v1, p1
    add-int/lit8 v1, v1, -1
    aget p1, v0, v1
    return p1
  :L0
  .line 96
    new-instance p1, Ljava/lang/ArithmeticException;
    invoke-direct { p1 }, Ljava/lang/ArithmeticException;-><init>()V
    throw p1
.end method

.method log(I)I
  .registers 3
    if-eqz p1, :L0
  .line 91
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->logTable:[I
    aget p1, v0, p1
    return p1
  :L0
  .line 89
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method multiply(II)I
  .registers 5
    if-eqz p1, :L1
    if-nez p2, :L0
    goto :L1
  :L0
  .line 105
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->expTable:[I
    iget-object v1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->logTable:[I
    aget p1, v1, p1
    aget p2, v1, p2
    add-int/2addr p1, p2
    iget p2, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->modulus:I
    add-int/lit8 p2, p2, -1
    rem-int/2addr p1, p2
    aget p1, v0, p1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method subtract(II)I
  .registers 4
  .line 80
    iget v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->modulus:I
    add-int/2addr p1, v0
    sub-int/2addr p1, p2
    rem-int/2addr p1, v0
    return p1
.end method
