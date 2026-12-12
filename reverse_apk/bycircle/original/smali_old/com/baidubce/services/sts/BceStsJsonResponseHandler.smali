.class public Lcom/baidubce/services/sts/BceStsJsonResponseHandler;
.super Lcom/baidubce/http/handler/BceJsonResponseHandler;
.source "BceStsJsonResponseHandler.java"

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Lcom/baidubce/http/handler/BceJsonResponseHandler;-><init>()V
    return-void
.end method

.method public handle(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 8
  .line 29
    instance-of v0, p2, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;
    if-eqz v0, :L3
  .line 30
    move-object v0, p2
    check-cast v0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;
  .line 31
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getContent()Ljava/io/InputStream;
    move-result-object p1
    if-eqz p1, :L2
  .line 33
    invoke-virtual { p2 }, Lcom/baidubce/model/AbstractBceResponse;->getMetadata()Lcom/baidubce/BceResponseMetadata;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidubce/BceResponseMetadata;->getContentLength()J
    move-result-wide v1
    const-wide/16 v3, 0
    cmp-long v1, v1, v3
    if-gtz v1, :L0
  .line 34
    invoke-virtual { p2 }, Lcom/baidubce/model/AbstractBceResponse;->getMetadata()Lcom/baidubce/BceResponseMetadata;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/baidubce/BceResponseMetadata;->getTransferEncoding()Ljava/lang/String;
    move-result-object p2
    const-string v1, "chunked"
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result p2
    if-eqz p2, :L1
  :L0
  .line 35
    invoke-static { p1, v0 }, Lcom/baidubce/util/JsonUtils;->load(Ljava/io/InputStream;Lcom/baidubce/model/AbstractBceResponse;)V
  :L1
  .line 37
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L2
    const/4 p1, 1
    return p1
  :L3
  .line 41
    invoke-super { p0, p1, p2 }, Lcom/baidubce/http/handler/BceJsonResponseHandler;->handle(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)Z
    move-result p1
    return p1
.end method
