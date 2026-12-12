.class Landroidx/viewpager2/widget/ViewPager2$SmoothScrollToPosition;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ViewPager2.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/viewpager2/widget/ViewPager2;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "SmoothScrollToPosition"
.end annotation

.field private final mPosition:I

.field private final mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.method constructor <init>(ILandroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
  .line 1062
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1063
    iput p1, p0, Landroidx/viewpager2/widget/ViewPager2$SmoothScrollToPosition;->mPosition:I
  .line 1064
    iput-object p2, p0, Landroidx/viewpager2/widget/ViewPager2$SmoothScrollToPosition;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public run()V
  .registers 3
  .line 1069
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$SmoothScrollToPosition;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    iget v1, p0, Landroidx/viewpager2/widget/ViewPager2$SmoothScrollToPosition;->mPosition:I
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V
    return-void
.end method
