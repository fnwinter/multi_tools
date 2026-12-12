.class public final synthetic Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/search/SearchViewAnimationHelper;

.field public final synthetic f$1:F

.field public final synthetic f$2:[F

.field public final synthetic f$3:Landroid/graphics/Rect;

.method public synthetic constructor <init>(Lcom/google/android/material/search/SearchViewAnimationHelper;F[FLandroid/graphics/Rect;)V
  .registers 5
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/search/SearchViewAnimationHelper;
    iput p2, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda1;->f$1:F
    iput-object p3, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda1;->f$2:[F
    iput-object p4, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda1;->f$3:Landroid/graphics/Rect;
    return-void
.end method

.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 6
  .line 0
    iget-object v0, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/search/SearchViewAnimationHelper;
    iget v1, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda1;->f$1:F
    iget-object v2, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda1;->f$2:[F
    iget-object v3, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda1;->f$3:Landroid/graphics/Rect;
    invoke-virtual { v0, v1, v2, v3, p1 }, Lcom/google/android/material/search/SearchViewAnimationHelper;->lambda$getRootViewAnimator$2$com\u002dgoogle\u002dandroid\u002dmaterial\u002dsearch\u002dSearchViewAnimationHelper(F[FLandroid/graphics/Rect;Landroid/animation/ValueAnimator;)V
    return-void
.end method
