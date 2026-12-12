.class public Lcom/lxj/xpopup/core/BottomPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "BottomPopupView.java"

.field protected bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

.field private translateAnimator:Lcom/lxj/xpopup/animator/TranslateAnimator;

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
  .line 25
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V
  .line 26
    sget p1, Lcom/lxj/xpopup/R$id;->bottomPopupContainer:I
    invoke-virtual { p0, p1 }, Lcom/lxj/xpopup/core/BottomPopupView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/lxj/xpopup/widget/SmartDragLayout;
    iput-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    return-void
.end method

.method protected addInnerContent()V
  .registers 5
  .line 30
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getImplLayoutId()I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    const/4 v3, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 31
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    invoke-virtual { v1, v0 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method public dismiss()V
  .registers 3
  .line 151
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 152
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Z
    if-eqz v0, :L3
  .line 153
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;
    if-ne v0, v1, :L1
    return-void
  :L1
  .line 154
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;
    iput-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;
  .line 155
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L2
    invoke-static { p0 }, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V
  :L2
  .line 156
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->clearFocus()V
  .line 157
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->close()V
    goto :L4
  :L3
  .line 159
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V
  :L4
    return-void
.end method

.method protected doAfterDismiss()V
  .registers 5
  .line 129
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 130
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Z
    if-eqz v0, :L2
  .line 131
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L1
  .line 132
    invoke-static { p0 }, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V
  :L1
  .line 133
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->doAfterDismissTask:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 134
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->doAfterDismissTask:Ljava/lang/Runnable;
    const-wide/16 v2, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L3
  :L2
  .line 136
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismiss()V
  :L3
    return-void
.end method

.method public doDismissAnimation()V
  .registers 2
  .line 117
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 118
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Z
    if-eqz v0, :L2
  .line 119
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasBlurBg:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;
    if-eqz v0, :L1
  .line 120
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/animator/BlurAnimator;->animateDismiss()V
  :L1
  .line 122
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->close()V
    goto :L3
  :L2
  .line 124
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->doDismissAnimation()V
  :L3
    return-void
.end method

.method protected doMeasure()V
  .registers 8
  .line 97
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->doMeasure()V
  .line 98
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    move-object v1, v0
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getMaxWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getMaxHeight()I
    move-result v3
  .line 99
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupWidth()I
    move-result v4
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupHeight()I
    move-result v5
    const/4 v6, 0
  .line 98
    invoke-static/range { v1 .. v6 }, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
    return-void
.end method

.method public doShowAnimation()V
  .registers 2
  .line 104
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 105
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Z
    if-eqz v0, :L2
  .line 106
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasBlurBg:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;
    if-eqz v0, :L1
  .line 107
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/animator/BlurAnimator;->animateShow()V
  :L1
  .line 109
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->open()V
    goto :L3
  :L2
  .line 111
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->doShowAnimation()V
  :L3
    return-void
.end method

.method protected getImplLayoutId()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method protected final getInnerLayoutId()I
  .registers 2
  .line 36
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_bottom_popup_view:I
    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
  .registers 6
  .line 143
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 144
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->translateAnimator:Lcom/lxj/xpopup/animator/TranslateAnimator;
    if-nez v0, :L1
    new-instance v0, Lcom/lxj/xpopup/animator/TranslateAnimator;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getAnimationDuration()I
    move-result v3
    sget-object v4, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-direct { v0, v2, v3, v4 }, Lcom/lxj/xpopup/animator/TranslateAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
    iput-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->translateAnimator:Lcom/lxj/xpopup/animator/TranslateAnimator;
  :L1
  .line 146
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Z
    if-eqz v0, :L2
    goto :L3
  :L2
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->translateAnimator:Lcom/lxj/xpopup/animator/TranslateAnimator;
  :L3
    return-object v1
.end method

.method protected initPopupContent()V
  .registers 8
  .line 41
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V
  .line 42
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->getChildCount()I
    move-result v0
    if-nez v0, :L0
  .line 43
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->addInnerContent()V
  :L0
  .line 45
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getAnimationDuration()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->setDuration(I)V
  .line 46
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Z
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->enableDrag(Z)V
  .line 47
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Z
    if-eqz v0, :L1
  .line 48
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    const/4 v1, 0
    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;
  .line 49
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 50
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
    goto :L2
  :L1
  .line 52
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 53
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
  :L2
  .line 55
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;
    invoke-virtual { v1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->dismissOnTouchOutside(Z)V
  .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->isThreeDrag:Z
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->isThreeDrag(Z)V
  .line 58
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    move-object v1, v0
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getMaxWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getMaxHeight()I
    move-result v3
  .line 59
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupWidth()I
    move-result v4
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupHeight()I
    move-result v5
    const/4 v6, 0
  .line 58
    invoke-static/range { v1 .. v6 }, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
  .line 61
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    new-instance v1, Lcom/lxj/xpopup/core/BottomPopupView$1;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/core/BottomPopupView$1;-><init>(Lcom/lxj/xpopup/core/BottomPopupView;)V
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->setOnCloseListener(Lcom/lxj/xpopup/widget/SmartDragLayout$OnCloseListener;)V
  .line 80
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;
    new-instance v1, Lcom/lxj/xpopup/core/BottomPopupView$2;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/core/BottomPopupView$2;-><init>(Lcom/lxj/xpopup/core/BottomPopupView;)V
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/SmartDragLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .line 174
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->translateAnimator:Lcom/lxj/xpopup/animator/TranslateAnimator;
    if-eqz v0, :L0
  .line 175
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->translateAnimator:Lcom/lxj/xpopup/animator/TranslateAnimator;
    iget v1, v1, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationX:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 176
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->translateAnimator:Lcom/lxj/xpopup/animator/TranslateAnimator;
    iget v1, v1, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationY:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 177
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->translateAnimator:Lcom/lxj/xpopup/animator/TranslateAnimator;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/lxj/xpopup/animator/TranslateAnimator;->hasInit:Z
  :L0
  .line 179
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->onDetachedFromWindow()V
    return-void
.end method
