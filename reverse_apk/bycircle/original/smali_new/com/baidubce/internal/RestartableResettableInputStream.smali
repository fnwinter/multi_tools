.class public Lcom/baidubce/internal/RestartableResettableInputStream;
.super Lcom/baidubce/internal/RestartableInputStream;
.source "RestartableResettableInputStream.java"

.field private input:Ljava/io/InputStream;

.method public constructor <init>(Ljava/io/InputStream;)V
  .registers 4
  .line 27
    invoke-direct { p0 }, Lcom/baidubce/internal/RestartableInputStream;-><init>()V
  .line 28
    const-string v0, "input should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 29
    invoke-virtual { p1 }, Ljava/io/InputStream;->markSupported()Z
    move-result v0
    const-string v1, "input does not support mark."
    invoke-static { v0, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 30
    iput-object p1, p0, Lcom/baidubce/internal/RestartableResettableInputStream;->input:Ljava/io/InputStream;
    return-void
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/baidubce/internal/RestartableResettableInputStream;->input:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
    return-void
.end method

.method public read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 49
    iget-object v0, p0, Lcom/baidubce/internal/RestartableResettableInputStream;->input:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->read()I
    move-result v0
    return v0
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 44
    iget-object v0, p0, Lcom/baidubce/internal/RestartableResettableInputStream;->input:Ljava/io/InputStream;
    invoke-virtual { v0, p1, p2, p3 }, Ljava/io/InputStream;->read([BII)I
    move-result p1
    return p1
.end method

.method public restart()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 36
    iget-object v0, p0, Lcom/baidubce/internal/RestartableResettableInputStream;->input:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->reset()V
  :L1
    return-void
  :L2
    move-exception v0
  .line 38
    new-instance v1, Lcom/baidubce/BceClientException;
    const-string v2, "Fail to reset the underlying input stream."
    invoke-direct { v1, v2, v0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v1
.end method
