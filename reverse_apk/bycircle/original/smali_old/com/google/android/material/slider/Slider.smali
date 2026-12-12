.class public Lcom/google/android/material/slider/Slider;
.super Lcom/google/android/material/slider/BaseSlider;
.source "Slider.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/slider/Slider$OnSliderTouchListener;,
    Lcom/google/android/material/slider/Slider$OnChangeListener;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/android/material/slider/BaseSlider<",
    "Lcom/google/android/material/slider/Slider;",
    "Lcom/google/android/material/slider/Slider$OnChangeListener;",
    "Lcom/google/android/material/slider/Slider$OnSliderTouchListener;",
    ">;"
  }
.end annotation

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 68
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/slider/Slider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 72
    sget v0, Lcom/google/android/material/R$attr;->sliderStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/slider/Slider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 76
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/slider/BaseSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const p3, 16842788
  .line 77
    filled-new-array { p3 }, [I
    move-result-object p3
    invoke-virtual { p1, p2, p3 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
    const/4 p2, 0
  .line 78
    invoke-virtual { p1, p2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L0
    const/4 p3, 0
  .line 79
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/slider/Slider;->setValue(F)V
  :L0
  .line 81
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method public bridge synthetic addOnChangeListener(Lcom/google/android/material/slider/BaseOnChangeListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->addOnChangeListener(Lcom/google/android/material/slider/BaseOnChangeListener;)V
    return-void
.end method

.method public bridge synthetic addOnSliderTouchListener(Lcom/google/android/material/slider/BaseOnSliderTouchListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->addOnSliderTouchListener(Lcom/google/android/material/slider/BaseOnSliderTouchListener;)V
    return-void
.end method

.method public bridge synthetic clearOnChangeListeners()V
  .registers 1
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->clearOnChangeListeners()V
    return-void
.end method

.method public bridge synthetic clearOnSliderTouchListeners()V
  .registers 1
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->clearOnSliderTouchListeners()V
    return-void
.end method

.method public bridge synthetic dispatchHoverEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic dispatchKeyEvent(Landroid/view/KeyEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic getAccessibilityClassName()Ljava/lang/CharSequence;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getAccessibilityClassName()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getActiveThumbIndex()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getActiveThumbIndex()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getFocusedThumbIndex()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getFocusedThumbIndex()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getHaloRadius()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getHaloRadius()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getHaloTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getHaloTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getLabelBehavior()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getLabelBehavior()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getStepSize()F
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getStepSize()F
    move-result v0
    return v0
.end method

.method public bridge synthetic getThumbElevation()F
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getThumbElevation()F
    move-result v0
    return v0
.end method

.method public bridge synthetic getThumbHeight()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getThumbHeight()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getThumbRadius()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getThumbRadius()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getThumbStrokeColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getThumbStrokeColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getThumbStrokeWidth()F
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getThumbStrokeWidth()F
    move-result v0
    return v0
.end method

.method public bridge synthetic getThumbTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getThumbTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getThumbTrackGapSize()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getThumbTrackGapSize()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getThumbWidth()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getThumbWidth()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTickActiveRadius()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTickActiveRadius()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTickActiveTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTickActiveTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTickInactiveRadius()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTickInactiveRadius()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTickInactiveTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTickInactiveTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTickTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTickTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTickVisibilityMode()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTickVisibilityMode()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTrackActiveTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackActiveTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTrackCornerSize()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackCornerSize()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTrackHeight()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackHeight()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTrackIconActiveColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackIconActiveColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTrackIconActiveEnd()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackIconActiveEnd()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTrackIconActiveStart()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackIconActiveStart()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTrackIconInactiveColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackIconInactiveColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTrackIconInactiveEnd()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackIconInactiveEnd()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTrackIconInactiveStart()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackIconInactiveStart()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTrackIconSize()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackIconSize()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTrackInactiveTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackInactiveTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTrackInsideCornerSize()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackInsideCornerSize()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTrackSidePadding()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackSidePadding()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTrackStopIndicatorSize()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackStopIndicatorSize()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getTrackTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getTrackWidth()I
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackWidth()I
    move-result v0
    return v0
.end method

.method public getValue()F
  .registers 3
  .line 91
    invoke-virtual { p0 }, Lcom/google/android/material/slider/Slider;->getValues()Ljava/util/List;
    move-result-object v0
    const/4 v1, 0
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    return v0
.end method

.method public bridge synthetic getValueFrom()F
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getValueFrom()F
    move-result v0
    return v0
.end method

.method public bridge synthetic getValueTo()F
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->getValueTo()F
    move-result v0
    return v0
.end method

.method public bridge synthetic hasLabelFormatter()Z
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->hasLabelFormatter()Z
    move-result v0
    return v0
.end method

.method public bridge synthetic isCentered()Z
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->isCentered()Z
    move-result v0
    return v0
.end method

.method public bridge synthetic isTickVisible()Z
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->isTickVisible()Z
    move-result v0
    return v0
.end method

.method public bridge synthetic isVertical()Z
  .registers 2
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    return v0
.end method

.method public bridge synthetic onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    return-void
.end method

.method public bridge synthetic onKeyDown(ILandroid/view/KeyEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 47
    invoke-super { p0, p1, p2 }, Lcom/google/android/material/slider/BaseSlider;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic onKeyUp(ILandroid/view/KeyEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 47
    invoke-super { p0, p1, p2 }, Lcom/google/android/material/slider/BaseSlider;->onKeyUp(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic onTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic onVisibilityAggregated(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->onVisibilityAggregated(Z)V
    return-void
.end method

.method protected pickActiveThumb()Z
  .registers 4
  .line 132
    invoke-virtual { p0 }, Lcom/google/android/material/slider/Slider;->getActiveThumbIndex()I
    move-result v0
    const/4 v1, -1
    const/4 v2, 1
    if-eq v0, v1, :L0
    return v2
  :L0
    const/4 v0, 0
  .line 136
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/Slider;->setActiveThumbIndex(I)V
    return v2
.end method

.method public bridge synthetic removeOnChangeListener(Lcom/google/android/material/slider/BaseOnChangeListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->removeOnChangeListener(Lcom/google/android/material/slider/BaseOnChangeListener;)V
    return-void
.end method

.method public bridge synthetic removeOnSliderTouchListener(Lcom/google/android/material/slider/BaseOnSliderTouchListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->removeOnSliderTouchListener(Lcom/google/android/material/slider/BaseOnSliderTouchListener;)V
    return-void
.end method

.method public bridge synthetic scheduleTooltipTimeout()V
  .registers 1
  .line 47
    invoke-super { p0 }, Lcom/google/android/material/slider/BaseSlider;->scheduleTooltipTimeout()V
    return-void
.end method

.method public bridge synthetic setCentered(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setCentered(Z)V
    return-void
.end method

.method public setCustomThumbDrawable(I)V
  .registers 2
  .line 119
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setCustomThumbDrawable(I)V
    return-void
.end method

.method public setCustomThumbDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 127
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setCustomThumbDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public bridge synthetic setEnabled(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setEnabled(Z)V
    return-void
.end method

.method public bridge synthetic setFocusedThumbIndex(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setFocusedThumbIndex(I)V
    return-void
.end method

.method public bridge synthetic setHaloRadius(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setHaloRadius(I)V
    return-void
.end method

.method public bridge synthetic setHaloRadiusResource(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setHaloRadiusResource(I)V
    return-void
.end method

.method public bridge synthetic setHaloTintList(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setHaloTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setLabelBehavior(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setLabelBehavior(I)V
    return-void
.end method

.method public bridge synthetic setLabelFormatter(Lcom/google/android/material/slider/LabelFormatter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setLabelFormatter(Lcom/google/android/material/slider/LabelFormatter;)V
    return-void
.end method

.method public bridge synthetic setOrientation(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setOrientation(I)V
    return-void
.end method

.method public bridge synthetic setStepSize(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setStepSize(F)V
    return-void
.end method

.method public bridge synthetic setThumbElevation(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbElevation(F)V
    return-void
.end method

.method public bridge synthetic setThumbElevationResource(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbElevationResource(I)V
    return-void
.end method

.method public bridge synthetic setThumbHeight(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbHeight(I)V
    return-void
.end method

.method public bridge synthetic setThumbHeightResource(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbHeightResource(I)V
    return-void
.end method

.method public bridge synthetic setThumbRadius(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbRadius(I)V
    return-void
.end method

.method public bridge synthetic setThumbRadiusResource(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbRadiusResource(I)V
    return-void
.end method

.method public bridge synthetic setThumbStrokeColor(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setThumbStrokeColorResource(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeColorResource(I)V
    return-void
.end method

.method public bridge synthetic setThumbStrokeWidth(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeWidth(F)V
    return-void
.end method

.method public bridge synthetic setThumbStrokeWidthResource(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeWidthResource(I)V
    return-void
.end method

.method public bridge synthetic setThumbTintList(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setThumbTrackGapSize(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbTrackGapSize(I)V
    return-void
.end method

.method public bridge synthetic setThumbWidth(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V
    return-void
.end method

.method public bridge synthetic setThumbWidthResource(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbWidthResource(I)V
    return-void
.end method

.method public bridge synthetic setTickActiveRadius(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickActiveRadius(I)V
    return-void
.end method

.method public bridge synthetic setTickActiveTintList(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickActiveTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setTickInactiveRadius(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickInactiveRadius(I)V
    return-void
.end method

.method public bridge synthetic setTickInactiveTintList(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickInactiveTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setTickTintList(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setTickVisibilityMode(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickVisibilityMode(I)V
    return-void
.end method

.method public bridge synthetic setTickVisible(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickVisible(Z)V
    return-void
.end method

.method public bridge synthetic setTrackActiveTintList(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackActiveTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setTrackCornerSize(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackCornerSize(I)V
    return-void
.end method

.method public bridge synthetic setTrackHeight(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackHeight(I)V
    return-void
.end method

.method public bridge synthetic setTrackIconActiveColor(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setTrackIconActiveEnd(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveEnd(I)V
    return-void
.end method

.method public bridge synthetic setTrackIconActiveEnd(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveEnd(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public bridge synthetic setTrackIconActiveStart(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveStart(I)V
    return-void
.end method

.method public bridge synthetic setTrackIconActiveStart(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveStart(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public bridge synthetic setTrackIconInactiveColor(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setTrackIconInactiveEnd(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveEnd(I)V
    return-void
.end method

.method public bridge synthetic setTrackIconInactiveEnd(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveEnd(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public bridge synthetic setTrackIconInactiveStart(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveStart(I)V
    return-void
.end method

.method public bridge synthetic setTrackIconInactiveStart(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveStart(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public bridge synthetic setTrackIconSize(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconSize(I)V
    return-void
.end method

.method public bridge synthetic setTrackInactiveTintList(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackInactiveTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public bridge synthetic setTrackInsideCornerSize(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackInsideCornerSize(I)V
    return-void
.end method

.method public bridge synthetic setTrackStopIndicatorSize(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackStopIndicatorSize(I)V
    return-void
.end method

.method public bridge synthetic setTrackTintList(Landroid/content/res/ColorStateList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setValue(F)V
  .registers 4
    const/4 v0, 1
  .line 111
    new-array v0, v0, [Ljava/lang/Float;
    const/4 v1, 0
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    aput-object p1, v0, v1
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/Slider;->setValues([Ljava/lang/Float;)V
    return-void
.end method

.method public bridge synthetic setValueFrom(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setValueFrom(F)V
    return-void
.end method

.method public bridge synthetic setValueTo(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 47
    invoke-super { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setValueTo(F)V
    return-void
.end method
