.class Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$FrameLoaderCallback;
.super Ljava/lang/Object;
.implements Landroid/os/Handler$Callback;
.source "GifFrameLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "FrameLoaderCallback"
.end annotation

.field final static MSG_CLEAR:I = 2

.field final static MSG_DELAY:I = 1

.field final synthetic this$0:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;

.method constructor <init>(Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;)V
  .registers 2
  .line 302
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$FrameLoaderCallback;->this$0:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
  .registers 4
  .line 306
    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 307
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$DelayTarget;
  .line 308
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$FrameLoaderCallback;->this$0:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->onFrameReady(Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$DelayTarget;)V
    return v1
  :L0
  .line 310
    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 2
    if-ne v0, v1, :L1
  .line 311
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$DelayTarget;
  .line 312
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$FrameLoaderCallback;->this$0:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->requestManager:Lcom/bumptech/glide/RequestManager;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/RequestManager;->clear(Lcom/bumptech/glide/request/target/Target;)V
  :L1
    const/4 p1, 0
    return p1
.end method
