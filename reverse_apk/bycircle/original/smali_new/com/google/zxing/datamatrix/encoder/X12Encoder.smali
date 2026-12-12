.class final Lcom/google/zxing/datamatrix/encoder/X12Encoder;
.super Lcom/google/zxing/datamatrix/encoder/C40Encoder;
.source "X12Encoder.java"

.method constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;-><init>()V
    return-void
.end method

.method public encode(Lcom/google/zxing/datamatrix/encoder/EncoderContext;)V
  .registers 6
  .line 29
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  :L0
  .line 30
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result v1
    if-eqz v1, :L1
  .line 31
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCurrentChar()C
    move-result v1
  .line 32
    iget v2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    add-int/lit8 v2, v2, 1
    iput v2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  .line 34
    invoke-virtual { p0, v1, v0 }, Lcom/google/zxing/datamatrix/encoder/X12Encoder;->encodeChar(CLjava/lang/StringBuilder;)I
  .line 36
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
  .line 37
    rem-int/lit8 v1, v1, 3
    if-nez v1, :L0
  .line 38
    invoke-static { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/X12Encoder;->writeNextTriplet(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
  .line 40
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getMessage()Ljava/lang/String;
    move-result-object v1
    iget v2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/X12Encoder;->getEncodingMode()I
    move-result v3
    invoke-static { v1, v2, v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->lookAheadTest(Ljava/lang/CharSequence;II)I
    move-result v1
  .line 41
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/X12Encoder;->getEncodingMode()I
    move-result v2
    if-eq v1, v2, :L0
    const/4 v1, 0
  .line 43
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
  :L1
  .line 48
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/datamatrix/encoder/X12Encoder;->handleEOD(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
    return-void
.end method

.method encodeChar(CLjava/lang/StringBuilder;)I
  .registers 5
    const/16 v0, 13
    const/4 v1, 1
    if-eq p1, v0, :L5
    const/16 v0, 32
    if-eq p1, v0, :L4
    const/16 v0, 42
    if-eq p1, v0, :L3
    const/16 v0, 62
    if-eq p1, v0, :L2
    const/16 v0, 48
    if-lt p1, v0, :L0
    const/16 v0, 57
    if-gt p1, v0, :L0
    add-int/lit8 p1, p1, -44
    int-to-char p1, p1
  .line 68
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L6
  :L0
    const/16 v0, 65
    if-lt p1, v0, :L1
    const/16 v0, 90
    if-gt p1, v0, :L1
    add-int/lit8 p1, p1, -51
    int-to-char p1, p1
  .line 70
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L6
  :L1
  .line 72
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->illegalCharacter(C)V
    goto :L6
  :L2
    const/4 p1, 2
  .line 61
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L6
  :L3
  .line 58
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L6
  :L4
    const/4 p1, 3
  .line 64
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L6
  :L5
    const/4 p1, 0
  .line 55
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L6
    return v1
.end method

.method public getEncodingMode()I
  .registers 2
    const/4 v0, 3
    return v0
.end method

.method handleEOD(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
  .registers 5
  .line 81
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo()V
  .line 82
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v0
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v1
    sub-int/2addr v0, v1
  .line 83
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
  .line 84
    iget v1, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    sub-int/2addr v1, p2
    iput v1, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  .line 85
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getRemainingCharacters()I
    move-result p2
    const/4 v1, 1
    if-gt p2, v1, :L0
    if-gt v0, v1, :L0
  .line 86
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getRemainingCharacters()I
    move-result p2
    if-eq p2, v0, :L1
  :L0
    const/16 p2, 254
  .line 87
    invoke-virtual { p1, p2 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  :L1
  .line 89
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getNewEncoding()I
    move-result p2
    if-gez p2, :L2
    const/4 p2, 0
  .line 90
    invoke-virtual { p1, p2 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
  :L2
    return-void
.end method
