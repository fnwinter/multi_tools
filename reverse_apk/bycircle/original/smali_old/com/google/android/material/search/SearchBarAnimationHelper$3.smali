.class Lcom/google/android/material/search/SearchBarAnimationHelper$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SearchBarAnimationHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/search/SearchBarAnimationHelper;->startExpandAnimation(Lcom/google/android/material/search/SearchBar;Landroid/view/View;Lcom/google/android/material/appbar/AppBarLayout;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/search/SearchBarAnimationHelper;

.method constructor <init>(Lcom/google/android/material/search/SearchBarAnimationHelper;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 222
    iput-object p1, p0, Lcom/google/android/material/search/SearchBarAnimationHelper$3;->this$0:Lcom/google/android/material/search/SearchBarAnimationHelper;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .line 225
    iget-object p1, p0, Lcom/google/android/material/search/SearchBarAnimationHelper$3;->this$0:Lcom/google/android/material/search/SearchBarAnimationHelper;
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcom/google/android/material/search/SearchBarAnimationHelper;->access$202(Lcom/google/android/material/search/SearchBarAnimationHelper;Landroid/animation/Animator;)Landroid/animation/Animator;
    return-void
.end method
