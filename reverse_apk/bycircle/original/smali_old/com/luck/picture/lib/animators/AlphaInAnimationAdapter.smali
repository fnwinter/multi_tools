.class public Lcom/luck/picture/lib/animators/AlphaInAnimationAdapter;
.super Lcom/luck/picture/lib/animators/BaseAnimationAdapter;
.source "AlphaInAnimationAdapter.java"

.field private final static DEFAULT_ALPHA_FROM:F

.field private final mFrom:F

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .registers 3
    const/4 v0, 0
  .line 19
    invoke-direct { p0, p1, v0 }, Lcom/luck/picture/lib/animators/AlphaInAnimationAdapter;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;F)V
    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;F)V
  .registers 3
  .line 23
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 24
    iput p2, p0, Lcom/luck/picture/lib/animators/AlphaInAnimationAdapter;->mFrom:F
    return-void
.end method

.method protected getAnimators(Landroid/view/View;)[Landroid/animation/Animator;
  .registers 7
    const/4 v0, 1
  .line 29
    new-array v1, v0, [Landroid/animation/Animator;
    iget v2, p0, Lcom/luck/picture/lib/animators/AlphaInAnimationAdapter;->mFrom:F
    const/4 v3, 2
    new-array v3, v3, [F
    const/4 v4, 0
    aput v2, v3, v4
    const/high16 v2, 16256
    aput v2, v3, v0
    const-string v0, "alpha"
    invoke-static { p1, v0, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
    aput-object p1, v1, v4
    return-object v1
.end method
