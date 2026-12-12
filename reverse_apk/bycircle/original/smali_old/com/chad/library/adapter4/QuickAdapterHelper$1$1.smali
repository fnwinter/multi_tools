.class public final Lcom/chad/library/adapter4/QuickAdapterHelper$1$1;
.super Ljava/lang/Object;
.implements Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;
.source "QuickAdapterHelper.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/chad/library/adapter4/QuickAdapterHelper;-><init>(Lcom/chad/library/adapter4/BaseQuickAdapter;Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;Landroidx/recyclerview/widget/ConcatAdapter$Config;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
  }
  d2 = {
    "com/chad/library/adapter4/QuickAdapterHelper$1$1",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;",
    "onViewAttachedToWindow",
    "",
    "holder",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "onViewDetachedFromWindow",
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

.field final synthetic this$0:Lcom/chad/library/adapter4/QuickAdapterHelper;

.method constructor <init>(Lcom/chad/library/adapter4/QuickAdapterHelper;)V
  .registers 2
    iput-object p1, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$1$1;->this$0:Lcom/chad/library/adapter4/QuickAdapterHelper;
  .line 114
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 117
    iget-object v0, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$1$1;->this$0:Lcom/chad/library/adapter4/QuickAdapterHelper;
    invoke-virtual { v0 }, Lcom/chad/library/adapter4/QuickAdapterHelper;->getLeadingLoadStateAdapter()Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
    move-result-object v0
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->checkPreload$com_github_CymChad_brvah(I)V
    return-void
.end method

.method public onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
