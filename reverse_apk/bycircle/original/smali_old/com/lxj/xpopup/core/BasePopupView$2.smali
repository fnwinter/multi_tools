.class Lcom/lxj/xpopup/core/BasePopupView$2;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;
.source "BasePopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/BasePopupView;->attachToHost()V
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
  .line 150
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSoftInputChanged(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "height"
    }
  .end annotation
  .registers 4
  .line 153
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/core/BasePopupView;->onKeyboardHeightChange(I)V
  .line 154
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    if-eqz v0, :L0
  .line 155
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-interface { v0, v1, p1 }, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onKeyBoardStateChanged(Lcom/lxj/xpopup/core/BasePopupView;I)V
  :L0
    if-nez p1, :L1
  .line 158
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    new-instance v0, Lcom/lxj/xpopup/core/BasePopupView$2$1;
    invoke-direct { v0, p0 }, Lcom/lxj/xpopup/core/BasePopupView$2$1;-><init>(Lcom/lxj/xpopup/core/BasePopupView$2;)V
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/core/BasePopupView;->post(Ljava/lang/Runnable;)Z
  .line 164
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    const/4 v0, 0
    iput-boolean v0, p1, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z
    goto :L3
  :L1
  .line 167
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    instance-of v1, v0, Lcom/lxj/xpopup/impl/PartShadowPopupView;
    if-eqz v1, :L2
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Showing:Lcom/lxj/xpopup/enums/PopupStatus;
    if-ne v0, v1, :L2
    return-void
  :L2
  .line 170
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-static { p1, v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->moveUpToKeyboard(ILcom/lxj/xpopup/core/BasePopupView;)V
  .line 171
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    const/4 v0, 1
    iput-boolean v0, p1, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z
  :L3
    return-void
.end method
