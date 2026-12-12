.class final Lcom/google/zxing/datamatrix/encoder/Base256Encoder;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/datamatrix/encoder/Encoder;
.source "Base256Encoder.java"

.method constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static randomize255State(CI)C
  .registers 3
    mul-int/lit16 p1, p1, 149
    const/16 v0, 255
  .line 66
    rem-int/2addr p1, v0
    add-int/lit8 p1, p1, 1
    add-int/2addr p0, p1
    if-gt p0, v0, :L0
    int-to-char p0, p0
    return p0
  :L0
    add-int/lit16 p0, p0, -256
    int-to-char p0, p0
    return p0
.end method

.method public encode(Lcom/google/zxing/datamatrix/encoder/EncoderContext;)V
  .registers 8
  .line 28
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v1, 0
  .line 29
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L0
  .line 30
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L1
  .line 31
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCurrentChar()C
    move-result v2
  .line 32
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 34
    iget v2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    add-int/2addr v2, v3
    iput v2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  .line 36
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getMessage()Ljava/lang/String;
    move-result-object v2
    iget v4, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/Base256Encoder;->getEncodingMode()I
    move-result v5
    invoke-static { v2, v4, v5 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->lookAheadTest(Ljava/lang/CharSequence;II)I
    move-result v2
  .line 37
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/Base256Encoder;->getEncodingMode()I
    move-result v4
    if-eq v2, v4, :L0
  .line 39
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
  :L1
  .line 43
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    sub-int/2addr v2, v3
  .line 45
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v4
    add-int/2addr v4, v2
    add-int/2addr v4, v3
  .line 46
    invoke-virtual { p1, v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo(I)V
  .line 47
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object v5
    invoke-virtual { v5 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v5
    sub-int/2addr v5, v4
    if-lez v5, :L2
    move v4, v3
    goto :L3
  :L2
    move v4, v1
  :L3
  .line 48
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result v5
    if-nez v5, :L4
    if-eqz v4, :L6
  :L4
    const/16 v4, 249
    if-gt v2, v4, :L5
    int-to-char v2, v2
  .line 50
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->setCharAt(IC)V
    goto :L6
  :L5
    const/16 v5, 1555
    if-gt v2, v5, :L9
  .line 52
    div-int/lit16 v5, v2, 250
    add-int/2addr v5, v4
    int-to-char v4, v5
    invoke-virtual { v0, v1, v4 }, Ljava/lang/StringBuilder;->setCharAt(IC)V
  .line 53
    rem-int/lit16 v2, v2, 250
    int-to-char v2, v2
    invoke-virtual { v0, v3, v2 }, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;
  :L6
  .line 59
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
  :L7
    if-ge v1, v2, :L8
  .line 61
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v4
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v5
    add-int/2addr v5, v3
  .line 60
    invoke-static { v4, v5 }, Lcom/google/zxing/datamatrix/encoder/Base256Encoder;->randomize255State(CI)C
    move-result v4
    invoke-virtual { p1, v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
    add-int/lit8 v1, v1, 1
    goto :L7
  :L8
    return-void
  :L9
  .line 55
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Message length not in valid ranges: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public getEncodingMode()I
  .registers 2
    const/4 v0, 5
    return v0
.end method
