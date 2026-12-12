.class public abstract Lcom/bumptech/glide/request/target/ImageViewTarget;
.super Lcom/bumptech/glide/request/target/ViewTarget;
.implements Lcom/bumptech/glide/request/transition/Transition$ViewAdapter;
.source "ImageViewTarget.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Z:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/bumptech/glide/request/target/ViewTarget<",
    "Landroid/widget/ImageView;",
    "TZ;>;",
    "Lcom/bumptech/glide/request/transition/Transition$ViewAdapter;"
  }
.end annotation

.field private animatable:Landroid/graphics/drawable/Animatable;

.method public constructor <init>(Landroid/widget/ImageView;)V
  .registers 2
  .line 25
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/target/ViewTarget;-><init>(Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 32
    invoke-direct { p0, p1, p2 }, Lcom/bumptech/glide/request/target/ViewTarget;-><init>(Landroid/view/View;Z)V
    return-void
.end method

.method private maybeUpdateAnimatable(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TZ;)V"
    }
  .end annotation
  .registers 3
  .line 129
    instance-of v0, p1, Landroid/graphics/drawable/Animatable;
    if-eqz v0, :L0
  .line 130
    check-cast p1, Landroid/graphics/drawable/Animatable;
    iput-object p1, p0, Lcom/bumptech/glide/request/target/ImageViewTarget;->animatable:Landroid/graphics/drawable/Animatable;
  .line 131
    invoke-interface { p1 }, Landroid/graphics/drawable/Animatable;->start()V
    goto :L1
  :L0
    const/4 p1, 0
  .line 133
    iput-object p1, p0, Lcom/bumptech/glide/request/target/ImageViewTarget;->animatable:Landroid/graphics/drawable/Animatable;
  :L1
    return-void
.end method

.method private setResourceInternal(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TZ;)V"
    }
  .end annotation
  .registers 2
  .line 124
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->setResource(Ljava/lang/Object;)V
  .line 125
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->maybeUpdateAnimatable(Ljava/lang/Object;)V
    return-void
.end method

.method public getCurrentDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 42
    iget-object v0, p0, Lcom/bumptech/glide/request/target/ImageViewTarget;->view:Landroid/view/View;
    check-cast v0, Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 90
    invoke-super { p0, p1 }, Lcom/bumptech/glide/request/target/ViewTarget;->onLoadCleared(Landroid/graphics/drawable/Drawable;)V
  .line 91
    iget-object v0, p0, Lcom/bumptech/glide/request/target/ImageViewTarget;->animatable:Landroid/graphics/drawable/Animatable;
    if-eqz v0, :L0
  .line 92
    invoke-interface { v0 }, Landroid/graphics/drawable/Animatable;->stop()V
  :L0
    const/4 v0, 0
  .line 94
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->setResourceInternal(Ljava/lang/Object;)V
  .line 95
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->setDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public onLoadFailed(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 77
    invoke-super { p0, p1 }, Lcom/bumptech/glide/request/target/ViewTarget;->onLoadFailed(Landroid/graphics/drawable/Drawable;)V
    const/4 v0, 0
  .line 78
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->setResourceInternal(Ljava/lang/Object;)V
  .line 79
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->setDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public onLoadStarted(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 64
    invoke-super { p0, p1 }, Lcom/bumptech/glide/request/target/ViewTarget;->onLoadStarted(Landroid/graphics/drawable/Drawable;)V
    const/4 v0, 0
  .line 65
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->setResourceInternal(Ljava/lang/Object;)V
  .line 66
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->setDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TZ;",
      "Lcom/bumptech/glide/request/transition/Transition<",
      "-TZ;>;)V"
    }
  .end annotation
  .registers 3
    if-eqz p2, :L1
  .line 100
    invoke-interface { p2, p1, p0 }, Lcom/bumptech/glide/request/transition/Transition;->transition(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition$ViewAdapter;)Z
    move-result p2
    if-nez p2, :L0
    goto :L1
  :L0
  .line 103
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->maybeUpdateAnimatable(Ljava/lang/Object;)V
    goto :L2
  :L1
  .line 101
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/target/ImageViewTarget;->setResourceInternal(Ljava/lang/Object;)V
  :L2
    return-void
.end method

.method public onStart()V
  .registers 2
  .line 109
    iget-object v0, p0, Lcom/bumptech/glide/request/target/ImageViewTarget;->animatable:Landroid/graphics/drawable/Animatable;
    if-eqz v0, :L0
  .line 110
    invoke-interface { v0 }, Landroid/graphics/drawable/Animatable;->start()V
  :L0
    return-void
.end method

.method public onStop()V
  .registers 2
  .line 116
    iget-object v0, p0, Lcom/bumptech/glide/request/target/ImageViewTarget;->animatable:Landroid/graphics/drawable/Animatable;
    if-eqz v0, :L0
  .line 117
    invoke-interface { v0 }, Landroid/graphics/drawable/Animatable;->stop()V
  :L0
    return-void
.end method

.method public setDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 53
    iget-object v0, p0, Lcom/bumptech/glide/request/target/ImageViewTarget;->view:Landroid/view/View;
    check-cast v0, Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method protected abstract setResource(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TZ;)V"
    }
  .end annotation
.end method
