.class Lcom/baidu/lbsapi/auth/tracesdk/f;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/lbsapi/auth/tracesdk/f$a;
  }
.end annotation

.field private a:Landroid/content/Context;

.field private b:Ljava/util/List;

.field private c:Lcom/baidu/lbsapi/auth/tracesdk/f$a;

.method protected constructor <init>(Landroid/content/Context;)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/f;->b:Ljava/util/List;
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/f;->c:Lcom/baidu/lbsapi/auth/tracesdk/f$a;
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/f;->a:Landroid/content/Context;
    return-void
.end method

.method static synthetic a(Lcom/baidu/lbsapi/auth/tracesdk/f;)Ljava/util/List;
  .registers 1
    iget-object p0, p0, Lcom/baidu/lbsapi/auth/tracesdk/f;->b:Ljava/util/List;
    return-object p0
.end method

.method private a(Ljava/util/HashMap;[Ljava/lang/String;)Ljava/util/List;
  .registers 9
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    if-eqz p2, :L4
    array-length v1, p2
    if-lez v1, :L4
    const/4 v1, 0
  :L0
    array-length v2, p2
    if-ge v1, v2, :L3
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
    invoke-virtual { p1 }, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v3
    invoke-interface { v3 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { p1, v4 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v2, v4, v5 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L1
  :L2
    const-string v3, "mcode"
    aget-object v4, p2, v1
    invoke-virtual { v2, v3, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    return-object v0
  :L4
    new-instance p2, Ljava/util/HashMap;
    invoke-direct { p2 }, Ljava/util/HashMap;-><init>()V
    invoke-virtual { p1 }, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual { v2 }, Ljava/lang/String;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { p2, v2, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L5
  :L6
    invoke-interface { v0, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object v0
.end method

.method static synthetic a(Lcom/baidu/lbsapi/auth/tracesdk/f;Ljava/util/List;)V
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/f;->a(Ljava/util/List;)V
    return-void
.end method

.method private a(Ljava/lang/String;)V
  .catch Lorg/json/JSONException; { :L1 .. :L2 } :L3
  .catch Lorg/json/JSONException; { :L4 .. :L5 } :L6
  .registers 5
    const-string v0, "status"
    if-nez p1, :L0
    const-string p1, ""
  :L0
    const/4 v1, -1
  :L1
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2, p1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L7
    invoke-virtual { v2, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
  :L2
    goto :L7
  :L3
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2 }, Lorg/json/JSONObject;-><init>()V
  :L4
    invoke-virtual { v2, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
  :L5
    goto :L7
  :L6
    move-exception p1
    invoke-virtual { p1 }, Lorg/json/JSONException;->printStackTrace()V
  :L7
    iget-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/f;->c:Lcom/baidu/lbsapi/auth/tracesdk/f$a;
    if-eqz p1, :L8
    invoke-virtual { v2 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface { p1, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/f$a;->a(Ljava/lang/Object;)V
  :L8
    return-void
.end method

.method private a(Ljava/util/List;)V
  .catch Lorg/json/JSONException; { :L3 .. :L4 } :L5
  .catch Lorg/json/JSONException; { :L9 .. :L10 } :L11
  .registers 10
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "syncConnect start Thread id = "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Thread;->getId()J
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    if-eqz p1, :L13
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L0
    goto/16 :L13
  :L0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 0
    move v2, v1
  :L1
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v3
    const-string v4, "status"
    if-ge v2, v3, :L8
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v5, "syncConnect resuest "
    invoke-direct { v3, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v6, "  start!!!"
    invoke-virtual { v3, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/HashMap;
    new-instance v6, Lcom/baidu/lbsapi/auth/tracesdk/h;
    iget-object v7, p0, Lcom/baidu/lbsapi/auth/tracesdk/f;->a:Landroid/content/Context;
    invoke-direct { v6, v7 }, Lcom/baidu/lbsapi/auth/tracesdk/h;-><init>(Landroid/content/Context;)V
    invoke-virtual { v6 }, Lcom/baidu/lbsapi/auth/tracesdk/h;->a()Z
    move-result v7
    if-eqz v7, :L6
    invoke-virtual { v6, v3 }, Lcom/baidu/lbsapi/auth/tracesdk/h;->a(Ljava/util/HashMap;)Ljava/lang/String;
    move-result-object v3
    if-nez v3, :L2
    const-string v3, ""
  :L2
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "  result:"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5, v3 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v4 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :L7
    invoke-virtual { v5, v4 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v4
    if-nez v4, :L7
    const-string v4, "auth end and break"
    invoke-static { v4 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-direct { p0, v3 }, Lcom/baidu/lbsapi/auth/tracesdk/f;->a(Ljava/lang/String;)V
  :L4
    goto/16 :L12
  :L5
    const-string v3, "continue-------------------------------"
    invoke-static { v3 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    goto :L7
  :L6
    const-string v3, "Current network is not available."
    invoke-static { v3 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-static { v3 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L7
    const-string v3, "syncConnect end"
    invoke-static { v3 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    add-int/lit8 v2, v2, 1
    goto/16 :L1
  :L8
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v5, "--iiiiii:"
    invoke-direct { v3, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v5, "<><>paramList.size():"
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v5
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v5, "<><>authResults.size():"
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v5
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v3
    if-lez v3, :L12
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    if-ne v2, p1, :L12
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p1
    if-lez p1, :L12
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p1
    if-ne v2, p1, :L12
    add-int/lit8 v2, v2, -1
    if-lez v2, :L12
  :L9
    new-instance p1, Lorg/json/JSONObject;
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-direct { p1, v2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v4 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L12
    invoke-virtual { p1, v4 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p1
    if-eqz p1, :L12
    const-string p1, "i-1 result is not 0,return first result"
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    invoke-direct { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/f;->a(Ljava/lang/String;)V
  :L10
    goto :L12
  :L11
    move-exception p1
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "JSONException:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lorg/json/JSONException;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/f;->a(Ljava/lang/String;)V
  :L12
    return-void
  :L13
    const-string p1, "syncConnect failed,params list is null or size is 0"
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->c(Ljava/lang/String;)V
    return-void
.end method

.method protected a(Ljava/util/HashMap;[Ljava/lang/String;Lcom/baidu/lbsapi/auth/tracesdk/f$a;)V
  .registers 4
    invoke-direct { p0, p1, p2 }, Lcom/baidu/lbsapi/auth/tracesdk/f;->a(Ljava/util/HashMap;[Ljava/lang/String;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/f;->b:Ljava/util/List;
    iput-object p3, p0, Lcom/baidu/lbsapi/auth/tracesdk/f;->c:Lcom/baidu/lbsapi/auth/tracesdk/f$a;
    new-instance p1, Ljava/lang/Thread;
    new-instance p2, Lcom/baidu/lbsapi/auth/tracesdk/g;
    invoke-direct { p2, p0 }, Lcom/baidu/lbsapi/auth/tracesdk/g;-><init>(Lcom/baidu/lbsapi/auth/tracesdk/f;)V
    invoke-direct { p1, p2 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { p1 }, Ljava/lang/Thread;->start()V
    return-void
.end method
