.class Lcom/lxj/xpopup/core/BasePopupView$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BasePopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/BasePopupView;->smartDismiss()V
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
  .line 672
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$7;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 675
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$7;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BasePopupView;->getAnimationDuration()I
    move-result v1
    add-int/lit8 v1, v1, 50
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Lcom/lxj/xpopup/core/BasePopupView;->delayDismiss(J)V
    return-void
.end method
