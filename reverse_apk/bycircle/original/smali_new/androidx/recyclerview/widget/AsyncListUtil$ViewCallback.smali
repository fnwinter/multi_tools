.class public abstract Landroidx/recyclerview/widget/AsyncListUtil$ViewCallback;
.super Ljava/lang/Object;
.source "AsyncListUtil.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/AsyncListUtil;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "ViewCallback"
.end annotation

.field public final static HINT_SCROLL_ASC:I = 2

.field public final static HINT_SCROLL_DESC:I = 1

.field public final static HINT_SCROLL_NONE:I

.method public constructor <init>()V
  .registers 1
  .line 521
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public extendRangeInto([I[II)V
  .registers 10
    const/4 v0, 1
  .line 577
    aget v1, p1, v0
    const/4 v2, 0
    aget p1, p1, v2
    sub-int v3, v1, p1
    add-int/2addr v3, v0
  .line 578
    div-int/lit8 v4, v3, 2
    if-ne p3, v0, :L0
    move v5, v3
    goto :L1
  :L0
    move v5, v4
  :L1
    sub-int/2addr p1, v5
  .line 579
    aput p1, p2, v2
    const/4 p1, 2
    if-ne p3, p1, :L2
    goto :L3
  :L2
    move v3, v4
  :L3
    add-int/2addr v1, v3
  .line 580
    aput v1, p2, v0
    return-void
.end method

.method public abstract getItemRangeInto([I)V
.end method

.method public abstract onDataRefresh()V
.end method

.method public abstract onItemLoaded(I)V
.end method
