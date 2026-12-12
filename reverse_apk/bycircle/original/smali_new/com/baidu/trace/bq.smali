.class final Lcom/baidu/trace/bq;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Lcom/baidu/trace/bp;

.method constructor <init>(Lcom/baidu/trace/bp;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/bq;->a:Lcom/baidu/trace/bp;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/bq;->a:Lcom/baidu/trace/bp;
    iget-object v0, v0, Lcom/baidu/trace/bp;->b:Lcom/baidu/trace/api/track/OnTrackListener;
    iget-object v1, p0, Lcom/baidu/trace/bq;->a:Lcom/baidu/trace/bp;
    iget-object v1, v1, Lcom/baidu/trace/bp;->a:Lcom/baidu/trace/api/track/QueryCacheTrackResponse;
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onQueryCacheTrackCallback(Lcom/baidu/trace/api/track/QueryCacheTrackResponse;)V
    return-void
.end method
