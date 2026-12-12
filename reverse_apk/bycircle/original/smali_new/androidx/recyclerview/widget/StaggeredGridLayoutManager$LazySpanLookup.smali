.class Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
.super Ljava/lang/Object;
.source "StaggeredGridLayoutManager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/StaggeredGridLayoutManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "LazySpanLookup"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  }
.end annotation

.field private final static MIN_SIZE:I = 10

.field mData:[I

.field mFullSpanItems:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 1
  .line 2812
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private invalidateFullSpansAfter(I)I
  .registers 6
  .line 2957
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    const/4 v1, -1
    if-nez v0, :L0
    return v1
  :L0
  .line 2960
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->getFullSpanItem(I)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
    move-result-object v0
    if-eqz v0, :L1
  .line 2963
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L1
  .line 2966
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v2, 0
  :L2
    if-ge v2, v0, :L4
  .line 2968
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v3, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .line 2969
    iget v3, v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-lt v3, p1, :L3
    goto :L5
  :L3
    add-int/lit8 v2, v2, 1
    goto :L2
  :L4
    move v2, v1
  :L5
    if-eq v2, v1, :L6
  .line 2975
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .line 2976
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v0, v2 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  .line 2977
    iget p1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    return p1
  :L6
    return v1
.end method

.method private offsetFullSpansForAddition(II)V
  .registers 6
  .line 2940
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    if-nez v0, :L0
    goto :L4
  :L0
  .line 2943
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L1
    if-ltz v0, :L4
  .line 2944
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .line 2945
    iget v2, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-ge v2, p1, :L2
    goto :L3
  :L2
  .line 2948
    iget v2, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    add-int/2addr v2, p2
    iput v2, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
  :L3
    add-int/lit8 v0, v0, -1
    goto :L1
  :L4
    return-void
.end method

.method private offsetFullSpansForRemoval(II)V
  .registers 7
  .line 2910
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    if-nez v0, :L0
    goto :L5
  :L0
    add-int v1, p1, p2
  .line 2914
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L1
    if-ltz v0, :L5
  .line 2915
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .line 2916
    iget v3, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-ge v3, p1, :L2
    goto :L4
  :L2
  .line 2919
    iget v3, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-ge v3, v1, :L3
  .line 2920
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v2, v0 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    goto :L4
  :L3
  .line 2922
    iget v3, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    sub-int/2addr v3, p2
    iput v3, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
  :L4
    add-int/lit8 v0, v0, -1
    goto :L1
  :L5
    return-void
.end method

.method public addFullSpanItem(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;)V
  .registers 7
  .line 2983
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    if-nez v0, :L0
  .line 2984
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
  :L0
  .line 2986
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L4
  .line 2988
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .line 2989
    iget v3, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    iget v4, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-ne v3, v4, :L2
  .line 2993
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v3, v1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  :L2
  .line 2996
    iget v2, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    iget v3, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-lt v2, v3, :L3
  .line 2997
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v0, v1, p1 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    return-void
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
  .line 3002
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method clear()V
  .registers 3
  .line 2891
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    if-eqz v0, :L0
    const/4 v1, -1
  .line 2892
    invoke-static { v0, v1 }, Ljava/util/Arrays;->fill([II)V
  :L0
    const/4 v0, 0
  .line 2894
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    return-void
.end method

.method ensureSize(I)V
  .registers 6
  .line 2879
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    const/4 v1, -1
    if-nez v0, :L0
    const/16 v0, 10
  .line 2880
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result p1
    add-int/lit8 p1, p1, 1
    new-array p1, p1, [I
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
  .line 2881
    invoke-static { p1, v1 }, Ljava/util/Arrays;->fill([II)V
    return-void
  :L0
  .line 2882
    array-length v2, v0
    if-lt p1, v2, :L1
  .line 2884
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->sizeForPosition(I)I
    move-result p1
    new-array p1, p1, [I
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
  .line 2885
    array-length v2, v0
    const/4 v3, 0
    invoke-static { v0, v3, p1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 2886
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    array-length v0, v0
    array-length v2, p1
    invoke-static { p1, v0, v2, v1 }, Ljava/util/Arrays;->fill([IIII)V
  :L1
    return-void
.end method

.method forceInvalidateAfter(I)I
  .registers 4
  .line 2823
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    if-eqz v0, :L2
  .line 2824
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L2
  .line 2825
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .line 2826
    iget v1, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-lt v1, p1, :L1
  .line 2827
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
  .line 2831
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->invalidateAfter(I)I
    move-result p1
    return p1
.end method

.method public getFirstFullSpanItemInRange(IIIZ)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .registers 10
  .line 3027
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 3030
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L5
  .line 3032
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v3, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .line 3033
    iget v4, v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-lt v4, p2, :L2
    return-object v1
  :L2
  .line 3036
    iget v4, v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-lt v4, p1, :L4
    if-eqz p3, :L3
    iget v4, v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mGapDir:I
    if-eq v4, p3, :L3
    if-eqz p4, :L4
    iget-boolean v4, v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mHasUnwantedGapAfter:Z
    if-eqz v4, :L4
  :L3
    return-object v3
  :L4
    add-int/lit8 v2, v2, 1
    goto :L1
  :L5
    return-object v1
.end method

.method public getFullSpanItem(I)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .registers 6
  .line 3006
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 3009
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L1
    if-ltz v0, :L3
  .line 3010
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    invoke-interface { v2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .line 3011
    iget v3, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    if-ne v3, p1, :L2
    return-object v2
  :L2
    add-int/lit8 v0, v0, -1
    goto :L1
  :L3
    return-object v1
.end method

.method getSpan(I)I
  .registers 4
  .line 2858
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    if-eqz v0, :L1
    array-length v1, v0
    if-lt p1, v1, :L0
    goto :L1
  :L0
  .line 2861
    aget p1, v0, p1
    return p1
  :L1
    const/4 p1, -1
    return p1
.end method

.method invalidateAfter(I)I
  .registers 5
  .line 2838
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    const/4 v1, -1
    if-nez v0, :L0
    return v1
  :L0
  .line 2841
    array-length v0, v0
    if-lt p1, v0, :L1
    return v1
  :L1
  .line 2844
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->invalidateFullSpansAfter(I)I
    move-result v0
    if-ne v0, v1, :L2
  .line 2846
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    array-length v2, v0
    invoke-static { v0, p1, v2, v1 }, Ljava/util/Arrays;->fill([IIII)V
  .line 2847
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    array-length p1, p1
    return p1
  :L2
    add-int/lit8 v0, v0, 1
  .line 2851
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    array-length v2, v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 2852
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    invoke-static { v2, p1, v0, v1 }, Ljava/util/Arrays;->fill([IIII)V
    return v0
.end method

.method offsetForAddition(II)V
  .registers 6
  .line 2928
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    if-eqz v0, :L1
    array-length v0, v0
    if-lt p1, v0, :L0
    goto :L1
  :L0
    add-int v0, p1, p2
  .line 2931
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->ensureSize(I)V
  .line 2932
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    array-length v2, v1
    sub-int/2addr v2, p1
    sub-int/2addr v2, p2
    invoke-static { v1, p1, v1, v0, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 2934
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    const/4 v2, -1
    invoke-static { v1, p1, v0, v2 }, Ljava/util/Arrays;->fill([IIII)V
  .line 2936
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->offsetFullSpansForAddition(II)V
  :L1
    return-void
.end method

.method offsetForRemoval(II)V
  .registers 7
  .line 2898
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    if-eqz v0, :L1
    array-length v0, v0
    if-lt p1, v0, :L0
    goto :L1
  :L0
    add-int v0, p1, p2
  .line 2901
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->ensureSize(I)V
  .line 2902
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    array-length v2, v1
    sub-int/2addr v2, p1
    sub-int/2addr v2, p2
    invoke-static { v1, v0, v1, p1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 2904
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    array-length v1, v0
    sub-int/2addr v1, p2
    array-length v2, v0
    const/4 v3, -1
    invoke-static { v0, v1, v2, v3 }, Ljava/util/Arrays;->fill([IIII)V
  .line 2906
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->offsetFullSpansForRemoval(II)V
  :L1
    return-void
.end method

.method setSpan(ILandroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;)V
  .registers 4
  .line 2866
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->ensureSize(I)V
  .line 2867
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    iget p2, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    aput p2, v0, p1
    return-void
.end method

.method sizeForPosition(I)I
  .registers 3
  .line 2871
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    array-length v0, v0
  :L0
    if-gt v0, p1, :L1
    mul-int/lit8 v0, v0, 2
    goto :L0
  :L1
    return v0
.end method
