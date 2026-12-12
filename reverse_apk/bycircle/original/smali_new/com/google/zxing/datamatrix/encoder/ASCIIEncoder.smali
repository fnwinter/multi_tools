.class final Lcom/google/zxing/datamatrix/encoder/ASCIIEncoder;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/datamatrix/encoder/Encoder;
.source "ASCIIEncoder.java"

.method constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static encodeASCIIDigits(CC)C
  .registers 5
  .line 75
    invoke-static { p0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v0
    if-eqz v0, :L0
    add-int/lit8 p0, p0, -48
    mul-int/lit8 p0, p0, 10
    add-int/lit8 p1, p1, -48
    add-int/2addr p0, p1
    add-int/lit16 p0, p0, 130
    int-to-char p0, p0
    return p0
  :L0
  .line 79
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "not digits: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public encode(Lcom/google/zxing/datamatrix/encoder/EncoderContext;)V
  .registers 8
  .line 29
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getMessage()Ljava/lang/String;
    move-result-object v0
    iget v1, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    invoke-static { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->determineConsecutiveDigitCount(Ljava/lang/CharSequence;I)I
    move-result v0
    const/4 v1, 1
    const/4 v2, 2
    if-lt v0, v2, :L0
  .line 31
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getMessage()Ljava/lang/String;
    move-result-object v0
    iget v3, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    invoke-virtual { v0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v0
  .line 32
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getMessage()Ljava/lang/String;
    move-result-object v3
    iget v4, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    add-int/2addr v4, v1
    invoke-virtual { v3, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v1
  .line 31
    invoke-static { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/ASCIIEncoder;->encodeASCIIDigits(CC)C
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 33
    iget v0, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    add-int/2addr v0, v2
    iput v0, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    return-void
  :L0
  .line 35
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCurrentChar()C
    move-result v0
  .line 36
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getMessage()Ljava/lang/String;
    move-result-object v3
    iget v4, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/ASCIIEncoder;->getEncodingMode()I
    move-result v5
    invoke-static { v3, v4, v5 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->lookAheadTest(Ljava/lang/CharSequence;II)I
    move-result v3
  .line 37
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/ASCIIEncoder;->getEncodingMode()I
    move-result v4
    if-eq v3, v4, :L6
    if-eq v3, v1, :L5
    if-eq v3, v2, :L4
    const/4 v0, 3
    if-eq v3, v0, :L3
    const/4 v0, 4
    if-eq v3, v0, :L2
    const/4 v0, 5
    if-ne v3, v0, :L1
    const/16 v1, 231
  .line 40
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 41
    invoke-virtual { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
    return-void
  :L1
  .line 60
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Illegal mode: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
    const/16 v1, 240
  .line 56
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 57
    invoke-virtual { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
    return-void
  :L3
    const/16 v1, 238
  .line 48
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 49
    invoke-virtual { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
    return-void
  :L4
    const/16 v0, 239
  .line 52
    invoke-virtual { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 53
    invoke-virtual { p1, v2 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
    return-void
  :L5
    const/16 v0, 230
  .line 44
    invoke-virtual { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 45
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
    return-void
  :L6
  .line 62
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isExtendedASCII(C)Z
    move-result v2
    if-eqz v2, :L7
    const/16 v2, 235
  .line 63
    invoke-virtual { p1, v2 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
    add-int/lit8 v0, v0, -127
    int-to-char v0, v0
  .line 64
    invoke-virtual { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 65
    iget v0, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    add-int/2addr v0, v1
    iput v0, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    return-void
  :L7
    add-int/2addr v0, v1
    int-to-char v0, v0
  .line 67
    invoke-virtual { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 68
    iget v0, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    add-int/2addr v0, v1
    iput v0, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    return-void
.end method

.method public getEncodingMode()I
  .registers 2
    const/4 v0, 0
    return v0
.end method
