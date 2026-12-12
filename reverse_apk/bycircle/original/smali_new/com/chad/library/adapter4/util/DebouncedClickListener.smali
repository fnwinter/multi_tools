.class abstract Lcom/chad/library/adapter4/util/DebouncedClickListener;
.super Ljava/lang/Object;
.implements Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;
.implements Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;
.source "ItemClickUtils.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener<",
    "TT;>;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener<",
    "TT;>;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\"\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u00022\u0008\u0012\u0004\u0012\u0002H\u00010\u00032\u0008\u0012\u0004\u0012\u0002H\u00010\u0004B\r\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J*\u0010\t\u001a\u00020\n2\u0010\u0010\u000b\u001a\u000c\u0012\u0004\u0012\u00028\u0000\u0012\u0002\u0008\u00030\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J*\u0010\u0011\u001a\u00020\n2\u0010\u0010\u000b\u001a\u000c\u0012\u0004\u0012\u00028\u0000\u0012\u0002\u0008\u00030\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J*\u0010\u0012\u001a\u00020\n2\u0010\u0010\u000b\u001a\u000c\u0012\u0004\u0012\u00028\u0000\u0012\u0002\u0008\u00030\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H$R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
  }
  d2 = {
    "Lcom/chad/library/adapter4/util/DebouncedClickListener;",
    "T",
    "",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;",
    "interval",
    "",
    "(J)V",
    "mLastClickTime",
    "onClick",
    "",
    "adapter",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "view",
    "Landroid/view/View;",
    "position",
    "",
    "onItemClick",
    "onSingleClick",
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

.field private final interval:J

.field private mLastClickTime:J

.method public constructor <init>(J)V
  .registers 3
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-wide p1, p0, Lcom/chad/library/adapter4/util/DebouncedClickListener;->interval:J
    return-void
.end method

.method public onClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;*>;",
      "Landroid/view/View;",
      "I)V"
    }
  .end annotation
  .registers 10
    const-string v0, "adapter"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "view"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 18
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 19
    iget-wide v2, p0, Lcom/chad/library/adapter4/util/DebouncedClickListener;->mLastClickTime:J
    sub-long v2, v0, v2
  .line 21
    iget-wide v4, p0, Lcom/chad/library/adapter4/util/DebouncedClickListener;->interval:J
    cmp-long v4, v2, v4
    if-gez v4, :L1
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-gez v2, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 22
    iput-wide v0, p0, Lcom/chad/library/adapter4/util/DebouncedClickListener;->mLastClickTime:J
  .line 23
    invoke-virtual { p0, p1, p2, p3 }, Lcom/chad/library/adapter4/util/DebouncedClickListener;->onSingleClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)V
    return-void
.end method

.method public onItemClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;*>;",
      "Landroid/view/View;",
      "I)V"
    }
  .end annotation
  .registers 10
    const-string v0, "adapter"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "view"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 28
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 29
    iget-wide v2, p0, Lcom/chad/library/adapter4/util/DebouncedClickListener;->mLastClickTime:J
    sub-long v2, v0, v2
  .line 31
    iget-wide v4, p0, Lcom/chad/library/adapter4/util/DebouncedClickListener;->interval:J
    cmp-long v4, v2, v4
    if-gez v4, :L1
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-gez v2, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 32
    iput-wide v0, p0, Lcom/chad/library/adapter4/util/DebouncedClickListener;->mLastClickTime:J
  .line 33
    invoke-virtual { p0, p1, p2, p3 }, Lcom/chad/library/adapter4/util/DebouncedClickListener;->onSingleClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)V
    return-void
.end method

.method protected abstract onSingleClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;*>;",
      "Landroid/view/View;",
      "I)V"
    }
  .end annotation
.end method
