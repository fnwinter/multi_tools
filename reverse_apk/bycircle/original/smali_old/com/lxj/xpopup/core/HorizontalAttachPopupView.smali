.class public Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
.super Lcom/lxj/xpopup/core/AttachPopupView;
.source "HorizontalAttachPopupView.java"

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
  .line 21
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/core/AttachPopupView;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 31
    iput p1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->translationX:F
    iput p1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->translationY:F
    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/core/HorizontalAttachPopupView;)Z
  .registers 1
  .line 19
    invoke-direct { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeftToTarget()Z
    move-result p0
    return p0
.end method

.method private isShowLeftToTarget()Z
  .registers 3
  .line 114
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;
    if-ne v0, v1, :L1
  :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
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
  .registers 9
  .line 37
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 38
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->isLayoutRtl(Landroid/content/Context;)Z
    move-result v3
  .line 39
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v5
  .line 40
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v6
  .line 42
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L11
  .line 43
    sget-object v0, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    sget-object v4, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
    iput-object v4, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
  :L1
  .line 45
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v4, v0, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getActivityContentLeft()I
    move-result v7
    int-to-float v7, v7
    sub-float/2addr v4, v7
    iput v4, v0, Landroid/graphics/PointF;->x:F
  .line 46
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-static { v4 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v4
    int-to-float v4, v4
    const/high16 v7, 16384
    div-float/2addr v4, v7
    cmpl-float v0, v0, v4
    if-lez v0, :L2
    goto :L3
  :L2
    move v1, v2
  :L3
    iput-boolean v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z
  .line 48
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-eqz v3, :L6
  .line 51
    iget-boolean v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v1, :L4
    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    goto :L5
  :L4
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    sub-float/2addr v1, v2
  :L5
    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->overflow:I
    goto :L9
  :L6
  .line 53
    iget-boolean v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v1, :L7
    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    goto :L8
  :L7
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    sub-float/2addr v1, v2
  :L8
    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->overflow:I
  :L9
    int-to-float v2, v2
    sub-float/2addr v1, v2
    float-to-int v1, v1
  .line 55
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    if-le v2, v1, :L10
  .line 56
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupWidth()I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L10
  .line 58
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 59
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    new-instance v1, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;
    invoke-direct { v1, p0, v3, v5, v6 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;-><init>(Lcom/lxj/xpopup/core/HorizontalAttachPopupView;ZII)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    goto/16 :L22
  :L11
  .line 77
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/PopupInfo;->getAtViewRect()Landroid/graphics/Rect;
    move-result-object v4
  .line 78
    iget v0, v4, Landroid/graphics/Rect;->left:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getActivityContentLeft()I
    move-result v7
    sub-int/2addr v0, v7
    iput v0, v4, Landroid/graphics/Rect;->left:I
  .line 79
    iget v0, v4, Landroid/graphics/Rect;->right:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getActivityContentLeft()I
    move-result v7
    sub-int/2addr v0, v7
    iput v0, v4, Landroid/graphics/Rect;->right:I
  .line 80
    iget v0, v4, Landroid/graphics/Rect;->left:I
    iget v7, v4, Landroid/graphics/Rect;->right:I
    add-int/2addr v0, v7
    div-int/lit8 v0, v0, 2
  .line 81
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v7
    invoke-static { v7 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v7
    div-int/lit8 v7, v7, 2
    if-le v0, v7, :L12
    goto :L13
  :L12
    move v1, v2
  :L13
    iput-boolean v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z
  .line 83
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-eqz v3, :L17
  .line 86
    iget-boolean v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v1, :L14
    iget v1, v4, Landroid/graphics/Rect;->left:I
    goto :L15
  :L14
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    iget v2, v4, Landroid/graphics/Rect;->right:I
    sub-int/2addr v1, v2
  :L15
    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->overflow:I
  :L16
    sub-int/2addr v1, v2
    goto :L20
  :L17
  .line 88
    iget-boolean v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v1, :L18
    iget v1, v4, Landroid/graphics/Rect;->left:I
    goto :L19
  :L18
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    iget v2, v4, Landroid/graphics/Rect;->right:I
    sub-int/2addr v1, v2
  :L19
    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->overflow:I
    goto :L16
  :L20
  .line 90
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    if-le v2, v1, :L21
  .line 91
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupWidth()I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L21
  .line 93
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 94
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    new-instance v7, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$2;
    move-object v1, v7
    move-object v2, p0
    invoke-direct/range { v1 .. v6 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$2;-><init>(Lcom/lxj/xpopup/core/HorizontalAttachPopupView;ZLandroid/graphics/Rect;II)V
    invoke-virtual { v0, v7 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  :L22
    return-void
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
  .registers 5
  .line 121
    invoke-direct { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeftToTarget()Z
    move-result v0
    if-eqz v0, :L0
  .line 122
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getAnimationDuration()I
    move-result v2
    sget-object v3, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-direct { v0, v1, v2, v3 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
    goto :L1
  :L0
  .line 124
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getAnimationDuration()I
    move-result v2
    sget-object v3, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-direct { v0, v1, v2, v3 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
  :L1
    return-object v0
.end method

.method protected initPopupContent()V
  .registers 3
  .line 26
    invoke-super { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->initPopupContent()V
  .line 27
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I
    iput v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetY:I
  .line 28
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    const/high16 v1, 16384
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result v0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
  :L1
    iput v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I
    return-void
.end method
