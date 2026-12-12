.class public Lcom/luck/picture/lib/decoration/WrapContentLinearLayoutManager;
.super Landroidx/recyclerview/widget/LinearLayoutManager;
.source "WrapContentLinearLayoutManager.java"

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 23
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IZ)V
  .registers 4
  .line 27
    invoke-direct { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 5
  .line 31
    invoke-direct { p0, p1, p2, p3, p4 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    return-void
.end method

.method public onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .catch Ljava/lang/IndexOutOfBoundsException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 37
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V
  :L1
    goto :L3
  :L2
    move-exception p1
  .line 39
    invoke-virtual { p1 }, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V
  :L3
    return-void
.end method
