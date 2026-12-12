.class public final synthetic Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

.method public synthetic constructor <init>(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda2;->f$0:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;
    return-void
.end method

.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda2;->f$0:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;
    invoke-static { v0, p1 }, Lcom/google/android/material/search/SearchViewAnimationHelper;->lambda$addDrawerArrowDrawableAnimatorIfNeeded$4(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;Landroid/animation/ValueAnimator;)V
    return-void
.end method
