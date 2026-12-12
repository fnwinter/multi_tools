.class public Lcom/baidubce/http/handler/BceJsonResponseHandler;
.super Ljava/lang/Object;
.implements Lcom/baidubce/http/handler/HttpResponseHandler;
.source "BceJsonResponseHandler.java"

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handle(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 8
  .line 28
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getContent()Ljava/io/InputStream;
    move-result-object v0
    if-eqz v0, :L2
  .line 32
    invoke-virtual { p2 }, Lcom/baidubce/model/AbstractBceResponse;->getMetadata()Lcom/baidubce/BceResponseMetadata;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidubce/BceResponseMetadata;->getContentLength()J
    move-result-wide v1
    const-wide/16 v3, 0
    cmp-long v1, v1, v3
    if-gtz v1, :L0
  .line 33
    invoke-virtual { p2 }, Lcom/baidubce/model/AbstractBceResponse;->getMetadata()Lcom/baidubce/BceResponseMetadata;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidubce/BceResponseMetadata;->getTransferEncoding()Ljava/lang/String;
    move-result-object v1
    const-string v2, "chunked"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 35
    invoke-static { p1, p2 }, Lcom/baidubce/util/JsonUtils;->load(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)V
  :L1
  .line 37
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L2
    const/4 p1, 1
    return p1
.end method
