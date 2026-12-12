.class public Lcom/baidu/trace/av;
.super Ljava/lang/Object;

.field public a:I

.field public b:I

.field public c:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/trace/av;->a:I
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/baidu/trace/av;->c:Ljava/util/ArrayList;
    return-void
.end method

.method private static a(Ljava/util/TreeMap;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/UnsupportedEncodingException;
    }
  .end annotation
  .registers 5
    new-instance v0, Ljava/lang/StringBuffer;
    invoke-direct { v0 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-virtual { p0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    const-string v3, "="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "&"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L0
  :L1
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    if-lez p0, :L2
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;
  :L2
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method protected static a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;J",
      "Lcom/baidu/trace/b/a$c;",
      ")",
      "Ljava/lang/String;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .catch Ljava/lang/Exception; { :L3 .. :L9 } :L9
  .catch Ljava/lang/Exception; { :L9 .. :L13 } :L13
  .registers 11
    new-instance v0, Ljava/lang/StringBuffer;
    invoke-direct { v0 }, Ljava/lang/StringBuffer;-><init>()V
    const-string v1, "service_id"
    invoke-static { p1, p2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v1, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string p1, "os"
    sget-object p2, Lcom/baidu/trace/s;->a:Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string p1, "sdk_version"
    sget-object p2, Lcom/baidu/trace/s;->b:Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string p1, "pcn"
    sget-object p2, Lcom/baidu/trace/s;->d:Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string/jumbo p1, "token"
    sget-object p2, Lcom/baidu/trace/d;->a:Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    const-string p1, "cuid"
    sget-object p2, Lcom/baidu/trace/s;->c:Ljava/lang/String;
    const-string v1, "UTF-8"
    invoke-static { p2, v1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    const/4 p1, 0
    const/4 p2, 1
    if-eqz p0, :L9
    const-string v1, "entity_name"
    invoke-virtual { p0, v1 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    const-string v3, "point_list"
    const-string v4, "longitude"
    const-string v5, "latitude"
    if-nez v2, :L2
    invoke-virtual { p0, v5 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    invoke-virtual { p0, v4 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    invoke-virtual { p0, v3 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L9
  :L2
    if-eqz p0, :L9
  :L3
    invoke-virtual { p0, v1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-eqz v2, :L4
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v6
    if-nez v6, :L4
    invoke-static { v2 }, Lcom/baidu/trace/av;->b(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move v1, p2
    goto :L5
  :L4
    move v1, p1
  :L5
    invoke-virtual { p0, v5 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-eqz v2, :L6
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v6
    if-nez v6, :L6
    invoke-static { v2 }, Lcom/baidu/trace/av;->b(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v5, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move v1, p2
  :L6
    invoke-virtual { p0, v4 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-eqz v2, :L7
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v5
    if-nez v5, :L7
    invoke-static { v2 }, Lcom/baidu/trace/av;->b(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v4, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move v1, p2
  :L7
    invoke-virtual { p0, v3 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-eqz v2, :L8
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :L8
    invoke-static { v2 }, Lcom/baidu/trace/av;->b(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v3, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move v1, p2
  :L8
    if-eqz v1, :L9
    const-string v1, "from_yy_sdk"
    const-string v2, "1"
    invoke-virtual { p0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L9
    invoke-static { p0 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "99754106633f94d350db34d548d6091a"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v2, v3 }, Ljava/lang/String;-><init>(Ljava/lang/String;)V
    const-string v3, "MD5"
    invoke-static { v3 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v3
    invoke-virtual { v2 }, Ljava/lang/String;->getBytes()[B
    move-result-object v2
    invoke-virtual { v3, v2 }, Ljava/security/MessageDigest;->digest([B)[B
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuffer;
    invoke-direct { v3 }, Ljava/lang/StringBuffer;-><init>()V
  :L10
    array-length v4, v2
    if-ge p1, v4, :L11
    aget-byte v4, v2, p1
    and-int/lit16 v4, v4, 255
    or-int/lit16 v4, v4, 256
    invoke-static { v4 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v4
    const/4 v5, 3
    invoke-virtual { v4, p2, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    add-int/lit8 p1, p1, 1
    goto :L10
  :L11
    sget-object p1, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    if-ne p1, p3, :L12
    invoke-static { p0 }, Lcom/baidu/trace/av;->b(Ljava/util/TreeMap;)Ljava/lang/String;
    move-result-object v1
  :L12
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object p0
    const-string p1, "&sign"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object p0
    const-string p1, "="
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object p0
    invoke-virtual { v3 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L13
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method protected static a(Lcom/baidu/trace/model/ProcessOption;Ljava/util/TreeMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/model/ProcessOption;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 6
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, ""
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    if-eqz p0, :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->isNeedDenoise()Z
    move-result v2
    if-eqz v2, :L0
    const-string v2, "need_denoise=1"
    goto :L1
  :L0
    const-string v2, "need_denoise=0"
  :L1
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    if-eqz p0, :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->isNeedVacuate()Z
    move-result v2
    if-eqz v2, :L2
    const-string v2, ",need_vacuate=1"
    goto :L3
  :L2
    const-string v2, ",need_vacuate=0"
  :L3
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    if-eqz p0, :L4
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->isNeedMapMatch()Z
    move-result v2
    if-eqz v2, :L4
    const-string v2, ",need_mapmatch=1"
    goto :L5
  :L4
    const-string v2, ",need_mapmatch=0"
  :L5
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    if-eqz p0, :L6
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->getRadiusThreshold()I
    move-result v2
    if-lez v2, :L6
    const-string v2, ",radius_threshold="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->getRadiusThreshold()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
  :L6
    if-eqz p0, :L7
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->getDenoiseStrength()I
    move-result v2
    if-ltz v2, :L7
    const-string v2, ",denoise_grade="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->getDenoiseStrength()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
  :L7
    if-eqz p0, :L8
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->getVacuateStrength()I
    move-result v2
    if-ltz v2, :L8
    const-string v2, ",vacuate_grade="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->getVacuateStrength()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
  :L8
    if-eqz p0, :L9
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->getTransportMode()Lcom/baidu/trace/model/TransportMode;
    move-result-object v2
    if-eqz v2, :L9
    const-string v2, ",transport_mode="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/model/ProcessOption;->getTransportMode()Lcom/baidu/trace/model/TransportMode;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/baidu/trace/model/TransportMode;->name()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L9
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    if-lez p0, :L10
    const/4 p0, 0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuffer;->charAt(I)C
    move-result v2
    const/16 v3, 44
    if-ne v2, v3, :L10
    const/4 v2, 1
    invoke-virtual { v0, p0, v2, v1 }, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;
  :L10
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-nez p0, :L11
    const-string p0, "process_option"
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, p0, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L11
    return-void
.end method

.method protected static a(Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 3
    const-string v0, "status"
  :L0
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L1
    invoke-virtual { v1, v0 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p0
    if-nez p0, :L1
    const-string/jumbo p0, "token"
    invoke-virtual { v1, p0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "UTF-8"
    invoke-static { p0, v0 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/d;->a:Ljava/lang/String;
  :L1
    return-void
.end method

.method protected static a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
  .registers 5
    const/4 v0, 0
    const-string v1, "BaiduTraceSDK"
    if-nez p1, :L1
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, ", request object is null!"
  :L0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v1, p0 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    return v0
  :L1
    if-nez p2, :L2
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, ", listener is null!"
    goto :L0
  :L2
    const/4 p0, 1
    return p0
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/trace/TraceJniInterface;->getCipherData([B)[B
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/trace/b/f;->d([B)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static b(Ljava/util/TreeMap;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/UnsupportedEncodingException;
    }
  .end annotation
  .registers 7
    new-instance v0, Ljava/lang/StringBuffer;
    invoke-direct { v0 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-virtual { p0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L0
    const-string v3, "%"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    const-string v4, "&"
    const-string v5, "="
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    if-eqz v3, :L1
    const-string v3, "UTF-8"
    invoke-static { v2, v3 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  :L1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L0
  :L2
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    if-lez p0, :L3
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;
  :L3
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
