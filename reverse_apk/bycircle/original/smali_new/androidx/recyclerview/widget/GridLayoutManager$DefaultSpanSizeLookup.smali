.class public final Landroidx/recyclerview/widget/GridLayoutManager$DefaultSpanSizeLookup;
.super Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
.source "GridLayoutManager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/GridLayoutManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "DefaultSpanSizeLookup"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 1370
    invoke-direct { p0 }, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V
    return-void
.end method

.method public getSpanIndex(II)I
  .registers 3
  .line 1379
    rem-int/2addr p1, p2
    return p1
.end method

.method public getSpanSize(I)I
  .registers 2
    const/4 p1, 1
    return p1
.end method
