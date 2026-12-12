.class Lcom/lxj/xpopup/core/BasePopupView$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BasePopupView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;

.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 703
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 706
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;
    iput-object v1, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;
  .line 707
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;
    sget-object v1, Landroidx/lifecycle/Lifecycle$Event;->ON_STOP:Landroidx/lifecycle/Lifecycle$Event;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V
  .line 708
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 709
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    instance-of v1, v0, Lcom/lxj/xpopup/impl/PartShadowPopupView;
    if-eqz v1, :L1
  .line 710
    invoke-static { v0 }, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V
  :L1
  .line 711
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->onDismiss()V
    const/4 v0, 0
  .line 712
    sput-object v0, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
  .line 713
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz v1, :L2
  .line 714
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-interface { v1, v2 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V
  :L2
  .line 716
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;
    if-eqz v1, :L3
  .line 717
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;
    invoke-interface { v1 }, Ljava/lang/Runnable;->run()V
  .line 718
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iput-object v0, v1, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;
  :L3
  .line 720
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isViewMode:Z
    if-eqz v0, :L4
  .line 722
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->getWindowDecorView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L4
  .line 723
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->getWindowDecorView()Landroid/view/View;
    move-result-object v0
    const v1, 16908290
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L4
    const/4 v1, 1
  .line 725
    invoke-virtual { v0, v1 }, Landroid/view/View;->setFocusable(Z)V
  .line 726
    invoke-virtual { v0, v1 }, Landroid/view/View;->setFocusableInTouchMode(Z)V
  :L4
  .line 731
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$9;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-static { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->access$100(Lcom/lxj/xpopup/core/BasePopupView;)V
    return-void
.end method
