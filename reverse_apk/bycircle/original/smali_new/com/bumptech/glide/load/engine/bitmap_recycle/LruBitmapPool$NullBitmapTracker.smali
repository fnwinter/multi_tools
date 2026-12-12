.class final Lcom/bumptech/glide/load/engine/bitmap_recycle/LruBitmapPool$NullBitmapTracker;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/bitmap_recycle/LruBitmapPool$BitmapTracker;
.source "LruBitmapPool.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/bitmap_recycle/LruBitmapPool;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "NullBitmapTracker"
.end annotation

.method constructor <init>()V
  .registers 1
  .line 369
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public add(Landroid/graphics/Bitmap;)V
  .registers 2
    return-void
.end method

.method public remove(Landroid/graphics/Bitmap;)V
  .registers 2
    return-void
.end method
