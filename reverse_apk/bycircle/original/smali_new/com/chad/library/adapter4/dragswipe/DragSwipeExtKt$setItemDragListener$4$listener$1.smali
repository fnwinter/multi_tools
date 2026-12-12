.class public final Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1;
.super Ljava/lang/Object;
.implements Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;
.source "DragSwipeExt.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt;->setItemDragListener(Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function4;Lkotlin/jvm/functions/Function2;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDragSwipeExt.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DragSwipeExt.kt\ncom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1\n*L\n1#1,85:1\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J(\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\u0007H\u0016J\u001a\u0010\r\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u000e"
  }
  d2 = {
    "com/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1",
    "Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;",
    "onItemDragEnd",
    "",
    "viewHolder",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "pos",
    "",
    "onItemDragMoving",
    "source",
    "from",
    "target",
    "to",
    "onItemDragStart",
    "com.github.CymChad.brvah"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 176
.end annotation

.field final synthetic $onItemDragEnd:Lkotlin/jvm/functions/Function2;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function2<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $onItemDragMoving:Lkotlin/jvm/functions/Function4;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function4<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "Ljava/lang/Integer;",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $onItemDragStart:Lkotlin/jvm/functions/Function2;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function2<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function4;Lkotlin/jvm/functions/Function2;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function2<",
      "-",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "-",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;",
      "Lkotlin/jvm/functions/Function4<",
      "-",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "-",
      "Ljava/lang/Integer;",
      "-",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "-",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;",
      "Lkotlin/jvm/functions/Function2<",
      "-",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "-",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 4
    iput-object p1, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1;->$onItemDragStart:Lkotlin/jvm/functions/Function2;
    iput-object p2, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1;->$onItemDragMoving:Lkotlin/jvm/functions/Function4;
    iput-object p3, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1;->$onItemDragEnd:Lkotlin/jvm/functions/Function2;
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemDragEnd(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 4
    const-string/jumbo v0, "viewHolder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 38
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1;->$onItemDragEnd:Lkotlin/jvm/functions/Function2;
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-interface { v0, p1, p2 }, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public onItemDragMoving(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILandroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 6
    const-string v0, "source"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "target"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 34
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1;->$onItemDragMoving:Lkotlin/jvm/functions/Function4;
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
    invoke-interface { v0, p1, p2, p3, p4 }, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public onItemDragStart(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 4
  .line 25
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1;->$onItemDragStart:Lkotlin/jvm/functions/Function2;
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-interface { v0, p1, p2 }, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
