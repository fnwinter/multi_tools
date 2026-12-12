.class final Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;
.super Ljava/lang/Object;
.source "AnimateLayoutChangeDetector.java"

.field private final static ZERO_MARGIN_LAYOUT_PARAMS:Landroid/view/ViewGroup$MarginLayoutParams;

.field private mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;

.method static constructor <clinit>()V
  .registers 2
  .line 46
    new-instance v0, Landroid/view/ViewGroup$MarginLayoutParams;
    const/4 v1, -1
    invoke-direct { v0, v1, v1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V
    sput-object v0, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->ZERO_MARGIN_LAYOUT_PARAMS:Landroid/view/ViewGroup$MarginLayoutParams;
    const/4 v1, 0
  .line 47
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    return-void
.end method

.method constructor <init>(Landroidx/recyclerview/widget/LinearLayoutManager;)V
  .registers 2
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 53
    iput-object p1, p0, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    return-void
.end method

.method private arePagesLaidOutContiguously()Z
  .registers 12
  .line 66
    iget-object v0, p0, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 1
    if-nez v0, :L0
    return v1
  :L0
  .line 71
    iget-object v2, p0, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getOrientation()I
    move-result v2
    const/4 v3, 0
    if-nez v2, :L1
    move v2, v1
    goto :L2
  :L1
    move v2, v3
  :L2
    const/4 v4, 2
  .line 72
    new-array v5, v4, [I
    aput v4, v5, v1
    aput v0, v5, v3
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    invoke-static { v4, v5 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, [[I
    move v5, v3
  :L3
    if-ge v5, v0, :L11
  .line 74
    iget-object v6, p0, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v6, v5 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :L10
  .line 78
    invoke-virtual { v6 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v7
  .line 80
    instance-of v8, v7, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v8, :L4
  .line 81
    check-cast v7, Landroid/view/ViewGroup$MarginLayoutParams;
    goto :L5
  :L4
  .line 83
    sget-object v7, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->ZERO_MARGIN_LAYOUT_PARAMS:Landroid/view/ViewGroup$MarginLayoutParams;
  :L5
  .line 85
    aget-object v8, v4, v5
    if-eqz v2, :L6
  .line 86
    invoke-virtual { v6 }, Landroid/view/View;->getLeft()I
    move-result v9
    iget v10, v7, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    goto :L7
  :L6
  .line 87
    invoke-virtual { v6 }, Landroid/view/View;->getTop()I
    move-result v9
    iget v10, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
  :L7
    sub-int/2addr v9, v10
    aput v9, v8, v3
  .line 88
    aget-object v8, v4, v5
    if-eqz v2, :L8
  .line 89
    invoke-virtual { v6 }, Landroid/view/View;->getRight()I
    move-result v6
    iget v7, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    goto :L9
  :L8
  .line 90
    invoke-virtual { v6 }, Landroid/view/View;->getBottom()I
    move-result v6
    iget v7, v7, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  :L9
    add-int/2addr v6, v7
    aput v6, v8, v1
    add-int/lit8 v5, v5, 1
    goto :L3
  :L10
  .line 76
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "null view contained in the view hierarchy"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L11
  .line 94
    new-instance v2, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector$1;
    invoke-direct { v2, p0 }, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector$1;-><init>(Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;)V
    invoke-static { v4, v2 }, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V
    move v2, v1
  :L12
    if-ge v2, v0, :L14
    add-int/lit8 v5, v2, -1
  .line 103
    aget-object v5, v4, v5
    aget v5, v5, v1
    aget-object v6, v4, v2
    aget v6, v6, v3
    if-eq v5, v6, :L13
    return v3
  :L13
    add-int/lit8 v2, v2, 1
    goto :L12
  :L14
  .line 109
    aget-object v2, v4, v3
    aget v5, v2, v1
    aget v2, v2, v3
    sub-int/2addr v5, v2
    if-gtz v2, :L16
    sub-int/2addr v0, v1
  .line 110
    aget-object v0, v4, v0
    aget v0, v0, v1
    if-ge v0, v5, :L15
    goto :L16
  :L15
    return v1
  :L16
    return v3
.end method

.method private hasRunningChangingLayoutTransition()Z
  .registers 5
  .line 117
    iget-object v0, p0, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
  .line 119
    iget-object v3, p0, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-static { v3 }, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->hasRunningChangingLayoutTransition(Landroid/view/View;)Z
    move-result v3
    if-eqz v3, :L1
    const/4 v0, 1
    return v0
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return v1
.end method

.method private static hasRunningChangingLayoutTransition(Landroid/view/View;)Z
  .registers 6
  .line 127
    instance-of v0, p0, Landroid/view/ViewGroup;
    const/4 v1, 0
    if-eqz v0, :L3
  .line 128
    check-cast p0, Landroid/view/ViewGroup;
  .line 129
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;
    move-result-object v0
    const/4 v2, 1
    if-eqz v0, :L0
  .line 130
    invoke-virtual { v0 }, Landroid/animation/LayoutTransition;->isChangingLayout()Z
    move-result v0
    if-eqz v0, :L0
    return v2
  :L0
  .line 133
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    move v3, v1
  :L1
    if-ge v3, v0, :L3
  .line 135
    invoke-virtual { p0, v3 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    invoke-static { v4 }, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->hasRunningChangingLayoutTransition(Landroid/view/View;)Z
    move-result v4
    if-eqz v4, :L2
    return v2
  :L2
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
    return v1
.end method

.method mayHaveInterferingAnimations()Z
  .registers 3
  .line 60
    invoke-direct { p0 }, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->arePagesLaidOutContiguously()Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    if-gt v0, v1, :L1
  :L0
  .line 61
    invoke-direct { p0 }, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->hasRunningChangingLayoutTransition()Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    return v1
.end method
