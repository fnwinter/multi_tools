.class Lcom/google/android/material/tabs/TabLayoutMediator$ViewPagerOnTabSelectedListener;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;
.source "TabLayoutMediator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/tabs/TabLayoutMediator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ViewPagerOnTabSelectedListener"
.end annotation

.field private final smoothScroll:Z

.field private final viewPager:Landroidx/viewpager2/widget/ViewPager2;

.method constructor <init>(Landroidx/viewpager2/widget/ViewPager2;Z)V
  .registers 3
  .line 270
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 271
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$ViewPagerOnTabSelectedListener;->viewPager:Landroidx/viewpager2/widget/ViewPager2;
  .line 272
    iput-boolean p2, p0, Lcom/google/android/material/tabs/TabLayoutMediator$ViewPagerOnTabSelectedListener;->smoothScroll:Z
    return-void
.end method

.method public onTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 2
    return-void
.end method

.method public onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 4
  .line 277
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayoutMediator$ViewPagerOnTabSelectedListener;->viewPager:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result p1
    iget-boolean v1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$ViewPagerOnTabSelectedListener;->smoothScroll:Z
    invoke-virtual { v0, p1, v1 }, Landroidx/viewpager2/widget/ViewPager2;->setCurrentItem(IZ)V
    return-void
.end method

.method public onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 2
    return-void
.end method
