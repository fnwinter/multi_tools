.class public Lcom/baidubce/http/DefaultRetryPolicy;
.super Ljava/lang/Object;
.implements Lcom/baidubce/http/RetryPolicy;
.source "DefaultRetryPolicy.java"

.field private final static SCALE_FACTOR:I = 300

.field private maxDelayInMillis:J

.field private maxErrorRetry:I

.method public constructor <init>()V
  .registers 4
    const/4 v0, 3
    const-wide/16 v1, 30000
  .line 51
    invoke-direct { p0, v0, v1, v2 }, Lcom/baidubce/http/DefaultRetryPolicy;-><init>(IJ)V
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 8
  .line 62
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
    const/4 v1, 0
    if-ltz p1, :L0
    move v2, v0
    goto :L1
  :L0
    move v2, v1
  :L1
  .line 63
    const-string v3, "maxErrorRetry should be a non-negative."
    invoke-static { v2, v3 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
    const-wide/16 v2, 0
    cmp-long v2, p2, v2
    if-ltz v2, :L2
    goto :L3
  :L2
    move v0, v1
  :L3
  .line 64
    const-string v1, "maxDelayInMillis should be a non-negative."
    invoke-static { v0, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 66
    iput p1, p0, Lcom/baidubce/http/DefaultRetryPolicy;->maxErrorRetry:I
  .line 67
    iput-wide p2, p0, Lcom/baidubce/http/DefaultRetryPolicy;->maxDelayInMillis:J
    return-void
.end method

.method public getDelayBeforeNextRetryInMillis(Lcom/baidubce/BceClientException;I)J
  .registers 3
  .line 103
    invoke-virtual { p0, p1, p2 }, Lcom/baidubce/http/DefaultRetryPolicy;->shouldRetry(Lcom/baidubce/BceClientException;I)Z
    move-result p1
    if-nez p1, :L0
    const-wide/16 p1, -1
    return-wide p1
  :L0
    if-gez p2, :L1
    const-wide/16 p1, 0
    return-wide p1
  :L1
    const/4 p1, 1
    add-int/2addr p2, p1
    shl-int/2addr p1, p2
    mul-int/lit16 p1, p1, 300
    int-to-long p1, p1
    return-wide p1
.end method

.method public getMaxDelayInMillis()J
  .registers 3
  .line 87
    iget-wide v0, p0, Lcom/baidubce/http/DefaultRetryPolicy;->maxDelayInMillis:J
    return-wide v0
.end method

.method public getMaxErrorRetry()I
  .registers 2
  .line 77
    iget v0, p0, Lcom/baidubce/http/DefaultRetryPolicy;->maxErrorRetry:I
    return v0
.end method

.method protected shouldRetry(Lcom/baidubce/BceClientException;I)Z
  .registers 5
  .line 128
    invoke-virtual { p1 }, Lcom/baidubce/BceClientException;->getCause()Ljava/lang/Throwable;
    move-result-object p2
    instance-of p2, p2, Ljava/io/IOException;
    const/4 v0, 1
    if-eqz p2, :L0
  .line 129
    const-string p1, "Retry for IOException."
    invoke-static { p1 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;)V
    return v0
  :L0
  .line 134
    instance-of p2, p1, Lcom/baidubce/BceServiceException;
    if-eqz p2, :L4
  .line 135
    check-cast p1, Lcom/baidubce/BceServiceException;
  .line 142
    invoke-virtual { p1 }, Lcom/baidubce/BceServiceException;->getStatusCode()I
    move-result p2
    const/16 v1, 500
    if-ne p2, v1, :L1
  .line 143
    const-string p1, "Retry for internal server error."
    invoke-static { p1 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;)V
    return v0
  :L1
  .line 147
    invoke-virtual { p1 }, Lcom/baidubce/BceServiceException;->getStatusCode()I
    move-result p2
    const/16 v1, 503
    if-ne p2, v1, :L2
  .line 148
    const-string p1, "Retry for service unavailable."
    invoke-static { p1 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;)V
    return v0
  :L2
  .line 152
    invoke-virtual { p1 }, Lcom/baidubce/BceServiceException;->getErrorCode()Ljava/lang/String;
    move-result-object p1
  .line 153
    sget-object p2, Lcom/baidubce/ErrorCode;->REQUEST_EXPIRED:Lcom/baidubce/ErrorCode;
    invoke-virtual { p2, p1 }, Lcom/baidubce/ErrorCode;->equals(Ljava/lang/String;)Z
    move-result p2
    if-eqz p2, :L3
  .line 154
    const-string p1, "Retry for request expired."
    invoke-static { p1 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;)V
    return v0
  :L3
  .line 158
    sget-object p2, Lcom/baidubce/ErrorCode;->REQUEST_TIME_TOO_SKEWED:Lcom/baidubce/ErrorCode;
    invoke-virtual { p2, p1 }, Lcom/baidubce/ErrorCode;->equals(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L4
  .line 159
    const-string p1, "Retry for request time too skewed"
    invoke-static { p1 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;)V
    return v0
  :L4
    const/4 p1, 0
    return p1
.end method
