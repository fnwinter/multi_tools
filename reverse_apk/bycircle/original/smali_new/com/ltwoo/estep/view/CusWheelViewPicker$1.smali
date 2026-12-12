.class Lcom/ltwoo/estep/view/CusWheelViewPicker$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CusWheelViewPicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/view/CusWheelViewPicker;->init(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;

.method constructor <init>(Lcom/ltwoo/estep/view/CusWheelViewPicker;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 106
    iput-object p1, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 109
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->getScrollY()I
    move-result v0
  .line 110
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v1, v1, Lcom/ltwoo/estep/view/CusWheelViewPicker;->initialY:I
    sub-int/2addr v1, v0
    if-nez v1, :L2
  .line 111
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v0, v0, Lcom/ltwoo/estep/view/CusWheelViewPicker;->initialY:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v1, v1, Lcom/ltwoo/estep/view/CusWheelViewPicker;->itemHeight:I
    rem-int/2addr v0, v1
  .line 112
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v1, v1, Lcom/ltwoo/estep/view/CusWheelViewPicker;->initialY:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v2, v2, Lcom/ltwoo/estep/view/CusWheelViewPicker;->itemHeight:I
    div-int/2addr v1, v2
    if-nez v0, :L0
  .line 114
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v2, v0, Lcom/ltwoo/estep/view/CusWheelViewPicker;->offset:I
    add-int/2addr v1, v2
    iput v1, v0, Lcom/ltwoo/estep/view/CusWheelViewPicker;->selectedIndex:I
  .line 116
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->\u002d$$Nest$monSelectedCallBack(Lcom/ltwoo/estep/view/CusWheelViewPicker;)V
    return-void
  :L0
  .line 118
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v2, v2, Lcom/ltwoo/estep/view/CusWheelViewPicker;->itemHeight:I
    div-int/lit8 v2, v2, 2
    if-le v0, v2, :L1
  .line 119
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    new-instance v3, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;
    invoke-direct { v3, p0, v0, v1 }, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;-><init>(Lcom/ltwoo/estep/view/CusWheelViewPicker$1;II)V
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->post(Ljava/lang/Runnable;)Z
    return-void
  :L1
  .line 128
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    new-instance v3, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$2;
    invoke-direct { v3, p0, v0, v1 }, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$2;-><init>(Lcom/ltwoo/estep/view/CusWheelViewPicker$1;II)V
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->post(Ljava/lang/Runnable;)Z
    return-void
  :L2
  .line 139
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->getScrollY()I
    move-result v1
    iput v1, v0, Lcom/ltwoo/estep/view/CusWheelViewPicker;->initialY:I
  .line 140
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget-object v1, v0, Lcom/ltwoo/estep/view/CusWheelViewPicker;->scrollerTask:Ljava/lang/Runnable;
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v2, v2, Lcom/ltwoo/estep/view/CusWheelViewPicker;->newCheck:I
    int-to-long v2, v2
    invoke-virtual { v0, v1, v2, v3 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method
