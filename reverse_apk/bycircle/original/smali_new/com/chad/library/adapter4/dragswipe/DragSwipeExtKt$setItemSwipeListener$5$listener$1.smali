.class public final Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1;
.super Ljava/lang/Object;
.implements Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;
.source "DragSwipeExt.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt;->setItemSwipeListener(Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function5;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDragSwipeExt.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DragSwipeExt.kt\ncom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1\n*L\n1#1,85:1\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00005\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J0\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000c2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u001a\u0010\u0010\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J \u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u0007H\u0016\u00a8\u0006\u0014"
  }
  d2 = {
    "com/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1",
    "Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;",
    "onItemSwipeEnd",
    "",
    "viewHolder",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "pos",
    "",
    "onItemSwipeMoving",
    "canvas",
    "Landroid/graphics/Canvas;",
    "dX",
    "",
    "dY",
    "isCurrentlyActive",
    "",
    "onItemSwipeStart",
    "onItemSwiped",
    "direction",
    "bindingAdapterPosition",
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

.field final synthetic $onItemSwipeEnd:Lkotlin/jvm/functions/Function2;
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

.field final synthetic $onItemSwipeMoving:Lkotlin/jvm/functions/Function5;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function5<",
      "Landroid/graphics/Canvas;",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "Ljava/lang/Float;",
      "Ljava/lang/Float;",
      "Ljava/lang/Boolean;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $onItemSwipeStart:Lkotlin/jvm/functions/Function2;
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

.field final synthetic $onItemSwiped:Lkotlin/jvm/functions/Function3;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function3<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function5;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;)V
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
      "Lkotlin/jvm/functions/Function5<",
      "-",
      "Landroid/graphics/Canvas;",
      "-",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "-",
      "Ljava/lang/Float;",
      "-",
      "Ljava/lang/Float;",
      "-",
      "Ljava/lang/Boolean;",
      "Lkotlin/Unit;",
      ">;",
      "Lkotlin/jvm/functions/Function3<",
      "-",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "-",
      "Ljava/lang/Integer;",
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
  .registers 5
    iput-object p1, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1;->$onItemSwipeStart:Lkotlin/jvm/functions/Function2;
    iput-object p2, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1;->$onItemSwipeMoving:Lkotlin/jvm/functions/Function5;
    iput-object p3, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1;->$onItemSwiped:Lkotlin/jvm/functions/Function3;
    iput-object p4, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1;->$onItemSwipeEnd:Lkotlin/jvm/functions/Function2;
  .line 59
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemSwipeEnd(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 4
    const-string/jumbo v0, "viewHolder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 80
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1;->$onItemSwipeEnd:Lkotlin/jvm/functions/Function2;
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-interface { v0, p1, p2 }, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public onItemSwipeMoving(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFZ)V
  .registers 13
    const-string v0, "canvas"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "viewHolder"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 72
    iget-object v1, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1;->$onItemSwipeMoving:Lkotlin/jvm/functions/Function5;
    invoke-static { p3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    invoke-static { p4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v5
    invoke-static { p5 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v6
    move-object v2, p1
    move-object v3, p2
    invoke-interface/range { v1 .. v6 }, Lkotlin/jvm/functions/Function5;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public onItemSwipeStart(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 4
  .line 62
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1;->$onItemSwipeStart:Lkotlin/jvm/functions/Function2;
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-interface { v0, p1, p2 }, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public onItemSwiped(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;II)V
  .registers 5
    const-string/jumbo v0, "viewHolder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 76
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1;->$onItemSwiped:Lkotlin/jvm/functions/Function3;
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-interface { v0, p1, p2, p3 }, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
