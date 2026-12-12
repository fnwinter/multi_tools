.class Landroidx/viewpager/widget/ViewPager$ViewPositionComparator;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "ViewPager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/viewpager/widget/ViewPager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "ViewPositionComparator"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "Landroid/view/View;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 3157
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Landroid/view/View;Landroid/view/View;)I
  .registers 5
  .line 3160
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroidx/viewpager/widget/ViewPager$LayoutParams;
  .line 3161
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    check-cast p2, Landroidx/viewpager/widget/ViewPager$LayoutParams;
  .line 3162
    iget-boolean v0, p1, Landroidx/viewpager/widget/ViewPager$LayoutParams;->isDecor:Z
    iget-boolean v1, p2, Landroidx/viewpager/widget/ViewPager$LayoutParams;->isDecor:Z
    if-eq v0, v1, :L2
  .line 3163
    iget-boolean p1, p1, Landroidx/viewpager/widget/ViewPager$LayoutParams;->isDecor:Z
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, -1
  :L1
    return p1
  :L2
  .line 3165
    iget p1, p1, Landroidx/viewpager/widget/ViewPager$LayoutParams;->position:I
    iget p2, p2, Landroidx/viewpager/widget/ViewPager$LayoutParams;->position:I
    sub-int/2addr p1, p2
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
  .line 3157
    check-cast p1, Landroid/view/View;
    check-cast p2, Landroid/view/View;
    invoke-virtual { p0, p1, p2 }, Landroidx/viewpager/widget/ViewPager$ViewPositionComparator;->compare(Landroid/view/View;Landroid/view/View;)I
    move-result p1
    return p1
.end method
