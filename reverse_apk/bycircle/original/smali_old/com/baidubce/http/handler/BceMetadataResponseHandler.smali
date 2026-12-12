.class public Lcom/baidubce/http/handler/BceMetadataResponseHandler;
.super Ljava/lang/Object;
.implements Lcom/baidubce/http/handler/HttpResponseHandler;
.source "BceMetadataResponseHandler.java"

.method public constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handle(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 5
  .line 28
    invoke-virtual { p2 }, Lcom/baidubce/model/AbstractBceResponse;->getMetadata()Lcom/baidubce/BceResponseMetadata;
    move-result-object p2
  .line 30
    const-string/jumbo v0, "x-bce-request-id"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setBceRequestId(Ljava/lang/String;)V
  .line 31
    const-string/jumbo v0, "x-bce-content-sha256"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setBceContentSha256(Ljava/lang/String;)V
  .line 32
    const-string v0, "Content-Disposition"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setContentDisposition(Ljava/lang/String;)V
  .line 33
    const-string v0, "Content-Encoding"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setContentEncoding(Ljava/lang/String;)V
  .line 34
    const-string v0, "Content-Length"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeaderAsLong(Ljava/lang/String;)J
    move-result-wide v0
    invoke-virtual { p2, v0, v1 }, Lcom/baidubce/BceResponseMetadata;->setContentLength(J)V
  .line 35
    const-string v0, "Content-MD5"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setContentMd5(Ljava/lang/String;)V
  .line 36
    const-string v0, "Content-Range"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setContentRange(Ljava/lang/String;)V
  .line 37
    const-string v0, "Content-Type"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setContentType(Ljava/lang/String;)V
  .line 38
    const-string v0, "Date"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeaderAsRfc822Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setDate(Ljava/util/Date;)V
  .line 39
    const-string v0, "Transfer-Encoding"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setTransferEncoding(Ljava/lang/String;)V
  .line 40
    const-string v0, "Location"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setLocation(Ljava/lang/String;)V
  .line 41
    const-string v0, "ETag"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
  .line 43
    const-string v1, "\""
    invoke-static { v1, v0 }, Lcom/baidubce/util/JoinerUtils;->cut(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setETag(Ljava/lang/String;)V
  :L0
  .line 45
    const-string v0, "Expires"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeaderAsRfc822Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setExpires(Ljava/util/Date;)V
  .line 46
    const-string v0, "Last-Modified"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeaderAsRfc822Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/BceResponseMetadata;->setLastModified(Ljava/util/Date;)V
  .line 47
    const-string v0, "Server"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lcom/baidubce/BceResponseMetadata;->setServer(Ljava/lang/String;)V
    const/4 p1, 0
    return p1
.end method
