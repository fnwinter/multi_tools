.class Lcom/lxj/xpopup/core/PositionPopupView$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PositionPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/PositionPopupView;->doMeasure()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/PositionPopupView;

.method constructor <init>(Lcom/lxj/xpopup/core/PositionPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 62
    iput-object p1, p0, Lcom/lxj/xpopup/core/PositionPopupView$3;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 65
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$3;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;
    invoke-static { v0 }, Lcom/lxj/xpopup/core/PositionPopupView;->access$000(Lcom/lxj/xpopup/core/PositionPopupView;)V
    return-void
.end method
