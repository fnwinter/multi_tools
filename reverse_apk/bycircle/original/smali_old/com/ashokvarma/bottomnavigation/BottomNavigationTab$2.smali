.class Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$2;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "BottomNavigationTab.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->unSelect(ZI)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;

.method constructor <init>(Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
  .registers 2
  .line 174
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$2;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 6
  .line 177
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$2;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    iget-object v0, v0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->containerView:Landroid/view/View;
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$2;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    iget-object v1, v1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->containerView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getPaddingLeft()I
    move-result v1
  .line 178
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    iget-object v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$2;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    iget-object v2, v2, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->containerView:Landroid/view/View;
  .line 179
    invoke-virtual { v2 }, Landroid/view/View;->getPaddingRight()I
    move-result v2
    iget-object v3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$2;->this$0:Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    iget-object v3, v3, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->containerView:Landroid/view/View;
  .line 180
    invoke-virtual { v3 }, Landroid/view/View;->getPaddingBottom()I
    move-result v3
  .line 177
    invoke-virtual { v0, v1, p1, v2, v3 }, Landroid/view/View;->setPadding(IIII)V
    return-void
.end method
