.class public Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;
.super Landroidx/recyclerview/widget/GridLayoutManager;
.source "QuickGridLayoutManager.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0016\u0018\u00002\u00020\u0001:\u0001!B)\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\tB\u0017\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u000bB'\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0007\u0012\u0006\u0010\u000c\u001a\u00020\u0007\u0012\u0006\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0002\u0010\u000fJ$\u0010\u0014\u001a\u00020\u00152\u000c\u0010\u0016\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u00112\u000c\u0010\u0017\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u0011H\u0017J\u0012\u0010\u0018\u001a\u00020\u00152\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0016J \u0010\u001b\u001a\u00020\u00152\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u000c\u0010\u001c\u001a\u0008\u0018\u00010\u001dR\u00020\u001aH\u0016J\u0012\u0010\u001e\u001a\u00020\u00152\u0008\u0010\u001f\u001a\u0004\u0018\u00010 H\u0016R\u0014\u0010\u0010\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0012\u001a\u00060\u0013R\u00020\u0000X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
  }
  d2 = {
    "Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;",
    "Landroidx/recyclerview/widget/GridLayoutManager;",
    "context",
    "Landroid/content/Context;",
    "attrs",
    "Landroid/util/AttributeSet;",
    "defStyleAttr",
    "",
    "defStyleRes",
    "(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
    "spanCount",
    "(Landroid/content/Context;I)V",
    "orientation",
    "reverseLayout",
    "",
    "(Landroid/content/Context;IIZ)V",
    "adapter",
    "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
    "fullSpanSizeLookup",
    "Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;",
    "onAdapterChanged",
    "",
    "oldAdapter",
    "newAdapter",
    "onAttachedToWindow",
    "view",
    "Landroidx/recyclerview/widget/RecyclerView;",
    "onDetachedFromWindow",
    "recycler",
    "Landroidx/recyclerview/widget/RecyclerView$Recycler;",
    "setSpanSizeLookup",
    "spanSizeLookup",
    "Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
    "FullSpanSizeLookup",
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

.field private adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;"
    }
  .end annotation
.end field

.field private final fullSpanSizeLookup:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;

.method public constructor <init>(Landroid/content/Context;I)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 25
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V
  .line 32
    new-instance p1, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;
    invoke-direct { p1, p0 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;-><init>(Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;)V
    iput-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->fullSpanSizeLookup:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;
  .line 37
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->getSpanSizeLookup()Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->setOriginalSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
  .line 38
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIZ)V
  .registers 6
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 30
    invoke-direct { p0, p1, p2, p3, p4 }, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;IIZ)V
  .line 32
    new-instance p1, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;
    invoke-direct { p1, p0 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;-><init>(Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;)V
    iput-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->fullSpanSizeLookup:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;
  .line 37
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->getSpanSizeLookup()Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->setOriginalSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
  .line 38
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 6
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 23
    invoke-direct { p0, p1, p2, p3, p4 }, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .line 32
    new-instance p1, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;
    invoke-direct { p1, p0 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;-><init>(Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;)V
    iput-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->fullSpanSizeLookup:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;
  .line 37
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->getSpanSizeLookup()Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->setOriginalSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
  .line 38
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
    return-void
.end method

.method public final static synthetic access$getAdapter$p(Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;)Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .registers 1
  .line 19
    iget-object p0, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    return-object p0
.end method

.method public onAdapterChanged(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;)V"
    }
  .end annotation
  .registers 3
  .line 45
    iput-object p2, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    return-void
.end method

.method public onAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 2
  .line 49
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/GridLayoutManager;->onAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView;)V
    if-eqz p1, :L0
  .line 50
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    iput-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    return-void
.end method

.method public onDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .registers 3
  .line 54
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/GridLayoutManager;->onDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
    const/4 p1, 0
  .line 55
    iput-object p1, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    return-void
.end method

.method public setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
  .registers 3
  .line 59
    iget-object v0, p0, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager;->fullSpanSizeLookup:Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;
    invoke-virtual { v0, p1 }, Lcom/chad/library/adapter4/layoutmanager/QuickGridLayoutManager$FullSpanSizeLookup;->setOriginalSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V
    return-void
.end method
