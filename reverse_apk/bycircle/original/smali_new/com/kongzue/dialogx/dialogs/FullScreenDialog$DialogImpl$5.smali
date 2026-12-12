.class Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;
.source "FullScreenDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 236
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public y(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "y"
    }
  .end annotation
  .registers 5
  .line 239
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result v0
    int-to-float v0, v0
    sub-float/2addr v0, p1
    const v1, 933741996
    mul-float/2addr v0, v1
    const/high16 v1, 16256
    sub-float v0, v1, v0
    cmpl-float v2, v0, v1
    if-lez v2, :L0
    goto :L1
  :L0
    move v1, v0
  :L1
  .line 241
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-boolean v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->hideZoomBackground:Z
    if-nez v0, :L2
  .line 242
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->imgZoomActivity:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->setScaleX(F)V
  .line 243
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->imgZoomActivity:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->setScaleY(F)V
  .line 245
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->imgZoomActivity:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    const/high16 v2, 16752
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dip2px(F)I
    move-result v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v2, p1
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result p1
    int-to-float p1, p1
    div-float/2addr v2, p1
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->setRadius(F)V
  :L2
    return-void
.end method
