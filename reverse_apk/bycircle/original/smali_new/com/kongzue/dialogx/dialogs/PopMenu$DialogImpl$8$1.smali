.class Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;
.super Landroid/view/animation/Animation;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->doShowAnim(Lcom/kongzue/dialogx/dialogs/PopMenu;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;

.field final synthetic val$targetHeight:I

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$2",
      "val$targetHeight"
    }
  .end annotation
  .registers 3
  .line 575
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->val$targetHeight:I
    invoke-direct { p0 }, Landroid/view/animation/Animation;-><init>()V
    return-void
.end method

.method protected applyTransformation(FLandroid/view/animation/Transformation;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "interpolatedTime",
      "t"
    }
  .end annotation
  .registers 6
    const/high16 p2, 16256
    cmpl-float p2, p1, p2
    if-nez p2, :L0
    const/4 p1, -2
    goto :L1
  :L0
  .line 578
    iget p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->val$targetHeight:I
    int-to-float p2, p2
    mul-float/2addr p2, p1
    float-to-int p1, p2
  :L1
  .line 579
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 580
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getWidth()I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
    goto :L3
  :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getWidth()I
    move-result v0
  :L3
    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 581
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result p2
    int-to-float p1, p1
    add-float/2addr p2, p1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getSafeHeight()F
    move-result v0
    cmpl-float p2, p2, v0
    if-lez p2, :L4
  .line 582
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getSafeHeight()F
    move-result v0
    sub-float/2addr v0, p1
    invoke-virtual { p2, v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
  :L4
  .line 585
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-boolean p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    if-nez p1, :L9
  .line 586
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getX()F
    move-result p1
  .line 587
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result p2
    const/4 v0, 0
    cmpg-float v1, p1, v0
    if-gez v1, :L5
    move p1, v0
  :L5
  .line 591
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v1, p1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getWidth()I
    move-result v2
    int-to-float v2, v2
    cmpl-float v1, v1, v2
    if-lez v1, :L6
  .line 592
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getWidth()I
    move-result p1
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v1
    sub-int/2addr p1, v1
    int-to-float p1, p1
  :L6
    cmpg-float v1, p2, v0
    if-gez v1, :L7
    move p2, v0
  :L7
  .line 597
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v0
    int-to-float v0, v0
    add-float/2addr v0, p2
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result v1
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-lez v0, :L8
  .line 598
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result p2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v0
    sub-int/2addr p2, v0
    int-to-float p2, p2
  :L8
  .line 600
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setX(F)V
  .line 601
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
  :L9
  .line 604
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->requestLayout()V
    return-void
.end method

.method public willChangeBounds()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
