.class Lcom/yalantis/ucrop/UCropActivity$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "UCropActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/yalantis/ucrop/UCropActivity;->setupAspectRatioWidget(Landroid/content/Intent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/yalantis/ucrop/UCropActivity;

.method constructor <init>(Lcom/yalantis/ucrop/UCropActivity;)V
  .registers 2
  .line 508
    iput-object p1, p0, Lcom/yalantis/ucrop/UCropActivity$2;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 6
  .line 511
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$2;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v0
    move-object v1, p1
    check-cast v1, Landroid/view/ViewGroup;
    const/4 v2, 0
  .line 512
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/yalantis/ucrop/view/widget/AspectRatioTextView;
    invoke-virtual { p1 }, Landroid/view/View;->isSelected()Z
    move-result v3
    invoke-virtual { v1, v3 }, Lcom/yalantis/ucrop/view/widget/AspectRatioTextView;->getAspectRatio(Z)F
    move-result v1
  .line 511
    invoke-virtual { v0, v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setTargetAspectRatio(F)V
  .line 513
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$2;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setImageToWrapCropBounds()V
  .line 514
    invoke-virtual { p1 }, Landroid/view/View;->isSelected()Z
    move-result v0
    if-nez v0, :L3
  .line 515
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$2;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropActivity;->access$600(Lcom/yalantis/ucrop/UCropActivity;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    if-ne v1, p1, :L1
    const/4 v3, 1
    goto :L2
  :L1
    move v3, v2
  :L2
  .line 516
    invoke-virtual { v1, v3 }, Landroid/view/ViewGroup;->setSelected(Z)V
    goto :L0
  :L3
    return-void
.end method
