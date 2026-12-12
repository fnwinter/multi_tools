.class public final Lcom/lxj/easyadapter/WrapperUtils;
.super Ljava/lang/Object;
.source "WrapperUtils.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J[\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062K\u0010\u0007\u001aG\u0012\u0013\u0012\u00110\t\u00a2\u0006\u000c\u0008\n\u0012\u0008\u0008\u000b\u0012\u0004\u0008\u0008(\u000c\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\n\u0012\u0008\u0008\u000b\u0012\u0004\u0008\u0008(\u000e\u0012\u0013\u0012\u00110\u000f\u00a2\u0006\u000c\u0008\n\u0012\u0008\u0008\u000b\u0012\u0004\u0008\u0008(\u0010\u0012\u0004\u0012\u00020\u000f0\u0008J\u000e\u0010\u0011\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u0013\u00a8\u0006\u0014"
  }
  d2 = {
    "Lcom/lxj/easyadapter/WrapperUtils;",
    "",
    "()V",
    "onAttachedToRecyclerView",
    "",
    "recyclerView",
    "Landroidx/recyclerview/widget/RecyclerView;",
    "fn",
    "Lkotlin/Function3;",
    "Landroidx/recyclerview/widget/GridLayoutManager;",
    "Lkotlin/ParameterName;",
    "name",
    "layoutManager",
    "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
    "oldLookup",
    "",
    "position",
    "setFullSpan",
    "holder",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "easy-adapter_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/lxj/easyadapter/WrapperUtils;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/lxj/easyadapter/WrapperUtils;
    invoke-direct { v0 }, Lcom/lxj/easyadapter/WrapperUtils;-><init>()V
    sput-object v0, Lcom/lxj/easyadapter/WrapperUtils;->INSTANCE:Lcom/lxj/easyadapter/WrapperUtils;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Lkotlin/jvm/functions/Function3;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView;",
      "Lkotlin/jvm/functions/Function3<",
      "-",
      "Landroidx/recyclerview/widget/GridLayoutManager;",
      "-",
      "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
      "-",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .registers 6
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "fn"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 14
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object p1
  .line 15
    instance-of v0, p1, Landroidx/recyclerview/widget/GridLayoutManager;
    if-eqz v0, :L0
  .line 16
    move-object v0, p1
    check-cast v0, Landroidx/recyclerview/widget/GridLayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanSizeLookup()Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    move-result-object v1
  .line 18
    new-instance v2, Lcom/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1;
    invoke-direct { v2, p2, p1, v1 }, Lcom/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1;-><init>(Lkotlin/jvm/functions/Function3;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
    check-cast v2, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
  .line 23
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I
    move-result p1
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanCount(I)V
  :L0
    return-void
.end method

.method public final setFullSpan(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 28
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    if-eqz p1, :L0
  .line 29
    instance-of v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    if-eqz v0, :L0
  .line 30
    check-cast p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->setFullSpan(Z)V
  :L0
    return-void
.end method
