.class public final Landroidx/window/embedding/ActivityRule;
.super Landroidx/window/embedding/EmbeddingRule;
.source "ActivityRule.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u00020\u0001B\u001d\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J\u0013\u0010\u000c\u001a\u00020\u00062\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0096\u0002J\u0008\u0010\u000f\u001a\u00020\u0010H\u0016J\u0016\u0010\u0011\u001a\u00020\u00002\u0006\u0010\u0012\u001a\u00020\u0004H\u0080\u0002\u00a2\u0006\u0002\u0008\u0013R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0014"
  }
  d2 = {
    "Landroidx/window/embedding/ActivityRule;",
    "Landroidx/window/embedding/EmbeddingRule;",
    "filters",
    "",
    "Landroidx/window/embedding/ActivityFilter;",
    "alwaysExpand",
    "",
    "(Ljava/util/Set;Z)V",
    "getAlwaysExpand",
    "()Z",
    "getFilters",
    "()Ljava/util/Set;",
    "equals",
    "other",
    "",
    "hashCode",
    "",
    "plus",
    "filter",
    "plus$window_release",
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

.field private final alwaysExpand:Z

.field private final filters:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Landroidx/window/embedding/ActivityFilter;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Ljava/util/Set;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Set<",
      "Landroidx/window/embedding/ActivityFilter;",
      ">;Z)V"
    }
  .end annotation
  .registers 4
    const-string v0, "filters"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 37
    invoke-direct { p0 }, Landroidx/window/embedding/EmbeddingRule;-><init>()V
  .line 36
    iput-boolean p2, p0, Landroidx/window/embedding/ActivityRule;->alwaysExpand:Z
  .line 41
    check-cast p1, Ljava/lang/Iterable;
    invoke-static { p1 }, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;
    move-result-object p1
    iput-object p1, p0, Landroidx/window/embedding/ActivityRule;->filters:Ljava/util/Set;
    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/Set;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
    const/4 p2, 0
  :L0
  .line 26
    invoke-direct { p0, p1, p2 }, Landroidx/window/embedding/ActivityRule;-><init>(Ljava/util/Set;Z)V
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 58
    instance-of v1, p1, Landroidx/window/embedding/ActivityRule;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 60
    iget-object v1, p0, Landroidx/window/embedding/ActivityRule;->filters:Ljava/util/Set;
    check-cast p1, Landroidx/window/embedding/ActivityRule;
    iget-object v3, p1, Landroidx/window/embedding/ActivityRule;->filters:Ljava/util/Set;
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    return v2
  :L2
  .line 61
    iget-boolean v1, p0, Landroidx/window/embedding/ActivityRule;->alwaysExpand:Z
    iget-boolean p1, p1, Landroidx/window/embedding/ActivityRule;->alwaysExpand:Z
    if-eq v1, p1, :L3
    return v2
  :L3
    return v0
.end method

.method public final getAlwaysExpand()Z
  .registers 2
  .line 36
    iget-boolean v0, p0, Landroidx/window/embedding/ActivityRule;->alwaysExpand:Z
    return v0
.end method

.method public final getFilters()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Landroidx/window/embedding/ActivityFilter;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 41
    iget-object v0, p0, Landroidx/window/embedding/ActivityRule;->filters:Ljava/util/Set;
    return-object v0
.end method

.method public hashCode()I
  .registers 3
  .line 67
    iget-object v0, p0, Landroidx/window/embedding/ActivityRule;->filters:Ljava/util/Set;
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    mul-int/lit8 v0, v0, 31
  .line 68
    iget-boolean v1, p0, Landroidx/window/embedding/ActivityRule;->alwaysExpand:Z
    invoke-static { v1 }, Ljava/lang/Boolean;->hashCode(Z)I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method public final plus$window_release(Landroidx/window/embedding/ActivityFilter;)Landroidx/window/embedding/ActivityRule;
  .registers 4
    const-string v0, "filter"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 47
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    check-cast v0, Ljava/util/Set;
  .line 48
    iget-object v1, p0, Landroidx/window/embedding/ActivityRule;->filters:Ljava/util/Set;
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v0, v1 }, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
  .line 49
    invoke-interface { v0, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 50
    new-instance p1, Landroidx/window/embedding/ActivityRule;
  .line 51
    check-cast v0, Ljava/lang/Iterable;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;
    move-result-object v0
  .line 52
    iget-boolean v1, p0, Landroidx/window/embedding/ActivityRule;->alwaysExpand:Z
  .line 50
    invoke-direct { p1, v0, v1 }, Landroidx/window/embedding/ActivityRule;-><init>(Ljava/util/Set;Z)V
    return-object p1
.end method
