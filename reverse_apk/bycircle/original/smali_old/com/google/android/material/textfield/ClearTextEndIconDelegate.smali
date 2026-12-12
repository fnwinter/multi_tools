.class Lcom/google/android/material/textfield/ClearTextEndIconDelegate;
.super Lcom/google/android/material/textfield/EndIconDelegate;
.source "ClearTextEndIconDelegate.java"

.field private final static ANIMATION_SCALE_FROM_VALUE:F = 0.8F

.field private final static DEFAULT_ANIMATION_FADE_DURATION:I = 100

.field private final static DEFAULT_ANIMATION_SCALE_DURATION:I = 150

.field private final animationFadeDuration:I

.field private final animationFadeInterpolator:Landroid/animation/TimeInterpolator;

.field private final animationScaleDuration:I

.field private final animationScaleInterpolator:Landroid/animation/TimeInterpolator;

.field private editText:Landroid/widget/EditText;

.field private iconInAnim:Landroid/animation/AnimatorSet;

.field private iconOutAnim:Landroid/animation/ValueAnimator;

.field private final onFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

.field private final onIconClickListener:Landroid/view/View$OnClickListener;

.method constructor <init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
  .registers 5
  .line 67
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/EndIconDelegate;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
  .line 49
    new-instance v0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/textfield/ClearTextEndIconDelegate;)V
    iput-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->onIconClickListener:Landroid/view/View$OnClickListener;
  .line 60
    new-instance v0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda1;
    invoke-direct { v0, p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/material/textfield/ClearTextEndIconDelegate;)V
    iput-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->onFocusChangeListener:Landroid/view/View$OnFocusChangeListener;
  .line 70
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$attr;->motionDurationShort3:I
    const/16 v2, 100
  .line 69
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animationFadeDuration:I
  .line 73
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$attr;->motionDurationShort3:I
    const/16 v2, 150
  .line 72
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animationScaleDuration:I
  .line 76
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$attr;->motionEasingLinearInterpolator:I
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 75
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animationFadeInterpolator:Landroid/animation/TimeInterpolator;
  .line 81
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object p1
    sget v0, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sget-object v1, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 80
    invoke-static { p1, v0, v1 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animationScaleInterpolator:Landroid/animation/TimeInterpolator;
    return-void
.end method

.method private animateIcon(Z)V
  .registers 4
  .line 148
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isEndIconVisible()Z
    move-result v0
    if-ne v0, p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz p1, :L2
  .line 149
    iget-object v1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconInAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v1 }, Landroid/animation/AnimatorSet;->isRunning()Z
    move-result v1
    if-nez v1, :L2
  .line 150
    iget-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconOutAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->cancel()V
  .line 151
    iget-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconInAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { p1 }, Landroid/animation/AnimatorSet;->start()V
    if-eqz v0, :L3
  .line 153
    iget-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconInAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { p1 }, Landroid/animation/AnimatorSet;->end()V
    goto :L3
  :L2
    if-nez p1, :L3
  .line 156
    iget-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconInAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { p1 }, Landroid/animation/AnimatorSet;->cancel()V
  .line 157
    iget-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconOutAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    if-eqz v0, :L3
  .line 159
    iget-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconOutAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->end()V
  :L3
    return-void
.end method

.method private varargs getAlphaAnimator([F)Landroid/animation/ValueAnimator;
  .registers 4
  .line 187
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 188
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animationFadeInterpolator:Landroid/animation/TimeInterpolator;
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 189
    iget v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animationFadeDuration:I
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 190
    new-instance v0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda2;
    invoke-direct { v0, p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda2;-><init>(Lcom/google/android/material/textfield/ClearTextEndIconDelegate;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    return-object p1
.end method

.method private getScaleAnimator()Landroid/animation/ValueAnimator;
  .registers 4
    const/4 v0, 2
  .line 199
    new-array v0, v0, [F
    fill-array-data v0, :L0
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 200
    iget-object v1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animationScaleInterpolator:Landroid/animation/TimeInterpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 201
    iget v1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animationScaleDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 202
    new-instance v1, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda4;-><init>(Lcom/google/android/material/textfield/ClearTextEndIconDelegate;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    return-object v0
  :L0
  .array-data 4
    -51t -52t 76t 63t
    0t 0t -128t 63t
  .end array-data
.end method

.method private initAnimators()V
  .registers 7
  .line 165
    invoke-direct { p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->getScaleAnimator()Landroid/animation/ValueAnimator;
    move-result-object v0
    const/4 v1, 2
  .line 166
    new-array v2, v1, [F
    fill-array-data v2, :L0
    invoke-direct { p0, v2 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->getAlphaAnimator([F)Landroid/animation/ValueAnimator;
    move-result-object v2
  .line 167
    new-instance v3, Landroid/animation/AnimatorSet;
    invoke-direct { v3 }, Landroid/animation/AnimatorSet;-><init>()V
    iput-object v3, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconInAnim:Landroid/animation/AnimatorSet;
  .line 168
    new-array v4, v1, [Landroid/animation/Animator;
    const/4 v5, 0
    aput-object v0, v4, v5
    const/4 v0, 1
    aput-object v2, v4, v0
    invoke-virtual { v3, v4 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 169
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconInAnim:Landroid/animation/AnimatorSet;
    new-instance v2, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$1;
    invoke-direct { v2, p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$1;-><init>(Lcom/google/android/material/textfield/ClearTextEndIconDelegate;)V
    invoke-virtual { v0, v2 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 176
    new-array v0, v1, [F
    fill-array-data v0, :L1
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->getAlphaAnimator([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->iconOutAnim:Landroid/animation/ValueAnimator;
  .line 177
    new-instance v1, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$2;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$2;-><init>(Lcom/google/android/material/textfield/ClearTextEndIconDelegate;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
  :L1
  .array-data 4
    0t 0t -128t 63t
    0t 0t 0t 0t
  .end array-data
.end method

.method private shouldBeVisible()Z
  .registers 2
  .line 211
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->editText:Landroid/widget/EditText;
    if-eqz v0, :L1
  .line 212
    invoke-virtual { v0 }, Landroid/widget/EditText;->hasFocus()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->hasFocus()Z
    move-result v0
    if-eqz v0, :L1
  :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->editText:Landroid/widget/EditText;
  .line 213
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->length()I
    move-result v0
    if-lez v0, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method afterEditTextChanged(Landroid/text/Editable;)V
  .registers 2
  .line 131
    iget-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getSuffixText()Ljava/lang/CharSequence;
    move-result-object p1
    if-eqz p1, :L0
    return-void
  :L0
  .line 134
    invoke-direct { p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->shouldBeVisible()Z
    move-result p1
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animateIcon(Z)V
    return-void
.end method

.method getIconContentDescriptionResId()I
  .registers 2
  .line 107
    sget v0, Lcom/google/android/material/R$string;->clear_text_end_icon_content_description:I
    return v0
.end method

.method getIconDrawableResId()I
  .registers 2
  .line 102
    sget v0, Lcom/google/android/material/R$drawable;->mtrl_ic_cancel:I
    return v0
.end method

.method getOnEditTextFocusChangeListener()Landroid/view/View$OnFocusChangeListener;
  .registers 2
  .line 139
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->onFocusChangeListener:Landroid/view/View$OnFocusChangeListener;
    return-object v0
.end method

.method getOnIconClickListener()Landroid/view/View$OnClickListener;
  .registers 2
  .line 120
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->onIconClickListener:Landroid/view/View$OnClickListener;
    return-object v0
.end method

.method getOnIconViewFocusChangeListener()Landroid/view/View$OnFocusChangeListener;
  .registers 2
  .line 144
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->onFocusChangeListener:Landroid/view/View$OnFocusChangeListener;
    return-object v0
.end method

.method synthetic lambda$getAlphaAnimator$3$com\u002dgoogle\u002dandroid\u002dmaterial\u002dtextfield\u002dClearTextEndIconDelegate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 191
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
  .line 192
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setAlpha(F)V
    return-void
.end method

.method synthetic lambda$getScaleAnimator$4$com\u002dgoogle\u002dandroid\u002dmaterial\u002dtextfield\u002dClearTextEndIconDelegate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 203
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
  .line 204
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setScaleX(F)V
  .line 205
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setScaleY(F)V
    return-void
.end method

.method synthetic lambda$new$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dtextfield\u002dClearTextEndIconDelegate(Landroid/view/View;)V
  .registers 2
  .line 50
    iget-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->editText:Landroid/widget/EditText;
    if-nez p1, :L0
    return-void
  :L0
  .line 53
    invoke-virtual { p1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p1
    if-eqz p1, :L1
  .line 55
    invoke-interface { p1 }, Landroid/text/Editable;->clear()V
  :L1
  .line 57
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->refreshIconState()V
    return-void
.end method

.method synthetic lambda$new$1$com\u002dgoogle\u002dandroid\u002dmaterial\u002dtextfield\u002dClearTextEndIconDelegate(Landroid/view/View;Z)V
  .registers 3
  .line 61
    invoke-direct { p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->shouldBeVisible()Z
    move-result p1
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animateIcon(Z)V
    return-void
.end method

.method synthetic lambda$tearDown$2$com\u002dgoogle\u002dandroid\u002dmaterial\u002dtextfield\u002dClearTextEndIconDelegate()V
  .registers 2
  .line 0
    const/4 v0, 1
  .line 96
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animateIcon(Z)V
    return-void
.end method

.method public onEditTextAttached(Landroid/widget/EditText;)V
  .registers 3
  .line 125
    iput-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->editText:Landroid/widget/EditText;
  .line 126
    iget-object p1, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-direct { p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->shouldBeVisible()Z
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setEndIconVisible(Z)V
    return-void
.end method

.method onSuffixVisibilityChanged(Z)V
  .registers 3
  .line 112
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getSuffixText()Ljava/lang/CharSequence;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 115
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->animateIcon(Z)V
    return-void
.end method

.method setUp()V
  .registers 1
  .line 88
    invoke-direct { p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->initAnimators()V
    return-void
.end method

.method tearDown()V
  .registers 3
  .line 93
    iget-object v0, p0, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;->editText:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 94
    new-instance v1, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda3;-><init>(Lcom/google/android/material/textfield/ClearTextEndIconDelegate;)V
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z
  :L0
    return-void
.end method
