.class public final Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$2;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function5;
.source "DragSwipeExt.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt;->setItemSwipeListener$default(Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function5;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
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
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDragSwipeExt.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DragSwipeExt.kt\ncom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$2\n*L\n1#1,85:1\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\"\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\nH\n\u00a2\u0006\u0002\u0008\u000b"
  }
  d2 = {
    "<anonymous>",
    "",
    "<anonymous parameter 0>",
    "Landroid/graphics/Canvas;",
    "<anonymous parameter 1>",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "<anonymous parameter 2>",
    "",
    "<anonymous parameter 3>",
    "<anonymous parameter 4>",
    "",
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

.field public final static INSTANCE:Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$2;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$2;
    invoke-direct { v0 }, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$2;-><init>()V
    sput-object v0, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$2;->INSTANCE:Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$2;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    const/4 v0, 5
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 12
  .line 55
    move-object v1, p1
    check-cast v1, Landroid/graphics/Canvas;
    move-object v2, p2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    check-cast p3, Ljava/lang/Number;
    invoke-virtual { p3 }, Ljava/lang/Number;->floatValue()F
    move-result v3
    check-cast p4, Ljava/lang/Number;
    invoke-virtual { p4 }, Ljava/lang/Number;->floatValue()F
    move-result v4
    check-cast p5, Ljava/lang/Boolean;
    invoke-virtual { p5 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v5
    move-object v0, p0
    invoke-virtual/range { v0 .. v5 }, Lcom/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$2;->invoke(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFZ)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFZ)V
  .registers 6
    const-string p3, "<anonymous parameter 0>"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "<anonymous parameter 1>"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
