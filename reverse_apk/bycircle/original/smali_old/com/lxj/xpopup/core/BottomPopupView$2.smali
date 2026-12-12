.class Lcom/lxj/xpopup/core/BottomPopupView$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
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
  .line 80
    iput-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$2;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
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
  .line 83
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$2;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz p1, :L1
  .line 84
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$2;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz p1, :L0
  .line 85
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$2;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$2;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    invoke-interface { p1, v0 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onClickOutside(Lcom/lxj/xpopup/core/BasePopupView;)V
  :L0
  .line 87
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$2;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;
    if-eqz p1, :L1
  .line 88
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$2;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BottomPopupView;->dismiss()V
  :L1
    return-void
.end method
