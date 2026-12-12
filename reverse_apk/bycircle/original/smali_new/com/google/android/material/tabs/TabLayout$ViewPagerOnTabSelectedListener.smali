.class public Lcom/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;
.source "TabLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/tabs/TabLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "ViewPagerOnTabSelectedListener"
.end annotation

.field private final viewPager:Landroidx/viewpager/widget/ViewPager;

.method public constructor <init>(Landroidx/viewpager/widget/ViewPager;)V
  .registers 2
  .line 3562
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 3563
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener;->viewPager:Landroidx/viewpager/widget/ViewPager;
    return-void
.end method

.method public onTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 2
    return-void
.end method

.method public onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 3
  .line 3568
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener;->viewPager:Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result p1
    invoke-virtual { v0, p1 }, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
    return-void
.end method

.method public onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 2
    return-void
.end method
