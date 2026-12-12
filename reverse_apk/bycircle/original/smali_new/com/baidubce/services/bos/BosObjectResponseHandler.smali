.class public Lcom/baidubce/services/bos/BosObjectResponseHandler;
.super Ljava/lang/Object;
.implements Lcom/baidubce/http/handler/HttpResponseHandler;
.source "BosObjectResponseHandler.java"

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handle(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L3 .. :L4 } :L5
  .registers 11
  .line 36
    instance-of v0, p2, Lcom/baidubce/services/bos/model/GetObjectResponse;
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 39
    new-instance v0, Lcom/baidubce/services/bos/model/BosObject;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/BosObject;-><init>()V
  .line 40
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object v1
  .line 41
    const-string v2, "Content-Length"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeaderAsLong(Ljava/lang/String;)J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentLength(J)V
  .line 42
    const-string v2, "Content-Type"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentType(Ljava/lang/String;)V
  .line 43
    const-string v2, "Content-Encoding"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentEncoding(Ljava/lang/String;)V
  .line 44
    const-string v2, "Content-MD5"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentMd5(Ljava/lang/String;)V
  .line 45
    const-string v2, "Expires"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setExpires(Ljava/lang/String;)V
  .line 46
    const-string/jumbo v2, "x-bce-object-type"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setObjectType(Ljava/lang/String;)V
  .line 47
    const-string/jumbo v2, "x-bce-next-append-offset"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeaderAsLong(Ljava/lang/String;)J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setAppendOffset(J)V
  .line 48
    const-string v2, "Content-Disposition"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentDisposition(Ljava/lang/String;)V
  .line 49
    const-string v2, "Cache-Control"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setCacheControl(Ljava/lang/String;)V
  .line 51
    const-string/jumbo v2, "x-bce-storage-class"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-nez v2, :L1
  .line 53
    const-string v2, "STANDARD"
  :L1
  .line 55
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setStorageClass(Ljava/lang/String;)V
  .line 56
    const-string v2, "ETag"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L2
  .line 58
    const-string v3, "\""
    invoke-static { v3, v2 }, Lcom/baidubce/util/JoinerUtils;->cut(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setETag(Ljava/lang/String;)V
  :L2
  .line 60
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentLength(J)V
  .line 61
    const-string v2, "Content-Range"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 62
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentRange(Ljava/lang/String;)V
    const/4 v3, 1
    if-eqz v2, :L6
    const/16 v4, 47
  .line 64
    invoke-virtual { v2, v4 }, Ljava/lang/String;->lastIndexOf(I)I
    move-result v4
    if-ltz v4, :L6
    add-int/2addr v4, v3
  :L3
  .line 67
    invoke-virtual { v2, v4 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v4
    invoke-virtual { v1, v4, v5 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setInstanceLength(J)V
  :L4
    goto :L6
  :L5
    move-exception v4
  .line 69
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "Fail to parse length from Content-Range: "
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v4 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
  :L6
  .line 73
    const-string v2, "Last-Modified"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeaderAsRfc822Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setLastModified(Ljava/util/Date;)V
  .line 74
    const-string/jumbo v2, "x-bce-content-sha256"
    invoke-virtual { p1, v2 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setBceContentSha256(Ljava/lang/String;)V
  .line 76
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getHeaders()Ljava/util/Map;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L7
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L8
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/util/Map$Entry;
  .line 77
    invoke-interface { v4 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
  .line 78
    const-string/jumbo v6, "x-bce-meta-"
    invoke-virtual { v5, v6 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L7
  .line 79
    invoke-virtual { v6 }, Ljava/lang/String;->length()I
    move-result v6
    invoke-virtual { v5, v6 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v5
  .line 80
    const-string v6, "UTF-8"
    invoke-static { v5, v6 }, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
  .line 81
    invoke-interface { v4 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-static { v4, v6 }, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
  .line 80
    invoke-virtual { v1, v5, v4 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->addUserMetadata(Ljava/lang/String;Ljava/lang/String;)V
    goto :L7
  :L8
  .line 85
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getContent()Ljava/io/InputStream;
    move-result-object v2
    if-eqz v2, :L10
  .line 87
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v4
    const-wide/16 v6, 0
    cmp-long v4, v4, v6
    if-ltz v4, :L9
  .line 88
    new-instance v4, Lcom/baidubce/util/LengthCheckInputStream;
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v5
    invoke-direct { v4, v2, v5, v6, v3 }, Lcom/baidubce/util/LengthCheckInputStream;-><init>(Ljava/io/InputStream;JZ)V
    move-object v2, v4
  :L9
  .line 91
    new-instance v1, Lcom/baidubce/services/bos/BosObjectInputStream;
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getHttpResponse()Lokhttp3/Response;
    move-result-object p1
    invoke-direct { v1, v2, p1 }, Lcom/baidubce/services/bos/BosObjectInputStream;-><init>(Ljava/io/InputStream;Lokhttp3/Response;)V
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/BosObject;->setObjectContent(Lcom/baidubce/services/bos/BosObjectInputStream;)V
  :L10
  .line 94
    check-cast p2, Lcom/baidubce/services/bos/model/GetObjectResponse;
    invoke-virtual { p2, v0 }, Lcom/baidubce/services/bos/model/GetObjectResponse;->setObject(Lcom/baidubce/services/bos/model/BosObject;)V
    return v3
.end method
