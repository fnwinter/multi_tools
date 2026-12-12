.class public final Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;
.super Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;
.source "ZoomGestureDetector.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Move"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B-\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0001\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0001\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u000c"
  }
  d2 = {
    "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;",
    "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;",
    "eventTime",
    "",
    "focusX",
    "",
    "focusY",
    "incrementalScaleFactor",
    "",
    "(JIIF)V",
    "getIncrementalScaleFactor",
    "()F",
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

.field private final incrementalScaleFactor:F

.method public constructor <init>(JIIF)V
  .registers 12
    const/4 v5, 0
    move-object v0, p0
    move-wide v1, p1
    move v3, p3
    move v4, p4
  .line 106
    invoke-direct/range { v0 .. v5 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;-><init>(JIILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 105
    iput p5, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;->incrementalScaleFactor:F
    return-void
.end method

.method public final getIncrementalScaleFactor()F
  .registers 2
  .line 105
    iget v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;->incrementalScaleFactor:F
    return v0
.end method
