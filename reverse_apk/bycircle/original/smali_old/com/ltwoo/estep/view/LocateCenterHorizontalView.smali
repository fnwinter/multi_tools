.class public Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "LocateCenterHorizontalView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;,
    Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;,
    Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;
  }
.end annotation

.field private adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field private deltaX:I

.field private initPos:I

.field private isFirstPosChanged:Z

.field private isInit:Z

.field private isMoveFinished:Z

.field private itemCount:I

.field private linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;

.field private listener:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;

.field private mScroller:Landroid/widget/Scroller;

.field private oldMoveX:I

.field private oldSelectedPos:I

.field private selectPos:I

.field private wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;

.method static bridge synthetic \u002d$$Nest$fgetadapter(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetinitPos(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)I
  .registers 1
    iget p0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->initPos:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetisFirstPosChanged(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Z
  .registers 1
    iget-boolean p0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isFirstPosChanged:Z
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetisInit(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Z
  .registers 1
    iget-boolean p0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isInit:Z
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetlinearLayoutManager(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Landroidx/recyclerview/widget/LinearLayoutManager;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetlistener(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->listener:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetselectPos(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)I
  .registers 1
    iget p0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetwrapAdapter(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fputinitPos(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;I)V
  .registers 2
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->initPos:I
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputisInit(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isInit:Z
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$mreCallListenerWhenAdd(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;I)V
  .registers 2
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->reCallListenerWhenAdd(I)V
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$mreCallListenerWhenChanged(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)V
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->reCallListenerWhenChanged()V
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$mreCallListenerWhenRemove(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;I)V
  .registers 2
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->reCallListenerWhenRemove(I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 64
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V
    const/4 p1, 3
  .line 22
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->itemCount:I
    const/4 p1, 0
  .line 26
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->initPos:I
  .line 34
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isFirstPosChanged:Z
  .line 35
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldSelectedPos:I
  .line 52
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    const/4 p1, 1
  .line 61
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isMoveFinished:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 3
  .line 68
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 3
  .line 22
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->itemCount:I
    const/4 p1, 0
  .line 26
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->initPos:I
  .line 34
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isFirstPosChanged:Z
  .line 35
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldSelectedPos:I
  .line 52
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    const/4 p1, 1
  .line 61
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isMoveFinished:Z
  .line 69
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyle"
    }
  .end annotation
  .registers 4
  .line 73
    invoke-direct { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 3
  .line 22
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->itemCount:I
    const/4 p1, 0
  .line 26
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->initPos:I
  .line 34
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isFirstPosChanged:Z
  .line 35
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldSelectedPos:I
  .line 52
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    const/4 p1, 1
  .line 61
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isMoveFinished:Z
    return-void
.end method

.method private calculateSelectedPos()V
  .registers 4
  .line 296
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->getItemWidth()I
    move-result v0
  .line 297
    iget v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->deltaX:I
    if-lez v1, :L0
    if-lez v0, :L0
  .line 298
    div-int/2addr v1, v0
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->initPos:I
    add-int/2addr v1, v0
    iput v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    goto :L1
  :L0
    if-lez v0, :L1
  .line 300
    iget v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->initPos:I
    div-int/2addr v1, v0
    add-int/2addr v2, v1
    iput v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
  :L1
    return-void
.end method

.method private correctDeltax(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "adapter"
    }
  .end annotation
  .registers 5
  .line 131
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    iget v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    if-gt v0, v1, :L0
  .line 132
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->deltaX:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->getItemWidth()I
    move-result v1
    iget v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result p1
    sub-int/2addr v2, p1
    add-int/lit8 v2, v2, 1
    mul-int/2addr v1, v2
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->deltaX:I
  :L0
  .line 134
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->calculateSelectedPos()V
    return-void
.end method

.method private init()V
  .registers 3
  .line 77
    new-instance v0, Landroid/widget/Scroller;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->mScroller:Landroid/widget/Scroller;
  .line 78
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;-><init>(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    return-void
.end method

.method private reCallListenerWhenAdd(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "startPos"
    }
  .end annotation
  .registers 3
  .line 157
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    if-gt p1, v0, :L0
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->listener:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    if-eqz p1, :L0
  .line 158
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;->selectedPositionChanged(I)V
  :L0
    return-void
.end method

.method private reCallListenerWhenChanged()V
  .registers 3
  .line 166
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->listener:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    if-eqz v0, :L0
  .line 167
    iget v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;->selectedPositionChanged(I)V
  :L0
    return-void
.end method

.method private reCallListenerWhenRemove(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "startPos"
    }
  .end annotation
  .registers 3
  .line 143
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    if-gt p1, v0, :L0
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->listener:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    if-eqz p1, :L0
  .line 144
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->correctDeltax(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 145
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->listener:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;->selectedPositionChanged(I)V
    goto :L1
  :L0
  .line 147
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->correctDeltax(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L1
    return-void
.end method

.method public computeScroll()V
  .registers 4
  .line 268
    invoke-super { p0 }, Landroidx/recyclerview/widget/RecyclerView;->computeScroll()V
  .line 269
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->computeScrollOffset()Z
    move-result v0
    if-eqz v0, :L0
  .line 270
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->getCurrX()I
    move-result v0
    iget v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldMoveX:I
    sub-int/2addr v0, v1
    add-int/2addr v1, v0
  .line 271
    iput v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldMoveX:I
    const/4 v1, 0
  .line 272
    invoke-virtual { p0, v0, v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->scrollBy(II)V
    goto :L3
  :L0
  .line 273
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-eqz v0, :L3
  .line 275
    iget-boolean v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isMoveFinished:Z
    if-eqz v0, :L1
    return-void
  :L1
  .line 278
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    iget v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldSelectedPos:I
    const/4 v2, 1
    add-int/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->notifyItemChanged(I)V
  .line 279
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    iget v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    add-int/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->notifyItemChanged(I)V
  .line 280
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    iput v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldSelectedPos:I
  .line 281
    iget-object v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->listener:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    if-eqz v1, :L2
  .line 282
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;->selectedPositionChanged(I)V
  :L2
  .line 284
    iput-boolean v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isMoveFinished:Z
  :L3
    return-void
.end method

.method public getSelectPos()I
  .registers 2
  .line 46
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    return v0
.end method

.method public isFirstPosChanged()Z
  .registers 2
  .line 38
    iget-boolean v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isFirstPosChanged:Z
    return v0
.end method

.method public moveToPosition(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "position"
    }
  .end annotation
  .registers 6
    if-ltz p1, :L1
  .line 253
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-gt p1, v0, :L1
    const/4 v0, 0
  .line 256
    iput v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldMoveX:I
  .line 257
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isMoveFinished:Z
  .line 258
    iget-object v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->getItemWidth()I
    move-result v1
  .line 259
    iget v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    if-eq p1, v2, :L0
    sub-int/2addr p1, v2
    mul-int/2addr p1, v1
  .line 261
    iget-object v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->getScrollX()I
    move-result v2
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->getScrollY()I
    move-result v3
    invoke-virtual { v1, v2, v3, p1, v0 }, Landroid/widget/Scroller;->startScroll(IIII)V
  .line 262
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->postInvalidate()V
  :L0
    return-void
  :L1
  .line 254
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Your position should be from 0 to "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public onScrollStateChanged(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "state"
    }
  .end annotation
  .registers 6
  .line 216
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->onScrollStateChanged(I)V
    if-nez p1, :L6
  .line 219
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    if-nez p1, :L0
    return-void
  :L0
  .line 222
    invoke-virtual { p1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->getItemWidth()I
    move-result p1
  .line 223
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->getHeaderFooterWidth()I
    move-result v0
    if-eqz p1, :L6
    if-nez v0, :L1
    goto :L6
  :L1
  .line 229
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->deltaX:I
    rem-int/2addr v0, p1
    if-nez v0, :L2
    goto :L5
  :L2
  .line 232
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    div-int/lit8 v2, p1, 2
    const/4 v3, 0
    if-gt v1, v2, :L3
    neg-int p1, v0
  .line 233
    invoke-virtual { p0, p1, v3 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->scrollBy(II)V
    goto :L5
  :L3
    if-lez v0, :L4
    sub-int/2addr p1, v0
  .line 235
    invoke-virtual { p0, p1, v3 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->scrollBy(II)V
    goto :L5
  :L4
    add-int/2addr p1, v0
    neg-int p1, p1
  .line 237
    invoke-virtual { p0, p1, v3 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->scrollBy(II)V
  :L5
  .line 239
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->calculateSelectedPos()V
  .line 241
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldSelectedPos:I
    add-int/lit8 v0, v0, 1
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->notifyItemChanged(I)V
  .line 242
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    add-int/lit8 v0, v0, 1
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->notifyItemChanged(I)V
  .line 243
    iget p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldSelectedPos:I
  .line 244
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->listener:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    if-eqz v0, :L6
  .line 245
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;->selectedPositionChanged(I)V
    nop
  :L6
    return-void
.end method

.method public onScrolled(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dx",
      "dy"
    }
  .end annotation
  .registers 3
  .line 290
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->onScrolled(II)V
  .line 291
    iget p2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->deltaX:I
    add-int/2addr p2, p1
    iput p2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->deltaX:I
  .line 292
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->calculateSelectedPos()V
    return-void
.end method

.method public setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "adapter"
    }
  .end annotation
  .registers 5
  .line 173
    iput-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 174
    new-instance v0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->getContext()Landroid/content/Context;
    move-result-object v1
    iget v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->itemCount:I
    invoke-direct { v0, p0, p1, v1, v2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;-><init>(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroid/content/Context;I)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
  .line 175
    new-instance v0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;-><init>(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)V
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
    const/4 p1, 0
  .line 196
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->deltaX:I
  .line 197
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    if-nez v0, :L0
  .line 198
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
  :L0
  .line 200
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V
  .line 201
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 202
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->wrapAdapter:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    const/4 p1, 1
  .line 203
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isInit:Z
    return-void
.end method

.method public setFirstPosChanged(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "firstPosChanged"
    }
  .end annotation
  .registers 2
  .line 42
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->isFirstPosChanged:Z
    return-void
.end method

.method public setInitPos(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "initPos"
    }
  .end annotation
  .registers 3
  .line 101
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-nez v0, :L0
  .line 104
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->initPos:I
  .line 105
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->selectPos:I
  .line 106
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->oldSelectedPos:I
    return-void
  :L0
  .line 102
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "This method should be called before setAdapter()!"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setItemCount(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "itemCount"
    }
  .end annotation
  .registers 3
  .line 115
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-nez v0, :L2
  .line 118
    rem-int/lit8 v0, p1, 2
    if-nez v0, :L0
    add-int/lit8 p1, p1, -1
  .line 119
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->itemCount:I
    goto :L1
  :L0
  .line 121
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->itemCount:I
  :L1
    return-void
  :L2
  .line 116
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "This method should be called before setAdapter()!"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "layout"
    }
  .end annotation
  .registers 3
  .line 208
    instance-of v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager;
    if-eqz v0, :L0
  .line 211
    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;
    iput-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    return-void
  :L0
  .line 209
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "The LayoutManager here must be LinearLayoutManager!"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setOnSelectedPositionChangedListener(Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "listener"
    }
  .end annotation
  .registers 2
  .line 432
    iput-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->listener:Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    return-void
.end method
