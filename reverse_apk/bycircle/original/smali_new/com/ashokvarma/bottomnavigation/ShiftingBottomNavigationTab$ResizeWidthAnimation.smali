.class Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;
.super Landroid/view/animation/Animation;
.source "ShiftingBottomNavigationTab.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "ResizeWidthAnimation"
.end annotation

.field private mStartWidth:I

.field private mView:Landroid/view/View;

.field private mWidth:I

.field final synthetic this$0:Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;

.method constructor <init>(Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;Landroid/view/View;I)V
  .registers 4
  .line 97
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->this$0:Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;
    invoke-direct { p0 }, Landroid/view/animation/Animation;-><init>()V
  .line 98
    iput-object p2, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->mView:Landroid/view/View;
  .line 99
    iput p3, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->mWidth:I
  .line 100
    invoke-virtual { p2 }, Landroid/view/View;->getWidth()I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->mStartWidth:I
    return-void
.end method

.method protected applyTransformation(FLandroid/view/animation/Transformation;)V
  .registers 5
  .line 105
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->mView:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->mStartWidth:I
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->mWidth:I
    sub-int/2addr v1, v0
    int-to-float v1, v1
    mul-float/2addr v1, p1
    float-to-int p1, v1
    add-int/2addr v0, p1
    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 106
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->mView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->requestLayout()V
    return-void
.end method

.method public willChangeBounds()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
