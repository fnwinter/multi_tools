.class public abstract Lcom/lxj/xpopup/core/DrawerPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "DrawerPopupView.java"

.field public argbEvaluator:Landroid/animation/ArgbEvaluator;

.field currColor:I

.field defaultColor:I

.field protected drawerContentContainer:Landroid/widget/FrameLayout;

.field protected drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

.field mFraction:F

.field paint:Landroid/graphics/Paint;

.field shadowRect:Landroid/graphics/Rect;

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
  .line 32
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 30
    iput p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->mFraction:F
  .line 116
    new-instance p1, Landroid/graphics/Paint;
    invoke-direct { p1 }, Landroid/graphics/Paint;-><init>()V
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->paint:Landroid/graphics/Paint;
  .line 118
    new-instance p1, Landroid/animation/ArgbEvaluator;
    invoke-direct { p1 }, Landroid/animation/ArgbEvaluator;-><init>()V
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    const/4 p1, 0
  .line 119
    iput p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->currColor:I
  .line 120
    iput p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->defaultColor:I
  .line 33
    sget p1, Lcom/lxj/xpopup/R$id;->drawerLayout:I
    invoke-virtual { p0, p1 }, Lcom/lxj/xpopup/core/DrawerPopupView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
  .line 34
    sget p1, Lcom/lxj/xpopup/R$id;->drawerContentContainer:I
    invoke-virtual { p0, p1 }, Lcom/lxj/xpopup/core/DrawerPopupView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/FrameLayout;
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;
    return-void
.end method

.method protected addInnerContent()V
  .registers 5
  .line 38
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getImplLayoutId()I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;
    const/4 v3, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 39
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 40
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 41
    iget-object v2, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v2, :L2
    const/4 v2, -1
  .line 42
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 43
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getPopupWidth()I
    move-result v2
    if-lez v2, :L0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getPopupWidth()I
    move-result v2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L0
  .line 44
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getMaxWidth()I
    move-result v2
    if-lez v2, :L1
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getMaxWidth()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L1
  .line 45
    invoke-virtual { v0, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L2
    return-void
.end method

.method public dismiss()V
  .registers 3
  .line 168
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 169
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;
    if-ne v0, v1, :L1
    return-void
  :L1
  .line 170
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;
    iput-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;
  .line 171
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L2
    invoke-static { p0 }, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V
  :L2
  .line 172
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->clearFocus()V
    const/4 v0, 0
  .line 173
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->doStatusBarColorTransform(Z)V
  .line 175
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->close()V
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 7
  .line 123
    invoke-super { p0, p1 }, Lcom/lxj/xpopup/core/BasePopupView;->dispatchDraw(Landroid/graphics/Canvas;)V
  .line 124
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L1
  .line 125
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->shadowRect:Landroid/graphics/Rect;
    if-nez v0, :L0
  .line 126
    new-instance v0, Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getMeasuredWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getStatusBarHeight()I
    move-result v2
    const/4 v3, 0
    invoke-direct { v0, v3, v3, v1, v2 }, Landroid/graphics/Rect;-><init>(IIII)V
    iput-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->shadowRect:Landroid/graphics/Rect;
  :L0
  .line 128
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->paint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    iget v2, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->mFraction:F
    iget v3, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->defaultColor:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getStatusBarBgColor()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 129
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->shadowRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  :L1
    return-void
.end method

.method protected doAfterDismiss()V
  .registers 5
  .line 160
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L0
  .line 161
    invoke-static { p0 }, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V
  :L0
  .line 162
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->doAfterDismissTask:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 163
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->doAfterDismissTask:Ljava/lang/Runnable;
    const-wide/16 v2, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public doDismissAnimation()V
  .registers 1
    return-void
.end method

.method protected doMeasure()V
  .registers 5
  .line 51
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->doMeasure()V
  .line 52
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 54
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 55
    iget-object v2, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v2, :L3
    const/4 v2, -1
  .line 56
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 57
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getPopupWidth()I
    move-result v2
    if-lez v2, :L1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getPopupWidth()I
    move-result v2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L1
  .line 58
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getMaxWidth()I
    move-result v2
    if-lez v2, :L2
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getMaxWidth()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L2
  .line 59
    invoke-virtual { v0, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L3
    return-void
.end method

.method public doShowAnimation()V
  .registers 2
  .line 151
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->open()V
    const/4 v0, 1
  .line 152
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->doStatusBarColorTransform(Z)V
    return-void
.end method

.method public doStatusBarColorTransform(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "isShow"
    }
  .end annotation
  .registers 5
  .line 133
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L3
  .line 135
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    const/4 v1, 0
    if-eqz p1, :L0
    move v2, v1
    goto :L1
  :L0
  .line 136
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getStatusBarBgColor()I
    move-result v2
  :L1
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    if-eqz p1, :L2
  .line 137
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getStatusBarBgColor()I
    move-result v1
  :L2
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    filled-new-array { v2, p1 }, [Ljava/lang/Object;
    move-result-object p1
  .line 135
    invoke-static { v0, p1 }, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 138
    new-instance v0, Lcom/lxj/xpopup/core/DrawerPopupView$3;
    invoke-direct { v0, p0 }, Lcom/lxj/xpopup/core/DrawerPopupView$3;-><init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 145
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getAnimationDuration()I
    move-result v0
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  :L3
    return-void
.end method

.method protected final getInnerLayoutId()I
  .registers 2
  .line 70
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_drawer_popup_view:I
    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public getPopupImplView()Landroid/view/View;
  .registers 3
  .line 65
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method protected initPopupContent()V
  .registers 3
  .line 75
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V
  .line 76
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->addInnerContent()V
  :L0
  .line 77
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;
    invoke-virtual { v1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    iput-boolean v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->isDismissOnTouchOutside:Z
  .line 78
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    new-instance v1, Lcom/lxj/xpopup/core/DrawerPopupView$1;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/core/DrawerPopupView$1;-><init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->setOnCloseListener(Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;)V
  .line 97
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 98
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/DrawerPopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 99
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;
    if-nez v1, :L1
    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;
    goto :L2
  :L1
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;
  :L2
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->setDrawerPosition(Lcom/lxj/xpopup/enums/PopupPosition;)V
  .line 100
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Z
    iput-boolean v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->enableDrag:Z
  .line 101
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    new-instance v1, Lcom/lxj/xpopup/core/DrawerPopupView$2;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/core/DrawerPopupView$2;-><init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method
