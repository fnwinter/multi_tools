.class public Lcom/bumptech/glide/load/resource/gif/GifDrawable;
.super Landroid/graphics/drawable/Drawable;
.implements Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$FrameCallback;
.implements Landroid/graphics/drawable/Animatable;
.implements Landroidx/vectordrawable/graphics/drawable/Animatable2Compat;
.source "GifDrawable.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
  }
.end annotation

.field private final static GRAVITY:I = 119

.field public final static LOOP_FOREVER:I = -1

.field public final static LOOP_INTRINSIC:I

.field private animationCallbacks:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;",
      ">;"
    }
  .end annotation
.end field

.field private applyGravity:Z

.field private destRect:Landroid/graphics/Rect;

.field private isRecycled:Z

.field private isRunning:Z

.field private isStarted:Z

.field private isVisible:Z

.field private loopCount:I

.field private maxLoopCount:I

.field private paint:Landroid/graphics/Paint;

.field private final state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;

.method public constructor <init>(Landroid/content/Context;Lcom/bumptech/glide/gifdecoder/GifDecoder;Lcom/bumptech/glide/load/Transformation;IILandroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/bumptech/glide/gifdecoder/GifDecoder;",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;II",
      "Landroid/graphics/Bitmap;",
      ")V"
    }
  .end annotation
  .registers 16
  .line 128
    new-instance v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    new-instance v8, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
  .line 132
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->get(Landroid/content/Context;)Lcom/bumptech/glide/Glide;
    move-result-object v2
    move-object v1, v8
    move-object v3, p2
    move v4, p4
    move v5, p5
    move-object v6, p3
    move-object v7, p6
    invoke-direct/range { v1 .. v7 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;-><init>(Lcom/bumptech/glide/Glide;Lcom/bumptech/glide/gifdecoder/GifDecoder;IILcom/bumptech/glide/load/Transformation;Landroid/graphics/Bitmap;)V
    invoke-direct { v0, v8 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;-><init>(Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;)V
  .line 128
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;-><init>(Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bumptech/glide/gifdecoder/GifDecoder;Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Lcom/bumptech/glide/load/Transformation;IILandroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/bumptech/glide/gifdecoder/GifDecoder;",
      "Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;II",
      "Landroid/graphics/Bitmap;",
      ")V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 15
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p4
    move v4, p5
    move v5, p6
    move-object v6, p7
  .line 102
    invoke-direct/range { v0 .. v6 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;-><init>(Landroid/content/Context;Lcom/bumptech/glide/gifdecoder/GifDecoder;Lcom/bumptech/glide/load/Transformation;IILandroid/graphics/Bitmap;)V
    return-void
.end method

.method constructor <init>(Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;)V
  .registers 3
  .line 140
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
    const/4 v0, 1
  .line 61
    iput-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isVisible:Z
    const/4 v0, -1
  .line 65
    iput v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->maxLoopCount:I
  .line 141
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    return-void
.end method

.method constructor <init>(Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;Landroid/graphics/Paint;)V
  .registers 4
  .line 146
    new-instance v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;-><init>(Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;)V
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;-><init>(Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;)V
  .line 147
    iput-object p2, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->paint:Landroid/graphics/Paint;
    return-void
.end method

.method private findCallback()Landroid/graphics/drawable/Drawable$Callback;
  .registers 3
  .line 326
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;
    move-result-object v0
  :L0
  .line 327
    instance-of v1, v0, Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L1
  .line 328
    check-cast v0, Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;
    move-result-object v0
    goto :L0
  :L1
    return-object v0
.end method

.method private getDestRect()Landroid/graphics/Rect;
  .registers 2
  .line 305
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->destRect:Landroid/graphics/Rect;
    if-nez v0, :L0
  .line 306
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->destRect:Landroid/graphics/Rect;
  :L0
  .line 308
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->destRect:Landroid/graphics/Rect;
    return-object v0
.end method

.method private getPaint()Landroid/graphics/Paint;
  .registers 3
  .line 312
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->paint:Landroid/graphics/Paint;
    if-nez v0, :L0
  .line 313
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 2
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->paint:Landroid/graphics/Paint;
  :L0
  .line 315
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->paint:Landroid/graphics/Paint;
    return-object v0
.end method

.method private notifyAnimationEndToListeners()V
  .registers 4
  .line 354
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->animationCallbacks:Ljava/util/List;
    if-eqz v0, :L1
  .line 355
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 356
    iget-object v2, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->animationCallbacks:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    invoke-virtual { v2, p0 }, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->onAnimationEnd(Landroid/graphics/drawable/Drawable;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method private resetLoopCount()V
  .registers 2
    const/4 v0, 0
  .line 188
    iput v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->loopCount:I
    return-void
.end method

.method private startRunning()V
  .registers 4
  .line 218
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRecycled:Z
    const/4 v1, 1
    xor-int/2addr v0, v1
    const-string v2, "You cannot start a recycled Drawable. Ensure thatyou clear any references to the Drawable when clearing the corresponding request."
    invoke-static { v0, v2 }, Lcom/bumptech/glide/util/Preconditions;->checkArgument(ZLjava/lang/String;)V
  .line 223
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getFrameCount()I
    move-result v0
    if-ne v0, v1, :L0
  .line 224
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->invalidateSelf()V
    goto :L1
  :L0
  .line 225
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRunning:Z
    if-nez v0, :L1
  .line 226
    iput-boolean v1, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRunning:Z
  .line 227
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->subscribe(Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$FrameCallback;)V
  .line 228
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->invalidateSelf()V
  :L1
    return-void
.end method

.method private stopRunning()V
  .registers 2
    const/4 v0, 0
  .line 233
    iput-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRunning:Z
  .line 234
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->unsubscribe(Lcom/bumptech/glide/load/resource/gif/GifFrameLoader$FrameCallback;)V
    return-void
.end method

.method public clearAnimationCallbacks()V
  .registers 2
  .line 426
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->animationCallbacks:Ljava/util/List;
    if-eqz v0, :L0
  .line 427
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  :L0
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 7
  .line 281
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRecycled:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 285
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->applyGravity:Z
    if-eqz v0, :L1
  .line 286
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getIntrinsicWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getIntrinsicHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v2
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getDestRect()Landroid/graphics/Rect;
    move-result-object v3
    const/16 v4, 119
    invoke-static { v4, v0, v1, v2, v3 }, Landroid/view/Gravity;->apply(IIILandroid/graphics/Rect;Landroid/graphics/Rect;)V
    const/4 v0, 0
  .line 287
    iput-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->applyGravity:Z
  :L1
  .line 290
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getCurrentFrame()Landroid/graphics/Bitmap;
    move-result-object v0
  .line 291
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getDestRect()Landroid/graphics/Rect;
    move-result-object v1
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getPaint()Landroid/graphics/Paint;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { p1, v0, v3, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    return-void
.end method

.method public getBuffer()Ljava/nio/ByteBuffer;
  .registers 2
  .line 170
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getBuffer()Ljava/nio/ByteBuffer;
    move-result-object v0
    return-object v0
.end method

.method public getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
  .registers 2
  .line 363
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    return-object v0
.end method

.method public getFirstFrame()Landroid/graphics/Bitmap;
  .registers 2
  .line 155
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getFirstFrame()Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
.end method

.method public getFrameCount()I
  .registers 2
  .line 174
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getFrameCount()I
    move-result v0
    return v0
.end method

.method public getFrameIndex()I
  .registers 2
  .line 184
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getCurrentIndex()I
    move-result v0
    return v0
.end method

.method public getFrameTransformation()Lcom/bumptech/glide/load/Transformation;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 166
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getFrameTransformation()Lcom/bumptech/glide/load/Transformation;
    move-result-object v0
    return-object v0
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .line 260
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getHeight()I
    move-result v0
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 2
  .line 255
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getWidth()I
    move-result v0
    return v0
.end method

.method public getOpacity()I
  .registers 2
    const/4 v0, -2
    return v0
.end method

.method public getSize()I
  .registers 2
  .line 151
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getSize()I
    move-result v0
    return v0
.end method

.method isRecycled()Z
  .registers 2
  .line 374
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRecycled:Z
    return v0
.end method

.method public isRunning()Z
  .registers 2
  .line 265
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRunning:Z
    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
  .registers 2
  .line 275
    invoke-super { p0, p1 }, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V
    const/4 p1, 1
  .line 276
    iput-boolean p1, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->applyGravity:Z
    return-void
.end method

.method public onFrameReady()V
  .registers 3
  .line 335
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->findCallback()Landroid/graphics/drawable/Drawable$Callback;
    move-result-object v0
    if-nez v0, :L0
  .line 336
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->stop()V
  .line 337
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->invalidateSelf()V
    return-void
  :L0
  .line 341
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->invalidateSelf()V
  .line 343
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getFrameIndex()I
    move-result v0
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getFrameCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-ne v0, v1, :L1
  .line 344
    iget v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->loopCount:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->loopCount:I
  :L1
  .line 347
    iget v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->maxLoopCount:I
    const/4 v1, -1
    if-eq v0, v1, :L2
    iget v1, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->loopCount:I
    if-lt v1, v0, :L2
  .line 348
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->notifyAnimationEndToListeners()V
  .line 349
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->stop()V
  :L2
    return-void
.end method

.method public recycle()V
  .registers 2
    const/4 v0, 1
  .line 368
    iput-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRecycled:Z
  .line 369
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->clear()V
    return-void
.end method

.method public registerAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
  .registers 3
    if-nez p1, :L0
    return-void
  :L0
  .line 410
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->animationCallbacks:Ljava/util/List;
    if-nez v0, :L1
  .line 411
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->animationCallbacks:Ljava/util/List;
  :L1
  .line 413
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->animationCallbacks:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public setAlpha(I)V
  .registers 3
  .line 296
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getPaint()Landroid/graphics/Paint;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .line 301
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getPaint()Landroid/graphics/Paint;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
    return-void
.end method

.method public setFrameTransformation(Lcom/bumptech/glide/load/Transformation;Landroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;",
      "Landroid/graphics/Bitmap;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 162
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->setFrameTransformation(Lcom/bumptech/glide/load/Transformation;Landroid/graphics/Bitmap;)V
    return-void
.end method

.method setIsRunning(Z)V
  .registers 2
  .line 270
    iput-boolean p1, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRunning:Z
    return-void
.end method

.method public setLoopCount(I)V
  .registers 3
    const/4 v0, -1
    if-gtz p1, :L1
    if-eq p1, v0, :L1
    if-nez p1, :L0
    goto :L1
  :L0
  .line 381
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Loop count must be greater than 0, or equal to GlideDrawable.LOOP_FOREVER, or equal to GlideDrawable.LOOP_INTRINSIC"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    if-nez p1, :L4
  .line 387
    iget-object p1, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object p1, p1, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->getLoopCount()I
    move-result p1
    if-nez p1, :L2
    goto :L3
  :L2
    move v0, p1
  :L3
  .line 389
    iput v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->maxLoopCount:I
    goto :L5
  :L4
  .line 391
    iput p1, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->maxLoopCount:I
  :L5
    return-void
.end method

.method public setVisible(ZZ)Z
  .registers 5
  .line 239
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRecycled:Z
    xor-int/lit8 v0, v0, 1
    const-string v1, "Cannot change the visibility of a recycled resource. Ensure that you unset the Drawable from your View before changing the View's visibility."
    invoke-static { v0, v1 }, Lcom/bumptech/glide/util/Preconditions;->checkArgument(ZLjava/lang/String;)V
  .line 244
    iput-boolean p1, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isVisible:Z
    if-nez p1, :L0
  .line 246
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->stopRunning()V
    goto :L1
  :L0
  .line 247
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isStarted:Z
    if-eqz v0, :L1
  .line 248
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->startRunning()V
  :L1
  .line 250
    invoke-super { p0, p1, p2 }, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z
    move-result p1
    return p1
.end method

.method public start()V
  .registers 2
    const/4 v0, 1
  .line 204
    iput-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isStarted:Z
  .line 205
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->resetLoopCount()V
  .line 206
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isVisible:Z
    if-eqz v0, :L0
  .line 207
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->startRunning()V
  :L0
    return-void
.end method

.method public startFromFirstFrame()V
  .registers 3
  .line 197
    iget-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isRunning:Z
    xor-int/lit8 v0, v0, 1
    const-string v1, "You cannot restart a currently running animation."
    invoke-static { v0, v1 }, Lcom/bumptech/glide/util/Preconditions;->checkArgument(ZLjava/lang/String;)V
  .line 198
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->state:Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;
    iget-object v0, v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable$GifState;->frameLoader:Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/gif/GifFrameLoader;->setNextStartFromFirstFrame()V
  .line 199
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->start()V
    return-void
.end method

.method public stop()V
  .registers 2
    const/4 v0, 0
  .line 213
    iput-boolean v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->isStarted:Z
  .line 214
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->stopRunning()V
    return-void
.end method

.method public unregisterAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)Z
  .registers 3
  .line 418
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->animationCallbacks:Ljava/util/List;
    if-eqz v0, :L1
    if-nez p1, :L0
    goto :L1
  :L0
  .line 421
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method
