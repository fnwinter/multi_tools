.class public final Landroidx/window/embedding/EmbeddingTranslatingCallback;
.super Ljava/lang/Object;
.implements Ljava/util/function/Consumer;
.source "EmbeddingTranslatingCallback.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/function/Consumer<",
    "Ljava/util/List<",
    "+",
    "Landroidx/window/extensions/embedding/SplitInfo;",
    ">;>;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0001\u0018\u00002\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u00020\u0001B\u0015\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\u0016\u0010\t\u001a\u00020\n2\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0002H\u0016R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
  }
  d2 = {
    "Landroidx/window/embedding/EmbeddingTranslatingCallback;",
    "Ljava/util/function/Consumer;",
    "",
    "Landroidx/window/extensions/embedding/SplitInfo;",
    "callback",
    "Landroidx/window/embedding/EmbeddingInterfaceCompat$EmbeddingCallbackInterface;",
    "adapter",
    "Landroidx/window/embedding/EmbeddingAdapter;",
    "(Landroidx/window/embedding/EmbeddingInterfaceCompat$EmbeddingCallbackInterface;Landroidx/window/embedding/EmbeddingAdapter;)V",
    "accept",
    "",
    "splitInfoList",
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

.field private final adapter:Landroidx/window/embedding/EmbeddingAdapter;

.field private final callback:Landroidx/window/embedding/EmbeddingInterfaceCompat$EmbeddingCallbackInterface;

.method public constructor <init>(Landroidx/window/embedding/EmbeddingInterfaceCompat$EmbeddingCallbackInterface;Landroidx/window/embedding/EmbeddingAdapter;)V
  .registers 4
    const-string v0, "callback"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "adapter"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 27
    iput-object p1, p0, Landroidx/window/embedding/EmbeddingTranslatingCallback;->callback:Landroidx/window/embedding/EmbeddingInterfaceCompat$EmbeddingCallbackInterface;
  .line 28
    iput-object p2, p0, Landroidx/window/embedding/EmbeddingTranslatingCallback;->adapter:Landroidx/window/embedding/EmbeddingAdapter;
    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
  .registers 2
  .line 24
    check-cast p1, Ljava/util/List;
    invoke-virtual { p0, p1 }, Landroidx/window/embedding/EmbeddingTranslatingCallback;->accept(Ljava/util/List;)V
    return-void
.end method

.method public accept(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+",
      "Landroidx/window/extensions/embedding/SplitInfo;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "splitInfoList"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 31
    iget-object v0, p0, Landroidx/window/embedding/EmbeddingTranslatingCallback;->callback:Landroidx/window/embedding/EmbeddingInterfaceCompat$EmbeddingCallbackInterface;
    iget-object v1, p0, Landroidx/window/embedding/EmbeddingTranslatingCallback;->adapter:Landroidx/window/embedding/EmbeddingAdapter;
    invoke-virtual { v1, p1 }, Landroidx/window/embedding/EmbeddingAdapter;->translate(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
    invoke-interface { v0, p1 }, Landroidx/window/embedding/EmbeddingInterfaceCompat$EmbeddingCallbackInterface;->onSplitInfoChanged(Ljava/util/List;)V
    return-void
.end method
