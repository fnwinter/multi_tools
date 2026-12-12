.class Lcom/ltwoo/estep/view/CusWheelView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CusWheelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/view/CusWheelView;->init(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/view/CusWheelView;

.method constructor <init>(Lcom/ltwoo/estep/view/CusWheelView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 105
    iput-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 108
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/CusWheelView;->getScrollY()I
    move-result v0
  .line 109
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v1, v1, Lcom/ltwoo/estep/view/CusWheelView;->initialY:I
    sub-int/2addr v1, v0
    if-nez v1, :L2
  .line 110
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v0, v0, Lcom/ltwoo/estep/view/CusWheelView;->initialY:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v1, v1, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    rem-int/2addr v0, v1
  .line 111
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v1, v1, Lcom/ltwoo/estep/view/CusWheelView;->initialY:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v2, v2, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    div-int/2addr v1, v2
    if-nez v0, :L0
  .line 113
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v2, v0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
    add-int/2addr v1, v2
    iput v1, v0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
  .line 115
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/CusWheelView;->\u002d$$Nest$monSelectedCallBack(Lcom/ltwoo/estep/view/CusWheelView;)V
    return-void
  :L0
  .line 117
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v2, v2, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    div-int/lit8 v2, v2, 2
    if-le v0, v2, :L1
  .line 118
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    new-instance v3, Lcom/ltwoo/estep/view/CusWheelView$1$1;
    invoke-direct { v3, p0, v0, v1 }, Lcom/ltwoo/estep/view/CusWheelView$1$1;-><init>(Lcom/ltwoo/estep/view/CusWheelView$1;II)V
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/view/CusWheelView;->post(Ljava/lang/Runnable;)Z
    return-void
  :L1
  .line 127
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    new-instance v3, Lcom/ltwoo/estep/view/CusWheelView$1$2;
    invoke-direct { v3, p0, v0, v1 }, Lcom/ltwoo/estep/view/CusWheelView$1$2;-><init>(Lcom/ltwoo/estep/view/CusWheelView$1;II)V
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/view/CusWheelView;->post(Ljava/lang/Runnable;)Z
    return-void
  :L2
  .line 138
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/CusWheelView;->getScrollY()I
    move-result v1
    iput v1, v0, Lcom/ltwoo/estep/view/CusWheelView;->initialY:I
  .line 139
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget-object v1, v0, Lcom/ltwoo/estep/view/CusWheelView;->scrollerTask:Ljava/lang/Runnable;
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelView$1;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v2, v2, Lcom/ltwoo/estep/view/CusWheelView;->newCheck:I
    int-to-long v2, v2
    invoke-virtual { v0, v1, v2, v3 }, Lcom/ltwoo/estep/view/CusWheelView;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method
