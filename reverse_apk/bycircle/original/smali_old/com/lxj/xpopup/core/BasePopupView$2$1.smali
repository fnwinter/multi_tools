.class Lcom/lxj/xpopup/core/BasePopupView$2$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BasePopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/BasePopupView$2;->onSoftInputChanged(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/lxj/xpopup/core/BasePopupView$2;

.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView$2;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 158
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 161
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$2;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->moveDown(Lcom/lxj/xpopup/core/BasePopupView;)V
    return-void
.end method
