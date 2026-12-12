.class public final Landroidx/window/embedding/SplitPlaceholderRule;
.super Landroidx/window/embedding/SplitRule;
.source "SplitPlaceholderRule.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0005\u0008\u0007\u0018\u00002\u00020\u0001BC\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\rJ\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0096\u0002J\u0008\u0010\u0016\u001a\u00020\u0008H\u0016J\u0016\u0010\u0017\u001a\u00020\u00002\u0006\u0010\u0018\u001a\u00020\u0004H\u0080\u0002\u00a2\u0006\u0002\u0008\u0019R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001a"
  }
  d2 = {
    "Landroidx/window/embedding/SplitPlaceholderRule;",
    "Landroidx/window/embedding/SplitRule;",
    "filters",
    "",
    "Landroidx/window/embedding/ActivityFilter;",
    "placeholderIntent",
    "Landroid/content/Intent;",
    "minWidth",
    "",
    "minSmallestWidth",
    "splitRatio",
    "",
    "layoutDirection",
    "(Ljava/util/Set;Landroid/content/Intent;IIFI)V",
    "getFilters",
    "()Ljava/util/Set;",
    "getPlaceholderIntent",
    "()Landroid/content/Intent;",
    "equals",
    "",
    "other",
    "",
    "hashCode",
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

.field private final filters:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Landroidx/window/embedding/ActivityFilter;",
      ">;"
    }
  .end annotation
.end field

.field private final placeholderIntent:Landroid/content/Intent;

.method public constructor <init>(Ljava/util/Set;Landroid/content/Intent;IIFI)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Set<",
      "Landroidx/window/embedding/ActivityFilter;",
      ">;",
      "Landroid/content/Intent;",
      "IIFI)V"
    }
  .end annotation
  .registers 8
    const-string v0, "filters"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "placeholderIntent"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 43
    invoke-direct { p0, p3, p4, p5, p6 }, Landroidx/window/embedding/SplitRule;-><init>(IIFI)V
  .line 36
    iput-object p2, p0, Landroidx/window/embedding/SplitPlaceholderRule;->placeholderIntent:Landroid/content/Intent;
  .line 52
    check-cast p1, Ljava/lang/Iterable;
    invoke-static { p1 }, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;
    move-result-object p1
    iput-object p1, p0, Landroidx/window/embedding/SplitPlaceholderRule;->filters:Ljava/util/Set;
    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/Set;Landroid/content/Intent;IIFIILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 10
    and-int/lit8 p8, p7, 4
    const/4 v0, 0
    if-eqz p8, :L0
    move p3, v0
  :L0
    and-int/lit8 p8, p7, 8
    if-eqz p8, :L1
    move p4, v0
  :L1
    and-int/lit8 p8, p7, 16
    if-eqz p8, :L2
    const/high16 p5, 16128
  :L2
    and-int/lit8 p7, p7, 32
    if-eqz p7, :L3
    const/4 p6, 3
  :L3
    move p7, p6
    move p6, p5
    move p5, p4
    move p4, p3
    move-object p3, p2
    move-object p2, p1
    move-object p1, p0
  .line 27
    invoke-direct/range { p1 .. p7 }, Landroidx/window/embedding/SplitPlaceholderRule;-><init>(Ljava/util/Set;Landroid/content/Intent;IIFI)V
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 73
    instance-of v1, p1, Landroidx/window/embedding/SplitPlaceholderRule;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 74
    invoke-super { p0, p1 }, Landroidx/window/embedding/SplitRule;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    return v2
  :L2
  .line 76
    invoke-super { p0, p1 }, Landroidx/window/embedding/SplitRule;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L3
    return v2
  :L3
  .line 77
    iget-object v1, p0, Landroidx/window/embedding/SplitPlaceholderRule;->filters:Ljava/util/Set;
    check-cast p1, Landroidx/window/embedding/SplitPlaceholderRule;
    iget-object v3, p1, Landroidx/window/embedding/SplitPlaceholderRule;->filters:Ljava/util/Set;
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L4
    return v2
  :L4
  .line 78
    iget-object v1, p0, Landroidx/window/embedding/SplitPlaceholderRule;->placeholderIntent:Landroid/content/Intent;
    iget-object p1, p1, Landroidx/window/embedding/SplitPlaceholderRule;->placeholderIntent:Landroid/content/Intent;
    invoke-static { v1, p1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L5
    return v2
  :L5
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
  .line 52
    iget-object v0, p0, Landroidx/window/embedding/SplitPlaceholderRule;->filters:Ljava/util/Set;
    return-object v0
.end method

.method public final getPlaceholderIntent()Landroid/content/Intent;
  .registers 2
  .line 36
    iget-object v0, p0, Landroidx/window/embedding/SplitPlaceholderRule;->placeholderIntent:Landroid/content/Intent;
    return-object v0
.end method

.method public hashCode()I
  .registers 3
  .line 84
    invoke-super { p0 }, Landroidx/window/embedding/SplitRule;->hashCode()I
    move-result v0
    mul-int/lit8 v0, v0, 31
  .line 85
    iget-object v1, p0, Landroidx/window/embedding/SplitPlaceholderRule;->filters:Ljava/util/Set;
    invoke-virtual { v1 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 86
    iget-object v1, p0, Landroidx/window/embedding/SplitPlaceholderRule;->placeholderIntent:Landroid/content/Intent;
    invoke-virtual { v1 }, Landroid/content/Intent;->hashCode()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method public final plus$window_release(Landroidx/window/embedding/ActivityFilter;)Landroidx/window/embedding/SplitPlaceholderRule;
  .registers 11
    const-string v0, "filter"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 58
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    check-cast v0, Ljava/util/Set;
  .line 59
    iget-object v1, p0, Landroidx/window/embedding/SplitPlaceholderRule;->filters:Ljava/util/Set;
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v0, v1 }, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
  .line 60
    invoke-interface { v0, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 61
    new-instance v2, Landroidx/window/embedding/SplitPlaceholderRule;
  .line 62
    check-cast v0, Ljava/lang/Iterable;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;
    move-result-object v3
  .line 63
    iget-object v4, p0, Landroidx/window/embedding/SplitPlaceholderRule;->placeholderIntent:Landroid/content/Intent;
  .line 64
    invoke-virtual { p0 }, Landroidx/window/embedding/SplitPlaceholderRule;->getMinWidth()I
    move-result v5
  .line 65
    invoke-virtual { p0 }, Landroidx/window/embedding/SplitPlaceholderRule;->getMinSmallestWidth()I
    move-result v6
  .line 66
    invoke-virtual { p0 }, Landroidx/window/embedding/SplitPlaceholderRule;->getSplitRatio()F
    move-result v7
  .line 67
    invoke-virtual { p0 }, Landroidx/window/embedding/SplitPlaceholderRule;->getLayoutDirection()I
    move-result v8
  .line 61
    invoke-direct/range { v2 .. v8 }, Landroidx/window/embedding/SplitPlaceholderRule;-><init>(Ljava/util/Set;Landroid/content/Intent;IIFI)V
    return-object v2
.end method
