.class Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnKeyListener;
.source "BasePopupView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "BackPressListener"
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
  .line 467
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "v",
      "keyCode",
      "event"
    }
  .end annotation
  .registers 4
  .line 470
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { p1, p2, p3 }, Lcom/lxj/xpopup/core/BasePopupView;->processKeyEvent(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method
