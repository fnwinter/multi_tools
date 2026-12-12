.class Lcom/yalantis/ucrop/UCropActivity$1;
.super Ljava/lang/Object;
.implements Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
.source "UCropActivity.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/yalantis/ucrop/UCropActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/yalantis/ucrop/UCropActivity;

.method constructor <init>(Lcom/yalantis/ucrop/UCropActivity;)V
  .registers 2
  .line 407
    iput-object p1, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLoadComplete()V
  .registers 4
  .line 420
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropActivity;->access$200(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/UCropView;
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
  .line 421
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropActivity;->access$300(Lcom/yalantis/ucrop/UCropActivity;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setClickable(Z)V
  .line 422
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/UCropActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v2, "com.yalantis.ucrop.ForbidCropGifWebp"
    invoke-virtual { v0, v2, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L1
  .line 423
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/UCropActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v2, "com.yalantis.ucrop.InputUri"
    invoke-virtual { v0, v2 }, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v0
    check-cast v0, Landroid/net/Uri;
  .line 424
    iget-object v2, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v2, v0 }, Lcom/yalantis/ucrop/util/FileUtils;->getMimeTypeFromMediaContentUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
  .line 425
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/FileUtils;->isGif(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :L0
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/FileUtils;->isWebp(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 426
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropActivity;->access$300(Lcom/yalantis/ucrop/UCropActivity;)Landroid/view/View;
    move-result-object v0
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Landroid/view/View;->setClickable(Z)V
  :L1
  .line 429
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0, v1 }, Lcom/yalantis/ucrop/UCropActivity;->access$402(Lcom/yalantis/ucrop/UCropActivity;Z)Z
  .line 430
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/UCropActivity;->supportInvalidateOptionsMenu()V
    return-void
.end method

.method public onLoadFailure(Ljava/lang/Exception;)V
  .registers 3
  .line 435
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-virtual { v0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setResultError(Ljava/lang/Throwable;)V
  .line 436
    iget-object p1, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-virtual { p1 }, Lcom/yalantis/ucrop/UCropActivity;->finish()V
    return-void
.end method

.method public onRotate(F)V
  .registers 3
  .line 410
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->access$000(Lcom/yalantis/ucrop/UCropActivity;F)V
    return-void
.end method

.method public onScale(F)V
  .registers 3
  .line 415
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$1;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->access$100(Lcom/yalantis/ucrop/UCropActivity;F)V
    return-void
.end method
