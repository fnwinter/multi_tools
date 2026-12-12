.class final Lcom/google/zxing/datamatrix/encoder/EdifactEncoder;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/datamatrix/encoder/Encoder;
.source "EdifactEncoder.java"

.method constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static encodeChar(CLjava/lang/StringBuilder;)V
  .registers 4
    const/16 v0, 32
    if-lt p0, v0, :L0
    const/16 v0, 63
    if-gt p0, v0, :L0
  .line 110
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L2
  :L0
    const/16 v0, 64
    if-lt p0, v0, :L1
    const/16 v1, 94
    if-gt p0, v1, :L1
    sub-int/2addr p0, v0
    int-to-char p0, p0
  .line 112
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L2
  :L1
  .line 114
    invoke-static { p0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->illegalCharacter(C)V
  :L2
    return-void
.end method

.method private static encodeToCodewords(Ljava/lang/CharSequence;)Ljava/lang/String;
  .registers 9
  .line 119
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-eqz v0, :L7
    const/4 v1, 0
  .line 123
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    const/4 v3, 2
    if-lt v0, v3, :L0
    const/4 v4, 1
  .line 124
    invoke-interface { p0, v4 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    goto :L1
  :L0
    move v4, v1
  :L1
    const/4 v5, 3
    if-lt v0, v5, :L2
  .line 125
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v6
    goto :L3
  :L2
    move v6, v1
  :L3
    const/4 v7, 4
    if-lt v0, v7, :L4
  .line 126
    invoke-interface { p0, v5 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
  :L4
    shl-int/lit8 p0, v2, 18
    shl-int/lit8 v2, v4, 12
    add-int/2addr p0, v2
    shl-int/lit8 v2, v6, 6
    add-int/2addr p0, v2
    add-int/2addr p0, v1
    shr-int/lit8 v1, p0, 16
    and-int/lit16 v1, v1, 255
    int-to-char v1, v1
    shr-int/lit8 v2, p0, 8
    and-int/lit16 v2, v2, 255
    int-to-char v2, v2
    and-int/lit16 p0, p0, 255
    int-to-char p0, p0
  .line 132
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 133
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    if-lt v0, v3, :L5
  .line 135
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L5
    if-lt v0, v5, :L6
  .line 138
    invoke-virtual { v4, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L6
  .line 140
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L7
  .line 121
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string v0, "StringBuilder must not be empty"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static handleEOD(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/CharSequence;)V
  .catchall { :L0 .. :L1 } :L14
  .catchall { :L3 .. :L4 } :L14
  .catchall { :L7 .. :L12 } :L14
  .catchall { :L13 .. :L14 } :L14
  .registers 9
    const/4 v0, 0
  :L0
  .line 60
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v1
  :L1
    if-nez v1, :L2
  .line 104
    invoke-virtual { p0, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
    return-void
  :L2
    const/4 v2, 2
    const/4 v3, 1
    if-ne v1, v3, :L6
  :L3
  .line 66
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo()V
  .line 67
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v4
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v5
    sub-int/2addr v4, v5
  .line 68
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getRemainingCharacters()I
    move-result v5
    if-le v5, v4, :L5
  .line 71
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v4
    add-int/2addr v4, v3
    invoke-virtual { p0, v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo(I)V
  .line 72
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v4
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v6
  :L4
    sub-int/2addr v4, v6
  :L5
    if-gt v5, v4, :L6
    if-gt v4, v2, :L6
  .line 104
    invoke-virtual { p0, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
    return-void
  :L6
    const/4 v4, 4
    if-gt v1, v4, :L13
    sub-int/2addr v1, v3
  :L7
  .line 83
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/EdifactEncoder;->encodeToCodewords(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
  .line 84
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result v4
    if-nez v4, :L8
    if-gt v1, v2, :L8
    goto :L9
  :L8
    move v3, v0
  :L9
    if-gt v1, v2, :L10
  .line 88
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v2
    add-int/2addr v2, v1
    invoke-virtual { p0, v2 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo(I)V
  .line 89
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v2
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v4
    sub-int/2addr v2, v4
    const/4 v4, 3
    if-lt v2, v4, :L10
  .line 92
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v2
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/2addr v2, v3
    invoke-virtual { p0, v2 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo(I)V
    move v3, v0
  :L10
    if-eqz v3, :L11
  .line 98
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->resetSymbolInfo()V
  .line 99
    iget p1, p0, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    sub-int/2addr p1, v1
    iput p1, p0, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    goto :L12
  :L11
  .line 101
    invoke-virtual { p0, p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodewords(Ljava/lang/String;)V
  :L12
  .line 104
    invoke-virtual { p0, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
    return-void
  :L13
  .line 80
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v1, "Count must not exceed 4"
    invoke-direct { p1, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L14
    move-exception p1
  .line 104
    invoke-virtual { p0, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
  .line 105
    throw p1
.end method

.method public encode(Lcom/google/zxing/datamatrix/encoder/EncoderContext;)V
  .registers 7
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
    invoke-static { v1, v0 }, Lcom/google/zxing/datamatrix/encoder/EdifactEncoder;->encodeChar(CLjava/lang/StringBuilder;)V
  .line 33
    iget v1, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    add-int/lit8 v1, v1, 1
    iput v1, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  .line 35
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    const/4 v2, 4
    if-lt v1, v2, :L0
  .line 37
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/EdifactEncoder;->encodeToCodewords(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodewords(Ljava/lang/String;)V
    const/4 v1, 0
  .line 38
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
  .line 40
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getMessage()Ljava/lang/String;
    move-result-object v2
    iget v3, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EdifactEncoder;->getEncodingMode()I
    move-result v4
    invoke-static { v2, v3, v4 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->lookAheadTest(Ljava/lang/CharSequence;II)I
    move-result v2
  .line 41
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/EdifactEncoder;->getEncodingMode()I
    move-result v3
    if-eq v2, v3, :L0
  .line 43
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
  :L1
    const/16 v1, 31
  .line 48
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 49
    invoke-static { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/EdifactEncoder;->handleEOD(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/CharSequence;)V
    return-void
.end method

.method public getEncodingMode()I
  .registers 2
    const/4 v0, 4
    return v0
.end method
