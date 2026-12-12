.class public Lcom/ltwoo/estep/api/RetryInterceptor;
.super Ljava/lang/Object;
.implements Lokhttp3/Interceptor;
.source "RetryInterceptor.java"

.field public maxRetry:I

.field private retryNum:I

.method public constructor <init>(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxRetry"
    }
  .end annotation
  .registers 3
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 3
  .line 12
    iput v0, p0, Lcom/ltwoo/estep/api/RetryInterceptor;->retryNum:I
  .line 15
    iput p1, p0, Lcom/ltwoo/estep/api/RetryInterceptor;->maxRetry:I
    return-void
.end method

.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "chain"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 20
    invoke-interface { p1 }, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;
    move-result-object v0
  .line 21
    invoke-interface { p1, v0 }, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;
    move-result-object v1
  :L0
  .line 22
    invoke-virtual { v1 }, Lokhttp3/Response;->isSuccessful()Z
    move-result v2
    if-nez v2, :L1
    iget v2, p0, Lcom/ltwoo/estep/api/RetryInterceptor;->retryNum:I
    iget v3, p0, Lcom/ltwoo/estep/api/RetryInterceptor;->maxRetry:I
    if-ge v2, v3, :L1
    add-int/lit8 v2, v2, 1
  .line 23
    iput v2, p0, Lcom/ltwoo/estep/api/RetryInterceptor;->retryNum:I
  .line 24
    invoke-interface { p1, v0 }, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;
    move-result-object v1
    goto :L0
  :L1
    return-object v1
.end method
