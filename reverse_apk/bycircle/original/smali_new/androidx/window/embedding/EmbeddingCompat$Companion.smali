.class public final Landroidx/window/embedding/EmbeddingCompat$Companion;
.super Ljava/lang/Object;
.source "EmbeddingCompat.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/embedding/EmbeddingCompat;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0007\u001a\u00020\u0008J\r\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0002\u0010\u000bJ\u0006\u0010\u000c\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
  }
  d2 = {
    "Landroidx/window/embedding/EmbeddingCompat$Companion;",
    "",
    "()V",
    "DEBUG",
    "",
    "TAG",
    "",
    "embeddingComponent",
    "Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;",
    "getExtensionApiLevel",
    "",
    "()Ljava/lang/Integer;",
    "isEmbeddingAvailable",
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
  .line 51
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Landroidx/window/embedding/EmbeddingCompat$Companion;-><init>()V
    return-void
.end method

.method public final embeddingComponent()Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
  .registers 2
  .line 88
    invoke-virtual { p0 }, Landroidx/window/embedding/EmbeddingCompat$Companion;->isEmbeddingAvailable()Z
    move-result v0
    if-eqz v0, :L1
  .line 89
    invoke-static { }, Landroidx/window/extensions/WindowExtensionsProvider;->getWindowExtensions()Landroidx/window/extensions/WindowExtensions;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/window/extensions/WindowExtensions;->getActivityEmbeddingComponent()Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
    move-result-object v0
    if-nez v0, :L0
  .line 90
    new-instance v0, Landroidx/window/embedding/EmptyEmbeddingComponent;
    invoke-direct { v0 }, Landroidx/window/embedding/EmptyEmbeddingComponent;-><init>()V
    check-cast v0, Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
  :L0
    return-object v0
  :L1
  .line 92
    new-instance v0, Landroidx/window/embedding/EmptyEmbeddingComponent;
    invoke-direct { v0 }, Landroidx/window/embedding/EmptyEmbeddingComponent;-><init>()V
    check-cast v0, Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
    return-object v0
.end method

.method public final getExtensionApiLevel()Ljava/lang/Integer;
  .catch Ljava/lang/NoClassDefFoundError; { :L0 .. :L1 } :L3
  .catch Ljava/lang/UnsupportedOperationException; { :L0 .. :L1 } :L2
  .registers 4
  .line 56
    const-string v0, "EmbeddingCompat"
    const/4 v1, 0
  :L0
  .line 57
    invoke-static { }, Landroidx/window/extensions/WindowExtensionsProvider;->getWindowExtensions()Landroidx/window/extensions/WindowExtensions;
    move-result-object v2
    invoke-interface { v2 }, Landroidx/window/extensions/WindowExtensions;->getVendorApiLevel()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 65
    const-string v2, "Stub Extension"
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 67
    move-object v0, v1
    check-cast v0, Ljava/lang/Integer;
    goto :L4
  :L3
  .line 60
    const-string v2, "Embedding extension version not found"
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 62
    move-object v0, v1
    check-cast v0, Ljava/lang/Integer;
  :L4
    return-object v1
.end method

.method public final isEmbeddingAvailable()Z
  .catch Ljava/lang/NoClassDefFoundError; { :L0 .. :L1 } :L4
  .catch Ljava/lang/UnsupportedOperationException; { :L0 .. :L1 } :L3
  .registers 4
  .line 72
    const-string v0, "EmbeddingCompat"
    const/4 v1, 0
  :L0
  .line 73
    invoke-static { }, Landroidx/window/extensions/WindowExtensionsProvider;->getWindowExtensions()Landroidx/window/extensions/WindowExtensions;
    move-result-object v2
    invoke-interface { v2 }, Landroidx/window/extensions/WindowExtensions;->getActivityEmbeddingComponent()Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
    move-result-object v0
  :L1
    if-eqz v0, :L2
    const/4 v0, 1
    return v0
  :L2
    return v1
  :L3
  .line 81
    const-string v2, "Stub Extension"
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto :L5
  :L4
  .line 76
    const-string v2, "Embedding extension version not found"
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L5
    return v1
.end method
