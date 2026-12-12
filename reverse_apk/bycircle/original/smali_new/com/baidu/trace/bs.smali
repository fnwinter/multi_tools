.class final Lcom/baidu/trace/bs;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Lcom/baidu/trace/br;

.method constructor <init>(Lcom/baidu/trace/br;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/bs;->a:Lcom/baidu/trace/br;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/bs;->a:Lcom/baidu/trace/br;
    iget-object v0, v0, Lcom/baidu/trace/br;->b:Lcom/baidu/trace/api/track/OnTrackListener;
    iget-object v1, p0, Lcom/baidu/trace/bs;->a:Lcom/baidu/trace/br;
    iget-object v1, v1, Lcom/baidu/trace/br;->a:Lcom/baidu/trace/api/track/ClearCacheTrackResponse;
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onClearCacheTrackCallback(Lcom/baidu/trace/api/track/ClearCacheTrackResponse;)V
    return-void
.end method
