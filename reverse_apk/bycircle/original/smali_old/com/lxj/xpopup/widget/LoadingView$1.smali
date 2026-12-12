.class Lcom/lxj/xpopup/widget/LoadingView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LoadingView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/widget/LoadingView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/widget/LoadingView;

.method constructor <init>(Lcom/lxj/xpopup/widget/LoadingView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 88
    iput-object p1, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 91
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;
    iget v1, v0, Lcom/lxj/xpopup/widget/LoadingView;->time:I
    add-int/lit8 v1, v1, 1
    iput v1, v0, Lcom/lxj/xpopup/widget/LoadingView;->time:I
  .line 92
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredWidth()I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredHeight()I
    move-result v2
    const/4 v3, 0
    invoke-virtual { v0, v3, v3, v1, v2 }, Lcom/lxj/xpopup/widget/LoadingView;->postInvalidate(IIII)V
  .line 93
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;
    invoke-static { v0 }, Lcom/lxj/xpopup/widget/LoadingView;->access$000(Lcom/lxj/xpopup/widget/LoadingView;)Ljava/lang/Runnable;
    move-result-object v1
    const-wide/16 v2, 80
    invoke-virtual { v0, v1, v2, v3 }, Lcom/lxj/xpopup/widget/LoadingView;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method
