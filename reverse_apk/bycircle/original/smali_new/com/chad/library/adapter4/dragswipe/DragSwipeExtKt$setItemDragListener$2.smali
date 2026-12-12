.class public final Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$2;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function4;
.source "DragSwipeExt.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt;->setItemDragListener$default(Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function4;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function4<",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Ljava/lang/Integer;",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Ljava/lang/Integer;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDragSwipeExt.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DragSwipeExt.kt\ncom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$2\n*L\n1#1,85:1\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0008"
  }
  d2 = {
    "<anonymous>",
    "",
    "<anonymous parameter 0>",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "<anonymous parameter 1>",
    "",
    "<anonymous parameter 2>",
    "<anonymous parameter 3>",
    "invoke"
  }
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 176
.end annotation

.field public final static INSTANCE:Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$2;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$2;
    invoke-direct { v0 }, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$2;-><init>()V
    sput-object v0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$2;->INSTANCE:Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$2;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    const/4 v0, 4
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 5
  .line 18
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    check-cast p3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    check-cast p4, Ljava/lang/Number;
    invoke-virtual { p4 }, Ljava/lang/Number;->intValue()I
    move-result p4
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$2;->invoke(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILandroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILandroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 5
    const-string p2, "<anonymous parameter 0>"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "<anonymous parameter 2>"
    invoke-static { p3, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
