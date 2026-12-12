.class Lcom/lxj/xpopup/core/BasePopupView$6;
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
  .line 349
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 352
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Show:Lcom/lxj/xpopup/enums/PopupStatus;
    iput-object v1, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;
  .line 353
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;
    sget-object v1, Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V
  .line 354
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->onShow()V
  .line 355
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    instance-of v1, v0, Lcom/lxj/xpopup/impl/FullScreenPopupView;
    if-eqz v1, :L0
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->focusAndProcessBackPress()V
  :L0
  .line 356
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz v0, :L1
  .line 357
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-interface { v0, v1 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onShow(Lcom/lxj/xpopup/core/BasePopupView;)V
  :L1
  .line 359
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->getHostWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->getHostWindow()Landroid/view/Window;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getDecorViewInvisibleHeight(Landroid/view/Window;)I
    move-result v0
    if-lez v0, :L2
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z
    if-nez v0, :L2
  .line 360
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->getHostWindow()Landroid/view/Window;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getDecorViewInvisibleHeight(Landroid/view/Window;)I
    move-result v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->moveUpToKeyboard(ILcom/lxj/xpopup/core/BasePopupView;)V
  :L2
    return-void
.end method
