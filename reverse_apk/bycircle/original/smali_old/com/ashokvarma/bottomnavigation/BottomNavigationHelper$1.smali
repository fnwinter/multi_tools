.class final Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BottomNavigationHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper;->setBackgroundWithRipple(Landroid/view/View;Landroid/view/View;Landroid/view/View;II)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.field final synthetic val$backgroundView:Landroid/view/View;

.field final synthetic val$bgOverlay:Landroid/view/View;

.field final synthetic val$newColor:I

.method constructor <init>(Landroid/view/View;ILandroid/view/View;)V
  .registers 4
  .line 181
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;->val$backgroundView:Landroid/view/View;
    iput p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;->val$newColor:I
    iput-object p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;->val$bgOverlay:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method private onCancel()V
  .registers 3
  .line 193
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;->val$backgroundView:Landroid/view/View;
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;->val$newColor:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 194
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;->val$bgOverlay:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 2
  .line 189
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;->onCancel()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 2
  .line 184
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;->onCancel()V
    return-void
.end method
