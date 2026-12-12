.class Lcom/yalantis/ucrop/view/TransformImageView$2;
.super Ljava/lang/Object;
.implements Lcom/yalantis/ucrop/callback/BitmapLoadCallback;
.source "TransformImageView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/yalantis/ucrop/view/TransformImageView;->useDefaultLoaderCrop(Landroid/net/Uri;Landroid/net/Uri;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/yalantis/ucrop/view/TransformImageView;

.method constructor <init>(Lcom/yalantis/ucrop/view/TransformImageView;)V
  .registers 2
  .line 192
    iput-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView$2;->this$0:Lcom/yalantis/ucrop/view/TransformImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onBitmapLoaded(Landroid/graphics/Bitmap;Lcom/yalantis/ucrop/model/ExifInfo;Landroid/net/Uri;Landroid/net/Uri;)V
  .registers 6
  .line 196
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView$2;->this$0:Lcom/yalantis/ucrop/view/TransformImageView;
    invoke-virtual { v0, p1, p2, p3, p4 }, Lcom/yalantis/ucrop/view/TransformImageView;->setBitmapLoadedResult(Landroid/graphics/Bitmap;Lcom/yalantis/ucrop/model/ExifInfo;Landroid/net/Uri;Landroid/net/Uri;)V
    return-void
.end method

.method public onFailure(Ljava/lang/Exception;)V
  .registers 4
  .line 201
    const-string v0, "TransformImageView"
    const-string v1, "onFailure: setImageUri"
    invoke-static { v0, v1, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 202
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView$2;->this$0:Lcom/yalantis/ucrop/view/TransformImageView;
    iget-object v0, v0, Lcom/yalantis/ucrop/view/TransformImageView;->mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    if-eqz v0, :L0
  .line 203
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView$2;->this$0:Lcom/yalantis/ucrop/view/TransformImageView;
    iget-object v0, v0, Lcom/yalantis/ucrop/view/TransformImageView;->mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    invoke-interface { v0, p1 }, Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;->onLoadFailure(Ljava/lang/Exception;)V
  :L0
    return-void
.end method
