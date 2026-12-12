.class Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "BottomDialogTouchEventInterceptor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->refresh(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;

.field final synthetic val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$impl"
    }
  .end annotation
  .registers 3
  .line 61
    iput-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    iput-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "v",
      "event"
    }
  .end annotation
  .registers 10
  .line 65
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    const/4 v0, 0
    const/4 v1, 1
    if-eqz p1, :L11
    const/4 v2, 2
    if-eq p1, v1, :L7
    if-eq p1, v2, :L0
    const/4 p2, 3
    if-eq p1, p2, :L7
    goto/16 :L12
  :L0
  .line 72
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-static { p1 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$100(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)Z
    move-result p1
    if-eqz p1, :L12
  .line 73
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getY()F
    move-result p1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    add-float/2addr p1, v2
    iget-object v2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-static { v2 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$000(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)F
    move-result v2
    sub-float/2addr p1, v2
  .line 74
    iget-object v2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { v2 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->isCanScroll()Z
    move-result v2
    if-eqz v2, :L5
  .line 75
    iget-object v2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getUnsafePlace()Landroid/graphics/Rect;
    move-result-object v2
    iget v2, v2, Landroid/graphics/Rect;->top:I
    int-to-float v2, v2
    cmpl-float v2, p1, v2
    if-lez v2, :L3
  .line 76
    iget-object v2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { v2 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->getScrollDistance()I
    move-result v2
    if-nez v2, :L2
  .line 77
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    instance-of p2, p2, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz p2, :L1
  .line 78
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { p2, v1 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->lockScroll(Z)V
  :L1
  .line 80
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p2, p1 }, Landroid/widget/RelativeLayout;->setY(F)V
    goto/16 :L12
  :L2
  .line 82
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result p2
    invoke-static { p1, p2 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$002(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;F)F
    goto/16 :L12
  :L3
  .line 85
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    instance-of p1, p1, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz p1, :L4
  .line 86
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { p1, v0 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->lockScroll(Z)V
  :L4
  .line 88
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getUnsafePlace()Landroid/graphics/Rect;
    move-result-object p2
    iget p2, p2, Landroid/graphics/Rect;->top:I
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/widget/RelativeLayout;->setY(F)V
    goto/16 :L12
  :L5
  .line 91
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getUnsafePlace()Landroid/graphics/Rect;
    move-result-object p2
    iget p2, p2, Landroid/graphics/Rect;->top:I
    int-to-float p2, p2
    cmpl-float p2, p1, p2
    if-lez p2, :L6
  .line 92
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p2, p1 }, Landroid/widget/RelativeLayout;->setY(F)V
    return v1
  :L6
  .line 95
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getUnsafePlace()Landroid/graphics/Rect;
    move-result-object p2
    iget p2, p2, Landroid/graphics/Rect;->top:I
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/widget/RelativeLayout;->setY(F)V
    goto/16 :L12
  :L7
  .line 102
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { p2 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->getScrollDistance()I
    move-result p2
    int-to-float p2, p2
    invoke-static { p1, p2 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$302(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;F)F
  .line 103
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$102(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;Z)Z
  .line 104
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-static { p1 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$200(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)F
    move-result p1
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getUnsafePlace()Landroid/graphics/Rect;
    move-result-object p2
    iget p2, p2, Landroid/graphics/Rect;->top:I
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    const-wide/16 v3, 300
    const-string/jumbo p2, "y"
    if-nez p1, :L9
  .line 105
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getY()F
    move-result p1
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getUnsafePlace()Landroid/graphics/Rect;
    move-result-object v5
    iget v5, v5, Landroid/graphics/Rect;->top:I
    int-to-float v5, v5
    iget-object v6, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkgEnterAimY:F
    add-float/2addr v5, v6
    sget v6, Lcom/kongzue/dialogx/DialogX;->touchSlideTriggerThreshold:I
    int-to-float v6, v6
    add-float/2addr v5, v6
    cmpl-float p1, p1, v5
    if-lez p1, :L8
  .line 106
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->preDismiss()V
    goto/16 :L12
  :L8
  .line 107
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getY()F
    move-result p1
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-static { v5 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$200(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)F
    move-result v5
    cmpl-float p1, p1, v5
    if-eqz p1, :L12
  .line 108
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { v5 }, Landroid/widget/RelativeLayout;->getY()F
    move-result v5
    iget-object v6, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkgEnterAimY:F
    new-array v2, v2, [F
    aput v5, v2, v0
    aput v6, v2, v1
    invoke-static { p1, p2, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 110
    invoke-virtual { p1, v3, v4 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 111
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
    goto :L12
  :L9
  .line 114
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getY()F
    move-result p1
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-static { v5 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$200(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)F
    move-result v5
    sget v6, Lcom/kongzue/dialogx/DialogX;->touchSlideTriggerThreshold:I
    int-to-float v6, v6
    add-float/2addr v5, v6
    cmpl-float p1, p1, v5
    if-lez p1, :L10
  .line 115
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->preDismiss()V
    goto :L12
  :L10
  .line 116
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getY()F
    move-result p1
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-static { v5 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$200(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)F
    move-result v5
    cmpl-float p1, p1, v5
    if-eqz p1, :L12
  .line 117
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { v5 }, Landroid/widget/RelativeLayout;->getY()F
    move-result v5
    iget-object v6, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getUnsafePlace()Landroid/graphics/Rect;
    move-result-object v6
    iget v6, v6, Landroid/graphics/Rect;->top:I
    int-to-float v6, v6
    new-array v2, v2, [F
    aput v5, v2, v0
    aput v6, v2, v1
    invoke-static { p1, p2, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 118
    invoke-virtual { p1, v3, v4 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 119
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
    goto :L12
  :L11
  .line 67
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result p2
    invoke-static { p1, p2 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$002(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;F)F
  .line 68
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    invoke-static { p1, v1 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$102(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;Z)Z
  .line 69
    iget-object p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p2 }, Landroid/widget/RelativeLayout;->getY()F
    move-result p2
    invoke-static { p1, p2 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->access$202(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;F)F
  :L12
    return v0
.end method
