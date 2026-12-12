.class public final synthetic Landroidx/window/embedding/EmbeddingAdapter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.implements Ljava/util/function/Predicate;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroidx/window/embedding/EmbeddingAdapter;

.field public final synthetic f$1:Ljava/util/Set;

.method public synthetic constructor <init>(Landroidx/window/embedding/EmbeddingAdapter;Ljava/util/Set;)V
  .registers 3
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/window/embedding/EmbeddingAdapter$$ExternalSyntheticLambda2;->f$0:Landroidx/window/embedding/EmbeddingAdapter;
    iput-object p2, p0, Landroidx/window/embedding/EmbeddingAdapter$$ExternalSyntheticLambda2;->f$1:Ljava/util/Set;
    return-void
.end method

.method public final test(Ljava/lang/Object;)Z
  .registers 4
  .line 0
    iget-object v0, p0, Landroidx/window/embedding/EmbeddingAdapter$$ExternalSyntheticLambda2;->f$0:Landroidx/window/embedding/EmbeddingAdapter;
    iget-object v1, p0, Landroidx/window/embedding/EmbeddingAdapter$$ExternalSyntheticLambda2;->f$1:Ljava/util/Set;
    check-cast p1, Landroid/util/Pair;
    invoke-static { v0, v1, p1 }, Landroidx/window/embedding/EmbeddingAdapter;->$r8$lambda$\u002dQIZxMKEpTExKx7Gy\u002dtkwkvFXwg(Landroidx/window/embedding/EmbeddingAdapter;Ljava/util/Set;Landroid/util/Pair;)Z
    move-result p1
    return p1
.end method
