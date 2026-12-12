.class public final Landroidx/window/embedding/SplitController$Companion;
.super Ljava/lang/Object;
.source "SplitController.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/embedding/SplitController;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\t\u001a\u00020\u0004H\u0007J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0007R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0080T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
  }
  d2 = {
    "Landroidx/window/embedding/SplitController$Companion;",
    "",
    "()V",
    "globalInstance",
    "Landroidx/window/embedding/SplitController;",
    "globalLock",
    "Ljava/util/concurrent/locks/ReentrantLock;",
    "sDebug",
    "",
    "getInstance",
    "initialize",
    "",
    "context",
    "Landroid/content/Context;",
    "staticRuleResourceId",
    "",
    "window_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 119
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Landroidx/window/embedding/SplitController$Companion;-><init>()V
    return-void
.end method

.method public final getInstance()Landroidx/window/embedding/SplitController;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .catchall { :L0 .. :L2 } :L3
  .registers 4
  .line 131
    invoke-static { }, Landroidx/window/embedding/SplitController;->access$getGlobalInstance$cp()Landroidx/window/embedding/SplitController;
    move-result-object v0
    if-nez v0, :L4
  .line 132
    invoke-static { }, Landroidx/window/embedding/SplitController;->access$getGlobalLock$cp()Ljava/util/concurrent/locks/ReentrantLock;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/locks/Lock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 133
    invoke-static { }, Landroidx/window/embedding/SplitController;->access$getGlobalInstance$cp()Landroidx/window/embedding/SplitController;
    move-result-object v1
    if-nez v1, :L1
  .line 134
    sget-object v1, Landroidx/window/embedding/SplitController;->Companion:Landroidx/window/embedding/SplitController$Companion;
    new-instance v1, Landroidx/window/embedding/SplitController;
    const/4 v2, 0
    invoke-direct { v1, v2 }, Landroidx/window/embedding/SplitController;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    invoke-static { v1 }, Landroidx/window/embedding/SplitController;->access$setGlobalInstance$cp(Landroidx/window/embedding/SplitController;)V
  :L1
  .line 136
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
  :L2
  .line 132
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    goto :L4
  :L3
    move-exception v1
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw v1
  :L4
  .line 138
    invoke-static { }, Landroidx/window/embedding/SplitController;->access$getGlobalInstance$cp()Landroidx/window/embedding/SplitController;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    return-object v0
.end method

.method public final initialize(Landroid/content/Context;I)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 149
    new-instance v0, Landroidx/window/embedding/SplitRuleParser;
    invoke-direct { v0 }, Landroidx/window/embedding/SplitRuleParser;-><init>()V
  .line 150
    invoke-virtual { v0, p1, p2 }, Landroidx/window/embedding/SplitRuleParser;->parseSplitRules$window_release(Landroid/content/Context;I)Ljava/util/Set;
    move-result-object p1
  .line 151
    invoke-virtual { p0 }, Landroidx/window/embedding/SplitController$Companion;->getInstance()Landroidx/window/embedding/SplitController;
    move-result-object p2
    if-nez p1, :L0
  .line 152
    invoke-static { }, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;
    move-result-object p1
  :L0
    invoke-static { p2, p1 }, Landroidx/window/embedding/SplitController;->access$setStaticSplitRules(Landroidx/window/embedding/SplitController;Ljava/util/Set;)V
    return-void
.end method
