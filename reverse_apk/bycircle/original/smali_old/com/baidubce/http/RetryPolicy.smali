.class public interface abstract Lcom/baidubce/http/RetryPolicy;
.super Ljava/lang/Object;
.source "RetryPolicy.java"

.field public final static DEFAULT_MAX_DELAY_IN_MILLIS:I = 30000

.field public final static DEFAULT_MAX_ERROR_RETRY:I = 3

.field public final static DEFAULT_RETRY_POLICY:Lcom/baidubce/http/DefaultRetryPolicy;

.method static constructor <clinit>()V
  .registers 1
  .line 34
    new-instance v0, Lcom/baidubce/http/DefaultRetryPolicy;
    invoke-direct { v0 }, Lcom/baidubce/http/DefaultRetryPolicy;-><init>()V
    sput-object v0, Lcom/baidubce/http/RetryPolicy;->DEFAULT_RETRY_POLICY:Lcom/baidubce/http/DefaultRetryPolicy;
    return-void
.end method

.method public abstract getDelayBeforeNextRetryInMillis(Lcom/baidubce/BceClientException;I)J
.end method

.method public abstract getMaxDelayInMillis()J
.end method

.method public abstract getMaxErrorRetry()I
.end method
