.class public Lcom/lxj/xpopup/widget/PositionPopupContainer;
.super Landroid/widget/FrameLayout;
.source "PositionPopupContainer.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/lxj/xpopup/widget/PositionPopupContainer$OnPositionDragListener;
  }
.end annotation

.field private final static TAG:Ljava/lang/String; = "PositionPopupContainer"

.field canIntercept:Z

.field cb:Landroidx/customview/widget/ViewDragHelper$Callback;

.field public child:Landroid/view/View;

.field private dragHelper:Landroidx/customview/widget/ViewDragHelper;

.field public dragOrientation:Lcom/lxj/xpopup/enums/DragOrientation;

.field public dragRatio:F

.field public enableDrag:Z

.field private positionDragListener:Lcom/lxj/xpopup/widget/PositionPopupContainer$OnPositionDragListener;

.field touchSlop:I

.field private touchX:F

.field private touchY:F

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 28
    invoke-direct { p0, p1, v0 }, Lcom/lxj/xpopup/widget/PositionPopupContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 31
    invoke-direct { p0, p1, p2, v0 }, Lcom/lxj/xpopup/widget/PositionPopupContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr"
    }
  .end annotation
  .registers 4
  .line 34
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const p1, 1045220557
  .line 22
    iput p1, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->dragRatio:F
    const/4 p1, 0
  .line 24
    iput-boolean p1, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->enableDrag:Z
  .line 25
    sget-object p2, Lcom/lxj/xpopup/enums/DragOrientation;->DragToUp:Lcom/lxj/xpopup/enums/DragOrientation;
    iput-object p2, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->dragOrientation:Lcom/lxj/xpopup/enums/DragOrientation;
  .line 50
    iput-boolean p1, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->canIntercept:Z
  .line 93
    new-instance p1, Lcom/lxj/xpopup/widget/PositionPopupContainer$1;
    invoke-direct { p1, p0 }, Lcom/lxj/xpopup/widget/PositionPopupContainer$1;-><init>(Lcom/lxj/xpopup/widget/PositionPopupContainer;)V
    iput-object p1, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->cb:Landroidx/customview/widget/ViewDragHelper$Callback;
  .line 35
    invoke-direct { p0 }, Lcom/lxj/xpopup/widget/PositionPopupContainer;->init()V
    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/widget/PositionPopupContainer;)Lcom/lxj/xpopup/widget/PositionPopupContainer$OnPositionDragListener;
  .registers 1
  .line 18
    iget-object p0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->positionDragListener:Lcom/lxj/xpopup/widget/PositionPopupContainer$OnPositionDragListener;
    return-object p0
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/widget/PositionPopupContainer;)Landroidx/customview/widget/ViewDragHelper;
  .registers 1
  .line 18
    iget-object p0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    return-object p0
.end method

.method private init()V
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->cb:Landroidx/customview/widget/ViewDragHelper$Callback;
    invoke-static { p0, v0 }, Landroidx/customview/widget/ViewDragHelper;->create(Landroid/view/ViewGroup;Landroidx/customview/widget/ViewDragHelper$Callback;)Landroidx/customview/widget/ViewDragHelper;
    move-result-object v0
    iput-object v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
  .line 40
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/PositionPopupContainer;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchSlop:I
    return-void
.end method

.method public computeScroll()V
  .registers 3
  .line 149
    invoke-super { p0 }, Landroid/widget/FrameLayout;->computeScroll()V
  .line 150
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroidx/customview/widget/ViewDragHelper;->continueSettling(Z)Z
    move-result v0
    if-eqz v0, :L0
  .line 151
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
  :L0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L6 } :L6
  .registers 11
  .line 53
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    const/4 v1, 1
    if-gt v0, v1, :L7
    iget-boolean v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->enableDrag:Z
    if-nez v0, :L0
    goto :L7
  :L0
  .line 55
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-eqz v0, :L5
    if-eq v0, v1, :L4
    const/4 v2, 2
    if-eq v0, v2, :L1
    const/4 v1, 3
    if-eq v0, v1, :L4
    goto :L6
  :L1
  .line 61
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iget v2, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchX:F
    sub-float/2addr v0, v2
  .line 62
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iget v3, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchY:F
    sub-float/2addr v2, v3
    float-to-double v3, v0
    const-wide/high16 v5, 16384
  .line 63
    invoke-static { v3, v4, v5, v6 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v3
    float-to-double v7, v2
    invoke-static { v7, v8, v5, v6 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v5
    add-double/2addr v3, v5
    invoke-static { v3, v4 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v2
    iget v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchSlop:I
    int-to-double v4, v0
    cmpl-double v0, v2, v4
    if-lez v0, :L2
    goto :L3
  :L2
    const/4 v1, 0
  :L3
    iput-boolean v1, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->canIntercept:Z
  .line 64
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchX:F
  .line 65
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchY:F
    goto :L6
  :L4
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchX:F
  .line 70
    iput v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchY:F
    goto :L6
  :L5
  .line 57
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchX:F
  .line 58
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->touchY:F
  :L6
  .line 74
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L7
  .line 53
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 3
  .line 79
    iget-boolean v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->enableDrag:Z
    if-nez v0, :L0
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L0
  .line 80
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0, p1 }, Landroidx/customview/widget/ViewDragHelper;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .line 81
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0, p1 }, Landroidx/customview/widget/ViewDragHelper;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-nez p1, :L2
    iget-boolean p1, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->canIntercept:Z
    if-eqz p1, :L1
    goto :L2
  :L1
    const/4 p1, 0
    goto :L3
  :L2
    const/4 p1, 1
  :L3
    return p1
.end method

.method protected onSizeChanged(IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "w",
      "h",
      "oldw",
      "oldh"
    }
  .end annotation
  .registers 5
  .line 45
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V
    const/4 p1, 0
  .line 46
    invoke-virtual { p0, p1 }, Lcom/lxj/xpopup/widget/PositionPopupContainer;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->child:Landroid/view/View;
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 4
  .line 86
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    const/4 v1, 1
    if-gt v0, v1, :L2
    iget-boolean v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->enableDrag:Z
    if-nez v0, :L0
    goto :L2
  :L0
  .line 88
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0, p1 }, Landroidx/customview/widget/ViewDragHelper;->processTouchEvent(Landroid/view/MotionEvent;)V
  :L1
    return v1
  :L2
    const/4 p1, 0
    return p1
.end method

.method public setOnPositionDragChangeListener(Lcom/lxj/xpopup/widget/PositionPopupContainer$OnPositionDragListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "positionDragListener"
    }
  .end annotation
  .registers 2
  .line 155
    iput-object p1, p0, Lcom/lxj/xpopup/widget/PositionPopupContainer;->positionDragListener:Lcom/lxj/xpopup/widget/PositionPopupContainer$OnPositionDragListener;
    return-void
.end method
