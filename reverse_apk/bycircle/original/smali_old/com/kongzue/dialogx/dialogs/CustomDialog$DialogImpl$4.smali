.class Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->refreshView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 253
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 11
  .line 256
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
    const/4 v1, 0
    aget v0, v0, v1
  .line 257
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
    const/4 v3, 1
    aget v2, v2, v3
  .line 259
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog;->alignViewGravity:I
    const/4 v5, -1
    if-eq v4, v5, :L11
  .line 260
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/16 v5, 16
    invoke-virtual { v4, v5 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isAlignBaseViewGravity(I)Z
    move-result v4
    const/4 v5, 2
    if-eqz v4, :L0
  .line 261
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    div-int/2addr v4, v5
    add-int/2addr v4, v2
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v6
    div-int/2addr v6, v5
    sub-int/2addr v4, v6
    goto :L1
  :L0
    move v4, v1
  :L1
  .line 263
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v6, v3 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isAlignBaseViewGravity(I)Z
    move-result v6
    if-eqz v6, :L2
  .line 264
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    invoke-virtual { v6 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
    div-int/2addr v6, v5
    add-int/2addr v6, v0
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v7
    div-int/2addr v7, v5
    sub-int/2addr v6, v7
    goto :L3
  :L2
    move v6, v1
  :L3
  .line 266
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/16 v8, 17
    invoke-virtual { v7, v8 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isAlignBaseViewGravity(I)Z
    move-result v7
    if-eqz v7, :L4
  .line 267
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v4
    div-int/2addr v4, v5
    add-int/2addr v4, v0
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v6
    div-int/2addr v6, v5
    sub-int v6, v4, v6
  .line 268
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    div-int/2addr v4, v5
    add-int/2addr v4, v2
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v7
    div-int/2addr v7, v5
    sub-int/2addr v4, v7
  :L4
  .line 271
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/16 v8, 48
    invoke-virtual { v7, v8 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isAlignBaseViewGravity(I)Z
    move-result v7
    const/4 v8, 3
    if-eqz v7, :L5
  .line 272
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v4
    sub-int v4, v2, v4
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    aget v7, v7, v8
    sub-int/2addr v4, v7
  :L5
  .line 274
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v7, v8 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isAlignBaseViewGravity(I)Z
    move-result v7
    if-eqz v7, :L6
  .line 275
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v6
    sub-int v6, v0, v6
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    aget v7, v7, v5
    sub-int/2addr v6, v7
  :L6
  .line 277
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/4 v9, 5
    invoke-virtual { v7, v9 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isAlignBaseViewGravity(I)Z
    move-result v7
    if-eqz v7, :L7
  .line 278
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    invoke-virtual { v6 }, Landroid/view/View;->getWidth()I
    move-result v6
    add-int/2addr v0, v6
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    aget v1, v6, v1
    add-int v6, v0, v1
  :L7
  .line 280
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/16 v1, 80
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isAlignBaseViewGravity(I)Z
    move-result v0
    if-eqz v0, :L8
  .line 281
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    add-int/2addr v2, v0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    aget v0, v0, v3
    add-int v4, v2, v0
  :L8
  .line 283
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    aput v1, v0, v5
  .line 284
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    aput v1, v0, v8
    if-eqz v6, :L9
  .line 286
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    int-to-float v1, v6
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setX(F)V
  :L9
    if-eqz v4, :L10
  .line 287
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    int-to-float v1, v4
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
  :L10
  .line 289
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onGetBaseViewLoc([I)V
  :L11
    return-void
.end method
