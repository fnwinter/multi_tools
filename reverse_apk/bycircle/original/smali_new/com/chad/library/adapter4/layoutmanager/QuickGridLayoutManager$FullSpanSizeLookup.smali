.class final Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;
.super Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
.source "QuickGridLayoutManager.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "FullSpanSizeLookup"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH\u0016R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0001X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005\"\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u000b"
  }
  d2 = {
    "Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;",
    "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
    "(Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;)V",
    "originalSpanSizeLookup",
    "getOriginalSpanSizeLookup",
    "()Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
    "setOriginalSpanSizeLookup",
    "(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V",
    "getSpanSize",
    "",
    "position",
    "com.github.CymChad.brvah"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field private originalSpanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;

.field final synthetic this$0:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;

.method public constructor <init>(Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .line 65
    iput-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->this$0:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V
    return-void
.end method

.method public final getOriginalSpanSizeLookup()Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->originalSpanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    return-object v0
.end method

.method public getSpanSize(I)I
  .registers 6
  .line 70
    iget-object v0, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->this$0:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;
    invoke-static { v0 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->access$getAdapter$p(Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;)Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    const/4 v1, 1
    if-nez v0, :L0
    return v1
  :L0
  .line 72
    instance-of v2, v0, Landroidx/recyclerview/widget/ConcatAdapter;
    if-eqz v2, :L6
  .line 73
    check-cast v0, Landroidx/recyclerview/widget/ConcatAdapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ConcatAdapter;->getWrappedAdapterAndPosition(I)Landroid/util/Pair;
    move-result-object v0
    const-string v2, "getWrappedAdapterAndPosition(...)"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 75
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 76
    instance-of v3, v2, Lcom/chad/library/adapter4/fullspan/FullSpanAdapterType;
    if-eqz v3, :L1
  .line 77
    iget-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->this$0:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->getSpanCount()I
    move-result p1
    return p1
  :L1
  .line 79
    instance-of v3, v2, Lcom/chad/library/adapter4/BaseQuickAdapter;
    if-eqz v3, :L4
  .line 80
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;
    const-string v3, "second"
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/Number;
    invoke-virtual { v0 }, Ljava/lang/Number;->intValue()I
    move-result v0
    invoke-virtual { v2, v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I
    move-result v0
  .line 82
    check-cast v2, Lcom/chad/library/adapter4/BaseQuickAdapter;
    invoke-virtual { v2, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->isFullSpanItem(I)Z
    move-result v0
    if-eqz v0, :L2
  .line 83
    iget-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->this$0:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->getSpanCount()I
    move-result p1
    return p1
  :L2
  .line 85
    iget-object v0, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->originalSpanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    if-eqz v0, :L3
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;->getSpanSize(I)I
    move-result p1
    return p1
  :L3
    return v1
  :L4
  .line 88
    iget-object v0, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->originalSpanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    if-eqz v0, :L5
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;->getSpanSize(I)I
    move-result p1
    return p1
  :L5
    return v1
  :L6
  .line 92
    instance-of v2, v0, Lcom/chad/library/adapter4/fullspan/FullSpanAdapterType;
    if-eqz v2, :L7
  .line 93
    iget-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->this$0:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->getSpanCount()I
    move-result p1
    return p1
  :L7
  .line 95
    instance-of v2, v0, Lcom/chad/library/adapter4/BaseQuickAdapter;
    if-eqz v2, :L10
  .line 96
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I
    move-result v2
  .line 98
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter;
    invoke-virtual { v0, v2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->isFullSpanItem(I)Z
    move-result v0
    if-eqz v0, :L8
  .line 99
    iget-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->this$0:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->getSpanCount()I
    move-result p1
    return p1
  :L8
  .line 101
    iget-object v0, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->originalSpanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    if-eqz v0, :L9
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;->getSpanSize(I)I
    move-result p1
    return p1
  :L9
    return v1
  :L10
  .line 104
    iget-object v0, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->originalSpanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    if-eqz v0, :L11
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;->getSpanSize(I)I
    move-result p1
    return p1
  :L11
    return v1
.end method

.method public final setOriginalSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
  .registers 2
  .line 67
    iput-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->originalSpanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    return-void
.end method
