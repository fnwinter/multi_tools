.class public Lcom/baidubce/services/bos/BosObjectInputStream;
.super Ljava/io/FilterInputStream;
.source "BosObjectInputStream.java"

.field private httpResponse:Lokhttp3/Response;

.method public constructor <init>(Ljava/io/InputStream;Lokhttp3/Response;)V
  .registers 3
  .line 27
    invoke-direct { p0, p1 }, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V
  .line 28
    iput-object p2, p0, Lcom/baidubce/services/bos/BosObjectInputStream;->httpResponse:Lokhttp3/Response;
    return-void
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/net/SocketException; { :L0 .. :L1 } :L1
  .registers 1
  :L0
  .line 33
    invoke-super { p0 }, Ljava/io/FilterInputStream;->close()V
  :L1
    return-void
.end method
