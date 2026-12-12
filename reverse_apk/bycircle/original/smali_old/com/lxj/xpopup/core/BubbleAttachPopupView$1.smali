.class Lcom/lxj/xpopup/core/BubbleAttachPopupView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BubbleAttachPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/BubbleAttachPopupView;->initPopupContent()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;

.method constructor <init>(Lcom/lxj/xpopup/core/BubbleAttachPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 59
    iput-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->doAttach()V
    return-void
.end method
