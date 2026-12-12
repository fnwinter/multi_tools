.class Lcom/lxj/xpopup/core/BottomPopupView$1;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/widget/SmartDragLayout$OnCloseListener;
.source "BottomPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/BottomPopupView;->initPopupContent()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/BottomPopupView;

.method constructor <init>(Lcom/lxj/xpopup/core/BottomPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 61
    iput-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClose()V
  .registers 3
  .line 64
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BottomPopupView;->beforeDismiss()V
  .line 65
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    invoke-interface { v0, v1 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->beforeDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V
  :L0
  .line 66
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BottomPopupView;->doAfterDismiss()V
    return-void
.end method

.method public onDrag(IFZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "value",
      "percent",
      "isScrollUp"
    }
  .end annotation
  .registers 6
  .line 71
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 72
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    invoke-interface { v0, v1, p1, p2, p3 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onDrag(Lcom/lxj/xpopup/core/BasePopupView;IFZ)V
  :L1
  .line 73
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->hasBlurBg:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-nez p1, :L2
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object p3, p1, Lcom/lxj/xpopup/core/BottomPopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;
    invoke-virtual { p3, p2 }, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->calculateBgColor(F)I
    move-result p2
    invoke-virtual { p1, p2 }, Lcom/lxj/xpopup/core/BottomPopupView;->setBackgroundColor(I)V
  :L2
    return-void
.end method

.method public onOpen()V
  .registers 1
    return-void
.end method
