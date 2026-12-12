.class public abstract Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;
.super Ljava/lang/Object;
.source "ZoomGestureDetector.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/camera/scan/internal/ZoomGestureDetector;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "ZoomEvent"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Begin;,
    Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$End;,
    Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000b\u0008&\u0018\u00002\u00020\u0001:\u0003\r\u000e\u000fB%\u0008\u0002\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0001\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000b\u00a8\u0006\u0010"
  }
  d2 = {
    "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;",
    "",
    "eventTime",
    "",
    "focusX",
    "",
    "focusY",
    "(JII)V",
    "getEventTime",
    "()J",
    "getFocusX",
    "()I",
    "getFocusY",
    "Begin",
    "End",
    "Move",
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

.field private final eventTime:J

.field private final focusX:I

.field private final focusY:I

.method private constructor <init>(JII)V
  .registers 5
  .line 70
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 72
    iput-wide p1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;->eventTime:J
  .line 73
    iput p3, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;->focusX:I
  .line 74
    iput p4, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;->focusY:I
    return-void
.end method

.method public synthetic constructor <init>(JIILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 6
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;-><init>(JII)V
    return-void
.end method

.method public final getEventTime()J
  .registers 3
  .line 72
    iget-wide v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;->eventTime:J
    return-wide v0
.end method

.method public final getFocusX()I
  .registers 2
  .line 73
    iget v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;->focusX:I
    return v0
.end method

.method public final getFocusY()I
  .registers 2
  .line 74
    iget v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;->focusY:I
    return v0
.end method
