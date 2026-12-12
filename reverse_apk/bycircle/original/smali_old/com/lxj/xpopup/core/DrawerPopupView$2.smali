.class Lcom/lxj/xpopup/core/DrawerPopupView$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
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
  .line 101
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 3
  .line 104
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz p1, :L1
  .line 105
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz p1, :L0
  .line 106
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-interface { p1, v0 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onClickOutside(Lcom/lxj/xpopup/core/BasePopupView;)V
  :L0
  .line 108
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L1
  .line 109
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/DrawerPopupView;->dismiss()V
  :L1
    return-void
.end method
