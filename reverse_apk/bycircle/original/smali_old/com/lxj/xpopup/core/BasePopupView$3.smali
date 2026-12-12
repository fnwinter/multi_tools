.class Lcom/lxj/xpopup/core/BasePopupView$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BasePopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/BasePopupView;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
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
  .line 229
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 232
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->doMeasure()V
    return-void
.end method
