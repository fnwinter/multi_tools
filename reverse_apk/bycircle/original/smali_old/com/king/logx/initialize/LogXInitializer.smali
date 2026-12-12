.class public final Lcom/king/logx/initialize/LogXInitializer;
.super Ljava/lang/Object;
.implements Landroidx/startup/Initializer;
.source "LogXInitializer.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroidx/startup/Initializer<",
    "Lcom/king/logx/logger/ILogger;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u001a\u0010\u0007\u001a\u0014\u0012\u0010\u0012\u000e\u0012\n\u0008\u0001\u0012\u0006\u0012\u0002\u0008\u00030\u00010\t0\u0008H\u0016J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0005\u001a\u00020\u0006H\u0002\u00a8\u0006\u000c"
  }
  d2 = {
    "Lcom/king/logx/initialize/LogXInitializer;",
    "Landroidx/startup/Initializer;",
    "Lcom/king/logx/logger/ILogger;",
    "()V",
    "create",
    "context",
    "Landroid/content/Context;",
    "dependencies",
    "",
    "Ljava/lang/Class;",
    "isDebuggable",
    "",
    "logx_release"
  }
  k = 1
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private final isDebuggable(Landroid/content/Context;)Z
  .registers 2
  .line 35
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object p1
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I
    and-int/lit8 p1, p1, 2
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public create(Landroid/content/Context;)Lcom/king/logx/logger/ILogger;
  .registers 3
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 21
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-direct { p0, p1 }, Lcom/king/logx/initialize/LogXInitializer;->isDebuggable(Landroid/content/Context;)Z
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/king/logx/LogX$Companion;->setDebug$logx_release(Z)V
  .line 22
    sget-object p1, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    check-cast p1, Lcom/king/logx/logger/ILogger;
    return-object p1
.end method

.method public bridge synthetic create(Landroid/content/Context;)Ljava/lang/Object;
  .registers 2
  .line 18
    invoke-virtual { p0, p1 }, Lcom/king/logx/initialize/LogXInitializer;->create(Landroid/content/Context;)Lcom/king/logx/logger/ILogger;
    move-result-object p1
    return-object p1
.end method

.method public dependencies()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/startup/Initializer<",
      "*>;>;>;"
    }
  .end annotation
  .registers 2
  .line 26
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method
