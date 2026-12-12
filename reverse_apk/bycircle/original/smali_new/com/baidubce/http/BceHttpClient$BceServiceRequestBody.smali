.class Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;
.super Lokhttp3/RequestBody;
.source "BceHttpClient.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/http/BceHttpClient;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "BceServiceRequestBody"
.end annotation

.field private callback:Lcom/baidubce/callback/BceProgressCallback;

.field private length:J

.field private mediaType:Lokhttp3/MediaType;

.field private restartableInputStream:Ljava/io/InputStream;

.field final synthetic this$0:Lcom/baidubce/http/BceHttpClient;

.method constructor <init>(Lcom/baidubce/http/BceHttpClient;Lcom/baidubce/internal/InternalRequest;)V
  .registers 4
  .line 278
    iput-object p1, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->this$0:Lcom/baidubce/http/BceHttpClient;
    invoke-direct { p0 }, Lokhttp3/RequestBody;-><init>()V
  .line 279
    invoke-virtual { p2 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p1
    if-eqz p1, :L0
  .line 280
    invoke-virtual { p2 }, Lcom/baidubce/internal/InternalRequest;->getHeaders()Ljava/util/Map;
    move-result-object p1
    const-string v0, "Content-Type"
    invoke-interface { p1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    invoke-static { p1 }, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->mediaType:Lokhttp3/MediaType;
  .line 281
    invoke-virtual { p2 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->restartableInputStream:Ljava/io/InputStream;
  .line 282
    invoke-direct { p0, p2 }, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->getContentLength(Lcom/baidubce/internal/InternalRequest;)J
    move-result-wide p1
    iput-wide p1, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->length:J
    const/4 p1, 0
  .line 283
    iput-object p1, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->callback:Lcom/baidubce/callback/BceProgressCallback;
  :L0
    return-void
.end method

.method constructor <init>(Lcom/baidubce/http/BceHttpClient;Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/callback/BceProgressCallback;)V
  .registers 5
  .line 268
    iput-object p1, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->this$0:Lcom/baidubce/http/BceHttpClient;
    invoke-direct { p0 }, Lokhttp3/RequestBody;-><init>()V
  .line 269
    invoke-virtual { p2 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p1
    if-eqz p1, :L0
  .line 270
    invoke-virtual { p2 }, Lcom/baidubce/internal/InternalRequest;->getHeaders()Ljava/util/Map;
    move-result-object p1
    const-string v0, "Content-Type"
    invoke-interface { p1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    invoke-static { p1 }, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->mediaType:Lokhttp3/MediaType;
  .line 271
    invoke-virtual { p2 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->restartableInputStream:Ljava/io/InputStream;
  .line 272
    invoke-direct { p0, p2 }, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->getContentLength(Lcom/baidubce/internal/InternalRequest;)J
    move-result-wide p1
    iput-wide p1, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->length:J
  .line 273
    iput-object p3, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->callback:Lcom/baidubce/callback/BceProgressCallback;
  :L0
    return-void
.end method

.method private getContentLength(Lcom/baidubce/internal/InternalRequest;)J
  .registers 4
  .line 331
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHeaders()Ljava/util/Map;
    move-result-object p1
    const-string v0, "Content-Length"
    invoke-interface { p1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    if-eqz p1, :L0
  .line 333
    invoke-static { p1 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
    return-wide v0
  :L0
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public contentLength()J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 326
    iget-wide v0, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->length:J
    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
  .registers 2
  .line 289
    iget-object v0, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->mediaType:Lokhttp3/MediaType;
    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 11
  .line 295
    invoke-virtual { p0 }, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->contentLength()J
    move-result-wide v0
  .line 299
    iget-object v2, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->restartableInputStream:Ljava/io/InputStream;
    invoke-static { v2 }, Lokio/Okio;->source(Ljava/io/InputStream;)Lokio/Source;
    move-result-object v2
    const-wide/16 v3, 0
  :L0
    cmp-long v5, v3, v0
    if-gez v5, :L2
    sub-long v5, v0, v3
  .line 303
    iget-object v7, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->this$0:Lcom/baidubce/http/BceHttpClient;
    invoke-static { v7 }, Lcom/baidubce/http/BceHttpClient;->access$000(Lcom/baidubce/http/BceHttpClient;)Lcom/baidubce/BceClientConfiguration;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/baidubce/BceClientConfiguration;->getUploadSegmentPart()J
    move-result-wide v7
    invoke-static { v5, v6, v7, v8 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide v5
  .line 304
    invoke-interface { p1 }, Lokio/BufferedSink;->buffer()Lokio/Buffer;
    move-result-object v7
    invoke-interface { v2, v7, v5, v6 }, Lokio/Source;->read(Lokio/Buffer;J)J
    move-result-wide v5
    const-wide/16 v7, -1
    cmp-long v7, v5, v7
    if-nez v7, :L1
    goto :L2
  :L1
    add-long/2addr v3, v5
  .line 310
    invoke-interface { p1 }, Lokio/BufferedSink;->flush()V
  .line 312
    iget-object v5, p0, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;->callback:Lcom/baidubce/callback/BceProgressCallback;
    if-eqz v5, :L0
  .line 313
    invoke-interface { v5, v3, v4, v0, v1 }, Lcom/baidubce/callback/BceProgressCallback;->onProgress(JJ)V
    goto :L0
  :L2
    if-eqz v2, :L3
  .line 319
    invoke-interface { v2 }, Lokio/Source;->close()V
  :L3
    return-void
.end method
