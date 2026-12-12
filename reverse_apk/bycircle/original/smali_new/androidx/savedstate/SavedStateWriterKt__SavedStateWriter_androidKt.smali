.class final synthetic Landroidx/savedstate/SavedStateWriterKt__SavedStateWriter_androidKt;
.super Ljava/lang/Object;
.source "SavedStateWriter.android.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0010\u001e\n\u0000\u001a*\u0010\u0000\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\u0008\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0008\u0008\u0000\u0010\u0002*\u00020\u0004*\u0006\u0012\u0002\u0008\u00030\u0005H\u0001\u00a8\u0006\u0006"
  }
  d2 = {
    "toArrayListUnsafe",
    "Ljava/util/ArrayList;",
    "T",
    "Lkotlin/collections/ArrayList;",
    "",
    "",
    "savedstate_release"
  }
  k = 5
  mv = {
    2,
    0,
    0
  }
  xi = 48
  xs = "androidx/savedstate/SavedStateWriterKt"
.end annotation

.method public final static toArrayListUnsafe(Ljava/util/Collection;)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Collection<",
      "*>;)",
      "Ljava/util/ArrayList<",
      "TT;>;"
    }
  .end annotation
  .registers 2
    const-string v0, "<this>"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 238
    instance-of v0, p0, Ljava/util/ArrayList;
    if-eqz v0, :L0
    check-cast p0, Ljava/util/ArrayList;
    return-object p0
  :L0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0, p0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    return-object v0
.end method
