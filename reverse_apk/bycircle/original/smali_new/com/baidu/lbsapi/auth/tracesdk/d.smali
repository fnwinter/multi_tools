.class Lcom/baidu/lbsapi/auth/tracesdk/d;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/lbsapi/auth/tracesdk/d$a;
  }
.end annotation

.field private a:Landroid/content/Context;

.field private b:Ljava/util/HashMap;

.field private c:Lcom/baidu/lbsapi/auth/tracesdk/d$a;

.method protected constructor <init>(Landroid/content/Context;)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/d;->b:Ljava/util/HashMap;
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/d;->c:Lcom/baidu/lbsapi/auth/tracesdk/d$a;
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/d;->a:Landroid/content/Context;
    return-void
.end method

.method static synthetic a(Lcom/baidu/lbsapi/auth/tracesdk/d;)Landroid/content/Context;
  .registers 1
    iget-object p0, p0, Lcom/baidu/lbsapi/auth/tracesdk/d;->a:Landroid/content/Context;
    return-object p0
.end method

.method private a(Ljava/util/HashMap;)Ljava/util/HashMap;
  .registers 6
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    invoke-virtual { p1 }, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual { v2 }, Ljava/lang/String;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v0, v2, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L1
    return-object v0
.end method

.method static synthetic a(Lcom/baidu/lbsapi/auth/tracesdk/d;Ljava/lang/String;)V
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/d;->a(Ljava/lang/String;)V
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
    iget-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/d;->c:Lcom/baidu/lbsapi/auth/tracesdk/d$a;
    if-eqz p1, :L8
    invoke-virtual { v2 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface { p1, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/d$a;->a(Ljava/lang/Object;)V
  :L8
    return-void
.end method

.method static synthetic b(Lcom/baidu/lbsapi/auth/tracesdk/d;)Ljava/util/HashMap;
  .registers 1
    iget-object p0, p0, Lcom/baidu/lbsapi/auth/tracesdk/d;->b:Ljava/util/HashMap;
    return-object p0
.end method

.method protected a(Ljava/util/HashMap;Lcom/baidu/lbsapi/auth/tracesdk/d$a;)V
  .registers 3
    invoke-direct { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/d;->a(Ljava/util/HashMap;)Ljava/util/HashMap;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/d;->b:Ljava/util/HashMap;
    iput-object p2, p0, Lcom/baidu/lbsapi/auth/tracesdk/d;->c:Lcom/baidu/lbsapi/auth/tracesdk/d$a;
    new-instance p1, Ljava/lang/Thread;
    new-instance p2, Lcom/baidu/lbsapi/auth/tracesdk/e;
    invoke-direct { p2, p0 }, Lcom/baidu/lbsapi/auth/tracesdk/e;-><init>(Lcom/baidu/lbsapi/auth/tracesdk/d;)V
    invoke-direct { p1, p2 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { p1 }, Ljava/lang/Thread;->start()V
    return-void
.end method
