.class Lcn/jzvd/JzvdStd$3;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "JzvdStd.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcn/jzvd/JzvdStd;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcn/jzvd/JzvdStd;

.method constructor <init>(Lcn/jzvd/JzvdStd;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 271
    iput-object p1, p0, Lcn/jzvd/JzvdStd$3;->this$0:Lcn/jzvd/JzvdStd;
    invoke-direct { p0 }, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V
    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
  .registers 4
  .line 274
    iget-object v0, p0, Lcn/jzvd/JzvdStd$3;->this$0:Lcn/jzvd/JzvdStd;
    iget v0, v0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 5
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcn/jzvd/JzvdStd$3;->this$0:Lcn/jzvd/JzvdStd;
    iget v0, v0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 6
    if-ne v0, v1, :L1
  :L0
  .line 275
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "doublClick ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 276
    iget-object v0, p0, Lcn/jzvd/JzvdStd$3;->this$0:Lcn/jzvd/JzvdStd;
    iget-object v0, v0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->performClick()Z
  :L1
  .line 278
    invoke-super { p0, p1 }, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTap(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
  .registers 2
  .line 291
    invoke-super { p0, p1 }, Landroid/view/GestureDetector$SimpleOnGestureListener;->onLongPress(Landroid/view/MotionEvent;)V
    return-void
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
  .registers 3
  .line 283
    iget-object v0, p0, Lcn/jzvd/JzvdStd$3;->this$0:Lcn/jzvd/JzvdStd;
    iget-boolean v0, v0, Lcn/jzvd/JzvdStd;->mChangePosition:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcn/jzvd/JzvdStd$3;->this$0:Lcn/jzvd/JzvdStd;
    iget-boolean v0, v0, Lcn/jzvd/JzvdStd;->mChangeVolume:Z
    if-nez v0, :L0
  .line 284
    iget-object v0, p0, Lcn/jzvd/JzvdStd$3;->this$0:Lcn/jzvd/JzvdStd;
    invoke-virtual { v0 }, Lcn/jzvd/JzvdStd;->onClickUiToggle()V
  :L0
  .line 286
    invoke-super { p0, p1 }, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method
