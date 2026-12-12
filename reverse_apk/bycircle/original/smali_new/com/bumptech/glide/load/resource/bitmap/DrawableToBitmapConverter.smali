.class final Lcom/bumptech/glide/load/resource/bitmap/DrawableToBitmapConverter;
.super Ljava/lang/Object;
.source "DrawableToBitmapConverter.java"

.field private final static NO_RECYCLE_BITMAP_POOL:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;

.field private final static TAG:Ljava/lang/String; = "DrawableToBitmap"

.method static constructor <clinit>()V
  .registers 1
  .line 18
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/DrawableToBitmapConverter$1;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/resource/bitmap/DrawableToBitmapConverter$1;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/resource/bitmap/DrawableToBitmapConverter;->NO_RECYCLE_BITMAP_POOL:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static convert(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/drawable/Drawable;II)Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;",
      "Landroid/graphics/drawable/Drawable;",
      "II)",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "Landroid/graphics/Bitmap;",
      ">;"
    }
  .end annotation
  .registers 6
  .line 33
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 36
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 37
    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p1 }, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object p1
    goto :L2
  :L0
  .line 38
    instance-of v0, p1, Landroid/graphics/drawable/Animatable;
    if-nez v0, :L1
  .line 39
    invoke-static { p0, p1, p2, p3 }, Lcom/bumptech/glide/load/resource/bitmap/DrawableToBitmapConverter;->drawToBitmap(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;
    move-result-object p1
    const/4 v1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    if-eqz v1, :L3
    goto :L4
  :L3
  .line 44
    sget-object p0, Lcom/bumptech/glide/load/resource/bitmap/DrawableToBitmapConverter;->NO_RECYCLE_BITMAP_POOL:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;
  :L4
  .line 45
    invoke-static { p1, p0 }, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->obtain(Landroid/graphics/Bitmap;Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;)Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;
    move-result-object p0
    return-object p0
.end method

.method private static drawToBitmap(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;
  .catchall { :L6 .. :L7 } :L8
  .registers 10
  .line 51
    const-string v0, "Unable to draw "
    const/4 v1, 5
    const/4 v2, 0
    const-string v3, "DrawableToBitmap"
    const/high16 v4, -32768
    if-ne p2, v4, :L1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v5
    if-gtz v5, :L1
  .line 52
    invoke-static { v3, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p0
    if-eqz p0, :L0
  .line 53
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, " to Bitmap with Target.SIZE_ORIGINAL because the Drawable has no intrinsic width"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v3, p0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-object v2
  :L1
    if-ne p3, v4, :L3
  .line 62
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v4
    if-gtz v4, :L3
  .line 63
    invoke-static { v3, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p0
    if-eqz p0, :L2
  .line 64
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, " to Bitmap with Target.SIZE_ORIGINAL because the Drawable has no intrinsic height"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v3, p0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L2
    return-object v2
  :L3
  .line 73
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    if-lez v0, :L4
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p2
  :L4
  .line 74
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    if-lez v0, :L5
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result p3
  :L5
  .line 76
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->getBitmapDrawableLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
  .line 77
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  .line 78
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-interface { p0, p2, p3, v1 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p0
  :L6
  .line 80
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, p0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    const/4 v3, 0
  .line 81
    invoke-virtual { p1, v3, v3, p2, p3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 82
    invoke-virtual { p1, v1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 83
    invoke-virtual { v1, v2 }, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V
  :L7
  .line 85
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-object p0
  :L8
    move-exception p0
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw p0
.end method
