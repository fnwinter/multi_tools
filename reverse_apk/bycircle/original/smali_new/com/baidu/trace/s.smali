.class public final Lcom/baidu/trace/s;
.super Ljava/lang/Object;

.field protected static a:Ljava/lang/String;

.field protected static b:Ljava/lang/String;

.field protected static c:Ljava/lang/String;

.field protected static d:Ljava/lang/String;

.field private static e:Z = false

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected static a(Landroid/content/Context;Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;)V
  .registers 5
    sget-boolean v0, Lcom/baidu/trace/s;->e:Z
    if-eqz v0, :L0
    return-void
  :L0
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "android"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/s;->a:Ljava/lang/String;
    const-string v0, "3.2.2"
    sput-object v0, Lcom/baidu/trace/s;->b:Ljava/lang/String;
    invoke-virtual { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getCUID()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/s;->c:Ljava/lang/String;
    invoke-static { p0 }, Lcom/baidu/trace/b/g;->b(Landroid/content/Context;)Ljava/lang/String;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/s;->d:Ljava/lang/String;
    invoke-virtual { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getKey()Ljava/lang/String;
    invoke-virtual { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getMCode()Ljava/lang/String;
    const/4 p0, 1
    sput-boolean p0, Lcom/baidu/trace/s;->e:Z
    return-void
.end method
