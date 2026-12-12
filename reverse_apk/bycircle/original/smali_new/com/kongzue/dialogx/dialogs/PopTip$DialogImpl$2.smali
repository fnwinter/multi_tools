.class Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$2;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;
.source "PopTip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 521
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onChange(Landroid/graphics/Rect;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "unsafeRect"
    }
  .end annotation
  .registers 5
  .line 524
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->TOP:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    if-ne v0, v1, :L0
  .line 525
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    iget p1, p1, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v2, 1
    aget v1, v1, v2
    add-int/2addr p1, v1
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/widget/LinearLayout;->setY(F)V
    return-void
  :L0
  .line 526
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->TOP_INSIDE:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    if-ne v0, v1, :L1
  .line 527
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    iget p1, p1, Landroid/graphics/Rect;->top:I
    const/4 v1, 0
    invoke-virtual { v0, v1, p1, v1, v1 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  :L1
    return-void
.end method
