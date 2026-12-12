.class Lcom/yalantis/ucrop/UCropFragment$1;
.super Ljava/lang/Object;
.implements Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
.source "UCropFragment.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/yalantis/ucrop/UCropFragment;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/yalantis/ucrop/UCropFragment;

.method constructor <init>(Lcom/yalantis/ucrop/UCropFragment;)V
  .registers 2
  .line 302
    iput-object p1, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLoadComplete()V
  .registers 4
  .line 315
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropFragment;->access$200(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/UCropView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/UCropView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v1, 300
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 316
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropFragment;->access$300(Lcom/yalantis/ucrop/UCropFragment;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setClickable(Z)V
  .line 317
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropFragment;->access$400(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/UCropFragmentCallback;
    move-result-object v0
    invoke-interface { v0, v1 }, Lcom/yalantis/ucrop/UCropFragmentCallback;->loadingProgress(Z)V
  .line 318
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/UCropFragment;->getArguments()Landroid/os/Bundle;
    move-result-object v0
    const-string v2, "com.yalantis.ucrop.ForbidCropGifWebp"
    invoke-virtual { v0, v2, v1 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L1
  .line 319
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/UCropFragment;->getArguments()Landroid/os/Bundle;
    move-result-object v0
    const-string v1, "com.yalantis.ucrop.InputUri"
    invoke-virtual { v0, v1 }, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v0
    check-cast v0, Landroid/net/Uri;
  .line 320
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-virtual { v1 }, Lcom/yalantis/ucrop/UCropFragment;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1, v0 }, Lcom/yalantis/ucrop/util/FileUtils;->getMimeTypeFromMediaContentUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
  .line 321
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/FileUtils;->isGif(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L0
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/FileUtils;->isWebp(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 322
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropFragment;->access$300(Lcom/yalantis/ucrop/UCropFragment;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setClickable(Z)V
  :L1
    return-void
.end method

.method public onLoadFailure(Ljava/lang/Exception;)V
  .registers 4
  .line 329
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropFragment;->access$400(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/UCropFragmentCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-virtual { v1, p1 }, Lcom/yalantis/ucrop/UCropFragment;->getError(Ljava/lang/Throwable;)Lcom/yalantis/ucrop/UCropFragment$UCropResult;
    move-result-object p1
    invoke-interface { v0, p1 }, Lcom/yalantis/ucrop/UCropFragmentCallback;->onCropFinish(Lcom/yalantis/ucrop/UCropFragment$UCropResult;)V
    return-void
.end method

.method public onRotate(F)V
  .registers 3
  .line 305
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v0, p1 }, Lcom/yalantis/ucrop/UCropFragment;->access$000(Lcom/yalantis/ucrop/UCropFragment;F)V
    return-void
.end method

.method public onScale(F)V
  .registers 3
  .line 310
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$1;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v0, p1 }, Lcom/yalantis/ucrop/UCropFragment;->access$100(Lcom/yalantis/ucrop/UCropFragment;F)V
    return-void
.end method
