.class public Lcom/ltwoo/estep/ble/ByteTransformUtil;
.super Ljava/lang/Object;
.source "ByteTransformUtil.java"

.method public constructor <init>()V
  .registers 1
  .line 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static byteToHex(B)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "b"
    }
  .end annotation
  .registers 3
    and-int/lit16 p0, p0, 255
  .line 11
    invoke-static { p0 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p0
  .line 12
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 2
    if-ge v0, v1, :L0
  .line 13
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "0"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  :L0
    return-object p0
.end method

.method public static bytesToHex([B)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bytes"
    }
  .end annotation
  .registers 7
  .line 24
    new-instance v0, Ljava/lang/StringBuffer;
    invoke-direct { v0 }, Ljava/lang/StringBuffer;-><init>()V
    const/4 v1, 0
    move v2, v1
  :L0
  .line 25
    array-length v3, p0
    if-ge v2, v3, :L2
  .line 26
    aget-byte v3, p0, v2
    and-int/lit16 v3, v3, 255
    invoke-static { v3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v3
  .line 27
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v4
    const/4 v5, 2
    if-ge v4, v5, :L1
  .line 28
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
  :L1
  .line 30
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 32
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static hexToByte(Ljava/lang/String;)B
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inHex"
    }
  .end annotation
  .registers 2
    const/16 v0, 16
  .line 41
    invoke-static { p0, v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result p0
    int-to-byte p0, p0
    return p0
.end method

.method public static hexToByteArray(Ljava/lang/String;)[B
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inHex"
    }
  .end annotation
  .registers 7
  .line 50
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
  .line 52
    rem-int/lit8 v1, v0, 2
    const/4 v2, 1
    if-ne v1, v2, :L0
    add-int/lit8 v0, v0, 1
  .line 55
    div-int/lit8 v1, v0, 2
    new-array v1, v1, [B
  .line 56
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "0"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L1
  :L0
  .line 59
    div-int/lit8 v1, v0, 2
    new-array v1, v1, [B
  :L1
    const/4 v3, 0
    move v4, v3
  :L2
    if-ge v3, v0, :L3
    add-int/lit8 v5, v3, 2
  .line 63
    invoke-virtual { p0, v3, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->hexToByte(Ljava/lang/String;)B
    move-result v3
    aput-byte v3, v1, v4
    add-int/2addr v4, v2
    move v3, v5
    goto :L2
  :L3
    return-object v1
.end method
