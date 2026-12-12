.class public final Lcom/king/camera/scan/internal/ZoomGestureDetector;
.super Ljava/lang/Object;
.source "ZoomGestureDetector.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/camera/scan/internal/ZoomGestureDetector$Companion;,
    Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;,
    Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0013\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0000\u0018\u0000 -2\u00020\u0001:\u0003-./B+\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0003\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0003\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0008\u0010(\u001a\u00020\u000cH\u0002J\u0008\u0010)\u001a\u00020\u0012H\u0002J\u0010\u0010*\u001a\u00020\u00122\u0006\u0010+\u001a\u00020,H\u0007R\u000e\u0010\n\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0015\u001a\u00020\u00058\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0016\u001a\u00020\u00058\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001b\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\"\u0004\u0008\u001d\u0010\u001eR\u001a\u0010\u001f\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010\u001c\"\u0004\u0008 \u0010\u001eR\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010%\u001a\u00020\u00148F\u00a2\u0006\u0006\u001a\u0004\u0008&\u0010'\u00a8\u00060"
  }
  d2 = {
    "Lcom/king/camera/scan/internal/ZoomGestureDetector;",
    "",
    "context",
    "Landroid/content/Context;",
    "spanSlop",
    "",
    "minSpan",
    "listener",
    "Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;",
    "(Landroid/content/Context;IILcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;)V",
    "anchoredZoomMode",
    "anchoredZoomStartX",
    "",
    "anchoredZoomStartY",
    "currentSpan",
    "currentSpanX",
    "currentSpanY",
    "eventBeforeOrAboveStartingGestureEvent",
    "",
    "eventTime",
    "",
    "focusX",
    "focusY",
    "gestureDetector",
    "Landroid/view/GestureDetector;",
    "initialSpan",
    "isInProgress",
    "isQuickZoomEnabled",
    "()Z",
    "setQuickZoomEnabled",
    "(Z)V",
    "isStylusZoomEnabled",
    "setStylusZoomEnabled",
    "prevTime",
    "previousSpan",
    "previousSpanX",
    "previousSpanY",
    "timeDelta",
    "getTimeDelta",
    "()J",
    "getIncrementalScaleFactor",
    "inAnchoredZoomMode",
    "onTouchEvent",
    "event",
    "Landroid/view/MotionEvent;",
    "Companion",
    "OnZoomGestureListener",
    "ZoomEvent",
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

.field private final static ANCHORED_ZOOM_MODE_DOUBLE_TAP:I = 1

.field private final static ANCHORED_ZOOM_MODE_NONE:I = 0

.field private final static ANCHORED_ZOOM_MODE_STYLUS:I = 2

.field public final static Companion:Lcom/king/camera/scan/internal/ZoomGestureDetector$Companion;

.field private final static DEFAULT_MIN_SPAN:I = 0

.field private final static SCALE_FACTOR:F = 0.5F

.field private anchoredZoomMode:I

.field private anchoredZoomStartX:F

.field private anchoredZoomStartY:F

.field private final context:Landroid/content/Context;

.field private currentSpan:F

.field private currentSpanX:F

.field private currentSpanY:F

.field private eventBeforeOrAboveStartingGestureEvent:Z

.field private eventTime:J

.field private focusX:I

.field private focusY:I

.field private gestureDetector:Landroid/view/GestureDetector;

.field private initialSpan:F

.field private isInProgress:Z

.field private isQuickZoomEnabled:Z

.field private isStylusZoomEnabled:Z

.field private final listener:Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;

.field private final minSpan:I

.field private prevTime:J

.field private previousSpan:F

.field private previousSpanX:F

.field private previousSpanY:F

.field private final spanSlop:I

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/king/camera/scan/internal/ZoomGestureDetector$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->Companion:Lcom/king/camera/scan/internal/ZoomGestureDetector$Companion;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IILcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;)V
  .registers 6
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "listener"
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 57
    iput-object p1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->context:Landroid/content/Context;
  .line 58
    iput p2, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->spanSlop:I
  .line 59
    iput p3, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->minSpan:I
  .line 60
    iput-object p4, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->listener:Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;
    const/4 p2, 1
  .line 181
    iput-boolean p2, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isQuickZoomEnabled:Z
  .line 189
    iput-boolean p2, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isStylusZoomEnabled:Z
  .line 239
    new-instance p2, Landroid/view/GestureDetector;
  .line 241
    new-instance p3, Lcom/king/camera/scan/internal/ZoomGestureDetector$gestureDetector$1;
    invoke-direct { p3, p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$gestureDetector$1;-><init>(Lcom/king/camera/scan/internal/ZoomGestureDetector;)V
    check-cast p3, Landroid/view/GestureDetector$OnGestureListener;
  .line 239
    invoke-direct { p2, p1, p3 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    iput-object p2, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->gestureDetector:Landroid/view/GestureDetector;
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;IILcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 7
    and-int/lit8 p6, p5, 2
    if-eqz p6, :L0
  .line 58
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result p2
    mul-int/lit8 p2, p2, 2
  :L0
    and-int/lit8 p5, p5, 4
    if-eqz p5, :L1
    const/4 p3, 0
  :L1
  .line 56
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;-><init>(Landroid/content/Context;IILcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;)V
  .registers 12
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "listener"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v6, 4
    const/4 v7, 0
    const/4 v4, 0
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move-object v5, p3
    invoke-direct/range { v1 .. v7 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;-><init>(Landroid/content/Context;IILcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;)V
  .registers 11
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "listener"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v6, 6
    const/4 v7, 0
    const/4 v3, 0
    const/4 v4, 0
    move-object v1, p0
    move-object v2, p1
    move-object v5, p2
    invoke-direct/range { v1 .. v7 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;-><init>(Landroid/content/Context;IILcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public final static synthetic access$setAnchoredZoomMode$p(Lcom/king/camera/scan/internal/ZoomGestureDetector;I)V
  .registers 2
  .line 53
    iput p1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomMode:I
    return-void
.end method

.method public final static synthetic access$setAnchoredZoomStartX$p(Lcom/king/camera/scan/internal/ZoomGestureDetector;F)V
  .registers 2
  .line 53
    iput p1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomStartX:F
    return-void
.end method

.method public final static synthetic access$setAnchoredZoomStartY$p(Lcom/king/camera/scan/internal/ZoomGestureDetector;F)V
  .registers 2
  .line 53
    iput p1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomStartY:F
    return-void
.end method

.method private final getIncrementalScaleFactor()F
  .registers 6
  .line 452
    invoke-direct { p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->inAnchoredZoomMode()Z
    move-result v0
    const/high16 v1, 16256
    if-eqz v0, :L7
  .line 456
    iget-boolean v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventBeforeOrAboveStartingGestureEvent:Z
    const/4 v2, 1
    if-eqz v0, :L0
    iget v3, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpan:F
    iget v4, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpan:F
    cmpg-float v3, v3, v4
    if-ltz v3, :L1
  :L0
    if-nez v0, :L2
  .line 457
    iget v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpan:F
    iget v3, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpan:F
    cmpl-float v0, v0, v3
    if-lez v0, :L2
  :L1
    move v0, v2
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    int-to-float v2, v2
  .line 458
    iget v3, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpan:F
    iget v4, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpan:F
    div-float/2addr v3, v4
    sub-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 16128
    mul-float/2addr v2, v3
  .line 459
    iget v3, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpan:F
    iget v4, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->spanSlop:I
    int-to-float v4, v4
    cmpg-float v3, v3, v4
    if-gtz v3, :L4
    goto :L6
  :L4
    if-eqz v0, :L5
    add-float/2addr v1, v2
    goto :L6
  :L5
    sub-float/2addr v1, v2
  :L6
    return v1
  :L7
  .line 462
    iget v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpan:F
    const/4 v2, 0
    cmpl-float v2, v0, v2
    if-lez v2, :L8
    iget v1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpan:F
    div-float/2addr v1, v0
  :L8
    return v1
.end method

.method private final inAnchoredZoomMode()Z
  .registers 2
  .line 448
    iget v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomMode:I
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public final getTimeDelta()J
  .registers 5
  .line 472
    iget-wide v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventTime:J
    iget-wide v2, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->prevTime:J
    sub-long/2addr v0, v2
    return-wide v0
.end method

.method public final isQuickZoomEnabled()Z
  .registers 2
  .line 181
    iget-boolean v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isQuickZoomEnabled:Z
    return v0
.end method

.method public final isStylusZoomEnabled()Z
  .registers 2
  .line 189
    iget-boolean v0, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isStylusZoomEnabled:Z
    return v0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 23
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    const-string v2, "event"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 269
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v2
    iput-wide v2, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventTime:J
  .line 271
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
  .line 274
    iget-boolean v3, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isQuickZoomEnabled:Z
    if-eqz v3, :L0
  .line 275
    iget-object v3, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->gestureDetector:Landroid/view/GestureDetector;
    invoke-virtual { v3, v1 }, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
  :L0
  .line 278
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v3
  .line 279
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getButtonState()I
    move-result v4
    and-int/lit8 v4, v4, 32
    const/4 v5, 1
    const/4 v6, 0
    if-eqz v4, :L1
    move v4, v5
    goto :L2
  :L1
    move v4, v6
  :L2
  .line 282
    iget v7, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomMode:I
    const/4 v8, 2
    if-ne v7, v8, :L3
    if-nez v4, :L3
    move v7, v5
    goto :L4
  :L3
    move v7, v6
  :L4
    if-eq v2, v5, :L6
    const/4 v9, 3
    if-eq v2, v9, :L6
    if-eqz v7, :L5
    goto :L6
  :L5
    move v9, v6
    goto :L7
  :L6
    move v9, v5
  :L7
    const/4 v10, 0
    if-eqz v2, :L8
    if-eqz v9, :L11
  :L8
  .line 292
    iget-boolean v11, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
    if-eqz v11, :L9
  .line 293
    iget-object v11, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->listener:Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;
  .line 294
    new-instance v18, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$End;
    iget-wide v13, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventTime:J
    iget v15, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusX:I
    iget v12, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusY:I
    invoke-direct/range { p0 .. p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->getIncrementalScaleFactor()F
    move-result v17
    move/from16 v16, v12
    move-object/from16 v12, v18
    invoke-direct/range { v12 .. v17 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$End;-><init>(JIIF)V
    move-object/from16 v12, v18
    check-cast v12, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;
  .line 293
    invoke-interface { v11, v12 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;->onZoomEvent(Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;)Z
  .line 296
    iput-boolean v6, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
  .line 297
    iput v10, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->initialSpan:F
  .line 298
    iput v6, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomMode:I
    goto :L10
  :L9
  .line 299
    invoke-direct/range { p0 .. p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->inAnchoredZoomMode()Z
    move-result v11
    if-eqz v11, :L10
    if-eqz v9, :L10
  .line 300
    iput-boolean v6, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
  .line 301
    iput v10, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->initialSpan:F
  .line 302
    iput v6, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomMode:I
  :L10
    if-eqz v9, :L11
    return v5
  :L11
  .line 310
    iget-boolean v11, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
    if-nez v11, :L12
  .line 311
    iget-boolean v11, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isStylusZoomEnabled:Z
    if-eqz v11, :L12
  .line 312
    invoke-direct/range { p0 .. p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->inAnchoredZoomMode()Z
    move-result v11
    if-nez v11, :L12
    if-nez v9, :L12
    if-eqz v4, :L12
  .line 317
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v4
    iput v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomStartX:F
  .line 318
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v4
    iput v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomStartY:F
  .line 319
    iput v8, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomMode:I
  .line 320
    iput v10, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->initialSpan:F
  :L12
    const/4 v4, 6
    if-eqz v2, :L14
    if-eq v2, v4, :L14
    const/4 v9, 5
    if-eq v2, v9, :L14
    if-eqz v7, :L13
    goto :L14
  :L13
    move v7, v6
    goto :L15
  :L14
    move v7, v5
  :L15
    if-ne v2, v4, :L16
    move v4, v5
    goto :L17
  :L16
    move v4, v6
  :L17
    if-eqz v4, :L18
  .line 330
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v9
    goto :L19
  :L18
    const/4 v9, -1
  :L19
    if-eqz v4, :L20
    add-int/lit8 v4, v3, -1
    goto :L21
  :L20
    move v4, v3
  :L21
  .line 338
    invoke-direct/range { p0 .. p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->inAnchoredZoomMode()Z
    move-result v11
    if-eqz v11, :L24
  .line 341
    iget v11, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomStartX:F
  .line 342
    iget v12, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->anchoredZoomStartY:F
  .line 344
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v13
    cmpg-float v13, v13, v12
    if-gez v13, :L22
    move v13, v5
    goto :L23
  :L22
    move v13, v6
  :L23
  .line 343
    iput-boolean v13, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventBeforeOrAboveStartingGestureEvent:Z
    goto :L28
  :L24
    move v11, v6
    move v12, v10
    move v13, v12
  :L25
    if-ge v11, v3, :L27
    if-eq v9, v11, :L26
  .line 352
    invoke-virtual { v1, v11 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v14
    add-float/2addr v12, v14
  .line 353
    invoke-virtual { v1, v11 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v14
    add-float/2addr v13, v14
  :L26
    add-int/lit8 v11, v11, 1
    goto :L25
  :L27
    int-to-float v11, v4
    div-float/2addr v12, v11
    div-float v11, v13, v11
    move/from16 v20, v12
    move v12, v11
    move/from16 v11, v20
  :L28
    move v14, v6
    move v13, v10
  :L29
    if-ge v14, v3, :L31
    if-eq v9, v14, :L30
  .line 366
    invoke-virtual { v1, v14 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v15
    sub-float/2addr v15, v11
    invoke-static { v15 }, Ljava/lang/Math;->abs(F)F
    move-result v15
    add-float/2addr v10, v15
  .line 367
    invoke-virtual { v1, v14 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v15
    sub-float/2addr v15, v12
    invoke-static { v15 }, Ljava/lang/Math;->abs(F)F
    move-result v15
    add-float/2addr v13, v15
  :L30
    add-int/lit8 v14, v14, 1
    goto :L29
  :L31
    int-to-float v1, v4
    div-float/2addr v10, v1
    div-float/2addr v13, v1
    int-to-float v1, v8
    mul-float/2addr v10, v1
    mul-float/2addr v13, v1
  .line 378
    invoke-direct/range { p0 .. p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->inAnchoredZoomMode()Z
    move-result v1
    if-eqz v1, :L32
    move v1, v13
    goto :L33
  :L32
    float-to-double v3, v10
    float-to-double v14, v13
  .line 381
    invoke-static { v3, v4, v14, v15 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v3
    double-to-float v1, v3
  :L33
  .line 387
    iget-boolean v3, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
  .line 388
    invoke-static { v11 }, Lkotlin/math/MathKt;->roundToInt(F)I
    move-result v4
    iput v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusX:I
  .line 389
    invoke-static { v12 }, Lkotlin/math/MathKt;->roundToInt(F)I
    move-result v4
    iput v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusY:I
  .line 390
    invoke-direct/range { p0 .. p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->inAnchoredZoomMode()Z
    move-result v4
    if-nez v4, :L35
    iget-boolean v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
    if-eqz v4, :L35
    iget v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->minSpan:I
    int-to-float v4, v4
    cmpg-float v4, v1, v4
    if-ltz v4, :L34
    if-eqz v7, :L35
  :L34
  .line 391
    iget-object v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->listener:Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;
  .line 392
    new-instance v9, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$End;
    iget-wide v11, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventTime:J
    iget v15, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusX:I
    iget v14, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusY:I
    invoke-direct/range { p0 .. p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->getIncrementalScaleFactor()F
    move-result v19
    move/from16 v18, v14
    move-object v14, v9
    move/from16 v17, v15
    move-wide v15, v11
    invoke-direct/range { v14 .. v19 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$End;-><init>(JIIF)V
    check-cast v9, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;
  .line 391
    invoke-interface { v4, v9 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;->onZoomEvent(Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;)Z
  .line 394
    iput-boolean v6, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
  .line 395
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->initialSpan:F
  :L35
    if-eqz v7, :L36
  .line 398
    iput v10, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpanX:F
  .line 399
    iput v10, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpanX:F
  .line 400
    iput v13, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpanY:F
  .line 401
    iput v13, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpanY:F
  .line 402
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpan:F
  .line 403
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpan:F
  .line 404
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->initialSpan:F
  :L36
  .line 406
    invoke-direct/range { p0 .. p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->inAnchoredZoomMode()Z
    move-result v4
    if-eqz v4, :L37
    iget v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->spanSlop:I
    goto :L38
  :L37
    iget v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->minSpan:I
  :L38
  .line 408
    iget-boolean v6, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
    if-nez v6, :L40
    int-to-float v4, v4
    cmpl-float v4, v1, v4
    if-ltz v4, :L40
    if-nez v3, :L39
  .line 410
    iget v3, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->initialSpan:F
    sub-float v3, v1, v3
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    iget v4, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->spanSlop:I
    int-to-float v4, v4
    cmpl-float v3, v3, v4
    if-lez v3, :L40
  :L39
  .line 412
    iput v10, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpanX:F
  .line 413
    iput v10, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpanX:F
  .line 414
    iput v13, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpanY:F
  .line 415
    iput v13, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpanY:F
  .line 416
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpan:F
  .line 417
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpan:F
  .line 418
    iget-wide v3, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventTime:J
    iput-wide v3, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->prevTime:J
  .line 419
    iget-object v3, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->listener:Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;
    new-instance v4, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Begin;
    iget-wide v6, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventTime:J
    iget v9, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusX:I
    iget v11, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusY:I
    invoke-direct { v4, v6, v7, v9, v11 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Begin;-><init>(JII)V
    check-cast v4, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;
    invoke-interface { v3, v4 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;->onZoomEvent(Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;)Z
    move-result v3
    iput-boolean v3, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
  :L40
    if-ne v2, v8, :L43
  .line 424
    iput v10, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpanX:F
  .line 425
    iput v13, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpanY:F
  .line 426
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpan:F
  .line 430
    iget-boolean v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isInProgress:Z
    if-eqz v1, :L41
  .line 432
    iget-object v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->listener:Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;
  .line 433
    new-instance v2, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;
    iget-wide v7, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventTime:J
    iget v9, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusX:I
    iget v10, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->focusY:I
    invoke-direct/range { p0 .. p0 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->getIncrementalScaleFactor()F
    move-result v11
    move-object v6, v2
    invoke-direct/range { v6 .. v11 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;-><init>(JIIF)V
    check-cast v2, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;
  .line 432
    invoke-interface { v1, v2 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;->onZoomEvent(Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;)Z
    move-result v1
    goto :L42
  :L41
    move v1, v5
  :L42
    if-eqz v1, :L43
  .line 438
    iget v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpanX:F
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpanX:F
  .line 439
    iget v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpanY:F
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpanY:F
  .line 440
    iget v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->currentSpan:F
    iput v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->previousSpan:F
  .line 441
    iget-wide v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->eventTime:J
    iput-wide v1, v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->prevTime:J
  :L43
    return v5
.end method

.method public final setQuickZoomEnabled(Z)V
  .registers 2
  .line 181
    iput-boolean p1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isQuickZoomEnabled:Z
    return-void
.end method

.method public final setStylusZoomEnabled(Z)V
  .registers 2
  .line 189
    iput-boolean p1, p0, Lcom/king/camera/scan/internal/ZoomGestureDetector;->isStylusZoomEnabled:Z
    return-void
.end method
