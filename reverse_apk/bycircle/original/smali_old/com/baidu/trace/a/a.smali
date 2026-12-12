.class public final Lcom/baidu/trace/a/a;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/a/a$a;
  }
.end annotation

.field private static a:I

.field private static b:Lcom/baidu/trace/a/b;

.method static constructor <clinit>()V
  .registers 1
    sget v0, Lcom/baidu/trace/a/a$a;->a:I
    sput v0, Lcom/baidu/trace/a/a;->a:I
    return-void
.end method

.method public static a()I
  .registers 1
    sget v0, Lcom/baidu/trace/a/a;->a:I
    return v0
.end method

.method public static a(ILcom/baidu/trace/a/e;)V
  .registers 4
    sput p0, Lcom/baidu/trace/a/a;->a:I
    sget v0, Lcom/baidu/trace/a/a$a;->a:I
    const/4 v1, 0
    if-ne v0, p0, :L2
    sget-object p0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    if-eqz p0, :L0
    invoke-interface { p0 }, Lcom/baidu/trace/a/b;->a()V
    sget-object p0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    instance-of p0, p0, Lcom/baidu/trace/a/l;
    if-eqz p0, :L1
    sput-object v1, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
  :L0
    invoke-static { }, Lcom/baidu/trace/a/k;->e()Lcom/baidu/trace/a/k;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
  :L1
    sget-object p0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    invoke-interface { p0, p1 }, Lcom/baidu/trace/a/b;->a(Lcom/baidu/trace/a/e;)V
    return-void
  :L2
    sget v0, Lcom/baidu/trace/a/a$a;->b:I
    if-ne v0, p0, :L6
    sget-object p0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    if-eqz p0, :L3
    invoke-interface { p0 }, Lcom/baidu/trace/a/b;->a()V
    sget-object p0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    instance-of v0, p0, Lcom/baidu/trace/a/k;
    if-eqz v0, :L5
    invoke-interface { p0 }, Lcom/baidu/trace/a/b;->c()I
    move-result p0
    sput-object v1, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    goto :L4
  :L3
    const/16 p0, 8300
  :L4
    invoke-static { p0 }, Lcom/baidu/trace/a/l;->a(I)Lcom/baidu/trace/a/l;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
  :L5
    sget-object p0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    invoke-interface { p0, p1 }, Lcom/baidu/trace/a/b;->a(Lcom/baidu/trace/a/e;)V
  :L6
    return-void
.end method

.method public static declared-synchronized a([BLandroid/os/Handler;)V
  .catchall { :L0 .. :L1 } :L11
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L5
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L6 .. :L7 } :L4
  .catchall { :L8 .. :L10 } :L11
  .catchall { :L12 .. :L13 } :L11
  .registers 5
    const-class v0, Lcom/baidu/trace/a/a;
    monitor-enter v0
  :L0
    invoke-static { }, Lcom/baidu/trace/a/a;->d()Z
    move-result v1
  :L1
    const/4 v2, 4
    if-eqz v1, :L9
  :L2
    sget-object v1, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    invoke-interface { v1, p0 }, Lcom/baidu/trace/a/b;->a([B)V
  :L3
    goto :L10
  :L4
    move-exception p0
    goto :L8
  :L5
    if-eqz p1, :L10
  :L6
    invoke-virtual { p1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/os/Message;->sendToTarget()V
  :L7
    goto :L10
  :L8
    throw p0
  :L9
    if-eqz p1, :L10
    invoke-virtual { p1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/os/Message;->sendToTarget()V
  :L10
    monitor-exit v0
    return-void
  :L11
    move-exception p0
  :L12
    monitor-exit v0
  :L13
    throw p0
.end method

.method public static b()Lcom/baidu/trace/a/b;
  .registers 1
    sget-object v0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    return-object v0
.end method

.method protected static declared-synchronized c()Ljava/io/DataInputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L3 .. :L5 } :L4
  .registers 3
    const-class v0, Lcom/baidu/trace/a/a;
    monitor-enter v0
  :L0
    invoke-static { }, Lcom/baidu/trace/a/a;->d()Z
    move-result v1
    if-eqz v1, :L3
    sget-object v1, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    invoke-interface { v1 }, Lcom/baidu/trace/a/b;->d()Ljava/io/InputStream;
    move-result-object v1
    if-eqz v1, :L2
    new-instance v2, Ljava/io/DataInputStream;
    invoke-direct { v2, v1 }, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
  :L1
    monitor-exit v0
    return-object v2
  :L2
    monitor-exit v0
    const/4 v0, 0
    return-object v0
  :L3
    new-instance v1, Ljava/io/IOException;
    invoke-direct { v1 }, Ljava/io/IOException;-><init>()V
    throw v1
  :L4
    move-exception v1
    monitor-exit v0
  :L5
    throw v1
.end method

.method public static d()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
    sget-object v0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    invoke-interface { v0 }, Lcom/baidu/trace/a/b;->b()Z
    move-result v0
  :L1
    return v0
  :L2
    return v1
.end method

.method public static e()V
  .registers 1
    sget-object v0, Lcom/baidu/trace/a/a;->b:Lcom/baidu/trace/a/b;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lcom/baidu/trace/a/b;->a()V
  :L0
    return-void
.end method
