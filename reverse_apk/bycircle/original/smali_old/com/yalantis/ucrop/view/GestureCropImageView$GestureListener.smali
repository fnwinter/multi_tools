.class Lcom/yalantis/ucrop/view/GestureCropImageView$GestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "GestureCropImageView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/yalantis/ucrop/view/GestureCropImageView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "GestureListener"
.end annotation

.field final synthetic this$0:Lcom/yalantis/ucrop/view/GestureCropImageView;

.method private constructor <init>(Lcom/yalantis/ucrop/view/GestureCropImageView;)V
  .registers 2
  .line 136
    iput-object p1, p0, Lcom/yalantis/ucrop/view/GestureCropImageView$GestureListener;->this$0:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-direct { p0 }, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/yalantis/ucrop/view/GestureCropImageView;Lcom/yalantis/ucrop/view/GestureCropImageView$1;)V
  .registers 3
  .line 136
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/view/GestureCropImageView$GestureListener;-><init>(Lcom/yalantis/ucrop/view/GestureCropImageView;)V
    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
  .registers 8
  .line 140
    iget-object v0, p0, Lcom/yalantis/ucrop/view/GestureCropImageView$GestureListener;->this$0:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getDoubleTapTargetScale()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    const-wide/16 v4, 200
    invoke-virtual/range { v0 .. v5 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->zoomImageToPosition(FFFJ)V
  .line 141
    invoke-super { p0, p1 }, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTap(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
  .registers 5
  .line 146
    iget-object p1, p0, Lcom/yalantis/ucrop/view/GestureCropImageView$GestureListener;->this$0:Lcom/yalantis/ucrop/view/GestureCropImageView;
    neg-float p2, p3
    neg-float p3, p4
    invoke-virtual { p1, p2, p3 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->postTranslate(FF)V
    const/4 p1, 1
    return p1
.end method
