.class public Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
.super Landroidx/recyclerview/widget/ItemTouchHelper$Callback;
.source "QuickDragAndSwipe.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u001e\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u001f\u001a\u00020\u00002\u0006\u0010\u0019\u001a\u00020\u001aH\u0016J\u0018\u0010 \u001a\u00020!2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\"\u001a\u00020#H\u0016J\u0006\u0010$\u001a\u00020\u0006J\u0018\u0010%\u001a\u00020\u00062\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\"\u001a\u00020#H\u0016J\u0006\u0010&\u001a\u00020\u0006J\u0012\u0010'\u001a\u00020\u00062\u0008\u0010\"\u001a\u0004\u0018\u00010#H\u0002J\u0010\u0010(\u001a\u00020\u00082\u0006\u0010\"\u001a\u00020#H\u0002J\u0008\u0010)\u001a\u00020\u0008H\u0016J\u0008\u0010*\u001a\u00020\u0008H\u0016J@\u0010+\u001a\u00020!2\u0006\u0010,\u001a\u00020-2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\"\u001a\u00020#2\u0006\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020/2\u0006\u00101\u001a\u00020\u00062\u0006\u00102\u001a\u00020\u0008H\u0016J \u00103\u001a\u00020\u00082\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\"\u001a\u00020#2\u0006\u00104\u001a\u00020#H\u0016J@\u00105\u001a\u00020!2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\"\u001a\u00020#2\u0006\u00106\u001a\u00020\u00062\u0006\u00104\u001a\u00020#2\u0006\u00107\u001a\u00020\u00062\u0006\u00108\u001a\u00020\u00062\u0006\u00109\u001a\u00020\u0006H\u0016J\u001a\u0010:\u001a\u00020!2\u0008\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u00101\u001a\u00020\u0006H\u0016J\u0018\u0010;\u001a\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010<\u001a\u00020\u0006H\u0016J\u000e\u0010=\u001a\u00020\u00002\u0006\u0010>\u001a\u00020\u0004J\u000e\u0010?\u001a\u00020\u00002\u0006\u0010@\u001a\u00020\u0006J\u0010\u0010A\u001a\u00020\u00002\u0008\u0010B\u001a\u0004\u0018\u00010\u0016J\u0010\u0010C\u001a\u00020\u00002\u0008\u0010D\u001a\u0004\u0018\u00010\u0018J\u000e\u0010E\u001a\u00020\u00002\u0006\u0010)\u001a\u00020\u0008J\u000e\u0010F\u001a\u00020\u00002\u0006\u0010*\u001a\u00020\u0008J\u000e\u0010G\u001a\u00020\u00002\u0006\u0010H\u001a\u00020\u0006J\u0010\u0010I\u001a\u00020\u00002\u0006\u0010J\u001a\u00020#H\u0016J\u0010\u0010I\u001a\u00020\u00002\u0006\u0010K\u001a\u00020\u0006H\u0016J\u0010\u0010L\u001a\u00020\u00002\u0006\u0010J\u001a\u00020#H\u0016J\u0010\u0010L\u001a\u00020\u00002\u0006\u0010K\u001a\u00020\u0006H\u0016R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\r\u001a\u00020\u00048F\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0012\u001a\u00020\u000b8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u0014R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0084\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\"\u0004\u0008\u001d\u0010\u001e\u00a8\u0006M"
  }
  d2 = {
    "Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;",
    "Landroidx/recyclerview/widget/ItemTouchHelper$Callback;",
    "()V",
    "_dataCallback",
    "Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;",
    "_dragMoveFlags",
    "",
    "_isItemViewSwipeEnabled",
    "",
    "_isLongPressDragEnabled",
    "_itemTouchHelper",
    "Landroidx/recyclerview/widget/ItemTouchHelper;",
    "_swipeMoveFlags",
    "dataCallback",
    "getDataCallback",
    "()Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;",
    "isDrag",
    "isSwipe",
    "itemTouchHelper",
    "getItemTouchHelper",
    "()Landroidx/recyclerview/widget/ItemTouchHelper;",
    "mOnItemDragListener",
    "Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;",
    "mOnItemSwipeListener",
    "Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;",
    "recyclerView",
    "Landroidx/recyclerview/widget/RecyclerView;",
    "getRecyclerView",
    "()Landroidx/recyclerview/widget/RecyclerView;",
    "setRecyclerView",
    "(Landroidx/recyclerview/widget/RecyclerView;)V",
    "attachToRecyclerView",
    "clearView",
    "",
    "viewHolder",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "getDragMoveFlags",
    "getMovementFlags",
    "getSwipeMoveFlags",
    "getViewHolderPosition",
    "isEmptyView",
    "isItemViewSwipeEnabled",
    "isLongPressDragEnabled",
    "onChildDraw",
    "c",
    "Landroid/graphics/Canvas;",
    "dX",
    "",
    "dY",
    "actionState",
    "isCurrentlyActive",
    "onMove",
    "target",
    "onMoved",
    "fromPos",
    "toPos",
    "x",
    "y",
    "onSelectedChanged",
    "onSwiped",
    "direction",
    "setDataCallback",
    "callback",
    "setDragMoveFlags",
    "dragMoveFlags",
    "setItemDragListener",
    "onItemDragListener",
    "setItemSwipeListener",
    "onItemSwipeListener",
    "setItemViewSwipeEnabled",
    "setLongPressDragEnabled",
    "setSwipeMoveFlags",
    "swipeMoveFlags",
    "startDrag",
    "holder",
    "position",
    "startSwipe",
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

.field private _dataCallback:Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;

.field private _dragMoveFlags:I

.field private _isItemViewSwipeEnabled:Z

.field private _isLongPressDragEnabled:Z

.field private final _itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

.field private _swipeMoveFlags:I

.field private isDrag:Z

.field private isSwipe:Z

.field private mOnItemDragListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;

.field private mOnItemSwipeListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.method public constructor <init>()V
  .registers 3
  .line 16
    invoke-direct { p0 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;-><init>()V
  .line 20
    new-instance v0, Landroidx/recyclerview/widget/ItemTouchHelper;
    move-object v1, p0
    check-cast v1, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/ItemTouchHelper;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V
    iput-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;
    const/4 v0, 1
  .line 22
    iput-boolean v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_isLongPressDragEnabled:Z
  .line 23
    iput-boolean v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_isItemViewSwipeEnabled:Z
    return-void
.end method

.method private final getViewHolderPosition(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
  .registers 2
    if-eqz p1, :L0
  .line 259
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result p1
    return p1
  :L0
    const/4 p1, -1
    return p1
.end method

.method private final isEmptyView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
  .registers 2
  .line 254
    instance-of p1, p1, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
    return p1
.end method

.method public attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 54
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 55
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-static { v0, p1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-object p0
  :L0
  .line 56
    iput-object p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 57
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    return-object p0
.end method

.method public clearView(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 5
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "viewHolder"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 234
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->clearView(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 235
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result p1
  .line 236
    iget-boolean v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->isSwipe:Z
    const/4 v1, 0
    if-eqz v0, :L1
  .line 237
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->mOnItemSwipeListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;
    if-eqz v0, :L0
    invoke-interface { v0, p2, p1 }, Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;->onItemSwipeEnd(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  :L0
  .line 238
    iput-boolean v1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->isSwipe:Z
  :L1
  .line 240
    iget-boolean v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->isDrag:Z
    if-eqz v0, :L3
  .line 241
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->mOnItemDragListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;
    if-eqz v0, :L2
    invoke-interface { v0, p2, p1 }, Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;->onItemDragEnd(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  :L2
  .line 242
    iput-boolean v1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->isDrag:Z
  :L3
    return-void
.end method

.method public final getDataCallback()Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;
  .registers 3
  .line 43
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_dataCallback:Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;
    if-eqz v0, :L0
  .line 46
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    return-object v0
  :L0
  .line 43
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Please set _adapterImpl"
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final getDragMoveFlags()I
  .registers 2
  .line 67
    iget v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_dragMoveFlags:I
    return v0
.end method

.method public final getItemTouchHelper()Landroidx/recyclerview/widget/ItemTouchHelper;
  .registers 2
  .line 49
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;
    return-object v0
.end method

.method public getMovementFlags(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
  .registers 4
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo p1, "viewHolder"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 163
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->isEmptyView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 0
  .line 164
    invoke-static { p1, p1 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->makeMovementFlags(II)I
    move-result p1
    return p1
  :L0
  .line 166
    iget p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_dragMoveFlags:I
    iget p2, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_swipeMoveFlags:I
    invoke-static { p1, p2 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->makeMovementFlags(II)I
    move-result p1
    return p1
.end method

.method protected final getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
  .registers 2
  .line 18
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-object v0
.end method

.method public final getSwipeMoveFlags()I
  .registers 2
  .line 76
    iget v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_swipeMoveFlags:I
    return v0
.end method

.method public isItemViewSwipeEnabled()Z
  .registers 2
  .line 213
    iget-boolean v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_isItemViewSwipeEnabled:Z
    return v0
.end method

.method public isLongPressDragEnabled()Z
  .registers 2
  .line 209
    iget-boolean v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_isLongPressDragEnabled:Z
    return v0
.end method

.method public onChildDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
  .registers 9
    const-string v0, "c"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "recyclerView"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "viewHolder"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 225
    invoke-super/range { p0 .. p7 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onChildDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
    move p2, p6
    move p6, p5
    move p5, p4
    move-object p4, p3
    move-object p3, p1
    move-object p1, p0
    const/4 v0, 1
    if-ne p2, v0, :L0
  .line 228
    iget-object p2, p1, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->mOnItemSwipeListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;
    if-eqz p2, :L0
    invoke-interface/range { p2 .. p7 }, Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;->onItemSwipeMoving(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFZ)V
  :L0
    return-void
.end method

.method public onMove(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
  .registers 5
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo p1, "viewHolder"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "target"
    invoke-static { p3, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 174
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemViewType()I
    move-result p1
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemViewType()I
    move-result p2
    if-ne p1, p2, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public onMoved(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILandroidx/recyclerview/widget/RecyclerView$ViewHolder;III)V
  .registers 9
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "viewHolder"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "target"
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 186
    invoke-super/range { p0 .. p7 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onMoved(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILandroidx/recyclerview/widget/RecyclerView$ViewHolder;III)V
    move-object p1, p0
  .line 187
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result p3
  .line 188
    invoke-virtual { p4 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result p5
    const/4 p6, -1
    if-eq p3, p6, :L2
    if-ne p5, p6, :L0
    goto :L2
  :L0
  .line 193
    iget-object p6, p1, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_dataCallback:Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;
    if-eqz p6, :L1
    invoke-interface { p6, p3, p5 }, Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;->dataMove(II)V
  :L1
  .line 194
    iget-object p6, p1, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->mOnItemDragListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;
    if-eqz p6, :L2
    invoke-interface { p6, p2, p3, p4, p5 }, Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;->onItemDragMoving(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILandroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  :L2
    return-void
.end method

.method public onSelectedChanged(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 5
    const/4 v0, 1
    if-eq p2, v0, :L1
    const/4 v1, 2
    if-eq p2, v1, :L0
    goto :L2
  :L0
  .line 137
    iput-boolean v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->isDrag:Z
  .line 138
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->mOnItemDragListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;
    if-eqz v0, :L2
  .line 140
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->getViewHolderPosition(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result v1
  .line 138
    invoke-interface { v0, p1, v1 }, Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;->onItemDragStart(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    goto :L2
  :L1
  .line 144
    iput-boolean v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->isSwipe:Z
  .line 145
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->mOnItemSwipeListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;
    if-eqz v0, :L2
  .line 147
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->getViewHolderPosition(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result v1
  .line 145
    invoke-interface { v0, p1, v1 }, Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;->onItemSwipeStart(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  :L2
  .line 151
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onSelectedChanged(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    return-void
.end method

.method public onSwiped(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 5
    const-string/jumbo v0, "viewHolder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 199
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L0
    goto :L2
  :L0
  .line 203
    iget-object v1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_dataCallback:Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;
    if-eqz v1, :L1
    invoke-interface { v1, v0 }, Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;->dataRemoveAt(I)V
  :L1
  .line 205
    iget-object v1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->mOnItemSwipeListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;
    if-eqz v1, :L2
    invoke-interface { v1, p1, p2, v0 }, Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;->onItemSwiped(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;II)V
  :L2
    return-void
.end method

.method public final setDataCallback(Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
    const-string v0, "callback"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 277
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 278
    iput-object p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_dataCallback:Lcom/chad/library/adapter4/dragswipe/listener/DragAndSwipeDataCallback;
    return-object p0
.end method

.method public final setDragMoveFlags(I)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
  .line 63
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 64
    iput p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_dragMoveFlags:I
    return-object p0
.end method

.method public final setItemDragListener(Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
  .line 269
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 270
    iput-object p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->mOnItemDragListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;
    return-object p0
.end method

.method public final setItemSwipeListener(Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
  .line 273
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 274
    iput-object p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->mOnItemSwipeListener:Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;
    return-object p0
.end method

.method public final setItemViewSwipeEnabled(Z)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
  .line 90
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 91
    iput-boolean p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_isItemViewSwipeEnabled:Z
    return-object p0
.end method

.method public final setLongPressDragEnabled(Z)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
  .line 81
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 82
    iput-boolean p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_isLongPressDragEnabled:Z
    return-object p0
.end method

.method protected final setRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 2
  .line 18
    iput-object p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public final setSwipeMoveFlags(I)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
  .line 72
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 73
    iput p1, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_swipeMoveFlags:I
    return-object p0
.end method

.method public startDrag(I)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
  .line 110
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 111
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v0, :L1
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    if-nez p1, :L0
    goto :L1
  :L0
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 112
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ItemTouchHelper;->startDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L1
    return-object p0
.end method

.method public startDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 100
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 101
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ItemTouchHelper;->startDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    return-object p0
.end method

.method public startSwipe(I)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
  .line 125
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 126
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v0, :L1
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    if-nez p1, :L0
    goto :L1
  :L0
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 127
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ItemTouchHelper;->startSwipe(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L1
    return-object p0
.end method

.method public startSwipe(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 118
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;
  .line 119
    iget-object v0, p0, Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;->_itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ItemTouchHelper;->startSwipe(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    return-object p0
.end method
