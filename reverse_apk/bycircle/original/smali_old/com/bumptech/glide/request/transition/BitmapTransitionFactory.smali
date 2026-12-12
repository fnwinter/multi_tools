.class public Lcom/bumptech/glide/request/transition/BitmapTransitionFactory;
.super Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory;
.source "BitmapTransitionFactory.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory<",
    "Landroid/graphics/Bitmap;",
    ">;"
  }
.end annotation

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
  .line 15
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/transition/BitmapContainerTransitionFactory;-><init>(Lcom/bumptech/glide/request/transition/TransitionFactory;)V
    return-void
.end method

.method protected getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  .registers 2
    return-object p1
.end method

.method protected bridge synthetic getBitmap(Ljava/lang/Object;)Landroid/graphics/Bitmap;
  .registers 2
  .line 13
    check-cast p1, Landroid/graphics/Bitmap;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/transition/BitmapTransitionFactory;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object p1
    return-object p1
.end method
