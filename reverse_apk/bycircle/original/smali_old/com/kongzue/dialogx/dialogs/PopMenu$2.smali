.class Lcom/kongzue/dialogx/dialogs/PopMenu$2;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 239
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPreDraw()Z
  .registers 8
  .line 242
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    const/4 v1, 1
    if-eqz v0, :L2
  .line 243
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v2, 2
    new-array v2, v2, [I
    iput-object v2, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 244
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
    invoke-virtual { v0, v2 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 246
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
  .line 247
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v2
  .line 249
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
    const/4 v4, 0
    aget v3, v3, v4
  .line 250
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
    aget v5, v5, v1
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-boolean v6, v6, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    if-eqz v6, :L0
    move v2, v4
  :L0
    add-int/2addr v5, v2
  .line 252
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v2
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v2
    int-to-float v3, v3
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setX(F)V
  .line 253
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v2
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v2
    int-to-float v3, v5
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
    if-eqz v0, :L1
  .line 255
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v2
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v2
    if-eq v2, v0, :L1
  .line 256
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v3, -2
    invoke-direct { v2, v0, v3 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 257
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v0
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 260
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  :L2
    return v1
.end method
