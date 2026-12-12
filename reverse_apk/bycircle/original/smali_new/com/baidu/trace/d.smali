.class public final Lcom/baidu/trace/d;
.super Ljava/lang/Object;

.field protected static a:Ljava/lang/String;

.field protected static b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected static a()V
  .registers 5
    sget-object v0, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    if-nez v0, :L0
    return-void
  :L0
    new-instance v0, Ljava/util/Hashtable;
    invoke-direct { v0 }, Ljava/util/Hashtable;-><init>()V
    const-string v1, "from"
    const-string/jumbo v2, "trace"
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "mb"
    sget-object v2, Lcom/baidu/trace/b/h;->a:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "os"
    const-string v2, "android"
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "sv"
    const-string v2, "3.2.2"
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "imt"
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "net"
    sget-object v2, Lcom/baidu/trace/b/g;->a:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "cpu"
    sget-object v2, Lcom/baidu/trace/b/h;->b:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "resid"
    const-string v2, "02"
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "appid"
    const-string v2, "-1"
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string/jumbo v1, "ver"
    const-string v2, "1"
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "pcn"
    sget-object v2, Lcom/baidu/trace/b/g;->c:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    sget-object v1, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    invoke-virtual { v1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getCUID()Ljava/lang/String;
    move-result-object v1
    const-string v2, "cuid"
    invoke-virtual { v0, v2, v1 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "name"
    sget-object v2, Lcom/baidu/trace/b/g;->b:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    sget-object v1, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    new-instance v2, Lcom/baidu/trace/e;
    invoke-direct { v2 }, Lcom/baidu/trace/e;-><init>()V
    const/4 v3, 1
    const-string v4, "lbs_tracesdk"
    invoke-virtual { v1, v3, v4, v0, v2 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->authenticate(ZLjava/lang/String;Ljava/util/Hashtable;Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener;)I
    return-void
.end method

.method protected static b()V
  .registers 1
    const/4 v0, 0
    sput-object v0, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    return-void
.end method
