.class Lcom/lxj/xpopup/core/DrawerPopupView$1;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;
.source "DrawerPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/DrawerPopupView;->initPopupContent()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

.method constructor <init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 78
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClose()V
  .registers 3
  .line 81
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->beforeDismiss()V
  .line 82
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-interface { v0, v1 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->beforeDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V
  :L0
  .line 83
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->doAfterDismiss()V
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
      "x",
      "fraction",
      "isToLeft"
    }
  .end annotation
  .registers 6
  .line 89
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 90
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-interface { v0, v1, p1, p2, p3 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onDrag(Lcom/lxj/xpopup/core/BasePopupView;IFZ)V
  :L1
  .line 92
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iput p2, p1, Lcom/lxj/xpopup/core/DrawerPopupView;->mFraction:F
  .line 93
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/DrawerPopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;
    invoke-virtual { p1, p2 }, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->applyColorValue(F)V
  :L2
  .line 94
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/DrawerPopupView;->postInvalidate()V
    return-void
.end method

.method public onOpen()V
  .registers 1
    return-void
.end method
