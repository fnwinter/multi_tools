.class public final Lcom/blankj/utilcode/util/EncodeUtils;
.super Ljava/lang/Object;
.source "EncodeUtils.java"

.method private constructor <init>()V
  .registers 3
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 22
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static base64Decode(Ljava/lang/String;)[B
  .registers 2
    if-eqz p0, :L1
  .line 117
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 2
  .line 118
    invoke-static { p0, v0 }, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object p0
    return-object p0
  :L1
    const/4 p0, 0
  .line 117
    new-array p0, p0, [B
    return-object p0
.end method

.method public static base64Decode([B)[B
  .registers 2
    if-eqz p0, :L1
  .line 128
    array-length v0, p0
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 2
  .line 129
    invoke-static { p0, v0 }, Landroid/util/Base64;->decode([BI)[B
    move-result-object p0
    return-object p0
  :L1
    const/4 p0, 0
  .line 128
    new-array p0, p0, [B
    return-object p0
.end method

.method public static base64Encode(Ljava/lang/String;)[B
  .registers 1
  .line 85
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/EncodeUtils;->base64Encode([B)[B
    move-result-object p0
    return-object p0
.end method

.method public static base64Encode([B)[B
  .registers 2
    if-eqz p0, :L1
  .line 95
    array-length v0, p0
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 2
  .line 96
    invoke-static { p0, v0 }, Landroid/util/Base64;->encode([BI)[B
    move-result-object p0
    return-object p0
  :L1
    const/4 p0, 0
  .line 95
    new-array p0, p0, [B
    return-object p0
.end method

.method public static base64Encode2String([B)Ljava/lang/String;
  .registers 2
    if-eqz p0, :L1
  .line 106
    array-length v0, p0
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 2
  .line 107
    invoke-static { p0, v0 }, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 106
    const-string p0, ""
    return-object p0
.end method

.method public static binaryDecode(Ljava/lang/String;)Ljava/lang/String;
  .registers 6
    if-eqz p0, :L3
  .line 209
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 210
    const-string v0, " "
    invoke-virtual { p0, v0 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p0
  .line 211
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 212
    array-length v1, p0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L2
    aget-object v3, p0, v2
    const/4 v4, 2
  .line 213
    invoke-static { v3, v4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v3
    int-to-char v3, v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
  .line 215
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
  .line 209
    const-string p0, ""
    return-object p0
.end method

.method public static binaryEncode(Ljava/lang/String;)Ljava/lang/String;
  .registers 6
    if-eqz p0, :L3
  .line 194
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 195
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 196
    invoke-virtual { p0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object p0
    array-length v1, p0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L2
    aget-char v3, p0, v2
  .line 197
    invoke-static { v3 }, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
  .line 199
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
  .line 194
    const-string p0, ""
    return-object p0
.end method

.method public static htmlDecode(Ljava/lang/String;)Ljava/lang/CharSequence;
  .registers 2
    if-eqz p0, :L1
  .line 179
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
  .line 181
    invoke-static { p0, v0 }, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;
    move-result-object p0
    return-object p0
  :L1
  .line 179
    const-string p0, ""
    return-object p0
.end method

.method public static htmlEncode(Ljava/lang/CharSequence;)Ljava/lang/String;
  .registers 6
    if-eqz p0, :L9
  .line 139
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L9
  :L0
  .line 140
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 142
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L8
  .line 143
    invoke-interface { p0, v2 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
    const/16 v4, 34
    if-eq v3, v4, :L6
    const/16 v4, 60
    if-eq v3, v4, :L5
    const/16 v4, 62
    if-eq v3, v4, :L4
    const/16 v4, 38
    if-eq v3, v4, :L3
    const/16 v4, 39
    if-eq v3, v4, :L2
  .line 166
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L7
  :L2
  .line 160
    const-string v3, "&#39;"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L7
  :L3
  .line 152
    const-string v3, "&amp;"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L7
  :L4
  .line 149
    const-string v3, "&gt;"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L7
  :L5
  .line 146
    const-string v3, "&lt;"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L7
  :L6
  .line 163
    const-string v3, "&quot;"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L7
    add-int/lit8 v2, v2, 1
    goto :L1
  :L8
  .line 169
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L9
  .line 139
    const-string p0, ""
    return-object p0
.end method

.method public static urlDecode(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 58
    const-string v0, "UTF-8"
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/EncodeUtils;->urlDecode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static urlDecode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 4
    if-eqz p0, :L3
  .line 69
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 71
    const-string v0, "%(?![0-9a-fA-F]{2})"
    const-string v1, "%25"
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "\\+"
    const-string v1, "%2B"
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  .line 72
    invoke-static { p0, p1 }, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 74
    new-instance p1, Ljava/lang/AssertionError;
    invoke-direct { p1, p0 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw p1
  :L3
  .line 69
    const-string p0, ""
    return-object p0
.end method

.method public static urlEncode(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 32
    const-string v0, "UTF-8"
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/EncodeUtils;->urlEncode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static urlEncode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 3
    if-eqz p0, :L3
  .line 43
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 45
    invoke-static { p0, p1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 47
    new-instance p1, Ljava/lang/AssertionError;
    invoke-direct { p1, p0 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw p1
  :L3
  .line 43
    const-string p0, ""
    return-object p0
.end method
