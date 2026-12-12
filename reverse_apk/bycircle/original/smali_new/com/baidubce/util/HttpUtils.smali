.class public Lcom/baidubce/util/HttpUtils;
.super Ljava/lang/Object;
.source "HttpUtils.java"

.field private static HTTP_VERBOSE:Z

.field private static PERCENT_ENCODED_STRINGS:[Ljava/lang/String;

.field private static URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;

.method static constructor <clinit>()V
  .registers 4
  .line 33
    new-instance v0, Ljava/util/BitSet;
    invoke-direct { v0 }, Ljava/util/BitSet;-><init>()V
    sput-object v0, Lcom/baidubce/util/HttpUtils;->URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;
    const/16 v0, 256
  .line 35
    new-array v0, v0, [Ljava/lang/String;
    sput-object v0, Lcom/baidubce/util/HttpUtils;->PERCENT_ENCODED_STRINGS:[Ljava/lang/String;
  .line 37
    const-string v0, "bce.sdk.http"
    const-string v1, "false"
    invoke-static { v0, v1 }, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result v0
    sput-boolean v0, Lcom/baidubce/util/HttpUtils;->HTTP_VERBOSE:Z
    const/16 v0, 97
  :L0
    const/16 v1, 122
    if-gt v0, v1, :L1
  .line 53
    sget-object v1, Lcom/baidubce/util/HttpUtils;->URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;
    invoke-virtual { v1, v0 }, Ljava/util/BitSet;->set(I)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    const/16 v0, 65
  :L2
    const/16 v1, 90
    if-gt v0, v1, :L3
  .line 56
    sget-object v1, Lcom/baidubce/util/HttpUtils;->URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;
    invoke-virtual { v1, v0 }, Ljava/util/BitSet;->set(I)V
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
    const/16 v0, 48
  :L4
    const/16 v1, 57
    if-gt v0, v1, :L5
  .line 59
    sget-object v1, Lcom/baidubce/util/HttpUtils;->URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;
    invoke-virtual { v1, v0 }, Ljava/util/BitSet;->set(I)V
    add-int/lit8 v0, v0, 1
    goto :L4
  :L5
  .line 61
    sget-object v0, Lcom/baidubce/util/HttpUtils;->URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;
    const/16 v1, 45
    invoke-virtual { v0, v1 }, Ljava/util/BitSet;->set(I)V
  .line 62
    sget-object v0, Lcom/baidubce/util/HttpUtils;->URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;
    const/16 v1, 46
    invoke-virtual { v0, v1 }, Ljava/util/BitSet;->set(I)V
  .line 63
    sget-object v0, Lcom/baidubce/util/HttpUtils;->URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;
    const/16 v1, 95
    invoke-virtual { v0, v1 }, Ljava/util/BitSet;->set(I)V
  .line 64
    sget-object v0, Lcom/baidubce/util/HttpUtils;->URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;
    const/16 v1, 126
    invoke-virtual { v0, v1 }, Ljava/util/BitSet;->set(I)V
    const/4 v0, 0
  :L6
  .line 66
    sget-object v1, Lcom/baidubce/util/HttpUtils;->PERCENT_ENCODED_STRINGS:[Ljava/lang/String;
    array-length v2, v1
    if-ge v0, v2, :L7
  .line 67
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    const-string v3, "%%%02X"
    invoke-static { v3, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    aput-object v2, v1, v0
    add-int/lit8 v0, v0, 1
    goto :L6
  :L7
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static varargs appendUri(Ljava/net/URI;[Ljava/lang/String;)Ljava/net/URI;
  .catch Ljava/net/URISyntaxException; { :L4 .. :L5 } :L6
  .registers 7
  .line 206
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-virtual { p0 }, Ljava/net/URI;->toASCIIString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 207
    array-length p0, p1
    const/4 v1, 0
  :L0
    if-ge v1, p0, :L4
    aget-object v2, p1, v1
    if-eqz v2, :L3
  .line 208
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v3
    if-lez v3, :L3
  .line 209
    invoke-static { v2 }, Lcom/baidubce/util/HttpUtils;->normalizePath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 210
    const-string v3, "/"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    const/16 v4, 47
    if-eqz v3, :L1
  .line 211
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    add-int/lit8 v3, v3, -1
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v3
    if-ne v3, v4, :L2
  .line 212
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    add-int/lit8 v3, v3, -1
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->setLength(I)V
    goto :L2
  :L1
  .line 215
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    add-int/lit8 v3, v3, -1
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v3
    if-eq v3, v4, :L2
  .line 216
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L2
  .line 219
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
    add-int/lit8 v1, v1, 1
    goto :L0
  :L4
  .line 223
    new-instance p0, Ljava/net/URI;
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/net/URI;-><init>(Ljava/lang/String;)V
  :L5
    return-object p0
  :L6
    move-exception p0
  .line 225
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Unexpected error"
    invoke-direct { p1, v0, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p1
.end method

.method public static generateHostHeader(Ljava/net/URI;)Ljava/lang/String;
  .registers 3
  .line 139
    invoke-virtual { p0 }, Ljava/net/URI;->getHost()Ljava/lang/String;
    move-result-object v0
  .line 140
    invoke-static { p0 }, Lcom/baidubce/util/HttpUtils;->isUsingNonDefaultPort(Ljava/net/URI;)Z
    move-result v1
    if-eqz v1, :L0
  .line 141
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ":"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/net/URI;->getPort()I
    move-result p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
    return-object v0
.end method

.method public static getCanonicalQueryString(Ljava/util/Map;Z)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;Z)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 7
  .line 170
    invoke-interface { p0 }, Ljava/util/Map;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
  .line 171
    const-string p0, ""
    return-object p0
  :L0
  .line 174
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 175
    invoke-interface { p0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
    if-eqz p1, :L2
  .line 176
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    const-string v3, "Authorization"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L2
    goto :L1
  :L2
  .line 179
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 180
    const-string v3, "parameter key should not be null"
    invoke-static { v2, v3 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 181
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    const/16 v3, 61
    if-nez v1, :L4
    if-eqz p1, :L3
  .line 184
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { v2 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L3
  .line 186
    invoke-static { v2 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L4
  .line 189
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { v2 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { v1 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L5
  .line 192
    invoke-static { v0 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
  .line 193
    const-string p0, "&"
    invoke-static { p0, v0 }, Lcom/baidubce/util/JoinerUtils;->on(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static isUsingNonDefaultPort(Ljava/net/URI;)Z
  .registers 5
  .line 155
    invoke-virtual { p0 }, Ljava/net/URI;->getScheme()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
  .line 156
    invoke-virtual { p0 }, Ljava/net/URI;->getPort()I
    move-result p0
    const/4 v1, 0
    if-gtz p0, :L0
    return v1
  :L0
  .line 160
    sget-object v2, Lcom/baidubce/Protocol;->HTTP:Lcom/baidubce/Protocol;
    invoke-virtual { v2 }, Lcom/baidubce/Protocol;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L2
  .line 161
    sget-object v0, Lcom/baidubce/Protocol;->HTTP:Lcom/baidubce/Protocol;
    invoke-virtual { v0 }, Lcom/baidubce/Protocol;->getDefaultPort()I
    move-result v0
    if-eq p0, v0, :L1
    return v3
  :L1
    return v1
  :L2
  .line 163
    sget-object v2, Lcom/baidubce/Protocol;->HTTPS:Lcom/baidubce/Protocol;
    invoke-virtual { v2 }, Lcom/baidubce/Protocol;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 164
    sget-object v0, Lcom/baidubce/Protocol;->HTTPS:Lcom/baidubce/Protocol;
    invoke-virtual { v0 }, Lcom/baidubce/Protocol;->getDefaultPort()I
    move-result v0
    if-eq p0, v0, :L3
    return v3
  :L3
    return v1
.end method

.method public static normalize(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L5 } :L6
  .registers 7
  .line 112
    invoke-static { p0 }, Lcom/baidubce/util/StringUtils;->isEmpty(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 113
    const-string p0, ""
    return-object p0
  :L0
  .line 116
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 117
    const-string v1, "UTF-8"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p0
    array-length v1, p0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-byte v3, p0, v2
  .line 118
    sget-object v4, Lcom/baidubce/util/HttpUtils;->URI_UNRESERVED_CHARACTERS:Ljava/util/BitSet;
    and-int/lit16 v5, v3, 255
    invoke-virtual { v4, v5 }, Ljava/util/BitSet;->get(I)Z
    move-result v4
    if-eqz v4, :L2
    int-to-char v3, v3
  .line 119
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L3
  :L2
  .line 121
    sget-object v3, Lcom/baidubce/util/HttpUtils;->PERCENT_ENCODED_STRINGS:[Ljava/lang/String;
    aget-object v3, v3, v5
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
  .line 124
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  :L5
    return-object p0
  :L6
    move-exception p0
  .line 126
    new-instance v0, Ljava/lang/RuntimeException;
    invoke-direct { v0, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public static normalizePath(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 93
    invoke-static { p0 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "%2F"
    const-string v1, "/"
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static printRequest(Lokhttp3/Request;)V
  .registers 4
  .line 230
    sget-boolean v0, Lcom/baidubce/util/HttpUtils;->HTTP_VERBOSE:Z
    if-nez v0, :L0
    goto :L2
  :L0
  .line 233
    const-string v0, "\n-------------> "
    invoke-static { v0 }, Lcom/baidubce/util/BLog;->info(Ljava/lang/String;)V
  .line 234
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Lokhttp3/Request;->method()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ""
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidubce/util/BLog;->info(Ljava/lang/String;)V
  .line 235
    invoke-virtual { p0 }, Lokhttp3/Request;->headers()Lokhttp3/Headers;
    move-result-object p0
    const/4 v0, 0
  :L1
  .line 236
    invoke-virtual { p0 }, Lokhttp3/Headers;->size()I
    move-result v1
    if-ge v0, v1, :L2
  .line 237
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, v0 }, Lokhttp3/Headers;->name(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ":"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0, v0 }, Lokhttp3/Headers;->value(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidubce/util/BLog;->info(Ljava/lang/String;)V
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
    return-void
.end method

.method public static printResponse(Lokhttp3/Response;)V
  .registers 4
  .line 242
    sget-boolean v0, Lcom/baidubce/util/HttpUtils;->HTTP_VERBOSE:Z
    if-nez v0, :L0
    goto :L2
  :L0
  .line 245
    const-string v0, "\n<------------- "
    invoke-static { v0 }, Lcom/baidubce/util/BLog;->info(Ljava/lang/String;)V
  .line 247
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Lokhttp3/Response;->code()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " - "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lokhttp3/Response;->message()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidubce/util/BLog;->info(Ljava/lang/String;)V
  .line 248
    invoke-virtual { p0 }, Lokhttp3/Response;->headers()Lokhttp3/Headers;
    move-result-object p0
    const/4 v0, 0
  :L1
  .line 249
    invoke-virtual { p0 }, Lokhttp3/Headers;->size()I
    move-result v1
    if-ge v0, v1, :L2
  .line 250
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, v0 }, Lokhttp3/Headers;->name(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ":"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0, v0 }, Lokhttp3/Headers;->value(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidubce/util/BLog;->info(Ljava/lang/String;)V
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
    return-void
.end method
