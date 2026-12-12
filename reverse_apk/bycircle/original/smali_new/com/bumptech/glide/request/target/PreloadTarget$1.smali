.class Lcom/bumptech/glide/request/target/PreloadTarget$1;
.super Ljava/lang/Object;
.implements Landroid/os/Handler$Callback;
.source "PreloadTarget.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/request/target/PreloadTarget;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
  .registers 4
  .line 28
    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 29
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/bumptech/glide/request/target/PreloadTarget;
    invoke-virtual { p1 }, Lcom/bumptech/glide/request/target/PreloadTarget;->clear()V
    return v1
  :L0
    const/4 p1, 0
    return p1
.end method
