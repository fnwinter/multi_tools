.class Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CusWheelViewPicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/ltwoo/estep/view/CusWheelViewPicker$1;

.field final synthetic val$divided:I

.field final synthetic val$remainder:I

.method constructor <init>(Lcom/ltwoo/estep/view/CusWheelViewPicker$1;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112,
      4112
    }
    names = {
      "this$1",
      "val$remainder",
      "val$divided"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .line 119
    iput-object p1, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->this$1:Lcom/ltwoo/estep/view/CusWheelViewPicker$1;
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->val$remainder:I
    iput p3, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->val$divided:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 122
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->this$1:Lcom/ltwoo/estep/view/CusWheelViewPicker$1;
    iget-object v0, v0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->this$1:Lcom/ltwoo/estep/view/CusWheelViewPicker$1;
    iget-object v1, v1, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v1, v1, Lcom/ltwoo/estep/view/CusWheelViewPicker;->initialY:I
    iget v2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->val$remainder:I
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->this$1:Lcom/ltwoo/estep/view/CusWheelViewPicker$1;
    iget-object v2, v2, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v2, v2, Lcom/ltwoo/estep/view/CusWheelViewPicker;->itemHeight:I
    add-int/2addr v1, v2
    const/4 v2, 0
    invoke-virtual { v0, v2, v1 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->smoothScrollTo(II)V
  .line 123
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->this$1:Lcom/ltwoo/estep/view/CusWheelViewPicker$1;
    iget-object v0, v0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->val$divided:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->this$1:Lcom/ltwoo/estep/view/CusWheelViewPicker$1;
    iget-object v2, v2, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    iget v2, v2, Lcom/ltwoo/estep/view/CusWheelViewPicker;->offset:I
    add-int/2addr v1, v2
    add-int/lit8 v1, v1, 1
    iput v1, v0, Lcom/ltwoo/estep/view/CusWheelViewPicker;->selectedIndex:I
  .line 124
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1$1;->this$1:Lcom/ltwoo/estep/view/CusWheelViewPicker$1;
    iget-object v0, v0, Lcom/ltwoo/estep/view/CusWheelViewPicker$1;->this$0:Lcom/ltwoo/estep/view/CusWheelViewPicker;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/CusWheelViewPicker;->\u002d$$Nest$monSelectedCallBack(Lcom/ltwoo/estep/view/CusWheelViewPicker;)V
    return-void
.end method
