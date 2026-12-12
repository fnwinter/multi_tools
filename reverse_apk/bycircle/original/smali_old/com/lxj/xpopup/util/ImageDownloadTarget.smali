.class public abstract Lcom/lxj/xpopup/util/ImageDownloadTarget;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/target/Target;
.source "ImageDownloadTarget.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/request/target/Target<",
    "Ljava/io/File;",
    ">;"
  }
.end annotation

.field private final height:I

.field private request:Lcom/bumptech/glide/request/Request;

.field private final width:I

.method protected constructor <init>()V
  .registers 2
    const/high16 v0, -32768
  .line 46
    invoke-direct { p0, v0, v0 }, Lcom/lxj/xpopup/util/ImageDownloadTarget;-><init>(II)V
    return-void
.end method

.method private constructor <init>(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "width",
      "height"
    }
  .end annotation
  .registers 3
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 50
    iput p1, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->width:I
  .line 51
    iput p2, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->height:I
    return-void
.end method

.method public getRequest()Lcom/bumptech/glide/request/Request;
  .registers 2
  .line 99
    iget-object v0, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->request:Lcom/bumptech/glide/request/Request;
    return-object v0
.end method

.method public final getSize(Lcom/bumptech/glide/request/target/SizeReadyCallback;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cb"
    }
  .end annotation
  .registers 4
  .line 77
    iget v0, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->width:I
    iget v1, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->height:I
    invoke-static { v0, v1 }, Lcom/bumptech/glide/util/Util;->isValidDimensions(II)Z
    move-result v0
    if-eqz v0, :L0
  .line 83
    iget v0, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->width:I
    iget v1, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->height:I
    invoke-interface { p1, v0, v1 }, Lcom/bumptech/glide/request/target/SizeReadyCallback;->onSizeReady(II)V
    return-void
  :L0
  .line 78
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Width and height must both be > 0 or Target#SIZE_ORIGINAL, but given width: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->width:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " and height: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->height:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", either provide dimensions in the constructor or call override()"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public onDestroy()V
  .registers 1
    return-void
.end method

.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "placeholder"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onLoadFailed(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "errorDrawable"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onLoadStarted(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "placeholder"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onResourceReady(Ljava/io/File;Lcom/bumptech/glide/request/transition/Transition;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "resource",
      "transition"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Lcom/bumptech/glide/request/transition/Transition<",
      "-",
      "Ljava/io/File;",
      ">;)V"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "resource",
      "transition"
    }
  .end annotation
  .registers 3
  .line 38
    check-cast p1, Ljava/io/File;
    invoke-virtual { p0, p1, p2 }, Lcom/lxj/xpopup/util/ImageDownloadTarget;->onResourceReady(Ljava/io/File;Lcom/bumptech/glide/request/transition/Transition;)V
    return-void
.end method

.method public onStart()V
  .registers 1
    return-void
.end method

.method public onStop()V
  .registers 1
    return-void
.end method

.method public removeCallback(Lcom/bumptech/glide/request/target/SizeReadyCallback;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cb"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public setRequest(Lcom/bumptech/glide/request/Request;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "request"
    }
  .end annotation
  .registers 2
  .line 93
    iput-object p1, p0, Lcom/lxj/xpopup/util/ImageDownloadTarget;->request:Lcom/bumptech/glide/request/Request;
    return-void
.end method
