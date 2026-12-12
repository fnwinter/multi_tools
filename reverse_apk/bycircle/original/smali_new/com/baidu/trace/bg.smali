.class public final Lcom/baidu/trace/bg;
.super Ljava/lang/Object;

.field private static a:I

.field private static b:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Short;",
      "Lcom/baidu/trace/b/i;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected static a()V
  .registers 1
    sget-object v0, Lcom/baidu/trace/bg;->b:Ljava/util/Map;
    if-nez v0, :L0
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/baidu/trace/bg;->b:Ljava/util/Map;
  :L0
    return-void
.end method

.method public static a(Ljava/io/DataInputStream;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L14 .. :L17 } :L19
  .catchall { :L14 .. :L17 } :L18
  .registers 18
    move-object/from16 v0, p0
    const/4 v1, 1
    new-array v2, v1, [B
    const/4 v3, 0
    aput-byte v3, v2, v3
    move v4, v1
  :L0
    if-eqz v4, :L20
    aget-byte v5, v2, v3
    const/16 v6, 10
    if-nez v5, :L1
    invoke-virtual { v0, v2 }, Ljava/io/DataInputStream;->read([B)I
    move-result v5
    if-gtz v5, :L1
    sget v0, Lcom/baidu/trace/bg;->a:I
    add-int/2addr v0, v1
    sput v0, Lcom/baidu/trace/bg;->a:I
    if-lt v0, v6, :L20
    sput v3, Lcom/baidu/trace/bg;->a:I
    return v3
  :L1
    aget-byte v5, v2, v3
    const/4 v7, -1
    if-eq v5, v7, :L2
    sget v5, Lcom/baidu/trace/bg;->a:I
    add-int/2addr v5, v1
    sput v5, Lcom/baidu/trace/bg;->a:I
    if-lt v5, v6, :L0
    sput v3, Lcom/baidu/trace/bg;->a:I
    return v3
  :L2
    sput v3, Lcom/baidu/trace/bg;->a:I
    const/4 v5, 4
    new-array v6, v5, [B
    invoke-virtual { v0, v6 }, Ljava/io/DataInputStream;->read([B)I
    move-result v8
    if-lt v8, v5, :L20
    new-instance v8, Ljava/lang/String;
    invoke-direct { v8, v6 }, Ljava/lang/String;-><init>([B)V
    const-string v9, "YING"
    invoke-virtual { v9, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L0
    const/4 v8, 2
    new-array v9, v8, [B
    invoke-virtual { v0, v9 }, Ljava/io/DataInputStream;->read([B)I
    move-result v10
    if-lt v10, v8, :L20
    invoke-static { v9, v3 }, Lcom/baidu/trace/b/f;->a([BI)S
    move-result v10
    if-le v10, v8, :L0
    add-int/lit8 v10, v10, -2
    int-to-short v10, v10
    add-int/lit8 v11, v10, 1
    new-array v12, v11, [B
    invoke-virtual { v0, v12 }, Ljava/io/DataInputStream;->read([B)I
    move-result v13
    if-lt v13, v10, :L20
    if-le v13, v10, :L3
    aget-byte v13, v12, v10
    if-eq v13, v7, :L4
  :L3
    move v4, v3
  :L4
    add-int/lit8 v7, v10, 7
    new-array v7, v7, [B
    aget-byte v13, v2, v3
    aput-byte v13, v7, v3
    if-eqz v4, :L5
    aget-byte v13, v12, v10
    aput-byte v13, v2, v3
    goto :L6
  :L5
    aput-byte v3, v2, v3
  :L6
    move v14, v1
    move v13, v3
  :L7
    if-ge v13, v5, :L8
    add-int/lit8 v15, v14, 1
    aget-byte v16, v6, v13
    aput-byte v16, v7, v14
    add-int/lit8 v13, v13, 1
    move v14, v15
    goto :L7
  :L8
    move v5, v3
  :L9
    if-ge v5, v8, :L10
    add-int/lit8 v6, v14, 1
    aget-byte v13, v9, v5
    aput-byte v13, v7, v14
    add-int/lit8 v5, v5, 1
    move v14, v6
    goto :L9
  :L10
    move v5, v3
  :L11
    if-ge v5, v11, :L12
    if-ge v5, v10, :L12
    add-int/lit8 v6, v14, 1
    aget-byte v8, v12, v5
    aput-byte v8, v7, v14
    add-int/lit8 v5, v5, 1
    move v14, v6
    goto :L11
  :L12
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v5
    invoke-virtual { v5, v7 }, Lcom/baidu/trace/TraceJniInterface;->parseResponseProtocolData([B)[B
    move-result-object v5
    if-eqz v5, :L19
    array-length v6, v5
    if-nez v6, :L13
    goto :L19
  :L13
    new-instance v6, Ljava/lang/String;
    invoke-direct { v6, v5 }, Ljava/lang/String;-><init>([B)V
  :L14
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5, v6 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v6, "business_id"
    invoke-virtual { v5, v6 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v6
    int-to-short v6, v6
    sget-object v7, Lcom/baidu/trace/bg;->b:Ljava/util/Map;
    if-eqz v7, :L15
    invoke-static { v6 }, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;
    move-result-object v8
    invoke-interface { v7, v8 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L15
    sget-object v7, Lcom/baidu/trace/bg;->b:Ljava/util/Map;
    invoke-static { v6 }, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;
    move-result-object v6
    invoke-interface { v7, v6 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/baidu/trace/b/i;
    goto :L16
  :L15
    sget-object v7, Lcom/baidu/trace/p;->a:Ljava/util/Map;
    invoke-static { v6 }, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;
    move-result-object v8
    invoke-interface { v7, v8 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    invoke-static { v7 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/baidu/trace/b/i;
    sget-object v8, Lcom/baidu/trace/bg;->b:Ljava/util/Map;
    invoke-static { v6 }, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;
    move-result-object v6
    invoke-interface { v8, v6, v7 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-object v6, v7
  :L16
    invoke-interface { v6, v5 }, Lcom/baidu/trace/b/i;->a(Lorg/json/JSONObject;)V
  :L17
    goto/16 :L0
  :L18
    move-exception v0
    throw v0
  :L19
    return v3
  :L20
    return v1
.end method

.method public static a(SI)[B
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L6
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L4
  .registers 5
    sget-object v0, Lcom/baidu/trace/bg;->b:Ljava/util/Map;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-static { p0 }, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    sget-object v0, Lcom/baidu/trace/bg;->b:Ljava/util/Map;
    invoke-static { p0 }, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/b/i;
    goto :L2
  :L0
    sget-object v0, Lcom/baidu/trace/p;->a:Ljava/util/Map;
    invoke-static { p0 }, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  :L1
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/b/i;
  :L2
    invoke-interface { v0 }, Lcom/baidu/trace/b/i;->a()V
  :L3
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v0
    invoke-virtual { v0, p0, p1 }, Lcom/baidu/trace/TraceJniInterface;->buildRequestProtocolData(SI)[B
    move-result-object v1
  :L4
    if-eqz v1, :L6
    new-instance p0, Ljava/lang/StringBuffer;
    invoke-direct { p0 }, Ljava/lang/StringBuffer;-><init>()V
    const/4 p1, 0
  :L5
    array-length v0, v1
    if-ge p1, v0, :L6
    aget-byte v0, v1, p1
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    add-int/lit8 p1, p1, 1
    goto :L5
  :L6
    return-object v1
.end method

.method protected static b()V
  .registers 1
    sget-object v0, Lcom/baidu/trace/bg;->b:Ljava/util/Map;
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
    const/4 v0, 0
    sput-object v0, Lcom/baidu/trace/bg;->b:Ljava/util/Map;
  :L0
    return-void
.end method
