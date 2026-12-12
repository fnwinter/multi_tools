.class public final Landroidx/window/embedding/ExtensionEmbeddingBackend$Companion;
.super Ljava/lang/Object;
.source "ExtensionEmbeddingBackend.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/embedding/ExtensionEmbeddingBackend;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\t\u001a\u00020\u0006J\n\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0002J\u0017\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0007\u00a2\u0006\u0002\u0010\u0010R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
  }
  d2 = {
    "Landroidx/window/embedding/ExtensionEmbeddingBackend$Companion;",
    "",
    "()V",
    "TAG",
    "",
    "globalInstance",
    "Landroidx/window/embedding/ExtensionEmbeddingBackend;",
    "globalLock",
    "Ljava/util/concurrent/locks/ReentrantLock;",
    "getInstance",
    "initAndVerifyEmbeddingExtension",
    "Landroidx/window/embedding/EmbeddingInterfaceCompat;",
    "isExtensionVersionSupported",
    "",
    "extensionVersion",
    "",
    "(Ljava/lang/Integer;)Z",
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
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Landroidx/window/embedding/ExtensionEmbeddingBackend$Companion;-><init>()V
    return-void
.end method

.method private final initAndVerifyEmbeddingExtension()Landroidx/window/embedding/EmbeddingInterfaceCompat;
  .catchall { :L0 .. :L1 } :L2
  .registers 5
  .line 72
    const-string v0, "EmbeddingBackend"
    const/4 v1, 0
  :L0
  .line 74
    sget-object v2, Landroidx/window/embedding/EmbeddingCompat;->Companion:Landroidx/window/embedding/EmbeddingCompat$Companion;
    invoke-virtual { v2 }, Landroidx/window/embedding/EmbeddingCompat$Companion;->getExtensionApiLevel()Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { p0, v2 }, Landroidx/window/embedding/ExtensionEmbeddingBackend$Companion;->isExtensionVersionSupported(Ljava/lang/Integer;)Z
    move-result v2
    if-eqz v2, :L3
  .line 75
    sget-object v2, Landroidx/window/embedding/EmbeddingCompat;->Companion:Landroidx/window/embedding/EmbeddingCompat$Companion;
    invoke-virtual { v2 }, Landroidx/window/embedding/EmbeddingCompat$Companion;->isEmbeddingAvailable()Z
    move-result v2
    if-eqz v2, :L3
  .line 77
    new-instance v2, Landroidx/window/embedding/EmbeddingCompat;
    invoke-direct { v2 }, Landroidx/window/embedding/EmbeddingCompat;-><init>()V
    check-cast v2, Landroidx/window/embedding/EmbeddingInterfaceCompat;
  :L1
    move-object v1, v2
    goto :L3
  :L2
    move-exception v2
  .line 82
    const-string v3, "Failed to load embedding extension: "
    invoke-static { v3, v2 }, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    if-nez v1, :L4
  .line 88
    const-string v2, "No supported embedding extension found"
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    return-object v1
.end method

.method public final getInstance()Landroidx/window/embedding/ExtensionEmbeddingBackend;
  .catchall { :L0 .. :L2 } :L3
  .registers 4
  .line 55
    invoke-static { }, Landroidx/window/embedding/ExtensionEmbeddingBackend;->access$getGlobalInstance$cp()Landroidx/window/embedding/ExtensionEmbeddingBackend;
    move-result-object v0
    if-nez v0, :L4
  .line 56
    invoke-static { }, Landroidx/window/embedding/ExtensionEmbeddingBackend;->access$getGlobalLock$cp()Ljava/util/concurrent/locks/ReentrantLock;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/locks/Lock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 57
    invoke-static { }, Landroidx/window/embedding/ExtensionEmbeddingBackend;->access$getGlobalInstance$cp()Landroidx/window/embedding/ExtensionEmbeddingBackend;
    move-result-object v1
    if-nez v1, :L1
  .line 58
    sget-object v1, Landroidx/window/embedding/ExtensionEmbeddingBackend;->Companion:Landroidx/window/embedding/ExtensionEmbeddingBackend$Companion;
    invoke-direct { v1 }, Landroidx/window/embedding/ExtensionEmbeddingBackend$Companion;->initAndVerifyEmbeddingExtension()Landroidx/window/embedding/EmbeddingInterfaceCompat;
    move-result-object v1
  .line 59
    sget-object v2, Landroidx/window/embedding/ExtensionEmbeddingBackend;->Companion:Landroidx/window/embedding/ExtensionEmbeddingBackend$Companion;
    new-instance v2, Landroidx/window/embedding/ExtensionEmbeddingBackend;
    invoke-direct { v2, v1 }, Landroidx/window/embedding/ExtensionEmbeddingBackend;-><init>(Landroidx/window/embedding/EmbeddingInterfaceCompat;)V
    invoke-static { v2 }, Landroidx/window/embedding/ExtensionEmbeddingBackend;->access$setGlobalInstance$cp(Landroidx/window/embedding/ExtensionEmbeddingBackend;)V
  :L1
  .line 61
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
  :L2
  .line 56
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    goto :L4
  :L3
    move-exception v1
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw v1
  :L4
  .line 63
    invoke-static { }, Landroidx/window/embedding/ExtensionEmbeddingBackend;->access$getGlobalInstance$cp()Landroidx/window/embedding/ExtensionEmbeddingBackend;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    return-object v0
.end method

.method public final isExtensionVersionSupported(Ljava/lang/Integer;)Z
  .registers 4
    const/4 v0, 0
    if-nez p1, :L0
    return v0
  :L0
  .line 104
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    const/4 v1, 1
    if-lt p1, v1, :L1
    return v1
  :L1
    return v0
.end method
