.class public final Lcom/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1;
.super Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
.source "WrapperUtils.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/easyadapter/WrapperUtils;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Lkotlin/jvm/functions/Function3;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0016\u00a8\u0006\u0005"
  }
  d2 = {
    "com/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1",
    "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
    "getSpanSize",
    "",
    "position",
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

.field final synthetic $fn:Lkotlin/jvm/functions/Function3;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function3<",
      "Landroidx/recyclerview/widget/GridLayoutManager;",
      "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

.field final synthetic $spanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;

.method constructor <init>(Lkotlin/jvm/functions/Function3;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function3<",
      "-",
      "Landroidx/recyclerview/widget/GridLayoutManager;",
      "-",
      "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
      "-",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;",
      "Landroidx/recyclerview/widget/RecyclerView$LayoutManager;",
      "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
      ")V"
    }
  .end annotation
  .registers 4
    iput-object p1, p0, Lcom/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1;->$fn:Lkotlin/jvm/functions/Function3;
    iput-object p2, p0, Lcom/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1;->$layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iput-object p3, p0, Lcom/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1;->$spanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
  .line 18
    invoke-direct { p0 }, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V
    return-void
.end method

.method public getSpanSize(I)I
  .registers 6
  .line 20
    iget-object v0, p0, Lcom/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1;->$fn:Lkotlin/jvm/functions/Function3;
    iget-object v1, p0, Lcom/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1;->$layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v2, p0, Lcom/lxj/easyadapter/WrapperUtils$onAttachedToRecyclerView$1;->$spanSizeLookup:Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    const-string v3, "spanSizeLookup"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, v1, v2, p1 }, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Number;
    invoke-virtual { p1 }, Ljava/lang/Number;->intValue()I
    move-result p1
    return p1
.end method
