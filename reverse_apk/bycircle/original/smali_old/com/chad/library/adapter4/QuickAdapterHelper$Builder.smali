.class public final Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
.super Ljava/lang/Object;
.source "QuickAdapterHelper.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/QuickAdapterHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Builder"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0010\u0002\u001a\n\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u00030\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\u0006\u0010\u000f\u001a\u00020\u000cJ\u000e\u0010\u0010\u001a\u00020\u00002\u0006\u0010\u0005\u001a\u00020\u0006J\u0010\u0010\u0011\u001a\u00020\u00002\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013J\u0014\u0010\u0011\u001a\u00020\u00002\u000c\u0010\u0014\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u0008J\u0010\u0010\u0015\u001a\u00020\u00002\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0017J\u0014\u0010\u0015\u001a\u00020\u00002\u000c\u0010\u0014\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\nR\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0002\u001a\n\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u00030\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
  }
  d2 = {
    "Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;",
    "",
    "contentAdapter",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "(Lcom/chad/library/adapter4/BaseQuickAdapter;)V",
    "config",
    "Landroidx/recyclerview/widget/ConcatAdapter$Config;",
    "leadingLoadStateAdapter",
    "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;",
    "trailingLoadStateAdapter",
    "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;",
    "attachTo",
    "Lcom/chad/library/adapter4/QuickAdapterHelper;",
    "recyclerView",
    "Landroidx/recyclerview/widget/RecyclerView;",
    "build",
    "setConfig",
    "setLeadingLoadStateAdapter",
    "loadListener",
    "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;",
    "loadStateAdapter",
    "setTrailingLoadStateAdapter",
    "loadMoreListener",
    "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;",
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

.field private config:Landroidx/recyclerview/widget/ConcatAdapter$Config;

.field private final contentAdapter:Lcom/chad/library/adapter4/BaseQuickAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "**>;"
    }
  .end annotation
.end field

.field private leadingLoadStateAdapter:Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter<",
      "*>;"
    }
  .end annotation
.end field

.field private trailingLoadStateAdapter:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter<",
      "*>;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/chad/library/adapter4/BaseQuickAdapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "**>;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "contentAdapter"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 318
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->contentAdapter:Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 323
    sget-object p1, Landroidx/recyclerview/widget/ConcatAdapter$Config;->DEFAULT:Landroidx/recyclerview/widget/ConcatAdapter$Config;
    const-string v0, "DEFAULT"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object p1, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->config:Landroidx/recyclerview/widget/ConcatAdapter$Config;
    return-void
.end method

.method public final attachTo(Landroidx/recyclerview/widget/RecyclerView;)Lcom/chad/library/adapter4/QuickAdapterHelper;
  .registers 9
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 389
    new-instance v0, Lcom/chad/library/adapter4/QuickAdapterHelper;
  .line 390
    iget-object v2, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->contentAdapter:Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 391
    iget-object v3, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->leadingLoadStateAdapter:Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
  .line 392
    iget-object v4, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->trailingLoadStateAdapter:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
  .line 393
    iget-object v5, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->config:Landroidx/recyclerview/widget/ConcatAdapter$Config;
    const/4 v6, 0
    move-object v1, v0
  .line 389
    invoke-direct/range { v1 .. v6 }, Lcom/chad/library/adapter4/QuickAdapterHelper;-><init>(Lcom/chad/library/adapter4/BaseQuickAdapter;Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;Landroidx/recyclerview/widget/ConcatAdapter$Config;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 395
    invoke-virtual { v0 }, Lcom/chad/library/adapter4/QuickAdapterHelper;->getAdapter()Landroidx/recyclerview/widget/ConcatAdapter;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p1, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-object v0
.end method

.method public final build()Lcom/chad/library/adapter4/QuickAdapterHelper;
  .registers 8
  .line 374
    new-instance v6, Lcom/chad/library/adapter4/QuickAdapterHelper;
  .line 375
    iget-object v1, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->contentAdapter:Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 376
    iget-object v2, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->leadingLoadStateAdapter:Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
  .line 377
    iget-object v3, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->trailingLoadStateAdapter:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
  .line 378
    iget-object v4, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->config:Landroidx/recyclerview/widget/ConcatAdapter$Config;
    const/4 v5, 0
    move-object v0, v6
  .line 374
    invoke-direct/range { v0 .. v5 }, Lcom/chad/library/adapter4/QuickAdapterHelper;-><init>(Lcom/chad/library/adapter4/BaseQuickAdapter;Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;Landroidx/recyclerview/widget/ConcatAdapter$Config;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object v6
.end method

.method public final setConfig(Landroidx/recyclerview/widget/ConcatAdapter$Config;)Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
  .registers 3
    const-string v0, "config"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 364
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
  .line 365
    iput-object p1, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->config:Landroidx/recyclerview/widget/ConcatAdapter$Config;
    return-object p0
.end method

.method public final setLeadingLoadStateAdapter(Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;)Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
  .registers 3
  .line 354
    new-instance v0, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter;
    invoke-direct { v0 }, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter;-><init>()V
  .line 355
    invoke-virtual { v0, p1 }, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter;->setOnLeadingListener(Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;)Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
  .line 354
    check-cast v0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
  .line 353
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->setLeadingLoadStateAdapter(Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;)Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
    move-result-object p1
    return-object p1
.end method

.method public final setLeadingLoadStateAdapter(Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;)Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter<",
      "*>;)",
      "Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;"
    }
  .end annotation
  .registers 3
  .line 347
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
  .line 348
    iput-object p1, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->leadingLoadStateAdapter:Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
    return-object p0
.end method

.method public final setTrailingLoadStateAdapter(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;)Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
  .registers 6
  .line 337
    new-instance v0, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 0
    invoke-direct { v0, v3, v1, v2 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;-><init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 338
    invoke-virtual { v0, p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;)Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
  .line 337
    check-cast v0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
  .line 336
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->setTrailingLoadStateAdapter(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
    move-result-object p1
    return-object p1
.end method

.method public final setTrailingLoadStateAdapter(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter<",
      "*>;)",
      "Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;"
    }
  .end annotation
  .registers 3
  .line 330
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;
  .line 331
    iput-object p1, p0, Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;->trailingLoadStateAdapter:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
    return-object p0
.end method
