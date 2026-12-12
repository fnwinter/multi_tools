.class public final Lcom/king/camera/scan/internal/ZoomGestureDetector$gestureDetector$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ZoomGestureDetector.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/king/camera/scan/internal/ZoomGestureDetector;-><init>(Landroid/content/Context;IILcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
  }
  d2 = {
    "com/king/camera/scan/internal/ZoomGestureDetector$gestureDetector$1",
    "Landroid/view/GestureDetector$SimpleOnGestureListener;",
    "onDoubleTap",
    "",
    "e",
    "Landroid/view/MotionEvent;",
    "camera-scan_release"
  }
  k = 1
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/king/camera/scan/internal/ZoomGestureDetector;

.method constructor <init>(Lcom/king/camera/scan/internal/ZoomGestureDetector;)V
  .registers 2
    iput-object p1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$gestureDetector$1;->this$0:Lcom/king/camera/scan/internal/ZoomGestureDetector;
  .line 241
    invoke-direct { p0 }, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V
    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
  .registers 4
    const-string v0, "e"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 244
    iget-object v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$gestureDetector$1;->this$0:Lcom/king/camera/scan/internal/ZoomGestureDetector;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-static { v0, v1 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->access$setAnchoredZoomStartX$p(Lcom/king/camera/scan/internal/ZoomGestureDetector;F)V
  .line 245
    iget-object v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$gestureDetector$1;->this$0:Lcom/king/camera/scan/internal/ZoomGestureDetector;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    invoke-static { v0, p1 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->access$setAnchoredZoomStartY$p(Lcom/king/camera/scan/internal/ZoomGestureDetector;F)V
  .line 246
    iget-object p1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$gestureDetector$1;->this$0:Lcom/king/camera/scan/internal/ZoomGestureDetector;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->access$setAnchoredZoomMode$p(Lcom/king/camera/scan/internal/ZoomGestureDetector;I)V
    return v0
.end method
