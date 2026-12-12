.class public final Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;
.super Ljava/io/InputStream;
.source "ExceptionPassthroughInputStream.java"

.field private final static POOL:Ljava/util/Queue;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Queue<",
      "Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;",
      ">;"
    }
  .end annotation
.end field

.field private exception:Ljava/io/IOException;

.field private wrapped:Ljava/io/InputStream;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 27
    invoke-static { v0 }, Lcom/bumptech/glide/util/Util;->createQueue(I)Ljava/util/Queue;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->POOL:Ljava/util/Queue;
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .line 54
    invoke-direct { p0 }, Ljava/io/InputStream;-><init>()V
    return-void
.end method

.method static clearQueue()V
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 47
    sget-object v0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->POOL:Ljava/util/Queue;
    monitor-enter v0
  :L0
  .line 48
    sget-object v1, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->POOL:Ljava/util/Queue;
    invoke-interface { v1 }, Ljava/util/Queue;->isEmpty()Z
    move-result v2
    if-nez v2, :L1
  .line 49
    invoke-interface { v1 }, Ljava/util/Queue;->remove()Ljava/lang/Object;
    goto :L0
  :L1
  .line 51
    monitor-exit v0
    return-void
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
.end method

.method public static obtain(Ljava/io/InputStream;)Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 3
  .line 35
    sget-object v0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->POOL:Ljava/util/Queue;
    monitor-enter v0
  :L0
  .line 36
    invoke-interface { v0 }, Ljava/util/Queue;->poll()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;
  .line 37
    monitor-exit v0
  :L1
    if-nez v1, :L2
  .line 39
    new-instance v1, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;
    invoke-direct { v1 }, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;-><init>()V
  :L2
  .line 41
    invoke-virtual { v1, p0 }, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->setInputStream(Ljava/io/InputStream;)V
    return-object v1
  :L3
    move-exception p0
  :L4
  .line 37
    monitor-exit v0
  :L5
    throw p0
.end method

.method public available()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 64
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->available()I
    move-result v0
    return v0
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 69
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
    return-void
.end method

.method public getException()Ljava/io/IOException;
  .registers 2
  .line 129
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->exception:Ljava/io/IOException;
    return-object v0
.end method

.method public mark(I)V
  .registers 3
  .line 74
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    invoke-virtual { v0, p1 }, Ljava/io/InputStream;->mark(I)V
    return-void
.end method

.method public markSupported()Z
  .registers 2
  .line 79
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->markSupported()Z
    move-result v0
    return v0
.end method

.method public read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 85
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->read()I
    move-result v0
  :L1
    return v0
  :L2
    move-exception v0
  .line 87
    iput-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->exception:Ljava/io/IOException;
  .line 88
    throw v0
.end method

.method public read([B)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 95
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    invoke-virtual { v0, p1 }, Ljava/io/InputStream;->read([B)I
    move-result p1
  :L1
    return p1
  :L2
    move-exception p1
  .line 97
    iput-object p1, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->exception:Ljava/io/IOException;
  .line 98
    throw p1
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 105
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    invoke-virtual { v0, p1, p2, p3 }, Ljava/io/InputStream;->read([BII)I
    move-result p1
  :L1
    return p1
  :L2
    move-exception p1
  .line 107
    iput-object p1, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->exception:Ljava/io/IOException;
  .line 108
    throw p1
.end method

.method public release()V
  .catchall { :L0 .. :L2 } :L1
  .registers 3
    const/4 v0, 0
  .line 133
    iput-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->exception:Ljava/io/IOException;
  .line 134
    iput-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
  .line 135
    sget-object v0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->POOL:Ljava/util/Queue;
    monitor-enter v0
  :L0
  .line 136
    invoke-interface { v0, p0 }, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z
  .line 137
    monitor-exit v0
    return-void
  :L1
    move-exception v1
    monitor-exit v0
  :L2
    throw v1
.end method

.method public declared-synchronized reset()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 114
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->reset()V
  :L1
  .line 115
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method setInputStream(Ljava/io/InputStream;)V
  .registers 2
  .line 59
    iput-object p1, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    return-void
.end method

.method public skip(J)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 120
    iget-object v0, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->wrapped:Ljava/io/InputStream;
    invoke-virtual { v0, p1, p2 }, Ljava/io/InputStream;->skip(J)J
    move-result-wide p1
  :L1
    return-wide p1
  :L2
    move-exception p1
  .line 122
    iput-object p1, p0, Lcom/bumptech/glide/util/ExceptionPassthroughInputStream;->exception:Ljava/io/IOException;
  .line 123
    throw p1
.end method
