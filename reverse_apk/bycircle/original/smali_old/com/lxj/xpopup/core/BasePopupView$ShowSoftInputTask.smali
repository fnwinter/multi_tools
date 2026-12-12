.class Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BasePopupView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "ShowSoftInputTask"
.end annotation

.field focusView:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "focusView"
    }
  .end annotation
  .registers 2
  .line 443
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 444
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->focusView:Landroid/view/View;
    return-void
.end method

.method public run()V
  .registers 2
  .line 449
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->focusView:Landroid/view/View;
    if-eqz v0, :L0
  .line 450
    invoke-static { v0 }, Lcom/lxj/xpopup/util/KeyboardUtils;->showSoftInput(Landroid/view/View;)V
  :L0
    return-void
.end method
