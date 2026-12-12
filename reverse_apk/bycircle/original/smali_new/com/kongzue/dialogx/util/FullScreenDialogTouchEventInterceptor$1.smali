.class Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "FullScreenDialogTouchEventInterceptor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->refresh(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;

.field final synthetic val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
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
  .line 45
    iput-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    iput-object p2, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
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
  .registers 11
  .line 48
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    const/4 v0, 0
    const/4 v1, 1
    if-eqz p1, :L14
    const/4 v2, 2
    const/4 v3, 0
    if-eq p1, v1, :L8
    if-eq p1, v2, :L0
    const/4 p2, 3
    if-eq p1, p2, :L8
    goto/16 :L15
  :L0
  .line 55
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    invoke-static { p1 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$100(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)Z
    move-result p1
    if-eqz p1, :L15
  .line 56
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result p1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    add-float/2addr p1, v2
    iget-object v2, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    invoke-static { v2 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$000(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)F
    move-result v2
    sub-float/2addr p1, v2
  .line 57
    iget-object v2, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz v2, :L5
    iget-object v2, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { v2 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->isCanScroll()Z
    move-result v2
    if-eqz v2, :L5
    cmpl-float v2, p1, v3
    if-lez v2, :L3
  .line 59
    iget-object v2, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { v2 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->getScrollDistance()I
    move-result v2
    if-nez v2, :L2
  .line 60
    iget-object p2, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    instance-of p2, p2, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz p2, :L1
  .line 61
    iget-object p2, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { p2, v1 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->lockScroll(Z)V
  :L1
  .line 63
    iget-object p2, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p2, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
    goto/16 :L15
  :L2
  .line 65
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result p2
    invoke-static { p1, p2 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$002(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;F)F
    goto/16 :L15
  :L3
  .line 68
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    instance-of p1, p1, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz p1, :L4
  .line 69
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { p1, v0 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->lockScroll(Z)V
  :L4
  .line 71
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p1, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
    goto/16 :L15
  :L5
    cmpg-float p2, p1, v3
    if-gez p2, :L6
    goto :L7
  :L6
    move v3, p1
  :L7
  .line 77
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p1, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
    goto/16 :L15
  :L8
  .line 83
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$102(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;Z)Z
  .line 84
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    invoke-static { p1 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$200(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)F
    move-result p1
    cmpl-float p1, p1, v3
    const-wide/16 v4, 300
    const-string/jumbo p2, "y"
    if-nez p1, :L11
  .line 85
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result p1
    sget v6, Lcom/kongzue/dialogx/DialogX;->touchSlideTriggerThreshold:I
    int-to-float v6, v6
    cmpg-float p1, p1, v6
    if-gez p1, :L9
  .line 86
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v6, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result v6
    new-array v2, v2, [F
    aput v6, v2, v0
    aput v3, v2, v1
    invoke-static { p1, p2, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 87
    invoke-virtual { p1, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 88
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
    goto/16 :L15
  :L9
  .line 89
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result p1
    iget-object v3, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget v3, v3, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkgEnterAimY:F
    sget v6, Lcom/kongzue/dialogx/DialogX;->touchSlideTriggerThreshold:I
    int-to-float v6, v6
    add-float/2addr v3, v6
    cmpl-float p1, p1, v3
    if-lez p1, :L10
  .line 90
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->preDismiss()V
    goto/16 :L15
  :L10
  .line 92
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v3, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result v3
    iget-object v6, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget v6, v6, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkgEnterAimY:F
    new-array v2, v2, [F
    aput v3, v2, v0
    aput v6, v2, v1
    invoke-static { p1, p2, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 93
    invoke-virtual { p1, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 94
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
    goto/16 :L15
  :L11
  .line 97
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result p1
    iget-object v6, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    invoke-static { v6 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$200(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)F
    move-result v6
    sget v7, Lcom/kongzue/dialogx/DialogX;->touchSlideTriggerThreshold:I
    int-to-float v7, v7
    sub-float/2addr v6, v7
    cmpg-float p1, p1, v6
    if-gez p1, :L12
  .line 98
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v6, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result v6
    new-array v2, v2, [F
    aput v6, v2, v0
    aput v3, v2, v1
    invoke-static { p1, p2, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 99
    invoke-virtual { p1, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 100
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
    goto :L15
  :L12
  .line 101
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result p1
    iget-object v3, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    invoke-static { v3 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$200(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)F
    move-result v3
    sget v6, Lcom/kongzue/dialogx/DialogX;->touchSlideTriggerThreshold:I
    int-to-float v6, v6
    add-float/2addr v3, v6
    cmpl-float p1, p1, v3
    if-lez p1, :L13
  .line 102
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->preDismiss()V
    goto :L15
  :L13
  .line 104
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v3, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result v3
    iget-object v6, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget v6, v6, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkgEnterAimY:F
    new-array v2, v2, [F
    aput v3, v2, v0
    aput v6, v2, v1
    invoke-static { p1, p2, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 105
    invoke-virtual { p1, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 106
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
    goto :L15
  :L14
  .line 50
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result p2
    invoke-static { p1, p2 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$002(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;F)F
  .line 51
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    invoke-static { p1, v1 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$102(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;Z)Z
  .line 52
    iget-object p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->this$0:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    iget-object p2, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;->val$impl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result p2
    invoke-static { p1, p2 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->access$202(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;F)F
  :L15
    return v0
.end method
