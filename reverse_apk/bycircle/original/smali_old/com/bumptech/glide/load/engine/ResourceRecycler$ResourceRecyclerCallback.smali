.class final Lcom/bumptech/glide/load/engine/ResourceRecycler$ResourceRecyclerCallback;
.super Ljava/lang/Object;
.implements Landroid/os/Handler$Callback;
.source "ResourceRecycler.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/ResourceRecycler;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "ResourceRecyclerCallback"
.end annotation

.field final static RECYCLE_RESOURCE:I = 1

.method constructor <init>()V
  .registers 1
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
  .registers 4
  .line 35
    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 36
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/bumptech/glide/load/engine/Resource;
  .line 37
    invoke-interface { p1 }, Lcom/bumptech/glide/load/engine/Resource;->recycle()V
    return v1
  :L0
    const/4 p1, 0
    return p1
.end method
