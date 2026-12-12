.class Lcom/flyco/tablayout/SlidingTabLayout$InnerPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "SlidingTabLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/flyco/tablayout/SlidingTabLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "InnerPagerAdapter"
.end annotation

.field private fragments:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/fragment/app/Fragment;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic this$0:Lcom/flyco/tablayout/SlidingTabLayout;

.field private titles:[Ljava/lang/String;

.method public constructor <init>(Lcom/flyco/tablayout/SlidingTabLayout;Landroidx/fragment/app/FragmentManager;Ljava/util/ArrayList;[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0,
      0,
      0
    }
    names = {
      "this$0",
      "fm",
      "fragments",
      "titles"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/fragment/app/FragmentManager;",
      "Ljava/util/ArrayList<",
      "Landroidx/fragment/app/Fragment;",
      ">;[",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 855
    iput-object p1, p0, Lcom/flyco/tablayout/SlidingTabLayout$InnerPagerAdapter;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
  .line 856
    invoke-direct { p0, p2 }, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V
  .line 852
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
  .line 857
    iput-object p3, p0, Lcom/flyco/tablayout/SlidingTabLayout$InnerPagerAdapter;->fragments:Ljava/util/ArrayList;
  .line 858
    iput-object p4, p0, Lcom/flyco/tablayout/SlidingTabLayout$InnerPagerAdapter;->titles:[Ljava/lang/String;
    return-void
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "container",
      "position",
      "object"
    }
  .end annotation
  .registers 4
    return-void
.end method

.method public getCount()I
  .registers 2
  .line 863
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$InnerPagerAdapter;->fragments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "position"
    }
  .end annotation
  .registers 3
  .line 873
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$InnerPagerAdapter;->fragments:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/fragment/app/Fragment;
    return-object p1
.end method

.method public getItemPosition(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "object"
    }
  .end annotation
  .registers 2
    const/4 p1, -2
    return p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "position"
    }
  .end annotation
  .registers 3
  .line 868
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$InnerPagerAdapter;->titles:[Ljava/lang/String;
    aget-object p1, v0, p1
    return-object p1
.end method
