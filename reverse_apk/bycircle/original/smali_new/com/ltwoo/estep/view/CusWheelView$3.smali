.class Lcom/ltwoo/estep/view/CusWheelView$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CusWheelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/view/CusWheelView;->setSelection(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/view/CusWheelView;

.field final synthetic val$p:I

.method constructor <init>(Lcom/ltwoo/estep/view/CusWheelView;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$p"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 325
    iput-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView$3;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView$3;->val$p:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 328
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView$3;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelView$3;->val$p:I
    iget v2, v0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    mul-int/2addr v1, v2
    const/4 v2, 0
    invoke-virtual { v0, v2, v1 }, Lcom/ltwoo/estep/view/CusWheelView;->smoothScrollTo(II)V
  .line 329
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView$3;->this$0:Lcom/ltwoo/estep/view/CusWheelView;
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelView$3;->val$p:I
    iget v2, v0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    mul-int/2addr v1, v2
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/view/CusWheelView;->\u002d$$Nest$mrefreshItemView(Lcom/ltwoo/estep/view/CusWheelView;I)V
    return-void
.end method
