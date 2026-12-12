.class public final Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;
.super Ljava/lang/Object;
.source "TransformationUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$NoLock;,
    Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$DrawRoundedCornerFn;
  }
.end annotation

.field private final static BITMAP_DRAWABLE_LOCK:Ljava/util/concurrent/locks/Lock;

.field private final static CIRCLE_CROP_BITMAP_PAINT:Landroid/graphics/Paint;

.field private final static CIRCLE_CROP_PAINT_FLAGS:I = 7

.field private final static CIRCLE_CROP_SHAPE_PAINT:Landroid/graphics/Paint;

.field private final static DEFAULT_PAINT:Landroid/graphics/Paint;

.field private final static MODELS_REQUIRING_BITMAP_LOCK:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public final static PAINT_FLAGS:I = 6

.field private final static TAG:Ljava/lang/String; = "TransformationUtils"

.method static constructor <clinit>()V
  .registers 6
  .line 38
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 6
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    sput-object v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->DEFAULT_PAINT:Landroid/graphics/Paint;
  .line 40
    new-instance v0, Landroid/graphics/Paint;
    const/4 v2, 7
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    sput-object v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->CIRCLE_CROP_SHAPE_PAINT:Landroid/graphics/Paint;
  .line 44
    new-instance v0, Ljava/util/HashSet;
    const/16 v3, 29
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0
    const-string v5, "XT1085"
    aput-object v5, v3, v4
    const/4 v4, 1
    const-string v5, "XT1092"
    aput-object v5, v3, v4
    const/4 v4, 2
    const-string v5, "XT1093"
    aput-object v5, v3, v4
    const/4 v4, 3
    const-string v5, "XT1094"
    aput-object v5, v3, v4
    const/4 v4, 4
    const-string v5, "XT1095"
    aput-object v5, v3, v4
    const/4 v4, 5
    const-string v5, "XT1096"
    aput-object v5, v3, v4
    const-string v4, "XT1097"
    aput-object v4, v3, v1
    const-string v1, "XT1098"
    aput-object v1, v3, v2
    const/16 v1, 8
    const-string v4, "XT1031"
    aput-object v4, v3, v1
    const/16 v1, 9
    const-string v4, "XT1028"
    aput-object v4, v3, v1
    const/16 v1, 10
    const-string v4, "XT937C"
    aput-object v4, v3, v1
    const/16 v1, 11
    const-string v4, "XT1032"
    aput-object v4, v3, v1
    const/16 v1, 12
    const-string v4, "XT1008"
    aput-object v4, v3, v1
    const/16 v1, 13
    const-string v4, "XT1033"
    aput-object v4, v3, v1
    const/16 v1, 14
    const-string v4, "XT1035"
    aput-object v4, v3, v1
    const/16 v1, 15
    const-string v4, "XT1034"
    aput-object v4, v3, v1
    const/16 v1, 16
    const-string v4, "XT939G"
    aput-object v4, v3, v1
    const/16 v1, 17
    const-string v4, "XT1039"
    aput-object v4, v3, v1
    const/16 v1, 18
    const-string v4, "XT1040"
    aput-object v4, v3, v1
    const/16 v1, 19
    const-string v4, "XT1042"
    aput-object v4, v3, v1
    const/16 v1, 20
    const-string v4, "XT1045"
    aput-object v4, v3, v1
    const/16 v1, 21
    const-string v4, "XT1063"
    aput-object v4, v3, v1
    const/16 v1, 22
    const-string v4, "XT1064"
    aput-object v4, v3, v1
    const/16 v1, 23
    const-string v4, "XT1068"
    aput-object v4, v3, v1
    const/16 v1, 24
    const-string v4, "XT1069"
    aput-object v4, v3, v1
    const/16 v1, 25
    const-string v4, "XT1072"
    aput-object v4, v3, v1
    const/16 v1, 26
    const-string v4, "XT1077"
    aput-object v4, v3, v1
    const/16 v1, 27
    const-string v4, "XT1078"
    aput-object v4, v3, v1
    const/16 v1, 28
    const-string v4, "XT1079"
    aput-object v4, v3, v1
  .line 46
    invoke-static { v3 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
    sput-object v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->MODELS_REQUIRING_BITMAP_LOCK:Ljava/util/Set;
  .line 86
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;
    invoke-interface { v0, v1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;
    invoke-direct { v0 }, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V
    goto :L1
  :L0
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$NoLock;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$NoLock;-><init>()V
  :L1
    sput-object v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->BITMAP_DRAWABLE_LOCK:Ljava/util/concurrent/locks/Lock;
  .line 89
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    sput-object v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->CIRCLE_CROP_BITMAP_PAINT:Landroid/graphics/Paint;
  .line 90
    new-instance v1, Landroid/graphics/PorterDuffXfermode;
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v1, v2 }, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 93
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static applyMatrix(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Matrix;)V
  .catchall { :L0 .. :L1 } :L2
  .registers 5
  .line 583
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->BITMAP_DRAWABLE_LOCK:Ljava/util/concurrent/locks/Lock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 585
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, p1 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 586
    sget-object p1, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->DEFAULT_PAINT:Landroid/graphics/Paint;
    invoke-virtual { v1, p0, p2, p1 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 587
    invoke-static { v1 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->clear(Landroid/graphics/Canvas;)V
  :L1
  .line 589
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-void
  :L2
    move-exception p0
    sget-object p1, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->BITMAP_DRAWABLE_LOCK:Ljava/util/concurrent/locks/Lock;
    invoke-interface { p1 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw p0
.end method

.method public static centerCrop(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .registers 11
  .line 114
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    if-ne v0, p2, :L0
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    if-ne v0, p3, :L0
    return-object p1
  :L0
  .line 121
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
  .line 122
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    mul-int/2addr v1, p3
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    mul-int/2addr v2, p2
    const/4 v3, 0
    const/high16 v4, 16128
    if-le v1, v2, :L1
    int-to-float v1, p3
  .line 123
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    int-to-float v2, p2
  .line 124
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v5
    int-to-float v5, v5
    mul-float/2addr v5, v1
    sub-float/2addr v2, v5
    mul-float/2addr v2, v4
    move v6, v3
    move v3, v2
    move v2, v6
    goto :L2
  :L1
    int-to-float v1, p2
  .line 127
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    int-to-float v2, p3
  .line 129
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v5
    int-to-float v5, v5
    mul-float/2addr v5, v1
    sub-float/2addr v2, v5
    mul-float/2addr v2, v4
  :L2
  .line 132
    invoke-virtual { v0, v1, v1 }, Landroid/graphics/Matrix;->setScale(FF)V
    add-float/2addr v3, v4
    float-to-int v1, v3
    int-to-float v1, v1
    add-float/2addr v2, v4
    float-to-int v2, v2
    int-to-float v2, v2
  .line 133
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 135
    invoke-static { p1 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->getNonNullConfig(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap$Config;
    move-result-object v1
    invoke-interface { p0, p2, p3, v1 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p0
  .line 137
    invoke-static { p1, p0 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->setAlpha(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
  .line 139
    invoke-static { p1, p0, v0 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->applyMatrix(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Matrix;)V
    return-object p0
.end method

.method public static centerInside(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .registers 7
  .line 217
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    const/4 v1, 2
    const-string v2, "TransformationUtils"
    if-gt v0, p2, :L1
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    if-gt v0, p3, :L1
  .line 218
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p0
    if-eqz p0, :L0
  .line 219
    const-string p0, "requested target size larger or equal to input, returning input"
    invoke-static { v2, p0 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-object p1
  :L1
  .line 223
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L2
  .line 224
    const-string v0, "requested target size too big for input, fit centering instead"
    invoke-static { v2, v0 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 226
    invoke-static { p0, p1, p2, p3 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->fitCenter(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static circleCrop(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .catchall { :L0 .. :L1 } :L3
  .registers 10
  .line 370
    invoke-static { p2, p3 }, Ljava/lang/Math;->min(II)I
    move-result p2
    int-to-float p3, p2
    const/high16 v0, 16384
    div-float v1, p3, v0
  .line 373
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
  .line 374
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    int-to-float v2, v2
    div-float v4, p3, v2
    int-to-float v3, v3
    div-float v5, p3, v3
  .line 378
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v4
    mul-float/2addr v2, v4
    mul-float/2addr v4, v3
    sub-float v3, p3, v2
    div-float/2addr v3, v0
    sub-float/2addr p3, v4
    div-float/2addr p3, v0
  .line 385
    new-instance v0, Landroid/graphics/RectF;
    add-float/2addr v2, v3
    add-float/2addr v4, p3
    invoke-direct { v0, v3, p3, v2, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 388
    invoke-static { p0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->getAlphaSafeBitmap(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object p3
  .line 390
    invoke-static { p1 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->getAlphaSafeConfig(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap$Config;
    move-result-object v2
  .line 391
    invoke-interface { p0, p2, p2, v2 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p2
    const/4 v2, 1
  .line 392
    invoke-virtual { p2, v2 }, Landroid/graphics/Bitmap;->setHasAlpha(Z)V
  .line 394
    sget-object v2, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->BITMAP_DRAWABLE_LOCK:Ljava/util/concurrent/locks/Lock;
    invoke-interface { v2 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 396
    new-instance v3, Landroid/graphics/Canvas;
    invoke-direct { v3, p2 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 398
    sget-object v4, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->CIRCLE_CROP_SHAPE_PAINT:Landroid/graphics/Paint;
    invoke-virtual { v3, v1, v1, v1, v4 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 400
    sget-object v1, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->CIRCLE_CROP_BITMAP_PAINT:Landroid/graphics/Paint;
    const/4 v4, 0
    invoke-virtual { v3, p3, v4, v0, v1 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 401
    invoke-static { v3 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->clear(Landroid/graphics/Canvas;)V
  :L1
  .line 403
    invoke-interface { v2 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 406
    invoke-virtual { p3, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L2
  .line 407
    invoke-interface { p0, p3 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->put(Landroid/graphics/Bitmap;)V
  :L2
    return-object p2
  :L3
    move-exception p0
  .line 403
    sget-object p1, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->BITMAP_DRAWABLE_LOCK:Ljava/util/concurrent/locks/Lock;
    invoke-interface { p1 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw p0
.end method

.method private static clear(Landroid/graphics/Canvas;)V
  .registers 2
    const/4 v0, 0
  .line 573
    invoke-virtual { p0, v0 }, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V
    return-void
.end method

.method public static fitCenter(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .registers 10
  .line 156
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    const/4 v1, 2
    const-string v2, "TransformationUtils"
    if-ne v0, p2, :L0
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    if-ne v0, p3, :L0
  .line 157
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p0
    if-eqz p0, :L1
  .line 158
    const-string p0, "requested target size matches input, returning input"
    invoke-static { v2, p0 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    return-object p1
  :L0
    int-to-float v0, p2
  .line 162
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v0, v3
    int-to-float v3, p3
  .line 163
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    int-to-float v4, v4
    div-float/2addr v3, v4
  .line 164
    invoke-static { v0, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 168
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, v0
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
  .line 169
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v4, v0
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
  .line 171
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v5
    if-ne v5, v3, :L2
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    if-ne v3, v4, :L2
  .line 172
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p0
    if-eqz p0, :L1
  .line 173
    const-string p0, "adjusted target size matches input, returning input"
    invoke-static { v2, p0 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L1
    return-object p1
  :L2
  .line 181
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, v0
    float-to-int v3, v3
  .line 182
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v4, v0
    float-to-int v4, v4
  .line 184
    invoke-static { p1 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->getNonNullConfig(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap$Config;
    move-result-object v5
  .line 185
    invoke-interface { p0, v3, v4, v5 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p0
  .line 188
    invoke-static { p1, p0 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->setAlpha(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
  .line 190
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L3
  .line 191
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "request: "
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string/jumbo v1, "x"
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { v2, p2 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 192
    new-instance p2, Ljava/lang/StringBuilder;
    const-string/jumbo p3, "toFit:   "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { v2, p2 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 193
    new-instance p2, Ljava/lang/StringBuilder;
    const-string/jumbo p3, "toReuse: "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { v2, p2 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 194
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "minPct:   "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { v2, p2 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L3
  .line 197
    new-instance p2, Landroid/graphics/Matrix;
    invoke-direct { p2 }, Landroid/graphics/Matrix;-><init>()V
  .line 198
    invoke-virtual { p2, v0, v0 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 199
    invoke-static { p1, p0, p2 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->applyMatrix(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Matrix;)V
    return-object p0
.end method

.method private static getAlphaSafeBitmap(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  .registers 5
  .line 415
    invoke-static { p1 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->getAlphaSafeConfig(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap$Config;
    move-result-object v0
  .line 416
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Bitmap$Config;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    return-object p1
  :L0
  .line 420
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    invoke-interface { p0, v1, v2, v0 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p0
  .line 421
    new-instance v0, Landroid/graphics/Canvas;
    invoke-direct { v0, p0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    const/4 v1, 0
    const/4 v2, 0
    invoke-virtual { v0, p1, v2, v2, v1 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    return-object p0
.end method

.method private static getAlphaSafeConfig(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap$Config;
  .registers 2
  .line 432
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGBA_F16:Landroid/graphics/Bitmap$Config;
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroid/graphics/Bitmap$Config;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
  .line 433
    sget-object p0, Landroid/graphics/Bitmap$Config;->RGBA_F16:Landroid/graphics/Bitmap$Config;
    return-object p0
  :L0
  .line 437
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    return-object p0
.end method

.method public static getBitmapDrawableLock()Ljava/util/concurrent/locks/Lock;
  .registers 1
  .line 98
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->BITMAP_DRAWABLE_LOCK:Ljava/util/concurrent/locks/Lock;
    return-object v0
.end method

.method public static getExifOrientationDegrees(I)I
  .registers 1
    packed-switch p0, :L3
    const/4 p0, 0
    return p0
  :L0
    const/16 p0, 270
    return p0
  :L1
    const/16 p0, 90
    return p0
  :L2
    const/16 p0, 180
    return p0
  :L3
  .packed-switch 3
    :L2
    :L2
    :L1
    :L1
    :L0
    :L0
  .end packed-switch
.end method

.method private static getNonNullConfig(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap$Config;
  .registers 2
  .line 578
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object p0
    return-object p0
  :L0
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    return-object p0
.end method

.method static initializeMatrixForRotation(ILandroid/graphics/Matrix;)V
  .registers 7
    const/high16 v0, -15692
    const/high16 v1, 17076
    const/high16 v2, 17204
    const/high16 v3, 16256
    const/high16 v4, -16512
    packed-switch p0, :L7
    return-void
  :L0
  .line 618
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->setRotate(F)V
    return-void
  :L1
  .line 614
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->setRotate(F)V
  .line 615
    invoke-virtual { p1, v4, v3 }, Landroid/graphics/Matrix;->postScale(FF)Z
    return-void
  :L2
  .line 611
    invoke-virtual { p1, v1 }, Landroid/graphics/Matrix;->setRotate(F)V
    return-void
  :L3
  .line 607
    invoke-virtual { p1, v1 }, Landroid/graphics/Matrix;->setRotate(F)V
  .line 608
    invoke-virtual { p1, v4, v3 }, Landroid/graphics/Matrix;->postScale(FF)Z
    return-void
  :L4
  .line 603
    invoke-virtual { p1, v2 }, Landroid/graphics/Matrix;->setRotate(F)V
  .line 604
    invoke-virtual { p1, v4, v3 }, Landroid/graphics/Matrix;->postScale(FF)Z
    return-void
  :L5
  .line 600
    invoke-virtual { p1, v2 }, Landroid/graphics/Matrix;->setRotate(F)V
    return-void
  :L6
  .line 597
    invoke-virtual { p1, v4, v3 }, Landroid/graphics/Matrix;->setScale(FF)V
    return-void
  :L7
  .packed-switch 2
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method public static isExifOrientationRequired(I)Z
  .registers 1
    packed-switch p0, :L1
    const/4 p0, 0
    return p0
  :L0
    const/4 p0, 1
    return p0
  :L1
  .packed-switch 2
    :L0
    :L0
    :L0
    :L0
    :L0
    :L0
    :L0
  .end packed-switch
.end method

.method public static rotateImage(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L5
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L4
  .registers 10
    if-eqz p1, :L7
  :L0
  .line 256
    new-instance v6, Landroid/graphics/Matrix;
    invoke-direct { v6 }, Landroid/graphics/Matrix;-><init>()V
    int-to-float p1, p1
  .line 257
    invoke-virtual { v6, p1 }, Landroid/graphics/Matrix;->setRotate(F)V
  .line 263
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v4
  .line 264
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v5
  :L1
    const/4 v7, 1
    const/4 v2, 0
    const/4 v3, 0
    move-object v1, p0
  :L2
  .line 259
    invoke-static/range { v1 .. v7 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object p0
  :L3
    return-object p0
  :L4
    move-exception v0
    goto :L6
  :L5
    move-exception v0
    move-object v1, p0
  :L6
    move-object p0, v0
    const/4 p1, 6
  .line 269
    const-string v0, "TransformationUtils"
    invoke-static { v0, p1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L8
  .line 270
    const-string p1, "Exception when trying to orient image"
    invoke-static { v0, p1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L8
  :L7
    move-object v1, p0
  :L8
    return-object v1
.end method

.method public static rotateImageExif(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
  .registers 7
  .line 314
    invoke-static { p2 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->isExifOrientationRequired(I)Z
    move-result v0
    if-nez v0, :L0
    return-object p1
  :L0
  .line 318
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
  .line 319
    invoke-static { p2, v0 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->initializeMatrixForRotation(ILandroid/graphics/Matrix;)V
  .line 322
    new-instance p2, Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    int-to-float v2, v2
    const/4 v3, 0
    invoke-direct { p2, v3, v3, v1, v2 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 323
    invoke-virtual { v0, p2 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  .line 325
    invoke-virtual { p2 }, Landroid/graphics/RectF;->width()F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
  .line 326
    invoke-virtual { p2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
  .line 328
    invoke-static { p1 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->getNonNullConfig(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap$Config;
    move-result-object v3
  .line 329
    invoke-interface { p0, v1, v2, v3 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p0
  .line 331
    iget v1, p2, Landroid/graphics/RectF;->left:F
    neg-float v1, v1
    iget p2, p2, Landroid/graphics/RectF;->top:F
    neg-float p2, p2
    invoke-virtual { v0, v1, p2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 333
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->hasAlpha()Z
    move-result p2
    invoke-virtual { p0, p2 }, Landroid/graphics/Bitmap;->setHasAlpha(Z)V
  .line 335
    invoke-static { p1, p0, v0 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->applyMatrix(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Matrix;)V
    return-object p0
.end method

.method public static roundedCorners(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;FFFF)Landroid/graphics/Bitmap;
  .registers 7
  .line 513
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$2;
    invoke-direct { v0, p2, p3, p4, p5 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$2;-><init>(FFFF)V
    invoke-static { p0, p1, v0 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->roundedCorners(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$DrawRoundedCornerFn;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static roundedCorners(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
  .registers 5
    if-lez p2, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 477
    const-string v1, "roundingRadius must be greater than 0."
    invoke-static { v0, v1 }, Lcom/bumptech/glide/util/Preconditions;->checkArgument(ZLjava/lang/String;)V
  .line 479
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$1;
    invoke-direct { v0, p2 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$1;-><init>(I)V
    invoke-static { p0, p1, v0 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->roundedCorners(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$DrawRoundedCornerFn;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static roundedCorners(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;III)Landroid/graphics/Bitmap;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
  .line 459
    invoke-static { p0, p1, p4 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->roundedCorners(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method private static roundedCorners(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$DrawRoundedCornerFn;)Landroid/graphics/Bitmap;
  .catchall { :L0 .. :L1 } :L3
  .registers 11
  .line 542
    invoke-static { p1 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->getAlphaSafeConfig(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap$Config;
    move-result-object v0
  .line 543
    invoke-static { p0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->getAlphaSafeBitmap(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 544
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    invoke-interface { p0, v2, v3, v0 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    const/4 v2, 1
  .line 546
    invoke-virtual { v0, v2 }, Landroid/graphics/Bitmap;->setHasAlpha(Z)V
  .line 548
    new-instance v3, Landroid/graphics/BitmapShader;
    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct { v3, v1, v4, v5 }, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V
  .line 550
    new-instance v4, Landroid/graphics/Paint;
    invoke-direct { v4 }, Landroid/graphics/Paint;-><init>()V
  .line 551
    invoke-virtual { v4, v2 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 552
    invoke-virtual { v4, v3 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 553
    new-instance v2, Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    int-to-float v3, v3
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v5
    int-to-float v5, v5
    const/4 v6, 0
    invoke-direct { v2, v6, v6, v3, v5 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 554
    sget-object v3, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->BITMAP_DRAWABLE_LOCK:Ljava/util/concurrent/locks/Lock;
    invoke-interface { v3 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 556
    new-instance v5, Landroid/graphics/Canvas;
    invoke-direct { v5, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 557
    sget-object v6, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;
    const/4 v7, 0
    invoke-virtual { v5, v7, v6 }, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V
  .line 558
    invoke-interface { p2, v5, v4, v2 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$DrawRoundedCornerFn;->drawRoundedCorners(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;)V
  .line 559
    invoke-static { v5 }, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->clear(Landroid/graphics/Canvas;)V
  :L1
  .line 561
    invoke-interface { v3 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 564
    invoke-virtual { v1, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L2
  .line 565
    invoke-interface { p0, v1 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->put(Landroid/graphics/Bitmap;)V
  :L2
    return-object v0
  :L3
    move-exception p0
  .line 561
    sget-object p1, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->BITMAP_DRAWABLE_LOCK:Ljava/util/concurrent/locks/Lock;
    invoke-interface { p1 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw p0
.end method

.method public static setAlpha(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
  .registers 2
  .line 240
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->hasAlpha()Z
    move-result p0
    invoke-virtual { p1, p0 }, Landroid/graphics/Bitmap;->setHasAlpha(Z)V
    return-void
.end method
