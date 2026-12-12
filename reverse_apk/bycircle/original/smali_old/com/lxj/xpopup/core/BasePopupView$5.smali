.class Lcom/lxj/xpopup/core/BasePopupView$5;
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
  .line 278
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 281
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->getHostWindow()Landroid/view/Window;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 282
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz v0, :L1
  .line 283
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-interface { v0, v1 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->beforeShow(Lcom/lxj/xpopup/core/BasePopupView;)V
  :L1
  .line 284
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->beforeShow()V
  .line 285
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;
    sget-object v1, Landroidx/lifecycle/Lifecycle$Event;->ON_START:Landroidx/lifecycle/Lifecycle$Event;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V
  .line 286
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    instance-of v1, v0, Lcom/lxj/xpopup/impl/FullScreenPopupView;
    if-nez v1, :L2
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->focusAndProcessBackPress()V
  :L2
  .line 289
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    instance-of v1, v0, Lcom/lxj/xpopup/core/AttachPopupView;
    if-nez v1, :L3
    instance-of v1, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    if-nez v1, :L3
    instance-of v1, v0, Lcom/lxj/xpopup/core/PositionPopupView;
    if-nez v1, :L3
    instance-of v1, v0, Lcom/lxj/xpopup/impl/PartShadowPopupView;
    if-nez v1, :L3
  .line 292
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->initAnimator()V
  .line 294
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->doShowAnimation()V
  .line 296
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShow()V
  :L3
    return-void
.end method
