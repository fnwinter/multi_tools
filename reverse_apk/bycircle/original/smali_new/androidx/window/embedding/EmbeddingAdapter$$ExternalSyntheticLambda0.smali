.class public final synthetic Landroidx/window/embedding/EmbeddingAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Ljava/util/function/Predicate;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Ljava/util/Set;

.method public synthetic constructor <init>(Ljava/util/Set;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/window/embedding/EmbeddingAdapter$$ExternalSyntheticLambda0;->f$0:Ljava/util/Set;
    return-void
.end method

.method public final test(Ljava/lang/Object;)Z
  .registers 3
  .line 0
    iget-object v0, p0, Landroidx/window/embedding/EmbeddingAdapter$$ExternalSyntheticLambda0;->f$0:Ljava/util/Set;
    check-cast p1, Landroid/content/Intent;
    invoke-static { v0, p1 }, Landroidx/window/embedding/EmbeddingAdapter;->$r8$lambda$cS0oi1t0ZamdVaatgGdu58WtzyQ(Ljava/util/Set;Landroid/content/Intent;)Z
    move-result p1
    return p1
.end method
