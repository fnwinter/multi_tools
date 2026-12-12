.class final Lcom/google/android/material/behavior/HideLeftViewOnScrollDelegate;
.super Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
.source "HideLeftViewOnScrollDelegate.java"

.method constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Lcom/google/android/material/behavior/HideViewOnScrollDelegate;-><init>()V
    return-void
.end method

.method getSize(Landroid/view/View;Landroid/view/ViewGroup$MarginLayoutParams;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Landroid/view/View;",
      ">(TV;",
      "Landroid/view/ViewGroup$MarginLayoutParams;",
      ")I"
    }
  .end annotation
  .registers 3
  .line 41
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p1
    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr p1, p2
    return p1
.end method

.method getTargetTranslation()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method getViewEdge()I
  .registers 2
    const/4 v0, 2
    return v0
.end method

.method getViewTranslationAnimator(Landroid/view/View;I)Landroid/view/ViewPropertyAnimator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Landroid/view/View;",
      ">(TV;I)",
      "Landroid/view/ViewPropertyAnimator;"
    }
  .end annotation
  .registers 3
  .line 63
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    neg-int p2, p2
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    return-object p1
.end method

.method setAdditionalHiddenOffset(Landroid/view/View;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Landroid/view/View;",
      ">(TV;II)V"
    }
  .end annotation
  .registers 4
    sub-int/2addr p2, p3
    int-to-float p2, p2
  .line 47
    invoke-virtual { p1, p2 }, Landroid/view/View;->setTranslationX(F)V
    return-void
.end method

.method setViewTranslation(Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Landroid/view/View;",
      ">(TV;I)V"
    }
  .end annotation
  .registers 3
    neg-int p2, p2
    int-to-float p2, p2
  .line 57
    invoke-virtual { p1, p2 }, Landroid/view/View;->setTranslationX(F)V
    return-void
.end method
