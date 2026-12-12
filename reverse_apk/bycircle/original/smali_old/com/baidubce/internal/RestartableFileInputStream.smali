.class public Lcom/baidubce/internal/RestartableFileInputStream;
.super Lcom/baidubce/internal/RestartableInputStream;
.source "RestartableFileInputStream.java"

.field private file:Ljava/io/File;

.field private input:Ljava/io/FileInputStream;

.method public constructor <init>(Ljava/io/File;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 3
  .line 32
    invoke-direct { p0 }, Lcom/baidubce/internal/RestartableInputStream;-><init>()V
  .line 33
    const-string v0, "file should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 34
    iput-object p1, p0, Lcom/baidubce/internal/RestartableFileInputStream;->file:Ljava/io/File;
  .line 35
    new-instance v0, Ljava/io/FileInputStream;
    invoke-direct { v0, p1 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    iput-object v0, p0, Lcom/baidubce/internal/RestartableFileInputStream;->input:Ljava/io/FileInputStream;
    return-void
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/baidubce/internal/RestartableFileInputStream;->input:Ljava/io/FileInputStream;
    invoke-virtual { v0 }, Ljava/io/FileInputStream;->close()V
    return-void
.end method

.method public read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 55
    iget-object v0, p0, Lcom/baidubce/internal/RestartableFileInputStream;->input:Ljava/io/FileInputStream;
    invoke-virtual { v0 }, Ljava/io/FileInputStream;->read()I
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
  .line 50
    iget-object v0, p0, Lcom/baidubce/internal/RestartableFileInputStream;->input:Ljava/io/FileInputStream;
    invoke-virtual { v0, p1, p2, p3 }, Ljava/io/FileInputStream;->read([BII)I
    move-result p1
    return p1
.end method

.method public restart()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 41
    iget-object v0, p0, Lcom/baidubce/internal/RestartableFileInputStream;->input:Ljava/io/FileInputStream;
    invoke-virtual { v0 }, Ljava/io/FileInputStream;->close()V
  .line 42
    new-instance v0, Ljava/io/FileInputStream;
    iget-object v1, p0, Lcom/baidubce/internal/RestartableFileInputStream;->file:Ljava/io/File;
    invoke-direct { v0, v1 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    iput-object v0, p0, Lcom/baidubce/internal/RestartableFileInputStream;->input:Ljava/io/FileInputStream;
  :L1
    return-void
  :L2
    move-exception v0
  .line 44
    new-instance v1, Lcom/baidubce/BceClientException;
    const-string v2, "Fail to restart."
    invoke-direct { v1, v2, v0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v1
.end method
