.class public final Lcom/baidu/trace/a/k;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/a/b;

.field private a:Ljava/net/Socket;

.field private b:Ljava/io/DataOutputStream;

.method private constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    iput-object v0, p0, Lcom/baidu/trace/a/k;->b:Ljava/io/DataOutputStream;
    return-void
.end method

.method protected static e()Lcom/baidu/trace/a/k;
  .registers 1
    new-instance v0, Lcom/baidu/trace/a/k;
    invoke-direct { v0 }, Lcom/baidu/trace/a/k;-><init>()V
    return-object v0
.end method

.method public final a()V
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L2
  .catchall { :L0 .. :L2 } :L3
  .registers 3
    const/4 v0, 0
  :L0
    iget-object v1, p0, Lcom/baidu/trace/a/k;->b:Ljava/io/DataOutputStream;
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/io/DataOutputStream;->close()V
  :L1
    iget-object v1, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    if-eqz v1, :L2
    invoke-virtual { v1 }, Ljava/net/Socket;->isClosed()Z
    move-result v1
    if-nez v1, :L2
    iget-object v1, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    invoke-virtual { v1 }, Ljava/net/Socket;->close()V
  :L2
    iput-object v0, p0, Lcom/baidu/trace/a/k;->b:Ljava/io/DataOutputStream;
    iput-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    return-void
  :L3
    move-exception v1
    iput-object v0, p0, Lcom/baidu/trace/a/k;->b:Ljava/io/DataOutputStream;
    iput-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    throw v1
.end method

.method public final a(Lcom/baidu/trace/a/e;)V
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L5
  .catchall { :L0 .. :L2 } :L3
  .registers 6
  :L0
    new-instance v0, Ljava/net/Socket;
    invoke-direct { v0 }, Ljava/net/Socket;-><init>()V
    iput-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    new-instance v1, Ljava/net/InetSocketAddress;
    const-string v2, "gateway.yingyan.baidu.com"
    const/16 v3, 8300
    invoke-direct { v1, v2, v3 }, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V
    const/16 v2, 8000
    invoke-virtual { v0, v1, v2 }, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    iget-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/net/Socket;->setKeepAlive(Z)V
    invoke-virtual { p0 }, Lcom/baidu/trace/a/k;->b()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Lcom/baidu/trace/a/e;->a()V
    goto :L4
  :L1
    invoke-interface { p1 }, Lcom/baidu/trace/a/e;->b()V
  :L2
    return-void
  :L3
    sget v0, Lcom/baidu/trace/a/a$a;->a:I
    invoke-static { }, Lcom/baidu/trace/a/a;->a()I
    move-result v1
    if-ne v0, v1, :L4
    invoke-interface { p1 }, Lcom/baidu/trace/a/e;->b()V
  :L4
    return-void
  :L5
    sget v0, Lcom/baidu/trace/a/a$a;->a:I
    invoke-static { }, Lcom/baidu/trace/a/a;->a()I
    move-result v1
    if-ne v0, v1, :L6
    invoke-interface { p1 }, Lcom/baidu/trace/a/e;->b()V
  :L6
    return-void
.end method

.method public final a([B)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/a/k;->b:Ljava/io/DataOutputStream;
    if-nez v0, :L0
    new-instance v0, Ljava/io/DataOutputStream;
    iget-object v1, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    invoke-virtual { v1 }, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    iput-object v0, p0, Lcom/baidu/trace/a/k;->b:Ljava/io/DataOutputStream;
  :L0
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/baidu/trace/a/k;->b:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p1 }, Ljava/io/DataOutputStream;->write([B)V
    iget-object p1, p0, Lcom/baidu/trace/a/k;->b:Ljava/io/DataOutputStream;
    invoke-virtual { p1 }, Ljava/io/DataOutputStream;->flush()V
  :L1
    return-void
.end method

.method public final b()Z
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    invoke-virtual { v0 }, Ljava/net/Socket;->isConnected()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    invoke-virtual { v0 }, Ljava/net/Socket;->isClosed()Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    invoke-virtual { v0 }, Ljava/net/Socket;->isInputShutdown()Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    invoke-virtual { v0 }, Ljava/net/Socket;->isOutputShutdown()Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
    const/4 v0, 1
    return v0
  :L2
    return v1
.end method

.method public final c()I
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/net/Socket;->getLocalPort()I
    move-result v0
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public final d()Ljava/io/InputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/a/k;->a:Ljava/net/Socket;
    invoke-virtual { v0 }, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;
    move-result-object v0
    return-object v0
.end method
