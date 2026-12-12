.class Landroidx/viewpager/widget/PagerTabStrip$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PagerTabStrip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/viewpager/widget/PagerTabStrip;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/viewpager/widget/PagerTabStrip;

.method constructor <init>(Landroidx/viewpager/widget/PagerTabStrip;)V
  .registers 2
  .line 110
    iput-object p1, p0, Landroidx/viewpager/widget/PagerTabStrip$1;->this$0:Landroidx/viewpager/widget/PagerTabStrip;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .line 113
    iget-object p1, p0, Landroidx/viewpager/widget/PagerTabStrip$1;->this$0:Landroidx/viewpager/widget/PagerTabStrip;
    iget-object p1, p1, Landroidx/viewpager/widget/PagerTabStrip;->mPager:Landroidx/viewpager/widget/ViewPager;
    iget-object v0, p0, Landroidx/viewpager/widget/PagerTabStrip$1;->this$0:Landroidx/viewpager/widget/PagerTabStrip;
    iget-object v0, v0, Landroidx/viewpager/widget/PagerTabStrip;->mPager:Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { v0 }, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I
    move-result v0
    add-int/lit8 v0, v0, -1
    invoke-virtual { p1, v0 }, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
    return-void
.end method
