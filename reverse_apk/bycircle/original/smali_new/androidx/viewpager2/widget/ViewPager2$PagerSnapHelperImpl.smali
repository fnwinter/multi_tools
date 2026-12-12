.class Landroidx/viewpager2/widget/ViewPager2$PagerSnapHelperImpl;
.super Landroidx/recyclerview/widget/PagerSnapHelper;
.source "ViewPager2.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/viewpager2/widget/ViewPager2;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "PagerSnapHelperImpl"
.end annotation

.field final synthetic this$0:Landroidx/viewpager2/widget/ViewPager2;

.method constructor <init>(Landroidx/viewpager2/widget/ViewPager2;)V
  .registers 2
  .line 1044
    iput-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$PagerSnapHelperImpl;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/PagerSnapHelper;-><init>()V
    return-void
.end method

.method public findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
  .registers 3
  .line 1054
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PagerSnapHelperImpl;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->isFakeDragging()Z
    move-result v0
    if-eqz v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method
