.class final Lcom/google/android/material/textfield/IndicatorViewController;
.super Ljava/lang/Object;
.source "IndicatorViewController.java"

.field private final static CAPTION_STATE_ERROR:I = 1

.field private final static CAPTION_STATE_HELPER_TEXT:I = 2

.field private final static CAPTION_STATE_NONE:I = 0

.field final static COUNTER_INDEX:I = 2

.field private final static DEFAULT_CAPTION_FADE_ANIMATION_DURATION:I = 167

.field private final static DEFAULT_CAPTION_TRANSLATION_Y_ANIMATION_DURATION:I = 217

.field final static ERROR_INDEX:I = 0

.field final static HELPER_INDEX:I = 1

.field private captionAnimator:Landroid/animation/Animator;

.field private captionArea:Landroid/widget/FrameLayout;

.field private captionDisplayed:I

.field private final captionFadeInAnimationDuration:I

.field private final captionFadeInAnimationInterpolator:Landroid/animation/TimeInterpolator;

.field private final captionFadeOutAnimationDuration:I

.field private final captionFadeOutAnimationInterpolator:Landroid/animation/TimeInterpolator;

.field private captionToShow:I

.field private final captionTranslationYAnimationDuration:I

.field private final captionTranslationYAnimationInterpolator:Landroid/animation/TimeInterpolator;

.field private final captionTranslationYPx:F

.field private final context:Landroid/content/Context;

.field private errorEnabled:Z

.field private errorText:Ljava/lang/CharSequence;

.field private errorTextAppearance:I

.field private errorView:Landroid/widget/TextView;

.field private errorViewAccessibilityLiveRegion:I

.field private errorViewContentDescription:Ljava/lang/CharSequence;

.field private errorViewTextColor:Landroid/content/res/ColorStateList;

.field private helperText:Ljava/lang/CharSequence;

.field private helperTextEnabled:Z

.field private helperTextTextAppearance:I

.field private helperTextView:Landroid/widget/TextView;

.field private helperTextViewTextColor:Landroid/content/res/ColorStateList;

.field private indicatorArea:Landroid/widget/LinearLayout;

.field private indicatorsAdded:I

.field private final textInputView:Lcom/google/android/material/textfield/TextInputLayout;

.field private typeface:Landroid/graphics/Typeface;

.method public constructor <init>(Lcom/google/android/material/textfield/TextInputLayout;)V
  .registers 4
  .line 131
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 132
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->context:Landroid/content/Context;
  .line 133
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
  .line 135
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget v1, Lcom/google/android/material/R$dimen;->design_textinput_caption_translate_y:I
    invoke-virtual { p1, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    int-to-float p1, p1
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionTranslationYPx:F
  .line 136
    sget p1, Lcom/google/android/material/R$attr;->motionDurationShort4:I
    const/16 v1, 217
  .line 137
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionTranslationYAnimationDuration:I
  .line 139
    sget p1, Lcom/google/android/material/R$attr;->motionDurationMedium4:I
    const/16 v1, 167
  .line 140
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeInAnimationDuration:I
  .line 142
    sget p1, Lcom/google/android/material/R$attr;->motionDurationShort4:I
  .line 143
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeOutAnimationDuration:I
  .line 145
    sget p1, Lcom/google/android/material/R$attr;->motionEasingEmphasizedDecelerateInterpolator:I
    sget-object v1, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 146
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionTranslationYAnimationInterpolator:Landroid/animation/TimeInterpolator;
  .line 150
    sget p1, Lcom/google/android/material/R$attr;->motionEasingEmphasizedDecelerateInterpolator:I
    sget-object v1, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 151
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeInAnimationInterpolator:Landroid/animation/TimeInterpolator;
  .line 155
    sget p1, Lcom/google/android/material/R$attr;->motionEasingLinearInterpolator:I
    sget-object v1, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 156
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeOutAnimationInterpolator:Landroid/animation/TimeInterpolator;
    return-void
.end method

.method static synthetic access$002(Lcom/google/android/material/textfield/IndicatorViewController;I)I
  .registers 2
  .line 64
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    return p1
.end method

.method static synthetic access$102(Lcom/google/android/material/textfield/IndicatorViewController;Landroid/animation/Animator;)Landroid/animation/Animator;
  .registers 2
  .line 64
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionAnimator:Landroid/animation/Animator;
    return-object p1
.end method

.method static synthetic access$200(Lcom/google/android/material/textfield/IndicatorViewController;)Landroid/widget/TextView;
  .registers 1
  .line 64
    iget-object p0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    return-object p0
.end method

.method static synthetic access$300(Lcom/google/android/material/textfield/IndicatorViewController;)Lcom/google/android/material/textfield/TextInputLayout;
  .registers 1
  .line 64
    iget-object p0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    return-object p0
.end method

.method private canAdjustIndicatorPadding()Z
  .registers 2
  .line 422
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private createCaptionAnimators(Ljava/util/List;ZLandroid/widget/TextView;III)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/animation/Animator;",
      ">;Z",
      "Landroid/widget/TextView;",
      "III)V"
    }
  .end annotation
  .registers 9
    if-eqz p3, :L5
    if-nez p2, :L0
    goto :L5
  :L0
    if-eq p4, p6, :L1
    if-ne p4, p5, :L5
  :L1
    if-ne p6, p4, :L2
    const/4 p2, 1
    goto :L3
  :L2
    const/4 p2, 0
  :L3
  .line 342
    invoke-direct { p0, p3, p2 }, Lcom/google/android/material/textfield/IndicatorViewController;->createCaptionOpacityAnimator(Landroid/widget/TextView;Z)Landroid/animation/ObjectAnimator;
    move-result-object p2
    if-ne p4, p6, :L4
    if-eqz p5, :L4
  .line 346
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeOutAnimationDuration:I
    int-to-long v0, v0
    invoke-virtual { p2, v0, v1 }, Landroid/animation/Animator;->setStartDelay(J)V
  :L4
  .line 348
    invoke-interface { p1, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    if-ne p6, p4, :L5
    if-eqz p5, :L5
  .line 350
    invoke-direct { p0, p3 }, Lcom/google/android/material/textfield/IndicatorViewController;->createCaptionTranslationYAnimator(Landroid/widget/TextView;)Landroid/animation/ObjectAnimator;
    move-result-object p2
  .line 351
    iget p3, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeOutAnimationDuration:I
    int-to-long p3, p3
    invoke-virtual { p2, p3, p4 }, Landroid/animation/Animator;->setStartDelay(J)V
  .line 352
    invoke-interface { p1, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L5
    return-void
.end method

.method private createCaptionOpacityAnimator(Landroid/widget/TextView;Z)Landroid/animation/ObjectAnimator;
  .registers 7
    if-eqz p2, :L0
    const/high16 v0, 16256
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 359
    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;
    const/4 v2, 1
    new-array v2, v2, [F
    const/4 v3, 0
    aput v0, v2, v3
    invoke-static { p1, v1, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
    if-eqz p2, :L2
  .line 360
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeInAnimationDuration:I
    goto :L3
  :L2
  .line 361
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeOutAnimationDuration:I
  :L3
    int-to-long v0, v0
  .line 360
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
    if-eqz p2, :L4
  .line 362
    iget-object p2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeInAnimationInterpolator:Landroid/animation/TimeInterpolator;
    goto :L5
  :L4
  .line 363
    iget-object p2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionFadeOutAnimationInterpolator:Landroid/animation/TimeInterpolator;
  :L5
  .line 362
    invoke-virtual { p1, p2 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    return-object p1
.end method

.method private createCaptionTranslationYAnimator(Landroid/widget/TextView;)Landroid/animation/ObjectAnimator;
  .registers 6
  .line 368
    sget-object v0, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;
    iget v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionTranslationYPx:F
    neg-float v1, v1
    const/4 v2, 2
    new-array v2, v2, [F
    const/4 v3, 0
    aput v1, v2, v3
    const/4 v1, 0
    const/4 v3, 1
    aput v1, v2, v3
  .line 369
    invoke-static { p1, v0, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 370
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionTranslationYAnimationDuration:I
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 371
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionTranslationYAnimationInterpolator:Landroid/animation/TimeInterpolator;
    invoke-virtual { p1, v0 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    return-object p1
.end method

.method private getCaptionViewFromDisplayState(I)Landroid/widget/TextView;
  .registers 3
    const/4 v0, 1
    if-eq p1, v0, :L1
    const/4 v0, 2
    if-eq p1, v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 391
    iget-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    return-object p1
  :L1
  .line 389
    iget-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    return-object p1
.end method

.method private getIndicatorPadding(ZII)I
  .registers 4
    if-eqz p1, :L0
  .line 428
    iget-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->context:Landroid/content/Context;
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p3
  :L0
    return p3
.end method

.method private isCaptionStateError(I)Z
  .registers 3
    const/4 v0, 1
    if-ne p1, v0, :L0
  .line 577
    iget-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorText:Ljava/lang/CharSequence;
  .line 579
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private isCaptionStateHelperText(I)Z
  .registers 3
    const/4 v0, 2
    if-ne p1, v0, :L0
  .line 591
    iget-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperText:Ljava/lang/CharSequence;
  .line 593
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private setCaptionViewVisibilities(II)V
  .registers 5
    if-ne p1, p2, :L0
    return-void
  :L0
    if-eqz p2, :L1
  .line 308
    invoke-direct { p0, p2 }, Lcom/google/android/material/textfield/IndicatorViewController;->getCaptionViewFromDisplayState(I)Landroid/widget/TextView;
    move-result-object v0
    if-eqz v0, :L1
    const/4 v1, 0
  .line 310
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    const/high16 v1, 16256
  .line 311
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setAlpha(F)V
  :L1
    if-eqz p1, :L2
  .line 316
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->getCaptionViewFromDisplayState(I)Landroid/widget/TextView;
    move-result-object v0
    if-eqz v0, :L2
    const/4 v1, 4
  .line 318
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    const/4 v1, 1
    if-ne p1, v1, :L2
    const/4 p1, 0
  .line 321
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L2
  .line 325
    iput p2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    return-void
.end method

.method private setTextViewTypeface(Landroid/widget/TextView;Landroid/graphics/Typeface;)V
  .registers 3
    if-eqz p1, :L0
  .line 616
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L0
    return-void
.end method

.method private setViewGroupGoneIfEmpty(Landroid/view/ViewGroup;I)V
  .registers 3
    if-nez p2, :L0
    const/16 p2, 8
  .line 476
    invoke-virtual { p1, p2 }, Landroid/view/ViewGroup;->setVisibility(I)V
  :L0
    return-void
.end method

.method private shouldAnimateCaptionView(Landroid/widget/TextView;Ljava/lang/CharSequence;)Z
  .registers 5
  .line 224
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->isLaidOut()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
  .line 225
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->isEnabled()Z
    move-result v0
    if-eqz v0, :L1
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
    iget v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    if-ne v0, v1, :L0
    if-eqz p1, :L0
  .line 228
    invoke-virtual { p1 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object p1
    invoke-static { p1, p2 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L1
  :L0
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    return p1
.end method

.method private updateCaptionViewsVisibility(IIZ)V
  .registers 17
    move-object v7, p0
    move v8, p2
    move v9, p1
    move/from16 v10, p3
    if-ne v9, v8, :L0
    return-void
  :L0
    if-eqz v10, :L1
  .line 241
    new-instance v11, Landroid/animation/AnimatorSet;
    invoke-direct { v11 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 242
    iput-object v11, v7, Lcom/google/android/material/textfield/IndicatorViewController;->captionAnimator:Landroid/animation/Animator;
  .line 243
    new-instance v12, Ljava/util/ArrayList;
    invoke-direct { v12 }, Ljava/util/ArrayList;-><init>()V
  .line 245
    iget-boolean v2, v7, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextEnabled:Z
    iget-object v3, v7, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    const/4 v4, 2
    move-object v0, p0
    move-object v1, v12
    move v5, p1
    move v6, p2
    invoke-direct/range { v0 .. v6 }, Lcom/google/android/material/textfield/IndicatorViewController;->createCaptionAnimators(Ljava/util/List;ZLandroid/widget/TextView;III)V
  .line 253
    iget-boolean v2, v7, Lcom/google/android/material/textfield/IndicatorViewController;->errorEnabled:Z
    iget-object v3, v7, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    const/4 v4, 1
    invoke-direct/range { v0 .. v6 }, Lcom/google/android/material/textfield/IndicatorViewController;->createCaptionAnimators(Ljava/util/List;ZLandroid/widget/TextView;III)V
  .line 261
    invoke-static { v11, v12 }, Lcom/google/android/material/animation/AnimatorSetCompat;->playTogether(Landroid/animation/AnimatorSet;Ljava/util/List;)V
  .line 262
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->getCaptionViewFromDisplayState(I)Landroid/widget/TextView;
    move-result-object v3
  .line 263
    invoke-direct { p0, p2 }, Lcom/google/android/material/textfield/IndicatorViewController;->getCaptionViewFromDisplayState(I)Landroid/widget/TextView;
    move-result-object v5
  .line 265
    new-instance v6, Lcom/google/android/material/textfield/IndicatorViewController$1;
    move-object v0, v6
    move-object v1, p0
    move v2, p2
    move v4, p1
    invoke-direct/range { v0 .. v5 }, Lcom/google/android/material/textfield/IndicatorViewController$1;-><init>(Lcom/google/android/material/textfield/IndicatorViewController;ILandroid/widget/TextView;ILandroid/widget/TextView;)V
    invoke-virtual { v11, v6 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 292
    invoke-virtual { v11 }, Landroid/animation/AnimatorSet;->start()V
    goto :L2
  :L1
  .line 294
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/textfield/IndicatorViewController;->setCaptionViewVisibilities(II)V
  :L2
  .line 296
    iget-object v0, v7, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBackground()V
  .line 297
    iget-object v0, v7, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0, v10 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(Z)V
  .line 298
    iget-object v0, v7, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
    return-void
.end method

.method addIndicator(Landroid/widget/TextView;I)V
  .registers 8
  .line 433
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    const/4 v1, 0
    const/4 v2, -2
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionArea:Landroid/widget/FrameLayout;
    if-nez v0, :L0
  .line 434
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/google/android/material/textfield/IndicatorViewController;->context:Landroid/content/Context;
    invoke-direct { v0, v3 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
  .line 435
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 436
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v3, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    const/4 v4, -1
    invoke-virtual { v0, v3, v4, v2 }, Lcom/google/android/material/textfield/TextInputLayout;->addView(Landroid/view/View;II)V
  .line 438
    new-instance v0, Landroid/widget/FrameLayout;
    iget-object v3, p0, Lcom/google/android/material/textfield/IndicatorViewController;->context:Landroid/content/Context;
    invoke-direct { v0, v3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionArea:Landroid/widget/FrameLayout;
  .line 439
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 16256
    invoke-direct { v0, v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 441
    iget-object v3, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    iget-object v4, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionArea:Landroid/widget/FrameLayout;
    invoke-virtual { v3, v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 443
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;
    move-result-object v0
    if-eqz v0, :L0
  .line 444
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->adjustIndicatorPadding()V
  :L0
  .line 448
    invoke-virtual { p0, p2 }, Lcom/google/android/material/textfield/IndicatorViewController;->isCaptionView(I)Z
    move-result p2
    if-eqz p2, :L1
  .line 449
    iget-object p2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionArea:Landroid/widget/FrameLayout;
    invoke-virtual { p2, v1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 450
    iget-object p2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionArea:Landroid/widget/FrameLayout;
    invoke-virtual { p2, p1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    goto :L2
  :L1
  .line 452
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { p2, v2, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 454
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    invoke-virtual { v0, p1, p2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 456
    iget-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    invoke-virtual { p1, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 457
    iget p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorsAdded:I
    add-int/lit8 p1, p1, 1
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorsAdded:I
    return-void
.end method

.method adjustIndicatorPadding()V
  .registers 8
  .line 399
    invoke-direct { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->canAdjustIndicatorPadding()Z
    move-result v0
    if-eqz v0, :L0
  .line 400
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;
    move-result-object v0
  .line 401
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->context:Landroid/content/Context;
    invoke-static { v1 }, Lcom/google/android/material/resources/MaterialResources;->isFontScaleAtLeast1_3(Landroid/content/Context;)Z
    move-result v1
  .line 402
    iget-object v2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    sget v3, Lcom/google/android/material/R$dimen;->material_helper_text_font_1_3_padding_horizontal:I
  .line 406
    invoke-virtual { v0 }, Landroid/widget/EditText;->getPaddingStart()I
    move-result v4
  .line 403
    invoke-direct { p0, v1, v3, v4 }, Lcom/google/android/material/textfield/IndicatorViewController;->getIndicatorPadding(ZII)I
    move-result v3
    sget v4, Lcom/google/android/material/R$dimen;->material_helper_text_font_1_3_padding_top:I
    iget-object v5, p0, Lcom/google/android/material/textfield/IndicatorViewController;->context:Landroid/content/Context;
  .line 411
    invoke-virtual { v5 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    sget v6, Lcom/google/android/material/R$dimen;->material_helper_text_default_padding_top:I
  .line 412
    invoke-virtual { v5, v6 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v5
  .line 407
    invoke-direct { p0, v1, v4, v5 }, Lcom/google/android/material/textfield/IndicatorViewController;->getIndicatorPadding(ZII)I
    move-result v4
    sget v5, Lcom/google/android/material/R$dimen;->material_helper_text_font_1_3_padding_horizontal:I
  .line 416
    invoke-virtual { v0 }, Landroid/widget/EditText;->getPaddingEnd()I
    move-result v0
  .line 413
    invoke-direct { p0, v1, v5, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->getIndicatorPadding(ZII)I
    move-result v0
    const/4 v1, 0
  .line 402
    invoke-virtual { v2, v3, v4, v0, v1 }, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V
  :L0
    return-void
.end method

.method cancelCaptionAnimator()V
  .registers 2
  .line 376
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionAnimator:Landroid/animation/Animator;
    if-eqz v0, :L0
  .line 377
    invoke-virtual { v0 }, Landroid/animation/Animator;->cancel()V
  :L0
    return-void
.end method

.method errorIsDisplayed()Z
  .registers 2
  .line 569
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->isCaptionStateError(I)Z
    move-result v0
    return v0
.end method

.method errorShouldBeShown()Z
  .registers 2
  .line 573
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->isCaptionStateError(I)Z
    move-result v0
    return v0
.end method

.method getErrorAccessibilityLiveRegion()I
  .registers 2
  .line 664
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorViewAccessibilityLiveRegion:I
    return v0
.end method

.method getErrorContentDescription()Ljava/lang/CharSequence;
  .registers 2
  .line 660
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorViewContentDescription:Ljava/lang/CharSequence;
    return-object v0
.end method

.method getErrorText()Ljava/lang/CharSequence;
  .registers 2
  .line 598
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method getErrorViewCurrentTextColor()I
  .registers 2
  .line 622
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, -1
  :L1
    return v0
.end method

.method getErrorViewTextColors()Landroid/content/res/ColorStateList;
  .registers 2
  .line 627
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method getHelperText()Ljava/lang/CharSequence;
  .registers 2
  .line 602
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method getHelperTextView()Landroid/view/View;
  .registers 2
  .line 565
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    return-object v0
.end method

.method getHelperTextViewColors()Landroid/content/res/ColorStateList;
  .registers 2
  .line 674
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method getHelperTextViewCurrentTextColor()I
  .registers 2
  .line 669
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, -1
  :L1
    return v0
.end method

.method helperTextIsDisplayed()Z
  .registers 2
  .line 583
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->isCaptionStateHelperText(I)Z
    move-result v0
    return v0
.end method

.method helperTextShouldBeShown()Z
  .registers 2
  .line 587
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->isCaptionStateHelperText(I)Z
    move-result v0
    return v0
.end method

.method hideError()V
  .registers 5
    const/4 v0, 0
  .line 198
    iput-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorText:Ljava/lang/CharSequence;
  .line 199
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->cancelCaptionAnimator()V
  .line 201
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 203
    iget-boolean v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextEnabled:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperText:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 2
  .line 204
    iput v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
    goto :L1
  :L0
    const/4 v0, 0
  .line 207
    iput v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
  :L1
  .line 210
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    iget v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
    iget-object v2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    const-string v3, ""
  .line 211
    invoke-direct { p0, v2, v3 }, Lcom/google/android/material/textfield/IndicatorViewController;->shouldAnimateCaptionView(Landroid/widget/TextView;Ljava/lang/CharSequence;)Z
    move-result v2
  .line 210
    invoke-direct { p0, v0, v1, v2 }, Lcom/google/android/material/textfield/IndicatorViewController;->updateCaptionViewsVisibility(IIZ)V
    return-void
.end method

.method hideHelperText()V
  .registers 5
  .line 174
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->cancelCaptionAnimator()V
  .line 177
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    const/4 v1, 2
    if-ne v0, v1, :L0
    const/4 v1, 0
  .line 178
    iput v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
  :L0
  .line 180
    iget v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
    iget-object v2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    const-string v3, ""
  .line 181
    invoke-direct { p0, v2, v3 }, Lcom/google/android/material/textfield/IndicatorViewController;->shouldAnimateCaptionView(Landroid/widget/TextView;Ljava/lang/CharSequence;)Z
    move-result v2
  .line 180
    invoke-direct { p0, v0, v1, v2 }, Lcom/google/android/material/textfield/IndicatorViewController;->updateCaptionViewsVisibility(IIZ)V
    return-void
.end method

.method isCaptionView(I)Z
  .registers 3
    const/4 v0, 1
    if-eqz p1, :L1
    if-ne p1, v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method isErrorEnabled()Z
  .registers 2
  .line 513
    iget-boolean v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorEnabled:Z
    return v0
.end method

.method isHelperTextEnabled()Z
  .registers 2
  .line 517
    iget-boolean v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextEnabled:Z
    return v0
.end method

.method removeIndicator(Landroid/widget/TextView;I)V
  .registers 4
  .line 461
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    if-nez v0, :L0
    return-void
  :L0
  .line 465
    invoke-virtual { p0, p2 }, Lcom/google/android/material/textfield/IndicatorViewController;->isCaptionView(I)Z
    move-result p2
    if-eqz p2, :L1
    iget-object p2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionArea:Landroid/widget/FrameLayout;
    if-eqz p2, :L1
  .line 466
    invoke-virtual { p2, p1 }, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    goto :L2
  :L1
  .line 468
    iget-object p2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    invoke-virtual { p2, p1 }, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V
  :L2
  .line 470
    iget p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorsAdded:I
    add-int/lit8 p1, p1, -1
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorsAdded:I
  .line 471
    iget-object p2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->indicatorArea:Landroid/widget/LinearLayout;
    invoke-direct { p0, p2, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setViewGroupGoneIfEmpty(Landroid/view/ViewGroup;I)V
    return-void
.end method

.method setErrorAccessibilityLiveRegion(I)V
  .registers 3
  .line 652
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorViewAccessibilityLiveRegion:I
  .line 653
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 654
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V
  :L0
    return-void
.end method

.method setErrorContentDescription(Ljava/lang/CharSequence;)V
  .registers 3
  .line 645
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorViewContentDescription:Ljava/lang/CharSequence;
  .line 646
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 647
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method setErrorEnabled(Z)V
  .registers 5
  .line 482
    iget-boolean v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorEnabled:Z
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 487
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->cancelCaptionAnimator()V
    const/4 v0, 0
    if-eqz p1, :L2
  .line 490
    new-instance v1, Landroidx/appcompat/widget/AppCompatTextView;
    iget-object v2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->context:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
  .line 491
    sget v2, Lcom/google/android/material/R$id;->textinput_error:I
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 492
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    const/4 v2, 5
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextAlignment(I)V
  .line 493
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->typeface:Landroid/graphics/Typeface;
    if-eqz v1, :L1
  .line 494
    iget-object v2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L1
  .line 496
    iget v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorTextAppearance:I
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setErrorTextAppearance(I)V
  .line 497
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorViewTextColor:Landroid/content/res/ColorStateList;
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setErrorViewTextColor(Landroid/content/res/ColorStateList;)V
  .line 498
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorViewContentDescription:Ljava/lang/CharSequence;
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setErrorContentDescription(Ljava/lang/CharSequence;)V
  .line 499
    iget v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorViewAccessibilityLiveRegion:I
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setErrorAccessibilityLiveRegion(I)V
  .line 500
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    const/4 v2, 4
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 501
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    invoke-virtual { p0, v1, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->addIndicator(Landroid/widget/TextView;I)V
    goto :L3
  :L2
  .line 503
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->hideError()V
  .line 504
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    invoke-virtual { p0, v1, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->removeIndicator(Landroid/widget/TextView;I)V
    const/4 v0, 0
  .line 505
    iput-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
  .line 506
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBackground()V
  .line 507
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
  :L3
  .line 509
    iput-boolean p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorEnabled:Z
    return-void
.end method

.method setErrorTextAppearance(I)V
  .registers 4
  .line 638
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorTextAppearance:I
  .line 639
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 640
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v1, v0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setTextAppearanceCompatWithErrorFallback(Landroid/widget/TextView;I)V
  :L0
    return-void
.end method

.method setErrorViewTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 631
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorViewTextColor:Landroid/content/res/ColorStateList;
  .line 632
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    if-eqz v0, :L0
    if-eqz p1, :L0
  .line 633
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method setHelperTextAppearance(I)V
  .registers 3
  .line 685
    iput p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextTextAppearance:I
  .line 686
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 687
    invoke-static { v0, p1 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
  :L0
    return-void
.end method

.method setHelperTextEnabled(Z)V
  .registers 5
  .line 522
    iget-boolean v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextEnabled:Z
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 527
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->cancelCaptionAnimator()V
    const/4 v0, 1
    if-eqz p1, :L2
  .line 530
    new-instance v1, Landroidx/appcompat/widget/AppCompatTextView;
    iget-object v2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->context:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
  .line 531
    sget v2, Lcom/google/android/material/R$id;->textinput_helper_text:I
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 532
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    const/4 v2, 5
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextAlignment(I)V
  .line 533
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->typeface:Landroid/graphics/Typeface;
    if-eqz v1, :L1
  .line 534
    iget-object v2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L1
  .line 536
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    const/4 v2, 4
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 537
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V
  .line 538
    iget v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextTextAppearance:I
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setHelperTextAppearance(I)V
  .line 539
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextViewTextColor:Landroid/content/res/ColorStateList;
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setHelperTextViewTextColor(Landroid/content/res/ColorStateList;)V
  .line 540
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    invoke-virtual { p0, v1, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->addIndicator(Landroid/widget/TextView;I)V
  .line 541
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    new-instance v1, Lcom/google/android/material/textfield/IndicatorViewController$2;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/IndicatorViewController$2;-><init>(Lcom/google/android/material/textfield/IndicatorViewController;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V
    goto :L3
  :L2
  .line 554
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->hideHelperText()V
  .line 555
    iget-object v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    invoke-virtual { p0, v1, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->removeIndicator(Landroid/widget/TextView;I)V
    const/4 v0, 0
  .line 556
    iput-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
  .line 557
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBackground()V
  .line 558
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->textInputView:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
  :L3
  .line 560
    iput-boolean p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextEnabled:Z
    return-void
.end method

.method setHelperTextViewTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 678
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextViewTextColor:Landroid/content/res/ColorStateList;
  .line 679
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    if-eqz p1, :L0
  .line 680
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method setTypefaces(Landroid/graphics/Typeface;)V
  .registers 3
  .line 607
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->typeface:Landroid/graphics/Typeface;
    if-eq p1, v0, :L0
  .line 608
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->typeface:Landroid/graphics/Typeface;
  .line 609
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setTextViewTypeface(Landroid/widget/TextView;Landroid/graphics/Typeface;)V
  .line 610
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setTextViewTypeface(Landroid/widget/TextView;Landroid/graphics/Typeface;)V
  :L0
    return-void
.end method

.method showError(Ljava/lang/CharSequence;)V
  .registers 5
  .line 185
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->cancelCaptionAnimator()V
  .line 186
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorText:Ljava/lang/CharSequence;
  .line 187
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 190
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    const/4 v1, 1
    if-eq v0, v1, :L0
  .line 191
    iput v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
  :L0
  .line 193
    iget v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
    iget-object v2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->errorView:Landroid/widget/TextView;
  .line 194
    invoke-direct { p0, v2, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->shouldAnimateCaptionView(Landroid/widget/TextView;Ljava/lang/CharSequence;)Z
    move-result p1
  .line 193
    invoke-direct { p0, v0, v1, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->updateCaptionViewsVisibility(IIZ)V
    return-void
.end method

.method showHelper(Ljava/lang/CharSequence;)V
  .registers 5
  .line 161
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/IndicatorViewController;->cancelCaptionAnimator()V
  .line 162
    iput-object p1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperText:Ljava/lang/CharSequence;
  .line 163
    iget-object v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 166
    iget v0, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionDisplayed:I
    const/4 v1, 2
    if-eq v0, v1, :L0
  .line 167
    iput v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
  :L0
  .line 169
    iget v1, p0, Lcom/google/android/material/textfield/IndicatorViewController;->captionToShow:I
    iget-object v2, p0, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextView:Landroid/widget/TextView;
  .line 170
    invoke-direct { p0, v2, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->shouldAnimateCaptionView(Landroid/widget/TextView;Ljava/lang/CharSequence;)Z
    move-result p1
  .line 169
    invoke-direct { p0, v0, v1, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->updateCaptionViewsVisibility(IIZ)V
    return-void
.end method
