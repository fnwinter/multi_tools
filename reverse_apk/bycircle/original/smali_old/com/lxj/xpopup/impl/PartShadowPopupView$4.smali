.class Lcom/lxj/xpopup/impl/PartShadowPopupView$4;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/interfaces/OnClickOutsideListener;
.source "PartShadowPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/PartShadowPopupView;->doAttach()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

.method constructor <init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 129
    iput-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$4;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClickOutside()V
  .registers 2
  .line 132
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$4;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$4;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/impl/PartShadowPopupView;->dismiss()V
  :L0
    return-void
.end method
