.class public final synthetic Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/search/SearchViewAnimationHelper;

.field public final synthetic f$1:Landroid/graphics/Rect;

.method public synthetic constructor <init>(Lcom/google/android/material/search/SearchViewAnimationHelper;Landroid/graphics/Rect;)V
  .registers 3
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/search/SearchViewAnimationHelper;
    iput-object p2, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Rect;
    return-void
.end method

.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .line 0
    iget-object v0, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/search/SearchViewAnimationHelper;
    iget-object v1, p0, Lcom/google/android/material/search/SearchViewAnimationHelper$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Rect;
    invoke-virtual { v0, v1, p1 }, Lcom/google/android/material/search/SearchViewAnimationHelper;->lambda$addEditTextClipAnimator$6$com\u002dgoogle\u002dandroid\u002dmaterial\u002dsearch\u002dSearchViewAnimationHelper(Landroid/graphics/Rect;Landroid/animation/ValueAnimator;)V
    return-void
.end method
