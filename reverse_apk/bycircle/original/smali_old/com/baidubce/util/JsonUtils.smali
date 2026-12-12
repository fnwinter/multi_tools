.class public Lcom/baidubce/util/JsonUtils;
.super Ljava/lang/Object;
.source "JsonUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static load(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Ljava/lang/NoSuchMethodException;,
      Ljava/lang/IllegalAccessException;,
      Ljava/lang/IllegalArgumentException;,
      Ljava/lang/reflect/InvocationTargetException;,
      Lorg/json/JSONException;,
      Ljava/text/ParseException;
    }
  .end annotation
  .registers 2
  .line 386
    invoke-virtual { p0 }, Lcom/baidubce/http/BceHttpResponse;->getContent()Ljava/io/InputStream;
    move-result-object p0
  .line 387
    invoke-static { p0, p1 }, Lcom/baidubce/util/JsonUtils;->load(Ljava/io/InputStream;Lcom/baidubce/model/AbstractBceResponse;)V
    return-void
.end method

.method public static load(Ljava/io/InputStream;Lcom/baidubce/model/AbstractBceResponse;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Ljava/lang/NoSuchMethodException;,
      Ljava/lang/IllegalAccessException;,
      Ljava/lang/IllegalArgumentException;,
      Ljava/lang/reflect/InvocationTargetException;,
      Lorg/json/JSONException;,
      Ljava/text/ParseException;
    }
  .end annotation
  .registers 6
    if-eqz p0, :L2
  .line 396
    new-instance v0, Ljava/io/BufferedReader;
    new-instance v1, Ljava/io/InputStreamReader;
    invoke-direct { v1, p0 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct { v0, v1 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    const-string v1, ""
  :L0
  .line 398
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L1
  .line 399
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto :L0
  :L1
  .line 401
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  .line 402
    invoke-static { v1, p1 }, Lcom/baidubce/util/JsonUtils;->loadFromString(Ljava/lang/String;Lcom/baidubce/model/AbstractBceResponse;)V
  :L2
    return-void
.end method

.method public static loadError(Ljava/io/InputStream;)Lcom/baidubce/BceErrorResponse;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 5
  .line 407
    new-instance v0, Lcom/baidubce/BceErrorResponse;
    invoke-direct { v0 }, Lcom/baidubce/BceErrorResponse;-><init>()V
  .line 408
    new-instance v1, Ljava/io/BufferedReader;
    new-instance v2, Ljava/io/InputStreamReader;
    invoke-direct { v2, p0 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct { v1, v2 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  .line 410
    const-string p0, ""
  :L0
  .line 411
    invoke-virtual { v1 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L1
  .line 412
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L0
  :L1
  .line 415
    invoke-virtual { p0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L2
    const/4 p0, 0
    return-object p0
  :L2
  .line 419
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 420
    const-string p0, "code"
    invoke-virtual { v1, p0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Lcom/baidubce/BceErrorResponse;->setCode(Ljava/lang/String;)V
  .line 421
    const-string p0, "message"
    invoke-virtual { v1, p0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Lcom/baidubce/BceErrorResponse;->setMessage(Ljava/lang/String;)V
  .line 422
    const-string p0, "requestId"
    invoke-virtual { v1, p0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Lcom/baidubce/BceErrorResponse;->setRequestId(Ljava/lang/String;)V
    return-object v0
.end method

.method public static loadFromString(Ljava/lang/String;Lcom/baidubce/model/AbstractBceResponse;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Ljava/lang/NoSuchMethodException;,
      Ljava/lang/IllegalAccessException;,
      Ljava/lang/IllegalArgumentException;,
      Ljava/lang/reflect/InvocationTargetException;,
      Lorg/json/JSONException;,
      Ljava/text/ParseException;
    }
  .end annotation
  .registers 25
    move-object/from16 v0, p1
  .line 60
    new-instance v1, Lorg/json/JSONObject;
    move-object/from16 v2, p0
    invoke-direct { v1, v2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 62
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v3, Lcom/baidubce/services/bos/model/ListBucketsResponse;
    const-string v4, "name"
    const-string v5, "setOwner"
    const-string v6, "displayName"
    const-string v7, "owner"
    const-string v8, "id"
    const/4 v9, 0
    const/4 v10, 1
    if-ne v2, v3, :L2
  .line 64
    new-instance v2, Lorg/json/JSONObject;
    invoke-virtual { v1, v7 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-direct { v2, v3 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 65
    new-instance v3, Lcom/baidubce/model/User;
    invoke-direct { v3 }, Lcom/baidubce/model/User;-><init>()V
  .line 66
    invoke-virtual { v2, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v3, v6 }, Lcom/baidubce/model/User;->setDisplayName(Ljava/lang/String;)V
  .line 67
    invoke-virtual { v2, v8 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Lcom/baidubce/model/User;->setId(Ljava/lang/String;)V
  .line 69
    const-string v2, "buckets"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
  .line 70
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    move v6, v9
  :L0
  .line 71
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v7
    if-ge v6, v7, :L1
  .line 73
    invoke-virtual { v1, v6 }, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v7
  .line 74
    new-instance v8, Lcom/baidubce/services/bos/model/BucketSummary;
    invoke-direct { v8 }, Lcom/baidubce/services/bos/model/BucketSummary;-><init>()V
  .line 75
    invoke-virtual { v7, v4 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    invoke-virtual { v8, v11 }, Lcom/baidubce/services/bos/model/BucketSummary;->setName(Ljava/lang/String;)V
  .line 76
    const-string v11, "location"
    invoke-virtual { v7, v11 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    invoke-virtual { v8, v11 }, Lcom/baidubce/services/bos/model/BucketSummary;->setLocation(Ljava/lang/String;)V
  .line 77
    const-string v11, "creationDate"
  .line 78
    invoke-virtual { v7, v11 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
  .line 77
    invoke-static { v7 }, Lcom/baidubce/util/DateUtils;->parseAlternateIso8601Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v7
    invoke-virtual { v8, v7 }, Lcom/baidubce/services/bos/model/BucketSummary;->setCreationDate(Ljava/util/Date;)V
  .line 79
    invoke-interface { v2, v8 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v6, v6, 1
    goto :L0
  :L1
  .line 82
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    new-array v4, v10, [Ljava/lang/Class;
    const-class v6, Lcom/baidubce/model/User;
    aput-object v6, v4, v9
    invoke-virtual { v1, v5, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 83
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v1, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 85
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    new-array v3, v10, [Ljava/lang/Class;
    const-class v4, Ljava/util/List;
    aput-object v4, v3, v9
    const-string v4, "setBuckets"
    invoke-virtual { v1, v4, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 86
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto/16 :L42
  :L2
  .line 90
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v3, Lcom/baidubce/services/bos/model/ListObjectsResponse;
    const-string v11, "storageClass"
    const-string v12, "isTruncated"
    const-string v13, "setTruncated"
    const-string v14, "commonPrefixes"
    const-string v15, "delimiter"
    const-string v9, "lastModified"
    const-string v10, "key"
    move-object/from16 v17, v5
    const-string v5, "eTag"
    move-object/from16 v18, v6
    const-string v6, "prefix"
    move-object/from16 v19, v8
    const-string v8, "setBucketName"
    if-ne v2, v3, :L13
  .line 92
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    move-object/from16 v20, v7
    const/4 v3, 1
    new-array v7, v3, [Ljava/lang/Class;
    const-class v16, Ljava/lang/String;
    const/16 v17, 0
    aput-object v16, v7, v17
    invoke-virtual { v2, v8, v7 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 93
    invoke-virtual { v1, v4 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 95
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    const-class v3, Ljava/lang/String;
    aput-object v3, v4, v17
    const-string v3, "setMarker"
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 96
    const-string v3, "marker"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 98
    const-string v2, "nextMarker"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L3
  .line 99
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    const/4 v4, 1
    new-array v7, v4, [Ljava/lang/Class;
    const-class v8, Ljava/lang/String;
    const/16 v17, 0
    aput-object v8, v7, v17
    const-string v8, "setNextMarker"
    invoke-virtual { v3, v8, v7 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 100
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v3, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto :L4
  :L3
    const/4 v4, 1
    const/16 v17, 0
  :L4
  .line 103
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v3, v4, [Ljava/lang/Class;
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v4, v3, v17
    const-string v4, "setMaxKeys"
    invoke-virtual { v2, v4, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 104
    const-string v3, "maxKeys"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 106
    invoke-virtual { v1, v6 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L5
  .line 107
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v3, 1
    new-array v4, v3, [Ljava/lang/Class;
    const-class v3, Ljava/lang/String;
    const/4 v7, 0
    aput-object v3, v4, v7
    const-string v3, "setPrefix"
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 108
    invoke-virtual { v1, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L5
  .line 111
    invoke-virtual { v1, v15 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L6
  .line 112
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v3, 1
    new-array v4, v3, [Ljava/lang/Class;
    const-class v7, Ljava/lang/String;
    const/4 v8, 0
    aput-object v7, v4, v8
    const-string v7, "setDelimiter"
    invoke-virtual { v2, v7, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 113
    invoke-virtual { v1, v15 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto :L7
  :L6
    const/4 v3, 1
    const/4 v8, 0
  :L7
  .line 116
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    aput-object v7, v4, v8
    invoke-virtual { v2, v13, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 117
    invoke-virtual { v1, v12 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v4
    invoke-static { v4 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 119
    invoke-virtual { v1, v14 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L10
  .line 120
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    const-class v3, Ljava/util/List;
    aput-object v3, v4, v8
    const-string v3, "setCommonPrefixes"
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 121
    invoke-virtual { v1, v14 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
  .line 122
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
    const/4 v7, 0
  :L8
  .line 123
    invoke-virtual { v3 }, Lorg/json/JSONArray;->length()I
    move-result v8
    if-ge v7, v8, :L9
  .line 124
    invoke-virtual { v3, v7 }, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v8
  .line 125
    invoke-virtual { v8, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-interface { v4, v8 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v7, v7, 1
    goto :L8
  :L9
  .line 127
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L10
  .line 130
    const-string v2, "contents"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
  .line 131
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v2
    if-lez v2, :L42
  .line 132
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    const/4 v3, 0
  :L11
  .line 133
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v3, v4, :L12
  .line 135
    invoke-virtual { v1, v3 }, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v4
  .line 136
    new-instance v6, Lcom/baidubce/services/bos/model/BosObjectSummary;
    invoke-direct { v6 }, Lcom/baidubce/services/bos/model/BosObjectSummary;-><init>()V
  .line 137
    invoke-virtual { v4, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v6, v7 }, Lcom/baidubce/services/bos/model/BosObjectSummary;->setETag(Ljava/lang/String;)V
  .line 138
    invoke-virtual { v4, v10 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v6, v7 }, Lcom/baidubce/services/bos/model/BosObjectSummary;->setKey(Ljava/lang/String;)V
  .line 139
    const-string v7, "size"
    invoke-virtual { v4, v7 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v7
    invoke-virtual { v6, v7, v8 }, Lcom/baidubce/services/bos/model/BosObjectSummary;->setSize(J)V
  .line 141
    invoke-virtual { v4, v9 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
  .line 140
    invoke-static { v7 }, Lcom/baidubce/util/DateUtils;->parseAlternateIso8601Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v7
    invoke-virtual { v6, v7 }, Lcom/baidubce/services/bos/model/BosObjectSummary;->setLastModified(Ljava/util/Date;)V
  .line 142
    invoke-virtual { v4, v11 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v6, v7 }, Lcom/baidubce/services/bos/model/BosObjectSummary;->setStorageClass(Ljava/lang/String;)V
    move-object/from16 v7, v20
  .line 144
    invoke-virtual { v4, v7 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v4
  .line 145
    new-instance v8, Lcom/baidubce/model/User;
    invoke-direct { v8 }, Lcom/baidubce/model/User;-><init>()V
    move-object/from16 v12, v19
  .line 146
    invoke-virtual { v4, v12 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v8, v13 }, Lcom/baidubce/model/User;->setId(Ljava/lang/String;)V
    move-object/from16 v13, v18
  .line 147
    invoke-virtual { v4, v13 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v8, v4 }, Lcom/baidubce/model/User;->setDisplayName(Ljava/lang/String;)V
  .line 149
    invoke-virtual { v6, v8 }, Lcom/baidubce/services/bos/model/BosObjectSummary;->setOwner(Lcom/baidubce/model/User;)V
  .line 150
    invoke-interface { v2, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v3, v3, 1
    goto :L11
  :L12
  .line 153
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/util/List;
    const/4 v5, 0
    aput-object v4, v3, v5
    const-string v4, "setContents"
    invoke-virtual { v1, v4, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 154
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto/16 :L42
  :L13
    move-object/from16 v2, v18
    move-object/from16 v3, v19
  .line 156
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v4
    const-class v2, Lcom/baidubce/services/bos/model/GetBucketAclResponse;
    if-ne v4, v2, :L24
  .line 157
    new-instance v2, Lorg/json/JSONObject;
    invoke-virtual { v1, v7 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-direct { v2, v4 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 158
    new-instance v4, Lcom/baidubce/services/bos/model/Grantee;
    invoke-direct { v4 }, Lcom/baidubce/services/bos/model/Grantee;-><init>()V
  .line 159
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v4, v2 }, Lcom/baidubce/services/bos/model/Grantee;->setId(Ljava/lang/String;)V
  .line 161
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v5, 1
    new-array v6, v5, [Ljava/lang/Class;
    const-class v5, Lcom/baidubce/services/bos/model/Grantee;
    const/4 v7, 0
    aput-object v5, v6, v7
    move-object/from16 v5, v17
    invoke-virtual { v2, v5, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 162
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 164
    const-string v2, "accessControlList"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
  .line 165
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    const/4 v4, 0
  :L14
  .line 167
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v5
    if-ge v4, v5, :L23
  .line 168
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
  .line 169
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
  .line 171
    new-instance v7, Lorg/json/JSONObject;
    invoke-virtual { v1, v4 }, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v8
    invoke-virtual { v8 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v8
    invoke-direct { v7, v8 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 172
    const-string v8, "grantee"
    invoke-virtual { v7, v8 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v8
    const/4 v9, 0
  :L15
  .line 173
    invoke-virtual { v8 }, Lorg/json/JSONArray;->length()I
    move-result v10
    if-ge v9, v10, :L16
  .line 174
    invoke-virtual { v8, v9 }, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v10
  .line 175
    new-instance v11, Lcom/baidubce/services/bos/model/Grantee;
    invoke-direct { v11 }, Lcom/baidubce/services/bos/model/Grantee;-><init>()V
  .line 176
    invoke-virtual { v10, v3 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    invoke-virtual { v11, v10 }, Lcom/baidubce/services/bos/model/Grantee;->setId(Ljava/lang/String;)V
  .line 177
    invoke-interface { v5, v11 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v9, v9, 1
    goto :L15
  :L16
  .line 180
    const-string v8, "permission"
    invoke-virtual { v7, v8 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v7
    const/4 v8, 0
  :L17
  .line 181
    invoke-virtual { v7 }, Lorg/json/JSONArray;->length()I
    move-result v9
    if-ge v8, v9, :L22
  .line 183
    sget-object v9, Lcom/baidubce/util/JsonUtils$1;->$SwitchMap$com$baidubce$services$bos$model$Permission:[I
    invoke-virtual { v7, v8 }, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;
    move-result-object v10
    invoke-virtual { v10 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v10
    invoke-static { v10 }, Lcom/baidubce/services/bos/model/Permission;->valueOf(Ljava/lang/String;)Lcom/baidubce/services/bos/model/Permission;
    move-result-object v10
    invoke-virtual { v10 }, Lcom/baidubce/services/bos/model/Permission;->ordinal()I
    move-result v10
    aget v9, v9, v10
    const/4 v10, 1
    if-eq v9, v10, :L20
    const/4 v10, 2
    if-eq v9, v10, :L19
    const/4 v10, 3
    if-eq v9, v10, :L18
    goto :L21
  :L18
  .line 191
    sget-object v9, Lcom/baidubce/services/bos/model/Permission;->WRITE:Lcom/baidubce/services/bos/model/Permission;
    invoke-interface { v6, v9 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L21
  :L19
  .line 188
    sget-object v9, Lcom/baidubce/services/bos/model/Permission;->READ:Lcom/baidubce/services/bos/model/Permission;
    invoke-interface { v6, v9 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L21
  :L20
  .line 185
    sget-object v9, Lcom/baidubce/services/bos/model/Permission;->FULL_CONTROL:Lcom/baidubce/services/bos/model/Permission;
    invoke-interface { v6, v9 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L21
    add-int/lit8 v8, v8, 1
    goto :L17
  :L22
  .line 197
    new-instance v7, Lcom/baidubce/services/bos/model/Grant;
    invoke-direct { v7, v5, v6 }, Lcom/baidubce/services/bos/model/Grant;-><init>(Ljava/util/List;Ljava/util/List;)V
  .line 198
    invoke-interface { v2, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v4, v4, 1
    goto/16 :L14
  :L23
  .line 201
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/util/List;
    const/4 v5, 0
    aput-object v4, v3, v5
    const-string v4, "setAccessControlList"
    invoke-virtual { v1, v4, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 202
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto/16 :L42
  :L24
    move-object/from16 v2, v17
  .line 204
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v4
    const-class v2, Lcom/baidubce/services/bos/model/CopyObjectResponse;
    move-object/from16 v19, v3
    const-string v3, "setETag"
    if-ne v4, v2, :L25
  .line 205
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v4, 1
    new-array v6, v4, [Ljava/lang/Class;
    const-class v7, Ljava/util/Date;
    const/4 v8, 0
    aput-object v7, v6, v8
    const-string v7, "setLastModified"
    invoke-virtual { v2, v7, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 207
    invoke-virtual { v1, v9 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v6
    invoke-static { v6 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v6
    invoke-static { v6 }, Lcom/baidubce/util/DateUtils;->parseAlternateIso8601Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v6
    filled-new-array { v6 }, [Ljava/lang/Object;
    move-result-object v6
  .line 206
    invoke-virtual { v2, v0, v6 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 209
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v4, [Ljava/lang/Class;
    const-class v6, Ljava/lang/String;
    aput-object v6, v4, v8
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 210
    invoke-virtual { v1, v5 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v2, v0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto/16 :L42
  :L25
  .line 212
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v4, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;
    if-ne v2, v4, :L26
  .line 213
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v4, 1
    new-array v6, v4, [Ljava/lang/Class;
    const-class v7, Ljava/util/Date;
    const/4 v8, 0
    aput-object v7, v6, v8
    const-string v7, "setLastModified"
    invoke-virtual { v2, v7, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 215
    invoke-virtual { v1, v9 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v6
    invoke-static { v6 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v6
    invoke-static { v6 }, Lcom/baidubce/util/DateUtils;->parseAlternateIso8601Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v6
    filled-new-array { v6 }, [Ljava/lang/Object;
    move-result-object v6
  .line 214
    invoke-virtual { v2, v0, v6 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 217
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v4, [Ljava/lang/Class;
    const-class v6, Ljava/lang/String;
    aput-object v6, v4, v8
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 218
    invoke-virtual { v1, v5 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v2, v0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto/16 :L42
  :L26
  .line 220
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v4, Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;
    move-object/from16 v20, v9
    const-string v9, "uploadId"
    move-object/from16 v21, v7
    const-string v7, "setKey"
    move-object/from16 v22, v11
    const-string v11, "bucket"
    if-ne v2, v4, :L27
  .line 221
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v3, 1
    new-array v4, v3, [Ljava/lang/Class;
    const-class v5, Ljava/lang/String;
    const/4 v6, 0
    aput-object v5, v4, v6
    invoke-virtual { v2, v8, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 222
    invoke-virtual { v1, v11 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 224
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    const-class v5, Ljava/lang/String;
    aput-object v5, v4, v6
    invoke-virtual { v2, v7, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 225
    invoke-virtual { v1, v10 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 227
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/lang/String;
    aput-object v4, v3, v6
    const-string v4, "setUploadId"
    invoke-virtual { v2, v4, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 228
    invoke-virtual { v1, v9 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v2, v0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto/16 :L42
  :L27
  .line 230
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v4, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;
    if-ne v2, v4, :L28
  .line 231
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v4, 1
    new-array v6, v4, [Ljava/lang/Class;
    const-class v9, Ljava/lang/String;
    const/4 v12, 0
    aput-object v9, v6, v12
    invoke-virtual { v2, v8, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 232
    invoke-virtual { v1, v11 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v6
    filled-new-array { v6 }, [Ljava/lang/Object;
    move-result-object v6
    invoke-virtual { v2, v0, v6 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 234
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v6, v4, [Ljava/lang/Class;
    const-class v8, Ljava/lang/String;
    aput-object v8, v6, v12
    invoke-virtual { v2, v7, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 235
    invoke-virtual { v1, v10 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v6
    filled-new-array { v6 }, [Ljava/lang/Object;
    move-result-object v6
    invoke-virtual { v2, v0, v6 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 237
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v6, v4, [Ljava/lang/Class;
    const-class v7, Ljava/lang/String;
    aput-object v7, v6, v12
    const-string v7, "setLocation"
    invoke-virtual { v2, v7, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 238
    const-string v6, "location"
    invoke-virtual { v1, v6 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v6
    filled-new-array { v6 }, [Ljava/lang/Object;
    move-result-object v6
    invoke-virtual { v2, v0, v6 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 240
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v4, [Ljava/lang/Class;
    const-class v6, Ljava/lang/String;
    aput-object v6, v4, v12
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 241
    invoke-virtual { v1, v5 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v2, v0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto/16 :L42
  :L28
  .line 243
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v3, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;
    if-ne v2, v3, :L37
  .line 244
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v3, 1
    new-array v4, v3, [Ljava/lang/Class;
    const-class v5, Ljava/lang/String;
    const/4 v7, 0
    aput-object v5, v4, v7
    invoke-virtual { v2, v8, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 245
    invoke-virtual { v1, v11 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 247
    const-string v2, "keyMarker"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L29
  .line 248
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    const-class v3, Ljava/lang/String;
    aput-object v3, v4, v7
    const-string v3, "setKeyMarker"
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 249
    const-string v3, "keyMarker"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L29
  .line 252
    const-string v2, "nextKeyMarker"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L30
  .line 253
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v3, 1
    new-array v4, v3, [Ljava/lang/Class;
    const-class v3, Ljava/lang/String;
    const/4 v5, 0
    aput-object v3, v4, v5
    const-string v3, "setNextKeyMarker"
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 254
    const-string v3, "nextKeyMarker"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L30
  .line 257
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v3, 1
    new-array v4, v3, [Ljava/lang/Class;
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v7, 0
    aput-object v5, v4, v7
    const-string v5, "setMaxUploads"
    invoke-virtual { v2, v5, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 258
    const-string v4, "maxUploads"
    invoke-virtual { v1, v4 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 260
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    const-class v5, Ljava/lang/String;
    aput-object v5, v4, v7
    const-string v5, "setPrefix"
    invoke-virtual { v2, v5, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 261
    invoke-virtual { v1, v6 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 263
    invoke-virtual { v1, v15 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L31
  .line 264
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    const-class v5, Ljava/lang/String;
    aput-object v5, v4, v7
    const-string v5, "setDelimiter"
    invoke-virtual { v2, v5, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 265
    invoke-virtual { v1, v15 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L31
  .line 268
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    aput-object v5, v4, v7
    invoke-virtual { v2, v13, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 269
    invoke-virtual { v1, v12 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 271
    invoke-virtual { v1, v14 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L34
  .line 272
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    const-class v3, Ljava/util/List;
    aput-object v3, v4, v7
    const-string v3, "setCommonPrefixes"
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 273
    invoke-virtual { v1, v14 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
  .line 274
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
    const/4 v5, 0
  :L32
  .line 275
    invoke-virtual { v3 }, Lorg/json/JSONArray;->length()I
    move-result v7
    if-ge v5, v7, :L33
  .line 276
    invoke-virtual { v3, v5 }, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v7
  .line 277
    invoke-virtual { v7, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-interface { v4, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v5, v5, 1
    goto :L32
  :L33
  .line 279
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L34
  .line 282
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 283
    const-string v3, "uploads"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
    const/4 v3, 0
  :L35
  .line 285
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v3, v4, :L36
  .line 287
    invoke-virtual { v1, v3 }, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v4
  .line 288
    new-instance v5, Lcom/baidubce/services/bos/model/MultipartUploadSummary;
    invoke-direct { v5 }, Lcom/baidubce/services/bos/model/MultipartUploadSummary;-><init>()V
  .line 290
    invoke-virtual { v4, v9 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->setUploadId(Ljava/lang/String;)V
  .line 291
    invoke-virtual { v4, v10 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->setKey(Ljava/lang/String;)V
  .line 292
    const-string v6, "initiated"
    invoke-virtual { v4, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-static { v6 }, Lcom/baidubce/util/DateUtils;->parseAlternateIso8601Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v6
    invoke-virtual { v5, v6 }, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->setInitiated(Ljava/util/Date;)V
    move-object/from16 v6, v22
  .line 293
    invoke-virtual { v4, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v5, v7 }, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->setStorageClass(Ljava/lang/String;)V
    move-object/from16 v14, v21
  .line 295
    invoke-virtual { v4, v14 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v4
  .line 296
    new-instance v7, Lcom/baidubce/model/User;
    invoke-direct { v7 }, Lcom/baidubce/model/User;-><init>()V
    move-object/from16 v15, v19
  .line 297
    invoke-virtual { v4, v15 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v7, v8 }, Lcom/baidubce/model/User;->setId(Ljava/lang/String;)V
    move-object/from16 v8, v18
  .line 298
    invoke-virtual { v4, v8 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v7, v4 }, Lcom/baidubce/model/User;->setDisplayName(Ljava/lang/String;)V
  .line 300
    invoke-virtual { v5, v7 }, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->setOwner(Lcom/baidubce/model/User;)V
  .line 302
    invoke-interface { v2, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v3, v3, 1
    goto :L35
  :L36
  .line 305
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/util/List;
    const/4 v5, 0
    aput-object v4, v3, v5
    const-string v4, "setMultipartUploads"
    invoke-virtual { v1, v4, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 306
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto/16 :L42
  :L37
    move-object/from16 v2, v18
    move-object/from16 v15, v19
    move-object/from16 v14, v21
    move-object/from16 v6, v22
  .line 308
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    const-class v4, Lcom/baidubce/services/bos/model/ListPartsResponse;
    if-ne v3, v4, :L40
  .line 309
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    move-object/from16 v18, v5
    const/4 v4, 1
    new-array v5, v4, [Ljava/lang/Class;
    const-class v16, Ljava/lang/String;
    const/16 v19, 0
    aput-object v16, v5, v19
    invoke-virtual { v3, v8, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 310
    invoke-virtual { v1, v11 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v3, v0, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 312
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    new-array v5, v4, [Ljava/lang/Class;
    const-class v8, Ljava/lang/String;
    aput-object v8, v5, v19
    invoke-virtual { v3, v7, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 313
    invoke-virtual { v1, v10 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v3, v0, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 315
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    new-array v5, v4, [Ljava/lang/Class;
    const-class v7, Ljava/lang/String;
    aput-object v7, v5, v19
    const-string v7, "setUploadId"
    invoke-virtual { v3, v7, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 316
    invoke-virtual { v1, v9 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v3, v0, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 318
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    new-array v5, v4, [Ljava/lang/Class;
    const-class v7, Ljava/util/Date;
    aput-object v7, v5, v19
    const-string v7, "setInitiated"
    invoke-virtual { v3, v7, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 319
    const-string v5, "initiated"
    invoke-virtual { v1, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Lcom/baidubce/util/DateUtils;->parseAlternateIso8601Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v3, v0, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 321
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    new-array v5, v4, [Ljava/lang/Class;
    const-class v7, Ljava/lang/String;
    aput-object v7, v5, v19
    const-string v7, "setStorageClass"
    invoke-virtual { v3, v7, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 322
    invoke-virtual { v1, v6 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v3, v0, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 324
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    new-array v5, v4, [Ljava/lang/Class;
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v6, v5, v19
    const-string v6, "setPartNumberMarker"
    invoke-virtual { v3, v6, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 325
    const-string v5, "partNumberMarker"
    invoke-virtual { v1, v5 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v3, v0, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 327
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    new-array v5, v4, [Ljava/lang/Class;
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v6, v5, v19
    const-string v6, "setNextPartNumberMarker"
    invoke-virtual { v3, v6, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 328
    const-string v5, "nextPartNumberMarker"
    invoke-virtual { v1, v5 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v3, v0, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 330
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    new-array v5, v4, [Ljava/lang/Class;
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v6, v5, v19
    const-string v6, "setMaxParts"
    invoke-virtual { v3, v6, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 331
    const-string v5, "maxParts"
    invoke-virtual { v1, v5 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v5
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v3, v0, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 333
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    new-array v5, v4, [Ljava/lang/Class;
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    aput-object v4, v5, v19
    invoke-virtual { v3, v13, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
  .line 334
    invoke-virtual { v1, v12 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v3, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 336
    new-instance v3, Lorg/json/JSONObject;
    invoke-virtual { v1, v14 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-direct { v3, v4 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 337
    new-instance v4, Lcom/baidubce/model/User;
    invoke-direct { v4 }, Lcom/baidubce/model/User;-><init>()V
  .line 338
    invoke-virtual { v3, v2 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v4, v2 }, Lcom/baidubce/model/User;->setDisplayName(Ljava/lang/String;)V
  .line 339
    invoke-virtual { v3, v15 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v4, v2 }, Lcom/baidubce/model/User;->setId(Ljava/lang/String;)V
  .line 340
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v3, 1
    new-array v5, v3, [Ljava/lang/Class;
    const-class v3, Lcom/baidubce/model/User;
    const/4 v6, 0
    aput-object v3, v5, v6
    move-object/from16 v3, v17
    invoke-virtual { v2, v3, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 341
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 343
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 344
    const-string v3, "parts"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
    const/4 v3, 0
  :L38
  .line 346
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v3, v4, :L39
  .line 348
    invoke-virtual { v1, v3 }, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v4
  .line 349
    new-instance v5, Lcom/baidubce/services/bos/model/PartSummary;
    invoke-direct { v5 }, Lcom/baidubce/services/bos/model/PartSummary;-><init>()V
  .line 351
    const-string v6, "partNumber"
    invoke-virtual { v4, v6 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v6
    invoke-virtual { v5, v6 }, Lcom/baidubce/services/bos/model/PartSummary;->setPartNumber(I)V
    move-object/from16 v6, v18
  .line 352
    invoke-virtual { v4, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v5, v7 }, Lcom/baidubce/services/bos/model/PartSummary;->setETag(Ljava/lang/String;)V
  .line 353
    const-string v7, "size"
    invoke-virtual { v4, v7 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v7
    int-to-long v7, v7
    invoke-virtual { v5, v7, v8 }, Lcom/baidubce/services/bos/model/PartSummary;->setSize(J)V
    move-object/from16 v7, v20
  .line 355
    invoke-virtual { v4, v7 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Lcom/baidubce/util/DateUtils;->parseAlternateIso8601Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v4
    invoke-virtual { v5, v4 }, Lcom/baidubce/services/bos/model/PartSummary;->setLastModified(Ljava/util/Date;)V
  .line 357
    invoke-interface { v2, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v3, v3, 1
    goto :L38
  :L39
  .line 360
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/util/List;
    const/4 v5, 0
    aput-object v4, v3, v5
    const-string v4, "setParts"
    invoke-virtual { v1, v4, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 361
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto/16 :L42
  :L40
  .line 363
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v3, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;
    if-ne v2, v3, :L41
  .line 365
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v3, 1
    new-array v4, v3, [Ljava/lang/Class;
    const-class v5, Ljava/lang/String;
    const/4 v6, 0
    aput-object v5, v4, v6
    const-string v5, "setAccessKeyId"
    invoke-virtual { v2, v5, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 366
    const-string v4, "accessKeyId"
    invoke-virtual { v1, v4 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 368
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    const-class v5, Ljava/lang/String;
    aput-object v5, v4, v6
    const-string v5, "setSecretAccessKey"
    invoke-virtual { v2, v5, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 369
    const-string v4, "secretAccessKey"
    invoke-virtual { v1, v4 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 371
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v4, v3, [Ljava/lang/Class;
    const-class v5, Ljava/lang/String;
    aput-object v5, v4, v6
    const-string v5, "setSessionToken"
    invoke-virtual { v2, v5, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 372
    const-string v4, "sessionToken"
    invoke-virtual { v1, v4 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 374
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/util/Date;
    aput-object v4, v3, v6
    const-string v4, "setExpiration"
    invoke-virtual { v2, v4, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 375
    const-string v3, "expiration"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidubce/util/DateUtils;->parseAlternateIso8601Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v2, v0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto :L42
  :L41
  .line 377
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v3, Lcom/baidubce/services/bos/model/GetBucketLocationResponse;
    if-ne v2, v3, :L42
  .line 378
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/lang/String;
    const/4 v5, 0
    aput-object v4, v3, v5
    const-string v4, "setLocationConstraint"
    invoke-virtual { v2, v4, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 379
    const-string v3, "locationConstraint"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v2, v0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L42
    return-void
.end method

.method public static setAclJson(Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grant;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 9
  .line 429
    new-instance v0, Lorg/json/JSONArray;
    invoke-direct { v0 }, Lorg/json/JSONArray;-><init>()V
  .line 430
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1 }, Lorg/json/JSONObject;-><init>()V
  .line 432
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L5
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/baidubce/services/bos/model/Grant;
  .line 433
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct { v3 }, Lorg/json/JSONObject;-><init>()V
  .line 434
    new-instance v4, Lorg/json/JSONArray;
    invoke-direct { v4 }, Lorg/json/JSONArray;-><init>()V
  .line 436
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/Grant;->getPermission()Ljava/util/List;
    move-result-object v5
    invoke-interface { v5 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L1
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :L2
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/baidubce/services/bos/model/Permission;
  .line 437
    invoke-virtual { v6 }, Lcom/baidubce/services/bos/model/Permission;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v6 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L1
  :L2
  .line 439
    const-string v5, "permission"
    invoke-virtual { v3, v5, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 441
    new-instance v4, Lorg/json/JSONArray;
    invoke-direct { v4 }, Lorg/json/JSONArray;-><init>()V
  .line 442
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/Grant;->getGrantee()Ljava/util/List;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L4
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/baidubce/services/bos/model/Grantee;
  .line 443
    new-instance v6, Lorg/json/JSONObject;
    invoke-direct { v6 }, Lorg/json/JSONObject;-><init>()V
  .line 444
    const-string v7, "id"
    invoke-virtual { v5 }, Lcom/baidubce/services/bos/model/Grantee;->getId()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v6, v7, v5 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 445
    invoke-virtual { v4, v6 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L3
  :L4
  .line 447
    const-string v2, "grantee"
    invoke-virtual { v3, v2, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 448
    invoke-virtual { v0, v3 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L0
  :L5
  .line 451
    const-string p0, "accessControlList"
    invoke-virtual { v1, p0, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 453
    invoke-virtual { v1 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static setPartETag(Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartETag;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 7
  .line 458
    new-instance v0, Lorg/json/JSONArray;
    invoke-direct { v0 }, Lorg/json/JSONArray;-><init>()V
  .line 459
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1 }, Lorg/json/JSONObject;-><init>()V
  .line 461
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/baidubce/services/bos/model/PartETag;
  .line 462
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct { v3 }, Lorg/json/JSONObject;-><init>()V
  .line 463
    const-string v4, "eTag"
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/PartETag;->getETag()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v3, v4, v5 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 464
    const-string v4, "partNumber"
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/PartETag;->getPartNumber()I
    move-result v2
    invoke-virtual { v3, v4, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
  .line 465
    invoke-virtual { v0, v3 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L0
  :L1
  .line 467
    const-string p0, "parts"
    invoke-virtual { v1, p0, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 469
    invoke-virtual { v1 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
