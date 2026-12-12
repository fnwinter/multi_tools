.class public Lcom/socks/library/klog/JsonLog;
.super Ljava/lang/Object;
.source "JsonLog.java"

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static printJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .catch Lorg/json/JSONException; { :L0 .. :L2 } :L2
  .registers 8
  :L0
  .line 22
    const-string/jumbo v0, "{"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 4
    if-eqz v0, :L1
  .line 23
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, p1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 24
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;
    move-result-object p1
    goto :L2
  :L1
  .line 25
    const-string v0, "["
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L2
  .line 26
    new-instance v0, Lorg/json/JSONArray;
    invoke-direct { v0, p1 }, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
  .line 27
    invoke-virtual { v0, v1 }, Lorg/json/JSONArray;->toString(I)Ljava/lang/String;
    move-result-object p1
  :L2
    const/4 v0, 1
  .line 35
    invoke-static { p0, v0 }, Lcom/socks/library/KLogUtil;->printLine(Ljava/lang/String;Z)V
  .line 36
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    sget-object v0, Lcom/socks/library/KLog;->LINE_SEPARATOR:Ljava/lang/String;
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 37
    sget-object p2, Lcom/socks/library/KLog;->LINE_SEPARATOR:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p1
  .line 38
    array-length p2, p1
    const/4 v0, 0
    move v1, v0
  :L3
    if-ge v1, p2, :L4
    aget-object v2, p1, v1
  .line 39
    new-instance v3, Ljava/lang/StringBuilder;
    const-string/jumbo v4, "\u2551 "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { p0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    add-int/lit8 v1, v1, 1
    goto :L3
  :L4
  .line 41
    invoke-static { p0, v0 }, Lcom/socks/library/KLogUtil;->printLine(Ljava/lang/String;Z)V
    return-void
.end method
