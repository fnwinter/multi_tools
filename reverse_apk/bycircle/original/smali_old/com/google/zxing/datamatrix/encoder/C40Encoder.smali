.class Lcom/google/zxing/datamatrix/encoder/C40Encoder;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/datamatrix/encoder/Encoder;
.source "C40Encoder.java"

.method constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private backtrackOneCharacter(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;I)I
  .registers 6
  .line 103
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    sub-int p4, v0, p4
  .line 104
    invoke-virtual { p2, p4, v0 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
  .line 105
    iget p2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    add-int/lit8 p2, p2, -1
    iput p2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  .line 106
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCurrentChar()C
    move-result p2
  .line 107
    invoke-virtual { p0, p2, p3 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->encodeChar(CLjava/lang/StringBuilder;)I
    move-result p2
  .line 108
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->resetSymbolInfo()V
    return p2
.end method

.method private static encodeToCodewords(Ljava/lang/CharSequence;)Ljava/lang/String;
  .registers 6
    const/4 v0, 0
  .line 206
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    mul-int/lit16 v1, v1, 1600
    const/4 v2, 1
    invoke-interface { p0, v2 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
    mul-int/lit8 v3, v3, 40
    add-int/2addr v1, v3
    const/4 v3, 2
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p0
    add-int/2addr v1, p0
    add-int/2addr v1, v2
  .line 207
    div-int/lit16 p0, v1, 256
    int-to-char p0, p0
  .line 208
    rem-int/lit16 v1, v1, 256
    int-to-char v1, v1
  .line 209
    new-instance v4, Ljava/lang/String;
    new-array v3, v3, [C
    aput-char p0, v3, v0
    aput-char v1, v3, v2
    invoke-direct { v4, v3 }, Ljava/lang/String;-><init>([C)V
    return-object v4
.end method

.method static writeNextTriplet(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
  .registers 3
  .line 113
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->encodeToCodewords(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodewords(Ljava/lang/String;)V
    const/4 p0, 0
    const/4 v0, 3
  .line 114
    invoke-virtual { p1, p0, v0 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
    return-void
.end method

.method public encode(Lcom/google/zxing/datamatrix/encoder/EncoderContext;)V
  .registers 10
  .line 63
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  :L0
  .line 64
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result v1
    if-eqz v1, :L4
  .line 65
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCurrentChar()C
    move-result v1
  .line 66
    iget v2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    const/4 v3, 1
    add-int/2addr v2, v3
    iput v2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  .line 68
    invoke-virtual { p0, v1, v0 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->encodeChar(CLjava/lang/StringBuilder;)I
    move-result v1
  .line 70
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    const/4 v4, 3
    div-int/2addr v2, v4
    const/4 v5, 2
    mul-int/2addr v2, v5
  .line 72
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v6
    add-int/2addr v6, v2
  .line 73
    invoke-virtual { p1, v6 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo(I)V
  .line 74
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v2
    sub-int/2addr v2, v6
  .line 76
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result v6
    if-nez v6, :L3
  .line 78
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
  .line 79
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v7
    rem-int/2addr v7, v4
    if-ne v7, v5, :L1
    if-eq v2, v5, :L1
  .line 80
    invoke-direct { p0, p1, v0, v6, v1 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->backtrackOneCharacter(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;I)I
    move-result v1
  :L1
  .line 82
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v5
    rem-int/2addr v5, v4
    if-ne v5, v3, :L4
    if-gt v1, v4, :L2
    if-eq v2, v3, :L4
  :L2
  .line 83
    invoke-direct { p0, p1, v0, v6, v1 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->backtrackOneCharacter(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;I)I
    move-result v1
    goto :L1
  :L3
  .line 88
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
  .line 89
    rem-int/2addr v1, v4
    if-nez v1, :L0
  .line 90
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getMessage()Ljava/lang/String;
    move-result-object v1
    iget v2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->getEncodingMode()I
    move-result v3
    invoke-static { v1, v2, v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->lookAheadTest(Ljava/lang/CharSequence;II)I
    move-result v1
  .line 91
    invoke-virtual { p0 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->getEncodingMode()I
    move-result v2
    if-eq v1, v2, :L0
    const/4 v1, 0
  .line 93
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
  :L4
  .line 98
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->handleEOD(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
    return-void
.end method

.method encodeChar(CLjava/lang/StringBuilder;)I
  .registers 6
    const/4 v0, 1
    const/16 v1, 32
    if-ne p1, v1, :L0
    const/4 p1, 3
  .line 163
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v0
  :L0
    const/16 v2, 48
    if-lt p1, v2, :L1
    const/16 v2, 57
    if-gt p1, v2, :L1
    add-int/lit8 p1, p1, -44
    int-to-char p1, p1
  .line 167
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v0
  :L1
    const/16 v2, 65
    if-lt p1, v2, :L2
    const/16 v2, 90
    if-gt p1, v2, :L2
    add-int/lit8 p1, p1, -51
    int-to-char p1, p1
  .line 171
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v0
  :L2
    const/4 v2, 2
    if-ge p1, v1, :L3
    const/4 v0, 0
  .line 175
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 176
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v2
  :L3
    const/16 v1, 47
    if-gt p1, v1, :L4
  .line 180
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, -33
    int-to-char p1, p1
  .line 181
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v2
  :L4
    const/16 v1, 64
    if-gt p1, v1, :L5
  .line 185
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, -43
    int-to-char p1, p1
  .line 186
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v2
  :L5
    const/16 v1, 95
    if-gt p1, v1, :L6
  .line 190
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, -69
    int-to-char p1, p1
  .line 191
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v2
  :L6
    const/16 v0, 127
    if-gt p1, v0, :L7
  .line 195
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, -96
    int-to-char p1, p1
  .line 196
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v2
  :L7
  .line 199
    const-string v0, "\u0001\u001e"
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, -128
    int-to-char p1, p1
  .line 201
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->encodeChar(CLjava/lang/StringBuilder;)I
    move-result p1
    add-int/2addr p1, v2
    return p1
.end method

.method encodeMaximal(Lcom/google/zxing/datamatrix/encoder/EncoderContext;)V
  .registers 11
  .line 27
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 29
    iget v1, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    const/4 v2, 0
    move v3, v2
  :L0
  .line 31
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result v4
    const/4 v5, 3
    const/4 v6, 1
    if-eqz v4, :L1
  .line 32
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCurrentChar()C
    move-result v3
  .line 33
    iget v4, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    add-int/2addr v4, v6
    iput v4, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  .line 34
    invoke-virtual { p0, v3, v0 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->encodeChar(CLjava/lang/StringBuilder;)I
    move-result v3
  .line 35
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    rem-int/2addr v4, v5
    if-nez v4, :L0
  .line 36
    iget v1, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  .line 37
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    goto :L0
  :L1
  .line 40
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    if-eq v2, v4, :L4
  .line 41
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    div-int/2addr v4, v5
    const/4 v7, 2
    mul-int/2addr v4, v7
  .line 43
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v8
    add-int/2addr v8, v4
    add-int/2addr v8, v6
  .line 44
    invoke-virtual { p1, v8 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo(I)V
  .line 45
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v4
    sub-int/2addr v4, v8
  .line 46
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v8
    rem-int/2addr v8, v5
    if-ne v8, v7, :L2
    if-ne v4, v7, :L3
  :L2
    if-ne v8, v6, :L4
    if-gt v3, v5, :L3
    if-eq v4, v6, :L4
  :L3
  .line 49
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 50
    iput v1, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  :L4
  .line 53
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
    if-lez v1, :L5
    const/16 v1, 230
  .line 54
    invoke-virtual { p1, v1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  :L5
  .line 57
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->handleEOD(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
    return-void
.end method

.method public getEncodingMode()I
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method handleEOD(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
  .registers 9
  .line 124
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    const/4 v1, 3
    div-int/2addr v0, v1
    const/4 v2, 2
    mul-int/2addr v0, v2
  .line 125
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    rem-int/2addr v3, v1
  .line 127
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result v4
    add-int/2addr v4, v0
  .line 128
    invoke-virtual { p1, v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo(I)V
  .line 129
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v0
    sub-int/2addr v0, v4
    const/4 v4, 0
    const/16 v5, 254
    if-ne v3, v2, :L2
  .line 132
    invoke-virtual { p2, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L0
  .line 133
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lt v0, v1, :L1
  .line 134
    invoke-static { p1, p2 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->writeNextTriplet(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
    goto :L0
  :L1
  .line 136
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result p2
    if-eqz p2, :L10
  .line 137
    invoke-virtual { p1, v5 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
    goto :L10
  :L2
    const/4 v2, 1
    if-ne v0, v2, :L6
    if-ne v3, v2, :L6
  :L3
  .line 140
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lt v0, v1, :L4
  .line 141
    invoke-static { p1, p2 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->writeNextTriplet(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
    goto :L3
  :L4
  .line 143
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result p2
    if-eqz p2, :L5
  .line 144
    invoke-virtual { p1, v5 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  :L5
  .line 147
    iget p2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    sub-int/2addr p2, v2
    iput p2, p1, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    goto :L10
  :L6
    if-nez v3, :L11
  :L7
  .line 149
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-lt v2, v1, :L8
  .line 150
    invoke-static { p1, p2 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->writeNextTriplet(Lcom/google/zxing/datamatrix/encoder/EncoderContext;Ljava/lang/StringBuilder;)V
    goto :L7
  :L8
    if-gtz v0, :L9
  .line 152
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result p2
    if-eqz p2, :L10
  :L9
  .line 153
    invoke-virtual { p1, v5 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  :L10
  .line 158
    invoke-virtual { p1, v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->signalEncoderChange(I)V
    return-void
  :L11
  .line 156
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string p2, "Unexpected case. Please report!"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
