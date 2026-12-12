.class public abstract Lcom/lxj/xpopup/core/AttachPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "AttachPopupView.java"

.field protected attachPopupContainer:Landroid/widget/FrameLayout;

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
  .line 32
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 27
    iput p1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->defaultOffsetY:I
  .line 28
    iput p1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->defaultOffsetX:I
    const/4 p1, 0
  .line 119
    iput p1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->translationX:F
    iput p1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->translationY:F
  .line 121
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppHeight(Landroid/content/Context;)I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->maxY:F
  .line 122
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    const/high16 v1, 16672
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->overflow:I
  .line 123
    iput p1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->centerY:F
  .line 33
    sget p1, Lcom/lxj/xpopup/R$id;->attachPopupContainer:I
    invoke-virtual { p0, p1 }, Lcom/lxj/xpopup/core/AttachPopupView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/FrameLayout;
    iput-object p1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->attachPopupContainer:Landroid/widget/FrameLayout;
    return-void
.end method

.method protected addInnerContent()V
  .registers 5
  .line 37
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getImplLayoutId()I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->attachPopupContainer:Landroid/widget/FrameLayout;
    const/4 v3, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 38
    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->attachPopupContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method protected applyBg()V
  .registers 4
  .line 84
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isCreated:Z
    if-nez v0, :L1
  .line 88
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 90
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object v0
    if-eqz v0, :L0
  .line 92
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 93
    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->attachPopupContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 94
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 101
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->attachPopupContainer:Landroid/widget/FrameLayout;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    const/high16 v2, 16672
    invoke-static { v1, v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setElevation(F)V
  :L1
    return-void
.end method

.method public doAttach()V
  .registers 11
  .line 126
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 127
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getNavBarHeight()I
    move-result v0
  .line 128
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppHeight(Landroid/content/Context;)I
    move-result v1
    iget v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->overflow:I
    sub-int/2addr v1, v2
    sub-int/2addr v1, v0
    int-to-float v1, v1
    iput v1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->maxY:F
  .line 129
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->isLayoutRtl(Landroid/content/Context;)Z
    move-result v1
  .line 131
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    const/high16 v3, 16384
    const/4 v4, 1
    const/4 v5, 0
    if-eqz v2, :L14
  .line 132
    sget-object v2, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
    if-eqz v2, :L1
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    sget-object v6, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
    iput-object v6, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
  :L1
  .line 133
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v6, v2, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getActivityContentLeft()I
    move-result v7
    int-to-float v7, v7
    sub-float/2addr v6, v7
    iput v6, v2, Landroid/graphics/PointF;->x:F
  .line 134
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    iput v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->centerY:F
  .line 137
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v6
    int-to-float v6, v6
    add-float/2addr v2, v6
    iget v6, p0, Lcom/lxj/xpopup/core/AttachPopupView;->maxY:F
    cmpl-float v2, v2, v6
    if-lez v2, :L4
  .line 139
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-static { v6 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v6
    int-to-float v6, v6
    div-float/2addr v6, v3
    cmpl-float v2, v2, v6
    if-lez v2, :L2
    move v2, v4
    goto :L3
  :L2
    move v2, v5
  :L3
    iput-boolean v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUp:Z
    goto :L5
  :L4
  .line 141
    iput-boolean v5, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUp:Z
  :L5
  .line 143
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-static { v6 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v6
    int-to-float v6, v6
    div-float/2addr v6, v3
    cmpg-float v2, v2, v6
    if-gez v2, :L6
    goto :L7
  :L6
    move v4, v5
  :L7
    iput-boolean v4, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowLeft:Z
  .line 146
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
  .line 147
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUpToTarget()Z
    move-result v3
    if-eqz v3, :L8
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getStatusBarHeight()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr v0, v3
    iget v3, p0, Lcom/lxj/xpopup/core/AttachPopupView;->overflow:I
    int-to-float v3, v3
    sub-float/2addr v0, v3
    goto :L9
  :L8
  .line 148
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v3
    int-to-float v3, v3
    iget-object v4, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v4, v4, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v4, v4, Landroid/graphics/PointF;->y:F
    sub-float/2addr v3, v4
    iget v4, p0, Lcom/lxj/xpopup/core/AttachPopupView;->overflow:I
    int-to-float v4, v4
    sub-float/2addr v3, v4
    int-to-float v0, v0
    sub-float v0, v3, v0
  :L9
    float-to-int v0, v0
  .line 149
    iget-boolean v3, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowLeft:Z
    if-eqz v3, :L10
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v3
    int-to-float v3, v3
    iget-object v4, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v4, v4, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v4, v4, Landroid/graphics/PointF;->x:F
    sub-float/2addr v3, v4
    goto :L11
  :L10
    iget-object v3, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v3, v3, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->x:F
  :L11
    iget v4, p0, Lcom/lxj/xpopup/core/AttachPopupView;->overflow:I
    int-to-float v4, v4
    sub-float/2addr v3, v4
    float-to-int v3, v3
  .line 150
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    if-le v4, v0, :L12
  .line 151
    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L12
  .line 153
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    if-le v0, v3, :L13
  .line 154
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupWidth()I
    move-result v0
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L13
  .line 156
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 158
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    new-instance v2, Lcom/lxj/xpopup/core/AttachPopupView$3;
    invoke-direct { v2, p0, v1 }, Lcom/lxj/xpopup/core/AttachPopupView$3;-><init>(Lcom/lxj/xpopup/core/AttachPopupView;Z)V
    invoke-virtual { v0, v2 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    goto/16 :L30
  :L14
  .line 201
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/core/PopupInfo;->getAtViewRect()Landroid/graphics/Rect;
    move-result-object v2
  .line 202
    iget v6, v2, Landroid/graphics/Rect;->left:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getActivityContentLeft()I
    move-result v7
    sub-int/2addr v6, v7
    iput v6, v2, Landroid/graphics/Rect;->left:I
  .line 203
    iget v6, v2, Landroid/graphics/Rect;->right:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getActivityContentLeft()I
    move-result v7
    sub-int/2addr v6, v7
    iput v6, v2, Landroid/graphics/Rect;->right:I
  .line 205
    iget v6, v2, Landroid/graphics/Rect;->left:I
    iget v7, v2, Landroid/graphics/Rect;->right:I
    add-int/2addr v6, v7
    div-int/lit8 v6, v6, 2
  .line 209
    iget v7, v2, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v8
    invoke-virtual { v8 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v8
    add-int/2addr v7, v8
    int-to-float v7, v7
    iget v8, p0, Lcom/lxj/xpopup/core/AttachPopupView;->maxY:F
    cmpl-float v7, v7, v8
    if-lez v7, :L15
    move v7, v4
    goto :L16
  :L15
    move v7, v5
  :L16
  .line 210
    iget v8, v2, Landroid/graphics/Rect;->top:I
    iget v9, v2, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v8, v9
    int-to-float v8, v8
    div-float/2addr v8, v3
    iput v8, p0, Lcom/lxj/xpopup/core/AttachPopupView;->centerY:F
    if-eqz v7, :L20
  .line 213
    iget v3, v2, Landroid/graphics/Rect;->top:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getStatusBarHeight()I
    move-result v7
    sub-int/2addr v3, v7
    iget v7, p0, Lcom/lxj/xpopup/core/AttachPopupView;->overflow:I
    sub-int/2addr v3, v7
  .line 214
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v7
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
    if-le v7, v3, :L19
    int-to-float v3, v3
  .line 216
    iget v7, p0, Lcom/lxj/xpopup/core/AttachPopupView;->maxY:F
    iget v8, v2, Landroid/graphics/Rect;->bottom:I
    int-to-float v8, v8
    sub-float/2addr v7, v8
    cmpl-float v3, v3, v7
    if-lez v3, :L17
    move v3, v4
    goto :L18
  :L17
    move v3, v5
  :L18
    iput-boolean v3, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUp:Z
    goto :L21
  :L19
  .line 218
    iput-boolean v4, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUp:Z
    goto :L21
  :L20
  .line 222
    iput-boolean v5, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUp:Z
  :L21
  .line 224
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v3
    div-int/lit8 v3, v3, 2
    if-ge v6, v3, :L22
    goto :L23
  :L22
    move v4, v5
  :L23
    iput-boolean v4, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowLeft:Z
  .line 228
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
  .line 229
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUpToTarget()Z
    move-result v4
    if-eqz v4, :L24
    iget v0, v2, Landroid/graphics/Rect;->top:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getStatusBarHeight()I
    move-result v4
    sub-int/2addr v0, v4
    iget v4, p0, Lcom/lxj/xpopup/core/AttachPopupView;->overflow:I
    sub-int/2addr v0, v4
    goto :L25
  :L24
  .line 230
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-static { v4 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v4
    iget v5, v2, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v4, v5
    iget v5, p0, Lcom/lxj/xpopup/core/AttachPopupView;->overflow:I
    sub-int/2addr v4, v5
    sub-int v0, v4, v0
  :L25
  .line 231
    iget-boolean v4, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowLeft:Z
    if-eqz v4, :L26
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-static { v4 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v4
    iget v5, v2, Landroid/graphics/Rect;->left:I
    sub-int/2addr v4, v5
    goto :L27
  :L26
    iget v4, v2, Landroid/graphics/Rect;->right:I
  :L27
    iget v5, p0, Lcom/lxj/xpopup/core/AttachPopupView;->overflow:I
    sub-int/2addr v4, v5
  .line 232
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
    if-le v5, v0, :L28
  .line 233
    iput v0, v3, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L28
  .line 235
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    if-le v0, v4, :L29
  .line 236
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupWidth()I
    move-result v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, v3, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L29
  .line 238
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 241
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    new-instance v3, Lcom/lxj/xpopup/core/AttachPopupView$4;
    invoke-direct { v3, p0, v1, v2 }, Lcom/lxj/xpopup/core/AttachPopupView$4;-><init>(Lcom/lxj/xpopup/core/AttachPopupView;ZLandroid/graphics/Rect;)V
    invoke-virtual { v0, v3 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  :L30
    return-void
.end method

.method protected doMeasure()V
  .registers 8
  .line 73
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->doMeasure()V
  .line 74
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    move-object v1, v0
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getMaxWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getMaxHeight()I
    move-result v3
  .line 75
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupWidth()I
    move-result v4
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupHeight()I
    move-result v5
    new-instance v6, Lcom/lxj/xpopup/core/AttachPopupView$2;
    invoke-direct { v6, p0 }, Lcom/lxj/xpopup/core/AttachPopupView$2;-><init>(Lcom/lxj/xpopup/core/AttachPopupView;)V
  .line 74
    invoke-static/range { v1 .. v6 }, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
    return-void
.end method

.method protected final getInnerLayoutId()I
  .registers 2
  .line 43
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_attach_popup_view:I
    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
  .registers 5
  .line 303
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUpToTarget()Z
    move-result v0
    if-eqz v0, :L2
  .line 305
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getAnimationDuration()I
    move-result v2
    iget-boolean v3, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowLeft:Z
    if-eqz v3, :L0
    sget-object v3, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeftBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    goto :L1
  :L0
    sget-object v3, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRightBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
  :L1
    invoke-direct { v0, v1, v2, v3 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
    goto :L5
  :L2
  .line 309
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getAnimationDuration()I
    move-result v2
    iget-boolean v3, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowLeft:Z
    if-eqz v3, :L3
    sget-object v3, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeftTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    goto :L4
  :L3
    sget-object v3, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRightTop:Lcom/lxj/xpopup/enums/PopupAnimation;
  :L4
    invoke-direct { v0, v1, v2, v3 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
  :L5
    return-object v0
.end method

.method protected initAndStartAnimation()V
  .registers 1
  .line 284
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->initAnimator()V
  .line 285
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->doShowAnimation()V
  .line 286
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->doAfterShow()V
    return-void
.end method

.method protected initPopupContent()V
  .registers 8
  .line 51
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V
  .line 52
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->attachPopupContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->addInnerContent()V
  :L0
  .line 53
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->atView:Landroid/view/View;
    if-nez v0, :L2
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 54
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "atView() or watchView() must be called for AttachPopupView before show()\uff01"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I
    iput v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->defaultOffsetY:I
  .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
    iput v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->defaultOffsetX:I
  .line 59
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->attachPopupContainer:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setTranslationX(F)V
  .line 60
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->attachPopupContainer:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  .line 61
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->applyBg()V
  .line 62
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    move-object v1, v0
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getMaxWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getMaxHeight()I
    move-result v3
  .line 63
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupWidth()I
    move-result v4
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupHeight()I
    move-result v5
    new-instance v6, Lcom/lxj/xpopup/core/AttachPopupView$1;
    invoke-direct { v6, p0 }, Lcom/lxj/xpopup/core/AttachPopupView$1;-><init>(Lcom/lxj/xpopup/core/AttachPopupView;)V
  .line 62
    invoke-static/range { v1 .. v6 }, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
    return-void
.end method

.method protected isShowUpToTarget()Z
  .registers 5
  .line 291
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->positionByWindowCenter:Z
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 293
    iget v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->centerY:F
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/AttachPopupView;->getContext()Landroid/content/Context;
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
  .line 296
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUp:Z
    if-nez v0, :L3
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v3, Lcom/lxj/xpopup/enums/PopupPosition;->Top:Lcom/lxj/xpopup/enums/PopupPosition;
    if-ne v0, v3, :L4
  :L3
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v3, Lcom/lxj/xpopup/enums/PopupPosition;->Bottom:Lcom/lxj/xpopup/enums/PopupPosition;
    if-eq v0, v3, :L4
    goto :L5
  :L4
    move v1, v2
  :L5
    return v1
.end method
