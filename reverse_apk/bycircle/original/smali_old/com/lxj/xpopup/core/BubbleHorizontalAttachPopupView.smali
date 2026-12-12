.class public Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
.super Lcom/lxj/xpopup/core/BubbleAttachPopupView;
.source "BubbleHorizontalAttachPopupView.java"

.field translationX:F

.field translationY:F

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 18
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 32
    iput p1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->translationX:F
    iput p1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->translationY:F
    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;)Z
  .registers 1
  .line 16
    invoke-direct { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeftToTarget()Z
    move-result p0
    return p0
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;)V
  .registers 1
  .line 16
    invoke-direct { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->doBubble()V
    return-void
.end method

.method private doBubble()V
  .registers 4
  .line 104
    invoke-direct { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeftToTarget()Z
    move-result v0
    if-eqz v0, :L0
  .line 105
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    sget-object v1, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->RIGHT:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLook(Lcom/lxj/xpopup/widget/BubbleLayout$Look;)V
    goto :L1
  :L0
  .line 107
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    sget-object v1, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->LEFT:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLook(Lcom/lxj/xpopup/widget/BubbleLayout$Look;)V
  :L1
  .line 109
    iget v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->defaultOffsetY:I
    if-nez v0, :L2
  .line 110
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLookPositionCenter(Z)V
    goto :L3
  :L2
  .line 112
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    iget v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->defaultOffsetY:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    iget v2, v2, Lcom/lxj/xpopup/widget/BubbleLayout;->mLookLength:I
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    float-to-int v1, v1
    const/4 v2, 0
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLookPosition(I)V
  :L3
  .line 114
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/BubbleLayout;->invalidate()V
  .line 116
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->translationX:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 117
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->translationY:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 118
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->initAndStartAnimation()V
    return-void
.end method

.method private isShowLeftToTarget()Z
  .registers 3
  .line 122
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeft:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;
    if-ne v0, v1, :L1
  :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Right:Lcom/lxj/xpopup/enums/PopupPosition;
    if-eq v0, v1, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method public doAttach()V
  .registers 7
  .line 34
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->isLayoutRtl(Landroid/content/Context;)Z
    move-result v0
  .line 36
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    const/4 v2, 1
    const/4 v3, 0
    if-eqz v1, :L10
  .line 37
    sget-object v1, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
    if-eqz v1, :L0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    sget-object v4, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
    iput-object v4, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
  :L0
  .line 38
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v4, v1, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getActivityContentLeft()I
    move-result v5
    int-to-float v5, v5
    sub-float/2addr v4, v5
    iput v4, v1, Landroid/graphics/PointF;->x:F
  .line 39
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-static { v4 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v4
    int-to-float v4, v4
    const/high16 v5, 16384
    div-float/2addr v4, v5
    cmpl-float v1, v1, v4
    if-lez v1, :L1
    goto :L2
  :L1
    move v2, v3
  :L2
    iput-boolean v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeft:Z
  .line 40
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    if-eqz v0, :L5
  .line 43
    iget-boolean v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    goto :L4
  :L3
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v2
    int-to-float v2, v2
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v3, v3, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->x:F
    sub-float/2addr v2, v3
  :L4
    iget v3, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->overflow:I
    goto :L8
  :L5
  .line 45
    iget-boolean v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v2, :L6
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    goto :L7
  :L6
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v2
    int-to-float v2, v2
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v3, v3, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->x:F
    sub-float/2addr v2, v3
  :L7
    iget v3, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->overflow:I
  :L8
    int-to-float v3, v3
    sub-float/2addr v2, v3
    float-to-int v2, v2
  .line 47
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    if-le v3, v2, :L9
  .line 48
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupWidth()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L9
  .line 50
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 51
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    new-instance v2, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;
    invoke-direct { v2, p0, v0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;-><init>(Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;Z)V
    invoke-virtual { v1, v2 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    goto/16 :L21
  :L10
  .line 69
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/core/PopupInfo;->getAtViewRect()Landroid/graphics/Rect;
    move-result-object v1
  .line 70
    iget v4, v1, Landroid/graphics/Rect;->left:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getActivityContentLeft()I
    move-result v5
    sub-int/2addr v4, v5
    iput v4, v1, Landroid/graphics/Rect;->left:I
  .line 71
    iget v4, v1, Landroid/graphics/Rect;->right:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getActivityContentLeft()I
    move-result v5
    sub-int/2addr v4, v5
    iput v4, v1, Landroid/graphics/Rect;->right:I
  .line 73
    iget v4, v1, Landroid/graphics/Rect;->left:I
    iget v5, v1, Landroid/graphics/Rect;->right:I
    add-int/2addr v4, v5
    div-int/lit8 v4, v4, 2
  .line 74
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v5
    invoke-static { v5 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v5
    div-int/lit8 v5, v5, 2
    if-le v4, v5, :L11
    goto :L12
  :L11
    move v2, v3
  :L12
    iput-boolean v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeft:Z
  .line 75
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    if-eqz v0, :L16
  .line 78
    iget-boolean v3, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v3, :L13
    iget v3, v1, Landroid/graphics/Rect;->left:I
    goto :L14
  :L13
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v3
    iget v4, v1, Landroid/graphics/Rect;->right:I
    sub-int/2addr v3, v4
  :L14
    iget v4, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->overflow:I
  :L15
    sub-int/2addr v3, v4
    goto :L19
  :L16
  .line 80
    iget-boolean v3, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v3, :L17
    iget v3, v1, Landroid/graphics/Rect;->left:I
    goto :L18
  :L17
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v3
    iget v4, v1, Landroid/graphics/Rect;->right:I
    sub-int/2addr v3, v4
  :L18
    iget v4, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->overflow:I
    goto :L15
  :L19
  .line 82
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v4
    if-le v4, v3, :L20
  .line 83
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupWidth()I
    move-result v4
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L20
  .line 85
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3, v2 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 86
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    new-instance v3, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$2;
    invoke-direct { v3, p0, v0, v1 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$2;-><init>(Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;ZLandroid/graphics/Rect;)V
    invoke-virtual { v2, v3 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  :L21
    return-void
.end method

.method protected initPopupContent()V
  .registers 3
  .line 23
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    sget-object v1, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->LEFT:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLook(Lcom/lxj/xpopup/widget/BubbleLayout$Look;)V
  .line 24
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->initPopupContent()V
  .line 25
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I
    iput v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->defaultOffsetY:I
  .line 26
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    const/high16 v1, 16384
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result v0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
  :L1
    iput v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->defaultOffsetX:I
    return-void
.end method
