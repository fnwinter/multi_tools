.class public final Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.implements Lcom/chad/library/adapter4/fullspan/FullSpanAdapterType;
.source "StateLayoutVH.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0000\u0018\u0000 \u000c2\u00020\u00012\u00020\u0002:\u0001\u000cB!\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0010\u0010\n\u001a\u00020\u000b2\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
  }
  d2 = {
    "Lcom/chad/library/adapter4/viewholder/StateLayoutVH;",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Lcom/chad/library/adapter4/fullspan/FullSpanAdapterType;",
    "parent",
    "Landroid/view/ViewGroup;",
    "stateView",
    "Landroid/view/View;",
    "stateLayout",
    "Landroid/widget/FrameLayout;",
    "(Landroid/view/ViewGroup;Landroid/view/View;Landroid/widget/FrameLayout;)V",
    "changeStateView",
    "",
    "Companion",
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

.field public final static Companion:Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;

.field private final stateLayout:Landroid/widget/FrameLayout;

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;->Companion:Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;Landroid/widget/FrameLayout;)V
  .registers 4
    const-string p2, "parent"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "stateLayout"
    invoke-static { p3, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 26
    move-object p1, p3
    check-cast p1, Landroid/view/View;
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
  .line 20
    iput-object p3, p0, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;->stateLayout:Landroid/widget/FrameLayout;
    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;Landroid/widget/FrameLayout;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 6
    and-int/lit8 p4, p4, 4
    if-eqz p4, :L0
  .line 20
    new-instance p3, Landroid/widget/FrameLayout;
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object p4
    invoke-direct { p3, p4 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 21
    new-instance p4, Landroid/view/ViewGroup$LayoutParams;
    const/4 p5, -1
    invoke-direct { p4, p5, p5 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { p3, p4 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 24
    sget-object p4, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;->Companion:Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;
    move-object p5, p3
    check-cast p5, Landroid/view/ViewGroup;
    invoke-static { p4, p5, p2 }, Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;->access$setStateView(Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;Landroid/view/ViewGroup;Landroid/view/View;)V
  :L0
  .line 17
    invoke-direct { p0, p1, p2, p3 }, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;-><init>(Landroid/view/ViewGroup;Landroid/view/View;Landroid/widget/FrameLayout;)V
    return-void
.end method

.method public final changeStateView(Landroid/view/View;)V
  .registers 4
  .line 30
    sget-object v0, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;->Companion:Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;
    iget-object v1, p0, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;->stateLayout:Landroid/widget/FrameLayout;
    check-cast v1, Landroid/view/ViewGroup;
    invoke-static { v0, v1, p1 }, Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;->access$setStateView(Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;Landroid/view/ViewGroup;Landroid/view/View;)V
    return-void
.end method
