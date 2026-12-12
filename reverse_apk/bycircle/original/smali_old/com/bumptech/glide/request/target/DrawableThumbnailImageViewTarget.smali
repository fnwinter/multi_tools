.class public Lcom/bumptech/glide/request/target/DrawableThumbnailImageViewTarget;
.super Lcom/bumptech/glide/request/target/ThumbnailImageViewTarget;
.source "DrawableThumbnailImageViewTarget.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/bumptech/glide/request/target/ThumbnailImageViewTarget<",
    "Landroid/graphics/drawable/Drawable;",
    ">;"
  }
.end annotation

.method public constructor <init>(Landroid/widget/ImageView;)V
  .registers 2
  .line 13
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/target/ThumbnailImageViewTarget;-><init>(Landroid/widget/ImageView;)V
    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 20
    invoke-direct { p0, p1, p2 }, Lcom/bumptech/glide/request/target/ThumbnailImageViewTarget;-><init>(Landroid/widget/ImageView;Z)V
    return-void
.end method

.method protected getDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
  .registers 2
    return-object p1
.end method

.method protected bridge synthetic getDrawable(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 10
    check-cast p1, Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/target/DrawableThumbnailImageViewTarget;->getDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    return-object p1
.end method
