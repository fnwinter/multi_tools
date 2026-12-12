.class public abstract Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
.super Lcom/chad/library/adapter4/loadState/LoadStateAdapter;
.source "LeadingLoadStateAdapter.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<VH:",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">",
    "Lcom/chad/library/adapter4/loadState/LoadStateAdapter<",
    "TVH;>;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000B\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008&\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u00022\u0008\u0012\u0004\u0012\u0002H\u00010\u0003:\u0001&B\u0005\u00a2\u0006\u0002\u0010\u0004J\u0015\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0011H\u0000\u00a2\u0006\u0002\u0008\u0019J\u0010\u0010\u001a\u001a\u00020\u00062\u0006\u0010\u001b\u001a\u00020\u001cH\u0016J\u0006\u0010\u001d\u001a\u00020\u0017J\u0008\u0010\u001e\u001a\u00020\u0017H\u0002J\u0015\u0010\u001f\u001a\u00020\u00172\u0006\u0010 \u001a\u00028\u0000H\u0017\u00a2\u0006\u0002\u0010!J\u0016\u0010\"\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u00002\u0008\u0010#\u001a\u0004\u0018\u00010\u000cJ\u0008\u0010$\u001a\u00020%H\u0016R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u000e\u0010\n\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\r\u001a\u0004\u0018\u00010\u000c2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0010\u001a\u00020\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015\u00a8\u0006'"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;",
    "VH",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Lcom/chad/library/adapter4/loadState/LoadStateAdapter;",
    "()V",
    "isLoadEnable",
    "",
    "()Z",
    "setLoadEnable",
    "(Z)V",
    "mDelayNextLoadFlag",
    "<set-?>",
    "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;",
    "onLeadingListener",
    "getOnLeadingListener",
    "()Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;",
    "preloadSize",
    "",
    "getPreloadSize",
    "()I",
    "setPreloadSize",
    "(I)V",
    "checkPreload",
    "",
    "currentPosition",
    "checkPreload$com_github_CymChad_brvah",
    "displayLoadStateAsItem",
    "loadState",
    "Lcom/chad/library/adapter4/loadState/LoadState;",
    "invokeLoad",
    "loadAction",
    "onViewAttachedToWindow",
    "holder",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
    "setOnLeadingListener",
    "listener",
    "toString",
    "",
    "OnLeadingListener",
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

.field private isLoadEnable:Z

.field private mDelayNextLoadFlag:Z

.field private onLeadingListener:Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;

.field private preloadSize:I

.method public static synthetic $r8$lambda$9b9iE2b_pICAVp2qZysf\u002dixAqII(Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;)V
  .registers 1
    invoke-static { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->loadAction$lambda$0(Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 12
    invoke-direct { p0 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;-><init>()V
    const/4 v0, 1
  .line 25
    iput-boolean v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->isLoadEnable:Z
    return-void
.end method

.method private final loadAction()V
  .registers 3
  .line 50
    iget-boolean v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->isLoadEnable:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->onLeadingListener:Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;->isAllowLoading()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 52
    iget-boolean v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->mDelayNextLoadFlag:Z
    if-eqz v0, :L1
    goto :L4
  :L1
  .line 54
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->getLoadState()Lcom/chad/library/adapter4/loadState/LoadState;
    move-result-object v0
    instance-of v0, v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    if-eqz v0, :L4
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->getLoadState()Lcom/chad/library/adapter4/loadState/LoadState;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/chad/library/adapter4/loadState/LoadState;->getEndOfPaginationReached()Z
    move-result v0
    if-nez v0, :L4
  .line 55
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v0
    if-nez v0, :L2
    goto :L4
  :L2
  .line 57
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->isComputingLayout()Z
    move-result v1
    if-eqz v1, :L3
    const/4 v1, 1
  .line 60
    iput-boolean v1, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->mDelayNextLoadFlag:Z
  .line 61
    new-instance v1, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;)V
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z
    return-void
  :L3
  .line 67
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->invokeLoad()V
  :L4
    return-void
.end method

.method private final static loadAction$lambda$0(Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;)V
  .registers 2
    const-string/jumbo v0, "this$0"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 62
    iput-boolean v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->mDelayNextLoadFlag:Z
  .line 63
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->invokeLoad()V
    return-void
.end method

.method public final checkPreload$com_github_CymChad_brvah(I)V
  .registers 3
    if-gez p1, :L0
    goto :L1
  :L0
  .line 74
    iget v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->preloadSize:I
    if-gt p1, v0, :L1
  .line 75
    invoke-direct { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->loadAction()V
  :L1
    return-void
.end method

.method public displayLoadStateAsItem(Lcom/chad/library/adapter4/loadState/LoadState;)Z
  .registers 3
    const-string v0, "loadState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 37
    instance-of p1, p1, Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    return p1
.end method

.method public final getOnLeadingListener()Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;
  .registers 2
  .line 18
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->onLeadingListener:Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;
    return-object v0
.end method

.method public final getPreloadSize()I
  .registers 2
  .line 32
    iget v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->preloadSize:I
    return v0
.end method

.method public final invokeLoad()V
  .registers 2
  .line 80
    sget-object v0, Lcom/chad/library/adapter4/loadState/LoadState$Loading;->INSTANCE:Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    check-cast v0, Lcom/chad/library/adapter4/loadState/LoadState;
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->setLoadState(Lcom/chad/library/adapter4/loadState/LoadState;)V
  .line 81
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->onLeadingListener:Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;->onLoad()V
  :L0
    return-void
.end method

.method public final isLoadEnable()Z
  .registers 2
  .line 25
    iget-boolean v0, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->isLoadEnable:Z
    return v0
.end method

.method public onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 42
    invoke-direct { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->loadAction()V
    return-void
.end method

.method public final setLoadEnable(Z)V
  .registers 2
  .line 25
    iput-boolean p1, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->isLoadEnable:Z
    return-void
.end method

.method public final setOnLeadingListener(Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;)Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;",
      ")",
      "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter<",
      "TVH;>;"
    }
  .end annotation
  .registers 3
  .line 85
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
  .line 86
    iput-object p1, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->onLeadingListener:Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;
    return-object p0
.end method

.method public final setPreloadSize(I)V
  .registers 2
  .line 32
    iput p1, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->preloadSize:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 90
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "\n            LeadingLoadStateAdapter ->\n            [isLoadEnable: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 92
    iget-boolean v1, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->isLoadEnable:Z
  .line 90
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 92
    const-string v1, "],\n            [preloadSize: "
  .line 90
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 93
    iget v1, p0, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->preloadSize:I
  .line 90
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 93
    const-string v1, "],\n            [loadState: "
  .line 90
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 94
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;->getLoadState()Lcom/chad/library/adapter4/loadState/LoadState;
    move-result-object v1
  .line 90
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 94
    const-string v1, "]\n        "
  .line 90
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 95
    invoke-static { v0 }, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
