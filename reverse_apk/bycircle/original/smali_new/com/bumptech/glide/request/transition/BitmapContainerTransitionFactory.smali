.class public abstract Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/transition/TransitionFactory;
.source "BitmapContainerTransitionFactory.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory$BitmapGlideAnimation;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<R:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/request/transition/TransitionFactory<",
    "TR;>;"
  }
.end annotation

.field private final realFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "Landroid/graphics/drawable/Drawable;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/bumptech/glide/request/transition/TransitionFactory;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "Landroid/graphics/drawable/Drawable;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    iput-object p1, p0, Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory;->realFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
    return-void
.end method

.method public build(Lcom/bumptech/glide/load/DataSource;Z)Lcom/bumptech/glide/request/transition/Transition;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/DataSource;",
      "Z)",
      "Lcom/bumptech/glide/request/transition/Transition<",
      "TR;>;"
    }
  .end annotation
  .registers 4
  .line 28
    iget-object v0, p0, Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory;->realFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
    invoke-interface { v0, p1, p2 }, Lcom/bumptech/glide/request/transition/TransitionFactory;->build(Lcom/bumptech/glide/load/DataSource;Z)Lcom/bumptech/glide/request/transition/Transition;
    move-result-object p1
  .line 29
    new-instance p2, Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory$BitmapGlideAnimation;
    invoke-direct { p2, p0, p1 }, Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory$BitmapGlideAnimation;-><init>(Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory;Lcom/bumptech/glide/request/transition/Transition;)V
    return-object p2
.end method

.method protected abstract getBitmap(Ljava/lang/Object;)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TR;)",
      "Landroid/graphics/Bitmap;"
    }
  .end annotation
.end method
