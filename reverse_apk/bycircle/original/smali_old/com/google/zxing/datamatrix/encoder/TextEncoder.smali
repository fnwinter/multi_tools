.class final Lcom/google/zxing/datamatrix/encoder/TextEncoder;
.super Lcom/google/zxing/datamatrix/encoder/C40Encoder;
.source "TextEncoder.java"

.method constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;-><init>()V
    return-void
.end method

.method encodeChar(CLjava/lang/StringBuilder;)I
  .registers 8
    const/4 v0, 1
    const/16 v1, 32
    if-ne p1, v1, :L0
    const/4 p1, 3
  .line 29
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v0
  :L0
    const/16 v2, 48
    if-lt p1, v2, :L1
    const/16 v2, 57
    if-gt p1, v2, :L1
    add-int/lit8 p1, p1, -44
    int-to-char p1, p1
  .line 33
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v0
  :L1
    const/16 v2, 97
    if-lt p1, v2, :L2
    const/16 v2, 122
    if-gt p1, v2, :L2
    add-int/lit8 p1, p1, -83
    int-to-char p1, p1
  .line 37
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v0
  :L2
    const/4 v2, 0
    const/4 v3, 2
    if-ge p1, v1, :L3
  .line 41
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 42
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v3
  :L3
    const/16 v1, 47
    if-gt p1, v1, :L4
  .line 46
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, -33
    int-to-char p1, p1
  .line 47
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v3
  :L4
    const/16 v1, 64
    if-gt p1, v1, :L5
  .line 51
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, -43
    int-to-char p1, p1
  .line 52
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v3
  :L5
    const/16 v4, 91
    if-lt p1, v4, :L6
    const/16 v4, 95
    if-gt p1, v4, :L6
  .line 56
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, -69
    int-to-char p1, p1
  .line 57
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v3
  :L6
    const/16 v0, 96
    if-ne p1, v0, :L7
  .line 61
    invoke-virtual { p2, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 62
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v3
  :L7
    const/16 v2, 90
    if-gt p1, v2, :L8
  .line 66
    invoke-virtual { p2, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    sub-int/2addr p1, v1
    int-to-char p1, p1
  .line 67
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v3
  :L8
    const/16 v1, 127
    if-gt p1, v1, :L9
  .line 71
    invoke-virtual { p2, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    sub-int/2addr p1, v0
    int-to-char p1, p1
  .line 72
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return v3
  :L9
  .line 75
    const-string v0, "\u0001\u001e"
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, -128
    int-to-char p1, p1
  .line 77
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/datamatrix/encoder/TextEncoder;->encodeChar(CLjava/lang/StringBuilder;)I
    move-result p1
    add-int/2addr p1, v3
    return p1
.end method

.method public getEncodingMode()I
  .registers 2
    const/4 v0, 2
    return v0
.end method
