.class public final Lcom/google/android/material/transition/MaterialFadeThrough;
.super Lcom/google/android/material/transition/MaterialVisibility;
.source "MaterialFadeThrough.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/android/material/transition/MaterialVisibility<",
    "Lcom/google/android/material/transition/FadeThroughProvider;",
    ">;"
  }
.end annotation

.field private final static DEFAULT_START_SCALE:F = 0.92F

.field private final static DEFAULT_THEMED_DURATION_ATTR:I

.field private final static DEFAULT_THEMED_EASING_ATTR:I

.method static constructor <clinit>()V
  .registers 1
  .line 35
    sget v0, Lcom/google/android/material/R$attr;->motionDurationLong1:I
    sput v0, Lcom/google/android/material/transition/MaterialFadeThrough;->DEFAULT_THEMED_DURATION_ATTR:I
  .line 38
    sget v0, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sput v0, Lcom/google/android/material/transition/MaterialFadeThrough;->DEFAULT_THEMED_EASING_ATTR:I
    return-void
.end method

.method public constructor <init>()V
  .registers 3
  .line 41
    invoke-static { }, Lcom/google/android/material/transition/MaterialFadeThrough;->createPrimaryAnimatorProvider()Lcom/google/android/material/transition/FadeThroughProvider;
    move-result-object v0
    invoke-static { }, Lcom/google/android/material/transition/MaterialFadeThrough;->createSecondaryAnimatorProvider()Lcom/google/android/material/transition/VisibilityAnimatorProvider;
    move-result-object v1
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/transition/MaterialVisibility;-><init>(Lcom/google/android/material/transition/VisibilityAnimatorProvider;Lcom/google/android/material/transition/VisibilityAnimatorProvider;)V
    return-void
.end method

.method private static createPrimaryAnimatorProvider()Lcom/google/android/material/transition/FadeThroughProvider;
  .registers 1
  .line 45
    new-instance v0, Lcom/google/android/material/transition/FadeThroughProvider;
    invoke-direct { v0 }, Lcom/google/android/material/transition/FadeThroughProvider;-><init>()V
    return-object v0
.end method

.method private static createSecondaryAnimatorProvider()Lcom/google/android/material/transition/VisibilityAnimatorProvider;
  .registers 2
  .line 49
    new-instance v0, Lcom/google/android/material/transition/ScaleProvider;
    invoke-direct { v0 }, Lcom/google/android/material/transition/ScaleProvider;-><init>()V
    const/4 v1, 0
  .line 50
    invoke-virtual { v0, v1 }, Lcom/google/android/material/transition/ScaleProvider;->setScaleOnDisappear(Z)V
    const v1, 1064011039
  .line 51
    invoke-virtual { v0, v1 }, Lcom/google/android/material/transition/ScaleProvider;->setIncomingStartScale(F)V
    return-object v0
.end method

.method public bridge synthetic addAdditionalAnimatorProvider(Lcom/google/android/material/transition/VisibilityAnimatorProvider;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 31
    invoke-super { p0, p1 }, Lcom/google/android/material/transition/MaterialVisibility;->addAdditionalAnimatorProvider(Lcom/google/android/material/transition/VisibilityAnimatorProvider;)V
    return-void
.end method

.method public bridge synthetic clearAdditionalAnimatorProvider()V
  .registers 1
  .line 31
    invoke-super { p0 }, Lcom/google/android/material/transition/MaterialVisibility;->clearAdditionalAnimatorProvider()V
    return-void
.end method

.method getDurationThemeAttrResId(Z)I
  .registers 2
  .line 58
    sget p1, Lcom/google/android/material/transition/MaterialFadeThrough;->DEFAULT_THEMED_DURATION_ATTR:I
    return p1
.end method

.method getEasingThemeAttrResId(Z)I
  .registers 2
  .line 64
    sget p1, Lcom/google/android/material/transition/MaterialFadeThrough;->DEFAULT_THEMED_EASING_ATTR:I
    return p1
.end method

.method public bridge synthetic getPrimaryAnimatorProvider()Lcom/google/android/material/transition/VisibilityAnimatorProvider;
  .registers 2
  .line 31
    invoke-super { p0 }, Lcom/google/android/material/transition/MaterialVisibility;->getPrimaryAnimatorProvider()Lcom/google/android/material/transition/VisibilityAnimatorProvider;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getSecondaryAnimatorProvider()Lcom/google/android/material/transition/VisibilityAnimatorProvider;
  .registers 2
  .line 31
    invoke-super { p0 }, Lcom/google/android/material/transition/MaterialVisibility;->getSecondaryAnimatorProvider()Lcom/google/android/material/transition/VisibilityAnimatorProvider;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic isSeekingSupported()Z
  .registers 2
  .line 31
    invoke-super { p0 }, Lcom/google/android/material/transition/MaterialVisibility;->isSeekingSupported()Z
    move-result v0
    return v0
.end method

.method public bridge synthetic onAppear(Landroid/view/ViewGroup;Landroid/view/View;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 5
  .line 31
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/google/android/material/transition/MaterialVisibility;->onAppear(Landroid/view/ViewGroup;Landroid/view/View;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic onDisappear(Landroid/view/ViewGroup;Landroid/view/View;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 5
  .line 31
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/google/android/material/transition/MaterialVisibility;->onDisappear(Landroid/view/ViewGroup;Landroid/view/View;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic removeAdditionalAnimatorProvider(Lcom/google/android/material/transition/VisibilityAnimatorProvider;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 31
    invoke-super { p0, p1 }, Lcom/google/android/material/transition/MaterialVisibility;->removeAdditionalAnimatorProvider(Lcom/google/android/material/transition/VisibilityAnimatorProvider;)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic setSecondaryAnimatorProvider(Lcom/google/android/material/transition/VisibilityAnimatorProvider;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 31
    invoke-super { p0, p1 }, Lcom/google/android/material/transition/MaterialVisibility;->setSecondaryAnimatorProvider(Lcom/google/android/material/transition/VisibilityAnimatorProvider;)V
    return-void
.end method
