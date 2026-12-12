.class public Lcom/luck/picture/lib/animators/SlideInBottomAnimationAdapter;
.super Lcom/luck/picture/lib/animators/BaseAnimationAdapter;
.source "SlideInBottomAnimationAdapter.java"

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .registers 2
  .line 17
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method

.method protected getAnimators(Landroid/view/View;)[Landroid/animation/Animator;
  .registers 7
    const/4 v0, 1
  .line 22
    new-array v1, v0, [Landroid/animation/Animator;
  .line 23
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    int-to-float v2, v2
    const/4 v3, 2
    new-array v3, v3, [F
    const/4 v4, 0
    aput v2, v3, v4
    const/4 v2, 0
    aput v2, v3, v0
    const-string/jumbo v0, "translationY"
    invoke-static { p1, v0, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
    aput-object p1, v1, v4
    return-object v1
.end method
