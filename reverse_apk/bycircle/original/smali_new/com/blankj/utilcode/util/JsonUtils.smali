.class public final Lcom/blankj/utilcode/util/JsonUtils;
.super Ljava/lang/Object;
.source "JsonUtils.java"

.field private final static TYPE_BOOLEAN:B = 0t

.field private final static TYPE_DOUBLE:B = 3t

.field private final static TYPE_INT:B = 1t

.field private final static TYPE_JSON_ARRAY:B = 6t

.field private final static TYPE_JSON_OBJECT:B = 5t

.field private final static TYPE_LONG:B = 2t

.field private final static TYPE_STRING:B = 4t

.method private constructor <init>()V
  .registers 3
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 26
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static formatJson(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    const/4 v0, 4
  .line 235
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->formatJson(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static formatJson(Ljava/lang/String;I)Ljava/lang/String;
  .catch Lorg/json/JSONException; { :L0 .. :L4 } :L6
  .registers 6
  :L0
  .line 240
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L7
  .line 241
    invoke-virtual { p0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v3, 123
    if-ne v2, v3, :L2
  .line 243
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
    const/16 v3, 91
    if-ne v2, v3, :L3
  .line 245
    new-instance v0, Lorg/json/JSONArray;
    invoke-direct { v0, p0 }, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Lorg/json/JSONArray;->toString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
  .line 246
    invoke-static { v2 }, Ljava/lang/Character;->isWhitespace(C)Z
    move-result v2
  :L4
    if-nez v2, :L5
    goto :L7
  :L5
    add-int/lit8 v1, v1, 1
    goto :L1
  :L6
    move-exception p1
  .line 251
    invoke-virtual { p1 }, Lorg/json/JSONException;->printStackTrace()V
  :L7
    return-object p0
.end method

.method public static getBoolean(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 3
    const/4 v0, 0
  .line 63
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z
  .registers 4
  .line 69
    invoke-static { p2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p2
    const/4 v0, 0
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Boolean;
    invoke-virtual { p0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p0
    return p0
.end method

.method public static getBoolean(Lorg/json/JSONObject;Ljava/lang/String;)Z
  .registers 3
    const/4 v0, 0
  .line 52
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static getBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z
  .registers 4
  .line 58
    invoke-static { p2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p2
    const/4 v0, 0
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Boolean;
    invoke-virtual { p0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p0
    return p0
.end method

.method public static getDouble(Ljava/lang/String;Ljava/lang/String;)D
  .registers 4
    const-wide/high16 v0, -16400
  .line 129
    invoke-static { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/JsonUtils;->getDouble(Ljava/lang/String;Ljava/lang/String;D)D
    move-result-wide p0
    return-wide p0
.end method

.method public static getDouble(Ljava/lang/String;Ljava/lang/String;D)D
  .registers 4
  .line 135
    invoke-static { p2, p3 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p2
    const/4 p3, 3
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Double;
    invoke-virtual { p0 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide p0
    return-wide p0
.end method

.method public static getDouble(Lorg/json/JSONObject;Ljava/lang/String;)D
  .registers 4
    const-wide/high16 v0, -16400
  .line 118
    invoke-static { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/JsonUtils;->getDouble(Lorg/json/JSONObject;Ljava/lang/String;D)D
    move-result-wide p0
    return-wide p0
.end method

.method public static getDouble(Lorg/json/JSONObject;Ljava/lang/String;D)D
  .registers 4
  .line 124
    invoke-static { p2, p3 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p2
    const/4 p3, 3
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Double;
    invoke-virtual { p0 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide p0
    return-wide p0
.end method

.method public static getInt(Ljava/lang/String;Ljava/lang/String;)I
  .registers 3
    const/4 v0, -1
  .line 85
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getInt(Ljava/lang/String;Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static getInt(Ljava/lang/String;Ljava/lang/String;I)I
  .registers 4
  .line 91
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    const/4 v0, 1
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Integer;
    invoke-virtual { p0 }, Ljava/lang/Integer;->intValue()I
    move-result p0
    return p0
.end method

.method public static getInt(Lorg/json/JSONObject;Ljava/lang/String;)I
  .registers 3
    const/4 v0, -1
  .line 74
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I
  .registers 4
  .line 80
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    const/4 v0, 1
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Integer;
    invoke-virtual { p0 }, Ljava/lang/Integer;->intValue()I
    move-result p0
    return p0
.end method

.method public static getJSONArray(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONArray;
  .registers 4
    const/4 v0, 6
  .line 181
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lorg/json/JSONArray;
    return-object p0
.end method

.method public static getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONArray;
  .registers 4
    const/4 v0, 6
  .line 175
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lorg/json/JSONArray;
    return-object p0
.end method

.method public static getJSONObject(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
  .registers 4
    const/4 v0, 5
  .line 169
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lorg/json/JSONObject;
    return-object p0
.end method

.method public static getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
  .registers 4
    const/4 v0, 5
  .line 163
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lorg/json/JSONObject;
    return-object p0
.end method

.method public static getLong(Ljava/lang/String;Ljava/lang/String;)J
  .registers 4
    const-wide/16 v0, -1
  .line 107
    invoke-static { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/JsonUtils;->getLong(Ljava/lang/String;Ljava/lang/String;J)J
    move-result-wide p0
    return-wide p0
.end method

.method public static getLong(Ljava/lang/String;Ljava/lang/String;J)J
  .registers 4
  .line 113
    invoke-static { p2, p3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p2
    const/4 p3, 2
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Long;
    invoke-virtual { p0 }, Ljava/lang/Long;->longValue()J
    move-result-wide p0
    return-wide p0
.end method

.method public static getLong(Lorg/json/JSONObject;Ljava/lang/String;)J
  .registers 4
    const-wide/16 v0, -1
  .line 96
    invoke-static { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/JsonUtils;->getLong(Lorg/json/JSONObject;Ljava/lang/String;J)J
    move-result-wide p0
    return-wide p0
.end method

.method public static getLong(Lorg/json/JSONObject;Ljava/lang/String;J)J
  .registers 4
  .line 102
    invoke-static { p2, p3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p2
    const/4 p3, 2
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Long;
    invoke-virtual { p0 }, Ljava/lang/Long;->longValue()J
    move-result-wide p0
    return-wide p0
.end method

.method public static getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 151
    const-string v0, ""
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
    const/4 v0, 4
  .line 157
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/String;
    return-object p0
.end method

.method public static getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 140
    const-string v0, ""
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
    const/4 v0, 4
  .line 146
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/String;
    return-object p0
.end method

.method private static getValueByType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "TT;B)TT;"
    }
  .end annotation
  .catch Lorg/json/JSONException; { :L0 .. :L1 } :L2
  .registers 5
    if-eqz p0, :L3
  .line 222
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-eqz v0, :L3
    if-eqz p1, :L3
  .line 223
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 227
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/JsonUtils;->getValueByType(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 229
    invoke-virtual { p0 }, Lorg/json/JSONException;->printStackTrace()V
  :L3
    return-object p2
.end method

.method private static getValueByType(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;B)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/json/JSONObject;",
      "Ljava/lang/String;",
      "TT;B)TT;"
    }
  .end annotation
  .catch Lorg/json/JSONException; { :L1 .. :L9 } :L2
  .registers 5
    if-eqz p0, :L11
    if-eqz p1, :L11
  .line 188
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L11
  :L0
    if-nez p3, :L3
  :L1
  .line 194
    invoke-virtual { p0, p1 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result p0
    invoke-static { p0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p0
    return-object p0
  :L2
    move-exception p0
    goto :L10
  :L3
    const/4 v0, 1
    if-ne p3, v0, :L4
  .line 196
    invoke-virtual { p0, p1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p0
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    return-object p0
  :L4
    const/4 v0, 2
    if-ne p3, v0, :L5
  .line 198
    invoke-virtual { p0, p1 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide p0
    invoke-static { p0, p1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
    return-object p0
  :L5
    const/4 v0, 3
    if-ne p3, v0, :L6
  .line 200
    invoke-virtual { p0, p1 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide p0
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    return-object p0
  :L6
    const/4 v0, 4
    if-ne p3, v0, :L7
  .line 202
    invoke-virtual { p0, p1 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L7
    const/4 v0, 5
    if-ne p3, v0, :L8
  .line 204
    invoke-virtual { p0, p1 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object p0
    return-object p0
  :L8
    const/4 v0, 6
    if-ne p3, v0, :L11
  .line 206
    invoke-virtual { p0, p1 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object p0
  :L9
    return-object p0
  :L10
  .line 213
    invoke-virtual { p0 }, Lorg/json/JSONException;->printStackTrace()V
  :L11
    return-object p2
.end method

.method public static isJSONArray(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;)Z"
    }
  .end annotation
  .registers 1
  .line 47
    instance-of p0, p0, Lorg/json/JSONArray;
    return p0
.end method

.method public static isJSONObject(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;)Z"
    }
  .end annotation
  .registers 1
  .line 37
    instance-of p0, p0, Lorg/json/JSONObject;
    return p0
.end method
