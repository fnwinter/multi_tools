.class public final Landroidx/window/embedding/ExtensionEmbeddingBackend$EmbeddingCallbackImpl;
.super Ljava/lang/Object;
.implements Landroidx/window/embedding/EmbeddingInterfaceCompat$EmbeddingCallbackInterface;
.source "ExtensionEmbeddingBackend.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/embedding/ExtensionEmbeddingBackend;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "EmbeddingCallbackImpl"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0080\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\n\u001a\u00020\u000b2\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004H\u0016R\"\u0010\u0003\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\r"
  }
  d2 = {
    "Landroidx/window/embedding/ExtensionEmbeddingBackend$EmbeddingCallbackImpl;",
    "Landroidx/window/embedding/EmbeddingInterfaceCompat$EmbeddingCallbackInterface;",
    "(Landroidx/window/embedding/ExtensionEmbeddingBackend;)V",
    "lastInfo",
    "",
    "Landroidx/window/embedding/SplitInfo;",
    "getLastInfo",
    "()Ljava/util/List;",
    "setLastInfo",
    "(Ljava/util/List;)V",
    "onSplitInfoChanged",
    "",
    "splitInfo",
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

.field private lastInfo:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/window/embedding/SplitInfo;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic this$0:Landroidx/window/embedding/ExtensionEmbeddingBackend;

.method public constructor <init>(Landroidx/window/embedding/ExtensionEmbeddingBackend;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
    const-string/jumbo v0, "this$0"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 198
    iput-object p1, p0, Landroidx/window/embedding/ExtensionEmbeddingBackend$EmbeddingCallbackImpl;->this$0:Landroidx/window/embedding/ExtensionEmbeddingBackend;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getLastInfo()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Landroidx/window/embedding/SplitInfo;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 199
    iget-object v0, p0, Landroidx/window/embedding/ExtensionEmbeddingBackend$EmbeddingCallbackImpl;->lastInfo:Ljava/util/List;
    return-object v0
.end method

.method public onSplitInfoChanged(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/window/embedding/SplitInfo;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "splitInfo"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 201
    iput-object p1, p0, Landroidx/window/embedding/ExtensionEmbeddingBackend$EmbeddingCallbackImpl;->lastInfo:Ljava/util/List;
  .line 202
    iget-object v0, p0, Landroidx/window/embedding/ExtensionEmbeddingBackend$EmbeddingCallbackImpl;->this$0:Landroidx/window/embedding/ExtensionEmbeddingBackend;
    invoke-virtual { v0 }, Landroidx/window/embedding/ExtensionEmbeddingBackend;->getSplitChangeCallbacks()Ljava/util/concurrent/CopyOnWriteArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/window/embedding/ExtensionEmbeddingBackend$SplitListenerWrapper;
  .line 203
    invoke-virtual { v1, p1 }, Landroidx/window/embedding/ExtensionEmbeddingBackend$SplitListenerWrapper;->accept(Ljava/util/List;)V
    goto :L0
  :L1
    return-void
.end method

.method public final setLastInfo(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/window/embedding/SplitInfo;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 199
    iput-object p1, p0, Landroidx/window/embedding/ExtensionEmbeddingBackend$EmbeddingCallbackImpl;->lastInfo:Ljava/util/List;
    return-void
.end method
