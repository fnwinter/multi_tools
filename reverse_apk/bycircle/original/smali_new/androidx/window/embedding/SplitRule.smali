.class public Landroidx/window/embedding/SplitRule;
.super Landroidx/window/embedding/EmbeddingRule;
.source "SplitRule.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/window/embedding/SplitRule$LayoutDir;,
    Landroidx/window/embedding/SplitRule$Api30Impl;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0004\u0008\u0017\u0018\u00002\u00020\u0001:\u0002\u0017\u0018B/\u0008\u0000\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0008J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u0013\u0010\u0013\u001a\u00020\u00102\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0096\u0002J\u0008\u0010\u0016\u001a\u00020\u0003H\u0016R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0019"
  }
  d2 = {
    "Landroidx/window/embedding/SplitRule;",
    "Landroidx/window/embedding/EmbeddingRule;",
    "minWidth",
    "",
    "minSmallestWidth",
    "splitRatio",
    "",
    "layoutDirection",
    "(IIFI)V",
    "getLayoutDirection",
    "()I",
    "getMinSmallestWidth",
    "getMinWidth",
    "getSplitRatio",
    "()F",
    "checkParentMetrics",
    "",
    "parentMetrics",
    "Landroid/view/WindowMetrics;",
    "equals",
    "other",
    "",
    "hashCode",
    "Api30Impl",
    "LayoutDir",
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

.field private final layoutDirection:I

.field private final minSmallestWidth:I

.field private final minWidth:I

.field private final splitRatio:F

.method public constructor <init>()V
  .registers 8
    const/16 v5, 15
    const/4 v6, 0
    const/4 v1, 0
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    move-object v0, p0
    invoke-direct/range { v0 .. v6 }, Landroidx/window/embedding/SplitRule;-><init>(IIFIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(IIFI)V
  .registers 5
  .line 67
    invoke-direct { p0 }, Landroidx/window/embedding/EmbeddingRule;-><init>()V
  .line 45
    iput p1, p0, Landroidx/window/embedding/SplitRule;->minWidth:I
  .line 54
    iput p2, p0, Landroidx/window/embedding/SplitRule;->minSmallestWidth:I
  .line 60
    iput p3, p0, Landroidx/window/embedding/SplitRule;->splitRatio:F
  .line 65
    iput p4, p0, Landroidx/window/embedding/SplitRule;->layoutDirection:I
    return-void
.end method

.method public synthetic constructor <init>(IIFIILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 8
    and-int/lit8 p6, p5, 1
    const/4 v0, 0
    if-eqz p6, :L0
    move p1, v0
  :L0
    and-int/lit8 p6, p5, 2
    if-eqz p6, :L1
    move p2, v0
  :L1
    and-int/lit8 p6, p5, 4
    if-eqz p6, :L2
    const/high16 p3, 16128
  :L2
    and-int/lit8 p5, p5, 8
    if-eqz p5, :L3
    const/4 p4, 3
  :L3
  .line 38
    invoke-direct { p0, p1, p2, p3, p4 }, Landroidx/window/embedding/SplitRule;-><init>(IIFI)V
    return-void
.end method

.method public final checkParentMetrics(Landroid/view/WindowMetrics;)Z
  .registers 6
    const-string v0, "parentMetrics"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 78
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 30
    const/4 v2, 0
    if-gt v0, v1, :L0
    return v2
  :L0
  .line 81
    sget-object v0, Landroidx/window/embedding/SplitRule$Api30Impl;->INSTANCE:Landroidx/window/embedding/SplitRule$Api30Impl;
    invoke-virtual { v0, p1 }, Landroidx/window/embedding/SplitRule$Api30Impl;->getBounds(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;
    move-result-object p1
  .line 82
    iget v0, p0, Landroidx/window/embedding/SplitRule;->minWidth:I
    const/4 v1, 1
    if-eqz v0, :L2
    invoke-virtual { p1 }, Landroid/graphics/Rect;->width()I
    move-result v0
    iget v3, p0, Landroidx/window/embedding/SplitRule;->minWidth:I
    if-lt v0, v3, :L1
    goto :L2
  :L1
    move v0, v2
    goto :L3
  :L2
    move v0, v1
  :L3
  .line 84
    iget v3, p0, Landroidx/window/embedding/SplitRule;->minSmallestWidth:I
    if-eqz v3, :L5
  .line 85
    invoke-virtual { p1 }, Landroid/graphics/Rect;->width()I
    move-result v3
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result p1
    invoke-static { v3, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iget v3, p0, Landroidx/window/embedding/SplitRule;->minSmallestWidth:I
    if-lt p1, v3, :L4
    goto :L5
  :L4
    move p1, v2
    goto :L6
  :L5
    move p1, v1
  :L6
    if-eqz v0, :L7
    if-eqz p1, :L7
    return v1
  :L7
    return v2
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 100
    instance-of v1, p1, Landroidx/window/embedding/SplitRule;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 102
    iget v1, p0, Landroidx/window/embedding/SplitRule;->minWidth:I
    check-cast p1, Landroidx/window/embedding/SplitRule;
    iget v3, p1, Landroidx/window/embedding/SplitRule;->minWidth:I
    if-eq v1, v3, :L2
    return v2
  :L2
  .line 103
    iget v1, p0, Landroidx/window/embedding/SplitRule;->minSmallestWidth:I
    iget v3, p1, Landroidx/window/embedding/SplitRule;->minSmallestWidth:I
    if-eq v1, v3, :L3
    return v2
  :L3
  .line 104
    iget v1, p0, Landroidx/window/embedding/SplitRule;->splitRatio:F
    iget v3, p1, Landroidx/window/embedding/SplitRule;->splitRatio:F
    cmpg-float v1, v1, v3
    if-nez v1, :L5
  .line 105
    iget v1, p0, Landroidx/window/embedding/SplitRule;->layoutDirection:I
    iget p1, p1, Landroidx/window/embedding/SplitRule;->layoutDirection:I
    if-eq v1, p1, :L4
    return v2
  :L4
    return v0
  :L5
    return v2
.end method

.method public final getLayoutDirection()I
  .registers 2
  .line 66
    iget v0, p0, Landroidx/window/embedding/SplitRule;->layoutDirection:I
    return v0
.end method

.method public final getMinSmallestWidth()I
  .registers 2
  .line 54
    iget v0, p0, Landroidx/window/embedding/SplitRule;->minSmallestWidth:I
    return v0
.end method

.method public final getMinWidth()I
  .registers 2
  .line 45
    iget v0, p0, Landroidx/window/embedding/SplitRule;->minWidth:I
    return v0
.end method

.method public final getSplitRatio()F
  .registers 2
  .line 60
    iget v0, p0, Landroidx/window/embedding/SplitRule;->splitRatio:F
    return v0
.end method

.method public hashCode()I
  .registers 3
  .line 111
    iget v0, p0, Landroidx/window/embedding/SplitRule;->minWidth:I
    mul-int/lit8 v0, v0, 31
  .line 112
    iget v1, p0, Landroidx/window/embedding/SplitRule;->minSmallestWidth:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 113
    iget v1, p0, Landroidx/window/embedding/SplitRule;->splitRatio:F
    invoke-static { v1 }, Ljava/lang/Float;->hashCode(F)I
    move-result v1
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 114
    iget v1, p0, Landroidx/window/embedding/SplitRule;->layoutDirection:I
    add-int/2addr v0, v1
    return v0
.end method
