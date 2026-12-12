.class public Lcom/luck/picture/lib/magical/BuildRecycleItemViewParams;
.super Ljava/lang/Object;
.source "BuildRecycleItemViewParams.java"

.field private final static viewParams:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/magical/ViewParams;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 21
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/luck/picture/lib/magical/BuildRecycleItemViewParams;->viewParams:Ljava/util/List;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static clear()V
  .registers 2
  .line 24
    sget-object v0, Lcom/luck/picture/lib/magical/BuildRecycleItemViewParams;->viewParams:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    if-lez v1, :L0
  .line 25
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  :L0
    return-void
.end method

.method private static fillPlaceHolder(Ljava/util/List;III)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/view/View;",
      ">;III)V"
    }
  .end annotation
  .registers 7
    const/4 v0, 0
    const/4 v1, 1
    if-lez p2, :L1
  :L0
    if-lt p2, v1, :L1
    const/4 v2, 0
  .line 97
    invoke-interface { p0, v2, v0 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    add-int/lit8 p2, p2, -1
    goto :L0
  :L1
    if-ge p3, p1, :L3
    sub-int/2addr p1, v1
    sub-int/2addr p1, p3
  :L2
    if-lt p1, v1, :L3
  .line 103
    invoke-interface { p0, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 p1, p1, -1
    goto :L2
  :L3
    return-void
.end method

.method public static generateViewParams(Landroid/view/ViewGroup;I)V
  .registers 8
  .line 34
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 36
    instance-of v1, p0, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v1, :L0
  .line 37
    move-object v2, p0
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I
    move-result v2
    goto :L1
  :L0
  .line 38
    instance-of v2, p0, Landroid/widget/ListView;
    if-eqz v2, :L15
  .line 39
    move-object v2, p0
    check-cast v2, Landroid/widget/ListView;
    invoke-virtual { v2 }, Landroid/widget/ListView;->getChildCount()I
    move-result v2
  :L1
    const/4 v3, 0
    move v4, v3
  :L2
    if-ge v4, v2, :L5
  .line 45
    invoke-virtual { p0, v4 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    if-nez v5, :L3
    goto :L4
  :L3
  .line 49
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L4
    add-int/lit8 v4, v4, 1
    goto :L2
  :L5
    if-eqz v1, :L7
  .line 55
    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object p0
    check-cast p0, Landroidx/recyclerview/widget/GridLayoutManager;
    if-nez p0, :L6
    goto/16 :L14
  :L6
  .line 59
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/GridLayoutManager;->getItemCount()I
    move-result v1
  .line 60
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/GridLayoutManager;->findFirstVisibleItemPosition()I
    move-result v2
  .line 61
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/GridLayoutManager;->findLastVisibleItemPosition()I
    move-result p0
    goto :L9
  :L7
  .line 63
    check-cast p0, Landroid/widget/ListView;
    invoke-virtual { p0 }, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object v1
    if-nez v1, :L8
    goto :L14
  :L8
  .line 67
    invoke-interface { v1 }, Landroid/widget/ListAdapter;->getCount()I
    move-result v1
  .line 68
    invoke-virtual { p0 }, Landroid/widget/ListView;->getFirstVisiblePosition()I
    move-result v2
  .line 69
    invoke-virtual { p0 }, Landroid/widget/ListView;->getLastVisiblePosition()I
    move-result p0
  :L9
    if-le p0, v1, :L10
    add-int/lit8 p0, v1, -1
  :L10
  .line 72
    invoke-static { v0, v1, v2, p0 }, Lcom/luck/picture/lib/magical/BuildRecycleItemViewParams;->fillPlaceHolder(Ljava/util/List;III)V
  .line 73
    sget-object p0, Lcom/luck/picture/lib/magical/BuildRecycleItemViewParams;->viewParams:Ljava/util/List;
    invoke-interface { p0 }, Ljava/util/List;->clear()V
    move p0, v3
  :L11
  .line 74
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    if-ge p0, v1, :L14
  .line 75
    invoke-interface { v0, p0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/View;
  .line 76
    new-instance v2, Lcom/luck/picture/lib/magical/ViewParams;
    invoke-direct { v2 }, Lcom/luck/picture/lib/magical/ViewParams;-><init>()V
    if-nez v1, :L12
  .line 78
    invoke-virtual { v2, v3 }, Lcom/luck/picture/lib/magical/ViewParams;->setLeft(I)V
  .line 79
    invoke-virtual { v2, v3 }, Lcom/luck/picture/lib/magical/ViewParams;->setTop(I)V
  .line 80
    invoke-virtual { v2, v3 }, Lcom/luck/picture/lib/magical/ViewParams;->setWidth(I)V
  .line 81
    invoke-virtual { v2, v3 }, Lcom/luck/picture/lib/magical/ViewParams;->setHeight(I)V
    goto :L13
  :L12
    const/4 v4, 2
  .line 83
    new-array v4, v4, [I
  .line 84
    invoke-virtual { v1, v4 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 85
    aget v5, v4, v3
    invoke-virtual { v2, v5 }, Lcom/luck/picture/lib/magical/ViewParams;->setLeft(I)V
    const/4 v5, 1
  .line 86
    aget v4, v4, v5
    sub-int/2addr v4, p1
    invoke-virtual { v2, v4 }, Lcom/luck/picture/lib/magical/ViewParams;->setTop(I)V
  .line 87
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v4
    invoke-virtual { v2, v4 }, Lcom/luck/picture/lib/magical/ViewParams;->setWidth(I)V
  .line 88
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    invoke-virtual { v2, v1 }, Lcom/luck/picture/lib/magical/ViewParams;->setHeight(I)V
  :L13
  .line 90
    sget-object v1, Lcom/luck/picture/lib/magical/BuildRecycleItemViewParams;->viewParams:Ljava/util/List;
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 p0, p0, 1
    goto :L11
  :L14
    return-void
  :L15
  .line 41
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, " Must be "
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-class v0, Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, " or "
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-class v0, Landroid/widget/ListView;
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public static getItemViewParams(I)Lcom/luck/picture/lib/magical/ViewParams;
  .registers 3
  .line 30
    sget-object v0, Lcom/luck/picture/lib/magical/BuildRecycleItemViewParams;->viewParams:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    if-le v1, p0, :L0
    invoke-interface { v0, p0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/luck/picture/lib/magical/ViewParams;
    return-object p0
  :L0
    const/4 p0, 0
    return-object p0
.end method
