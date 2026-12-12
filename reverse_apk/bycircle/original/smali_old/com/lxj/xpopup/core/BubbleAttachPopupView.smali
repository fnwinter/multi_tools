.class public abstract Lcom/lxj/xpopup/core/BubbleAttachPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "BubbleAttachPopupView.java"

.field protected bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;

.field centerY:F

.field protected defaultOffsetX:I

.field protected defaultOffsetY:I

.field public isShowLeft:Z

.field public isShowUp:Z

.field maxY:F

.field overflow:I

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
  .registers 4
  .line 29
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 24
    iput p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetY:I
  .line 25
    iput p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetX:I
    const/4 p1, 0
  .line 82
    iput p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationX:F
    iput p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationY:F
  .line 84
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppHeight(Landroid/content/Context;)I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->maxY:F
  .line 85
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    const/high16 v1, 16672
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->overflow:I
  .line 86
    iput p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->centerY:F
  .line 30
    sget p1, Lcom/lxj/xpopup/R$id;->bubbleContainer:I
    invoke-virtual { p0, p1 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/lxj/xpopup/widget/BubbleLayout;
    iput-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    return-void
.end method

.method protected addInnerContent()V
  .registers 5
  .line 34
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getImplLayoutId()I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    const/4 v3, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 35
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v1, v0 }, Lcom/lxj/xpopup/widget/BubbleLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method public doAttach()V
  .registers 10
  .line 88
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 89
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppHeight(Landroid/content/Context;)I
    move-result v0
    iget v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->overflow:I
    sub-int/2addr v0, v1
    int-to-float v0, v0
    iput v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->maxY:F
  .line 90
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->isLayoutRtl(Landroid/content/Context;)Z
    move-result v0
  .line 92
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    const/high16 v2, 16384
    const/4 v3, 1
    const/4 v4, 0
    if-eqz v1, :L14
  .line 93
    sget-object v1, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
    if-eqz v1, :L1
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    sget-object v5, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
    iput-object v5, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
  :L1
  .line 94
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v5, v1, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getActivityContentLeft()I
    move-result v6
    int-to-float v6, v6
    sub-float/2addr v5, v6
    iput v5, v1, Landroid/graphics/PointF;->x:F
  .line 95
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->y:F
    iput v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->centerY:F
  .line 98
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
    int-to-float v5, v5
    add-float/2addr v1, v5
    iget v5, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->maxY:F
    cmpl-float v1, v1, v5
    if-lez v1, :L4
  .line 100
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v5
    invoke-static { v5 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v5
    int-to-float v5, v5
    div-float/2addr v5, v2
    cmpl-float v1, v1, v5
    if-lez v1, :L2
    move v1, v3
    goto :L3
  :L2
    move v1, v4
  :L3
    iput-boolean v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowUp:Z
    goto :L5
  :L4
  .line 102
    iput-boolean v4, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowUp:Z
  :L5
  .line 104
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v5
    invoke-static { v5 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v5
    int-to-float v5, v5
    div-float/2addr v5, v2
    cmpl-float v1, v1, v5
    if-lez v1, :L6
    goto :L7
  :L6
    move v3, v4
  :L7
    iput-boolean v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowLeft:Z
  .line 107
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 108
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowUpToTarget()Z
    move-result v2
    if-eqz v2, :L8
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getStatusBarHeight()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr v2, v3
    iget v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->overflow:I
    goto :L9
  :L8
  .line 109
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v2
    int-to-float v2, v2
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v3, v3, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->y:F
    sub-float/2addr v2, v3
    iget v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->overflow:I
  :L9
    int-to-float v3, v3
    sub-float/2addr v2, v3
    float-to-int v2, v2
  .line 110
    iget-boolean v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowLeft:Z
    if-eqz v3, :L10
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v3, v3, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->x:F
    goto :L11
  :L10
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v3
    int-to-float v3, v3
    iget-object v4, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v4, v4, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v4, v4, Landroid/graphics/PointF;->x:F
    sub-float/2addr v3, v4
  :L11
    iget v4, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->overflow:I
    int-to-float v4, v4
    sub-float/2addr v3, v4
    float-to-int v3, v3
  .line 111
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    if-le v4, v2, :L12
  .line 112
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L12
  .line 114
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    if-le v2, v3, :L13
  .line 115
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L13
  .line 117
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 119
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    new-instance v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView$3;
    invoke-direct { v2, p0, v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView$3;-><init>(Lcom/lxj/xpopup/core/BubbleAttachPopupView;Z)V
    invoke-virtual { v1, v2 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    goto/16 :L27
  :L14
  .line 162
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/core/PopupInfo;->getAtViewRect()Landroid/graphics/Rect;
    move-result-object v1
  .line 163
    iget v5, v1, Landroid/graphics/Rect;->left:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getActivityContentLeft()I
    move-result v6
    sub-int/2addr v5, v6
    iput v5, v1, Landroid/graphics/Rect;->left:I
  .line 164
    iget v5, v1, Landroid/graphics/Rect;->right:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getActivityContentLeft()I
    move-result v6
    sub-int/2addr v5, v6
    iput v5, v1, Landroid/graphics/Rect;->right:I
  .line 165
    iget v5, v1, Landroid/graphics/Rect;->left:I
    iget v6, v1, Landroid/graphics/Rect;->right:I
    add-int/2addr v5, v6
    div-int/lit8 v5, v5, 2
  .line 169
    iget v6, v1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v7
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
    add-int/2addr v6, v7
    int-to-float v6, v6
    iget v7, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->maxY:F
    cmpl-float v6, v6, v7
    if-lez v6, :L15
    move v6, v3
    goto :L16
  :L15
    move v6, v4
  :L16
  .line 170
    iget v7, v1, Landroid/graphics/Rect;->top:I
    iget v8, v1, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v7, v8
    int-to-float v7, v7
    div-float/2addr v7, v2
    iput v7, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->centerY:F
    if-eqz v6, :L17
  .line 173
    iput-boolean v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowUp:Z
    goto :L18
  :L17
  .line 175
    iput-boolean v4, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowUp:Z
  :L18
  .line 177
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v2
    div-int/lit8 v2, v2, 2
    if-le v5, v2, :L19
    goto :L20
  :L19
    move v3, v4
  :L20
    iput-boolean v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowLeft:Z
  .line 180
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
  .line 181
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowUpToTarget()Z
    move-result v3
    if-eqz v3, :L21
    iget v3, v1, Landroid/graphics/Rect;->top:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getStatusBarHeight()I
    move-result v4
    sub-int/2addr v3, v4
    iget v4, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->overflow:I
    goto :L22
  :L21
  .line 182
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v3
    iget v4, v1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v3, v4
    iget v4, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->overflow:I
  :L22
    sub-int/2addr v3, v4
  .line 183
    iget-boolean v4, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowLeft:Z
    if-eqz v4, :L23
    iget v4, v1, Landroid/graphics/Rect;->right:I
    goto :L24
  :L23
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-static { v4 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v4
    iget v5, v1, Landroid/graphics/Rect;->left:I
    sub-int/2addr v4, v5
  :L24
    iget v5, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->overflow:I
    sub-int/2addr v4, v5
  .line 184
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
    if-le v5, v3, :L25
  .line 185
    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L25
  .line 187
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    if-le v3, v4, :L26
  .line 188
    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L26
  .line 190
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3, v2 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 192
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    new-instance v3, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;
    invoke-direct { v3, p0, v1, v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;-><init>(Lcom/lxj/xpopup/core/BubbleAttachPopupView;Landroid/graphics/Rect;Z)V
    invoke-virtual { v2, v3 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  :L27
    return-void
.end method

.method protected doMeasure()V
  .registers 8
  .line 69
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->doMeasure()V
  .line 70
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    move-object v1, v0
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getMaxWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getMaxHeight()I
    move-result v3
  .line 71
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupWidth()I
    move-result v4
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupHeight()I
    move-result v5
    new-instance v6, Lcom/lxj/xpopup/core/BubbleAttachPopupView$2;
    invoke-direct { v6, p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView$2;-><init>(Lcom/lxj/xpopup/core/BubbleAttachPopupView;)V
  .line 70
    invoke-static/range { v1 .. v6 }, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
    return-void
.end method

.method protected final getInnerLayoutId()I
  .registers 2
  .line 40
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_bubble_attach_popup_view:I
    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
  .registers 5
  .line 350
    new-instance v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getAnimationDuration()I
    move-result v2
    sget-object v3, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromCenter:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-direct { v0, v1, v2, v3 }, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
    return-object v0
.end method

.method protected initAndStartAnimation()V
  .registers 1
  .line 255
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->initAnimator()V
  .line 256
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->doShowAnimation()V
  .line 257
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->doAfterShow()V
    return-void
.end method

.method protected initPopupContent()V
  .registers 8
  .line 48
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V
  .line 49
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/BubbleLayout;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->addInnerContent()V
  :L0
  .line 50
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->atView:Landroid/view/View;
    if-nez v0, :L2
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 51
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "atView() or watchView() must be called for BubbleAttachPopupView before show()\uff01"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 53
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    const/high16 v2, 16672
    invoke-static { v1, v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setElevation(F)V
  .line 55
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    const/4 v2, 0
    invoke-static { v1, v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setShadowRadius(I)V
  .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I
    iput v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetY:I
  .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
    iput v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetX:I
  .line 58
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    move-object v1, v0
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getMaxWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getMaxHeight()I
    move-result v3
  .line 59
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupWidth()I
    move-result v4
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupHeight()I
    move-result v5
    new-instance v6, Lcom/lxj/xpopup/core/BubbleAttachPopupView$1;
    invoke-direct { v6, p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView$1;-><init>(Lcom/lxj/xpopup/core/BubbleAttachPopupView;)V
  .line 58
    invoke-static/range { v1 .. v6 }, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
    return-void
.end method

.method protected isShowUpToTarget()Z
  .registers 5
  .line 262
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->positionByWindowCenter:Z
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 264
    iget v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->centerY:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppHeight(Landroid/content/Context;)I
    move-result v3
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    cmpl-float v0, v0, v3
    if-lez v0, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
  .line 267
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowUp:Z
    if-nez v0, :L3
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v3, Lcom/lxj/xpopup/enums/PopupPosition;->Top:Lcom/lxj/xpopup/enums/PopupPosition;
    if-ne v0, v3, :L4
  :L3
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v3, Lcom/lxj/xpopup/enums/PopupPosition;->Bottom:Lcom/lxj/xpopup/enums/PopupPosition;
    if-eq v0, v3, :L4
    goto :L5
  :L4
    move v1, v2
  :L5
    return v1
.end method

.method public setArrowHeight(I)Lcom/lxj/xpopup/core/BubbleAttachPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "height"
    }
  .end annotation
  .registers 3
  .line 310
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLookLength(I)V
  .line 311
    iget-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->invalidate()V
    return-object p0
.end method

.method public setArrowRadius(I)Lcom/lxj/xpopup/core/BubbleAttachPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radius"
    }
  .end annotation
  .registers 3
  .line 343
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setArrowRadius(I)V
  .line 344
    iget-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->invalidate()V
    return-object p0
.end method

.method public setArrowWidth(I)Lcom/lxj/xpopup/core/BubbleAttachPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "width"
    }
  .end annotation
  .registers 3
  .line 299
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLookWidth(I)V
  .line 300
    iget-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->invalidate()V
    return-object p0
.end method

.method public setBubbleBgColor(I)Lcom/lxj/xpopup/core/BubbleAttachPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "color"
    }
  .end annotation
  .registers 3
  .line 277
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setBubbleColor(I)V
  .line 278
    iget-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->invalidate()V
    return-object p0
.end method

.method public setBubbleRadius(I)Lcom/lxj/xpopup/core/BubbleAttachPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radius"
    }
  .end annotation
  .registers 3
  .line 288
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setBubbleRadius(I)V
  .line 289
    iget-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->invalidate()V
    return-object p0
.end method

.method public setBubbleShadowColor(I)Lcom/lxj/xpopup/core/BubbleAttachPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "color"
    }
  .end annotation
  .registers 3
  .line 332
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setShadowColor(I)V
  .line 333
    iget-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->invalidate()V
    return-object p0
.end method

.method public setBubbleShadowSize(I)Lcom/lxj/xpopup/core/BubbleAttachPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "size"
    }
  .end annotation
  .registers 3
  .line 321
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setShadowRadius(I)V
  .line 322
    iget-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->invalidate()V
    return-object p0
.end method
