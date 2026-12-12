.class public final Lcom/baidu/trace/a/d;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/a/d$a;
  }
.end annotation

.field private static k:I = 0x80000000

.field private static l:Z = false

.field private static m:J

.field private a:Z

.field private b:Z

.field private c:Z

.field private d:Landroid/os/Handler;

.field private e:Landroid/content/Context;

.field private f:Lcom/baidu/trace/a/f;

.field private g:Lcom/baidu/trace/a/i;

.field private h:Lcom/baidu/trace/a/h;

.field private i:Lcom/baidu/trace/as;

.field private j:Lcom/baidu/trace/a/j;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/a/d;->a:Z
    iput-boolean v0, p0, Lcom/baidu/trace/a/d;->b:Z
    iput-boolean v0, p0, Lcom/baidu/trace/a/d;->c:Z
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/d;->d:Landroid/os/Handler;
    iput-object v0, p0, Lcom/baidu/trace/a/d;->e:Landroid/content/Context;
    iput-object v0, p0, Lcom/baidu/trace/a/d;->f:Lcom/baidu/trace/a/f;
    iput-object v0, p0, Lcom/baidu/trace/a/d;->g:Lcom/baidu/trace/a/i;
    iput-object v0, p0, Lcom/baidu/trace/a/d;->h:Lcom/baidu/trace/a/h;
    iput-object v0, p0, Lcom/baidu/trace/a/d;->i:Lcom/baidu/trace/as;
    iput-object v0, p0, Lcom/baidu/trace/a/d;->j:Lcom/baidu/trace/a/j;
    return-void
.end method

.method public static a()Lcom/baidu/trace/a/d;
  .registers 1
    invoke-static { }, Lcom/baidu/trace/a/d$a;->\u002d$$Nest$sfgeta()Lcom/baidu/trace/a/d;
    move-result-object v0
    return-object v0
.end method

.method public static a(J)V
  .registers 2
    sput-wide p0, Lcom/baidu/trace/a/d;->m:J
    return-void
.end method

.method public static a(Z)V
  .registers 1
    sput-boolean p0, Lcom/baidu/trace/a/d;->l:Z
    return-void
.end method

.method protected static a(I)Z
  .registers 2
    sget v0, Lcom/baidu/trace/a/d;->k:I
    if-eq p0, v0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static a(Landroid/content/Context;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L7
  .catchall { :L0 .. :L4 } :L6
  .registers 7
    const-string v0, "current network is not available"
    const-string v1, "BaiduTraceSDK"
    const/4 v2, 0
  :L0
    const-string v3, "connectivity"
    invoke-virtual { p0, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/net/ConnectivityManager;
    if-nez p0, :L1
    invoke-static { v1, v0 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    return v2
  :L1
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v4, 29
    const/4 v5, 1
    if-lt v3, v4, :L3
    invoke-virtual { p0 }, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;
    move-result-object v3
    invoke-virtual { p0, v3 }, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    move-result-object p0
    if-eqz p0, :L2
    const/16 v3, 12
    invoke-virtual { p0, v3 }, Landroid/net/NetworkCapabilities;->hasCapability(I)Z
    move-result p0
    if-eqz p0, :L2
    return v5
  :L2
    return v2
  :L3
    invoke-virtual { p0 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object p0
    if-eqz p0, :L5
    invoke-virtual { p0 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result v3
    if-eqz v3, :L5
    invoke-virtual { p0 }, Landroid/net/NetworkInfo;->isAvailable()Z
    move-result p0
  :L4
    if-eqz p0, :L5
    return v5
  :L5
    return v2
  :L6
    move-exception p0
    throw p0
  :L7
    invoke-static { v1, v0 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    return v2
.end method

.method public static b(I)V
  .registers 1
    sput p0, Lcom/baidu/trace/a/d;->k:I
    return-void
.end method

.method public static h()Z
  .registers 1
    sget-boolean v0, Lcom/baidu/trace/a/d;->l:Z
    return v0
.end method

.method public static i()J
  .registers 2
    sget-wide v0, Lcom/baidu/trace/a/d;->m:J
    return-wide v0
.end method

.method public final a(Landroid/os/Handler;Landroid/content/Context;)V
  .registers 3
    iput-object p1, p0, Lcom/baidu/trace/a/d;->d:Landroid/os/Handler;
    iput-object p2, p0, Lcom/baidu/trace/a/d;->e:Landroid/content/Context;
    return-void
.end method

.method public final a(Ljava/lang/String;)V
  .registers 4
    iget-boolean v0, p0, Lcom/baidu/trace/a/d;->c:Z
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/a/d;->c:Z
    iget-object v0, p0, Lcom/baidu/trace/a/d;->i:Lcom/baidu/trace/as;
    if-eqz v0, :L1
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/d;->i:Lcom/baidu/trace/as;
  :L1
    new-instance v0, Lcom/baidu/trace/as;
    const/4 v1, 0
    invoke-direct { v0, v1, p1 }, Lcom/baidu/trace/as;-><init>(ILjava/lang/String;)V
    iput-object v0, p0, Lcom/baidu/trace/a/d;->i:Lcom/baidu/trace/as;
    invoke-virtual { v0 }, Lcom/baidu/trace/as;->start()V
    return-void
.end method

.method public final a([BLcom/baidu/trace/b/h$a;)V
  .registers 6
    iget-object v0, p0, Lcom/baidu/trace/a/d;->j:Lcom/baidu/trace/a/j;
    if-eqz v0, :L0
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/d;->j:Lcom/baidu/trace/a/j;
  :L0
    new-instance v0, Lcom/baidu/trace/a/j;
    iget-object v1, p0, Lcom/baidu/trace/a/d;->e:Landroid/content/Context;
    iget-object v2, p0, Lcom/baidu/trace/a/d;->d:Landroid/os/Handler;
    invoke-direct { v0, v1, v2, p1, p2 }, Lcom/baidu/trace/a/j;-><init>(Landroid/content/Context;Landroid/os/Handler;[BLcom/baidu/trace/b/h$a;)V
    iput-object v0, p0, Lcom/baidu/trace/a/d;->j:Lcom/baidu/trace/a/j;
    invoke-virtual { v0 }, Lcom/baidu/trace/a/j;->start()V
    return-void
.end method

.method public final b()V
  .registers 4
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/d;->j:Lcom/baidu/trace/a/j;
    iget-boolean v1, p0, Lcom/baidu/trace/a/d;->a:Z
    const/4 v2, 0
    if-eqz v1, :L0
    iput-boolean v2, p0, Lcom/baidu/trace/a/d;->a:Z
    iget-object v1, p0, Lcom/baidu/trace/a/d;->f:Lcom/baidu/trace/a/f;
    if-eqz v1, :L0
    invoke-virtual { v1 }, Lcom/baidu/trace/a/f;->a()V
    iput-object v0, p0, Lcom/baidu/trace/a/d;->f:Lcom/baidu/trace/a/f;
  :L0
    iget-boolean v0, p0, Lcom/baidu/trace/a/d;->b:Z
    if-eqz v0, :L1
    iput-boolean v2, p0, Lcom/baidu/trace/a/d;->b:Z
    iget-object v0, p0, Lcom/baidu/trace/a/d;->h:Lcom/baidu/trace/a/h;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Lcom/baidu/trace/a/h;->a()V
  :L1
    invoke-static { }, Lcom/baidu/trace/a/a;->e()V
    return-void
.end method

.method public final c()V
  .registers 4
    iget-boolean v0, p0, Lcom/baidu/trace/a/d;->a:Z
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/a/d;->a:Z
    iget-object v0, p0, Lcom/baidu/trace/a/d;->f:Lcom/baidu/trace/a/f;
    if-eqz v0, :L1
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/d;->f:Lcom/baidu/trace/a/f;
  :L1
    new-instance v0, Lcom/baidu/trace/a/f;
    iget-object v1, p0, Lcom/baidu/trace/a/d;->e:Landroid/content/Context;
    iget-object v2, p0, Lcom/baidu/trace/a/d;->d:Landroid/os/Handler;
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/a/f;-><init>(Landroid/content/Context;Landroid/os/Handler;)V
    iput-object v0, p0, Lcom/baidu/trace/a/d;->f:Lcom/baidu/trace/a/f;
    invoke-virtual { v0 }, Lcom/baidu/trace/a/f;->start()V
    return-void
.end method

.method protected final d()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/a/d;->g:Lcom/baidu/trace/a/i;
    if-eqz v0, :L0
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/d;->g:Lcom/baidu/trace/a/i;
  :L0
    new-instance v0, Lcom/baidu/trace/a/i;
    iget-object v1, p0, Lcom/baidu/trace/a/d;->d:Landroid/os/Handler;
    invoke-direct { v0, v1 }, Lcom/baidu/trace/a/i;-><init>(Landroid/os/Handler;)V
    iput-object v0, p0, Lcom/baidu/trace/a/d;->g:Lcom/baidu/trace/a/i;
    invoke-virtual { v0 }, Lcom/baidu/trace/a/i;->start()V
    return-void
.end method

.method public final e()V
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/a/d;->g:Lcom/baidu/trace/a/i;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidu/trace/a/i;->a()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/d;->g:Lcom/baidu/trace/a/i;
  :L0
    return-void
.end method

.method public final f()V
  .registers 2
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/a/d;->c:Z
    return-void
.end method

.method public final g()Z
  .registers 5
    iget-boolean v0, p0, Lcom/baidu/trace/a/d;->b:Z
    const/4 v1, 1
    if-eqz v0, :L0
    return v1
  :L0
    invoke-static { }, Lcom/baidu/trace/a/a;->b()Lcom/baidu/trace/a/b;
    move-result-object v0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/a/d;->d:Landroid/os/Handler;
    if-eqz v0, :L1
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  :L1
    const/4 v0, 0
    return v0
  :L2
    iput-boolean v1, p0, Lcom/baidu/trace/a/d;->b:Z
    new-instance v0, Lcom/baidu/trace/a/h;
    iget-object v2, p0, Lcom/baidu/trace/a/d;->e:Landroid/content/Context;
    iget-object v3, p0, Lcom/baidu/trace/a/d;->d:Landroid/os/Handler;
    invoke-direct { v0, v2, v3 }, Lcom/baidu/trace/a/h;-><init>(Landroid/content/Context;Landroid/os/Handler;)V
    iput-object v0, p0, Lcom/baidu/trace/a/d;->h:Lcom/baidu/trace/a/h;
    invoke-virtual { v0 }, Lcom/baidu/trace/a/h;->start()V
    return v1
.end method
