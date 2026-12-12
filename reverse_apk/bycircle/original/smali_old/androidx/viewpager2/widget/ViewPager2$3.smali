.class Landroidx/viewpager2/widget/ViewPager2$3;
.super Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
.source "ViewPager2.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/viewpager2/widget/ViewPager2;->initialize(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/viewpager2/widget/ViewPager2;

.method constructor <init>(Landroidx/viewpager2/widget/ViewPager2;)V
  .registers 2
  .line 230
    iput-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$3;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;-><init>()V
    return-void
.end method

.method public onPageSelected(I)V
  .registers 3
  .line 233
    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$3;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { p1 }, Landroidx/viewpager2/widget/ViewPager2;->clearFocus()V
  .line 234
    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$3;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { p1 }, Landroidx/viewpager2/widget/ViewPager2;->hasFocus()Z
    move-result p1
    if-eqz p1, :L0
  .line 235
    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$3;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    iget-object p1, p1, Landroidx/viewpager2/widget/ViewPager2;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    const/4 v0, 2
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->requestFocus(I)Z
  :L0
    return-void
.end method
