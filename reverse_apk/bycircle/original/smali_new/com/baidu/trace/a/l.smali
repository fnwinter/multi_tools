.class public final Lcom/baidu/trace/a/l;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/a/b;

.field private a:Ljava/net/DatagramSocket;

.field private b:Ljava/net/DatagramPacket;

.field private c:Ljava/net/InetAddress;

.field private d:I

.method private constructor <init>(I)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/l;->a:Ljava/net/DatagramSocket;
    iput-object v0, p0, Lcom/baidu/trace/a/l;->b:Ljava/net/DatagramPacket;
    iput-object v0, p0, Lcom/baidu/trace/a/l;->c:Ljava/net/InetAddress;
    iput p1, p0, Lcom/baidu/trace/a/l;->d:I
    return-void
.end method

.method protected static a(I)Lcom/baidu/trace/a/l;
  .registers 2
    new-instance v0, Lcom/baidu/trace/a/l;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/a/l;-><init>(I)V
    return-object v0
.end method

.method public final a()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .registers 3
    const/4 v0, 0
  :L0
    iput-object v0, p0, Lcom/baidu/trace/a/l;->b:Ljava/net/DatagramPacket;
    iput-object v0, p0, Lcom/baidu/trace/a/l;->c:Ljava/net/InetAddress;
    iget-object v1, p0, Lcom/baidu/trace/a/l;->a:Ljava/net/DatagramSocket;
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/net/DatagramSocket;->isClosed()Z
    move-result v1
    if-nez v1, :L1
    iget-object v1, p0, Lcom/baidu/trace/a/l;->a:Ljava/net/DatagramSocket;
    invoke-virtual { v1 }, Ljava/net/DatagramSocket;->close()V
  :L1
    iput-object v0, p0, Lcom/baidu/trace/a/l;->a:Ljava/net/DatagramSocket;
    return-void
  :L2
    move-exception v1
    iput-object v0, p0, Lcom/baidu/trace/a/l;->a:Ljava/net/DatagramSocket;
    throw v1
  :L3
    iput-object v0, p0, Lcom/baidu/trace/a/l;->a:Ljava/net/DatagramSocket;
    return-void
.end method

.method public final a(Lcom/baidu/trace/a/e;)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 6
  :L0
    new-instance p1, Ljava/net/DatagramSocket;
    iget v0, p0, Lcom/baidu/trace/a/l;->d:I
    invoke-direct { p1, v0 }, Ljava/net/DatagramSocket;-><init>(I)V
    iput-object p1, p0, Lcom/baidu/trace/a/l;->a:Ljava/net/DatagramSocket;
    const-string p1, "gateway.yingyan.baidu.com"
    invoke-static { p1 }, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/trace/a/l;->c:Ljava/net/InetAddress;
    new-instance p1, Ljava/net/DatagramPacket;
    iget-object v0, p0, Lcom/baidu/trace/a/l;->c:Ljava/net/InetAddress;
    const/16 v1, 8300
    const/4 v2, 0
    const/4 v3, 0
    invoke-direct { p1, v2, v3, v0, v1 }, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V
    iput-object p1, p0, Lcom/baidu/trace/a/l;->b:Ljava/net/DatagramPacket;
  :L1
    return-void
  :L2
    const-string/jumbo p1, "udp socket connect failed"
    invoke-static { p1 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    return-void
.end method

.method public final a([B)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
    iget-object v0, p0, Lcom/baidu/trace/a/l;->b:Ljava/net/DatagramPacket;
    if-nez v0, :L0
    new-instance v0, Ljava/net/DatagramPacket;
    array-length v1, p1
    iget-object v2, p0, Lcom/baidu/trace/a/l;->c:Ljava/net/InetAddress;
    const/16 v3, 8300
    invoke-direct { v0, p1, v1, v2, v3 }, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V
    iput-object v0, p0, Lcom/baidu/trace/a/l;->b:Ljava/net/DatagramPacket;
    goto :L1
  :L0
    invoke-virtual { v0, p1 }, Ljava/net/DatagramPacket;->setData([B)V
    iget-object v0, p0, Lcom/baidu/trace/a/l;->b:Ljava/net/DatagramPacket;
    array-length p1, p1
    invoke-virtual { v0, p1 }, Ljava/net/DatagramPacket;->setLength(I)V
  :L1
    iget-object p1, p0, Lcom/baidu/trace/a/l;->a:Ljava/net/DatagramSocket;
    iget-object v0, p0, Lcom/baidu/trace/a/l;->b:Ljava/net/DatagramPacket;
    invoke-virtual { p1, v0 }, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    return-void
.end method

.method public final b()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public final c()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/a/l;->d:I
    return v0
.end method

.method public final d()Ljava/io/InputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
    const/4 v0, 0
    return-object v0
.end method
