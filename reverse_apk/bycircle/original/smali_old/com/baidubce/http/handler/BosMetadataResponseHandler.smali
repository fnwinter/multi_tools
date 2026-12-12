.class public Lcom/baidubce/http/handler/BosMetadataResponseHandler;
.super Ljava/lang/Object;
.implements Lcom/baidubce/http/handler/HttpResponseHandler;
.source "BosMetadataResponseHandler.java"

.method public constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handle(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 6
  .line 25
    invoke-virtual { p2 }, Lcom/baidubce/model/AbstractBceResponse;->getMetadata()Lcom/baidubce/BceResponseMetadata;
    move-result-object p2
  .line 26
    instance-of v0, p2, Lcom/baidubce/services/bos/model/BosResponseMetadata;
    if-eqz v0, :L1
  .line 27
    move-object v0, p2
    check-cast v0, Lcom/baidubce/services/bos/model/BosResponseMetadata;
    const-string/jumbo v1, "x-bce-debug-id"
    invoke-virtual { p1, v1 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->setBosDebugId(Ljava/lang/String;)V
  .line 28
    const-string/jumbo v1, "x-bce-next-append-offset"
    invoke-virtual { p1, v1 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L0
  .line 30
    invoke-virtual { p1, v1 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v1
  .line 29
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->setNextAppendOffset(Ljava/lang/Long;)V
  :L0
  .line 32
    const-string v0, "Location"
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L1
  .line 33
    invoke-virtual { p1, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lcom/baidubce/BceResponseMetadata;->setLocation(Ljava/lang/String;)V
  :L1
    const/4 p1, 0
    return p1
.end method
