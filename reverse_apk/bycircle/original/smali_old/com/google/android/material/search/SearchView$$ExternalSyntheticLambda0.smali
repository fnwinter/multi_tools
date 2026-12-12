.class public final synthetic Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroidx/core/view/OnApplyWindowInsetsListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroid/view/ViewGroup$MarginLayoutParams;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.method public synthetic constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;II)V
  .registers 4
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda0;->f$0:Landroid/view/ViewGroup$MarginLayoutParams;
    iput p2, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda0;->f$1:I
    iput p3, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda0;->f$2:I
    return-void
.end method

.method public final onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
  .registers 6
  .line 0
    iget-object v0, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda0;->f$0:Landroid/view/ViewGroup$MarginLayoutParams;
    iget v1, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda0;->f$1:I
    iget v2, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda0;->f$2:I
    invoke-static { v0, v1, v2, p1, p2 }, Lcom/google/android/material/search/SearchView;->lambda$setUpDividerInsetListener$6(Landroid/view/ViewGroup$MarginLayoutParams;IILandroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    move-result-object p1
    return-object p1
.end method
