.class Lcom/lxj/xpopup/widget/SmartDragLayout$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SmartDragLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/widget/SmartDragLayout;->close()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;

.method constructor <init>(Lcom/lxj/xpopup/widget/SmartDragLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 219
    iput-object p1, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$2;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 222
    iget-object v0, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$2;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/SmartDragLayout;->scroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
  .line 223
    iget-object v0, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$2;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;
    iget v1, v0, Lcom/lxj/xpopup/widget/SmartDragLayout;->minY:I
    iget-object v2, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$2;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->getScrollY()I
    move-result v2
    sub-int/2addr v1, v2
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->access$000(Lcom/lxj/xpopup/widget/SmartDragLayout;IZ)V
  .line 224
    iget-object v0, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$2;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;
    sget-object v1, Lcom/lxj/xpopup/enums/LayoutStatus;->Closing:Lcom/lxj/xpopup/enums/LayoutStatus;
    iput-object v1, v0, Lcom/lxj/xpopup/widget/SmartDragLayout;->status:Lcom/lxj/xpopup/enums/LayoutStatus;
    return-void
.end method
