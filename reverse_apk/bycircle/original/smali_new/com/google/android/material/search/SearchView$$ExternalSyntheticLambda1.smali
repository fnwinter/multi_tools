.class public final synthetic Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/search/SearchViewAnimationHelper;

.method public synthetic constructor <init>(Lcom/google/android/material/search/SearchViewAnimationHelper;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/search/SearchViewAnimationHelper;
    return-void
.end method

.method public final run()V
  .registers 2
  .line 0
    iget-object v0, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/search/SearchViewAnimationHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/search/SearchViewAnimationHelper;->hide()Landroid/animation/AnimatorSet;
    return-void
.end method
