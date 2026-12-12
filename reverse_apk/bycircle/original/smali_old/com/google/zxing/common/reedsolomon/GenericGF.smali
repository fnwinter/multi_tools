.class public final Lcom/google/zxing/common/reedsolomon/GenericGF;
.super Ljava/lang/Object;
.source "GenericGF.java"

.field public final static AZTEC_DATA_10:Lcom/google/zxing/common/reedsolomon/GenericGF;

.field public final static AZTEC_DATA_12:Lcom/google/zxing/common/reedsolomon/GenericGF;

.field public final static AZTEC_DATA_6:Lcom/google/zxing/common/reedsolomon/GenericGF;

.field public final static AZTEC_DATA_8:Lcom/google/zxing/common/reedsolomon/GenericGF;

.field public final static AZTEC_PARAM:Lcom/google/zxing/common/reedsolomon/GenericGF;

.field public final static DATA_MATRIX_FIELD_256:Lcom/google/zxing/common/reedsolomon/GenericGF;

.field public final static MAXICODE_FIELD_64:Lcom/google/zxing/common/reedsolomon/GenericGF;

.field public final static QR_CODE_FIELD_256:Lcom/google/zxing/common/reedsolomon/GenericGF;

.field private final expTable:[I

.field private final generatorBase:I

.field private final logTable:[I

.field private final one:Lcom/google/zxing/common/reedsolomon/GenericGFPoly;

.field private final primitive:I

.field private final size:I

.field private final zero:Lcom/google/zxing/common/reedsolomon/GenericGFPoly;

.method static constructor <clinit>()V
  .registers 6
  .line 33
    new-instance v0, Lcom/google/zxing/common/reedsolomon/GenericGF;
    const/16 v1, 4201
    const/16 v2, 4096
    const/4 v3, 1
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;-><init>(III)V
    sput-object v0, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_DATA_12:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 34
    new-instance v0, Lcom/google/zxing/common/reedsolomon/GenericGF;
    const/16 v1, 1033
    const/16 v2, 1024
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;-><init>(III)V
    sput-object v0, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_DATA_10:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 35
    new-instance v0, Lcom/google/zxing/common/reedsolomon/GenericGF;
    const/16 v1, 67
    const/16 v2, 64
    invoke-direct { v0, v1, v2, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;-><init>(III)V
    sput-object v0, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_DATA_6:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 36
    new-instance v1, Lcom/google/zxing/common/reedsolomon/GenericGF;
    const/16 v2, 19
    const/16 v4, 16
    invoke-direct { v1, v2, v4, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;-><init>(III)V
    sput-object v1, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_PARAM:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 37
    new-instance v1, Lcom/google/zxing/common/reedsolomon/GenericGF;
    const/4 v2, 0
    const/16 v4, 285
    const/16 v5, 256
    invoke-direct { v1, v4, v5, v2 }, Lcom/google/zxing/common/reedsolomon/GenericGF;-><init>(III)V
    sput-object v1, Lcom/google/zxing/common/reedsolomon/GenericGF;->QR_CODE_FIELD_256:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 38
    new-instance v1, Lcom/google/zxing/common/reedsolomon/GenericGF;
    const/16 v2, 301
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;-><init>(III)V
    sput-object v1, Lcom/google/zxing/common/reedsolomon/GenericGF;->DATA_MATRIX_FIELD_256:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 39
    sput-object v1, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_DATA_8:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 40
    sput-object v0, Lcom/google/zxing/common/reedsolomon/GenericGF;->MAXICODE_FIELD_64:Lcom/google/zxing/common/reedsolomon/GenericGF;
    return-void
.end method

.method public constructor <init>(III)V
  .registers 8
  .line 61
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 62
    iput p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->primitive:I
  .line 63
    iput p2, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->size:I
  .line 64
    iput p3, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->generatorBase:I
  .line 66
    new-array p3, p2, [I
    iput-object p3, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->expTable:[I
  .line 67
    new-array p3, p2, [I
    iput-object p3, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->logTable:[I
    const/4 p3, 1
    const/4 v0, 0
    move v2, p3
    move v1, v0
  :L0
    if-ge v1, p2, :L2
  .line 70
    iget-object v3, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->expTable:[I
    aput v2, v3, v1
    mul-int/lit8 v2, v2, 2
    if-lt v2, p2, :L1
    xor-int/2addr v2, p1
    add-int/lit8 v3, p2, -1
    and-int/2addr v2, v3
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    move p1, v0
  :L3
    add-int/lit8 v1, p2, -1
    if-ge p1, v1, :L4
  .line 78
    iget-object v1, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->logTable:[I
    iget-object v2, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->expTable:[I
    aget v2, v2, p1
    aput p1, v1, v2
    add-int/lit8 p1, p1, 1
    goto :L3
  :L4
  .line 81
    new-instance p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    filled-new-array { v0 }, [I
    move-result-object p2
    invoke-direct { p1, p0, p2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
    iput-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->zero:Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .line 82
    new-instance p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    filled-new-array { p3 }, [I
    move-result-object p2
    invoke-direct { p1, p0, p2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
    iput-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->one:Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    return-void
.end method

.method static addOrSubtract(II)I
  .registers 2
    xor-int/2addr p0, p1
    return p0
.end method

.method buildMonomial(II)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .registers 4
    if-ltz p1, :L1
    if-nez p2, :L0
  .line 101
    iget-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->zero:Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    return-object p1
  :L0
    add-int/lit8 p1, p1, 1
  .line 103
    new-array p1, p1, [I
    const/4 v0, 0
  .line 104
    aput p2, p1, v0
  .line 105
    new-instance p2, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    invoke-direct { p2, p0, p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
    return-object p2
  :L1
  .line 98
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method exp(I)I
  .registers 3
  .line 121
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->expTable:[I
    aget p1, v0, p1
    return p1
.end method

.method public getGeneratorBase()I
  .registers 2
  .line 159
    iget v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->generatorBase:I
    return v0
.end method

.method getOne()Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .registers 2
  .line 90
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->one:Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    return-object v0
.end method

.method public getSize()I
  .registers 2
  .line 155
    iget v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->size:I
    return v0
.end method

.method getZero()Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .registers 2
  .line 86
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->zero:Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    return-object v0
.end method

.method inverse(I)I
  .registers 5
    if-eqz p1, :L0
  .line 141
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->expTable:[I
    iget v1, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->size:I
    iget-object v2, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->logTable:[I
    aget p1, v2, p1
    sub-int/2addr v1, p1
    add-int/lit8 v1, v1, -1
    aget p1, v0, v1
    return p1
  :L0
  .line 139
    new-instance p1, Ljava/lang/ArithmeticException;
    invoke-direct { p1 }, Ljava/lang/ArithmeticException;-><init>()V
    throw p1
.end method

.method log(I)I
  .registers 3
    if-eqz p1, :L0
  .line 131
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->logTable:[I
    aget p1, v0, p1
    return p1
  :L0
  .line 129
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
  .line 151
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->expTable:[I
    iget-object v1, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->logTable:[I
    aget p1, v1, p1
    aget p2, v1, p2
    add-int/2addr p1, p2
    iget p2, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->size:I
    add-int/lit8 p2, p2, -1
    rem-int/2addr p1, p2
    aget p1, v0, p1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 164
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "GF(0x"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->primitive:I
    invoke-static { v1 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 44
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->size:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 41
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
