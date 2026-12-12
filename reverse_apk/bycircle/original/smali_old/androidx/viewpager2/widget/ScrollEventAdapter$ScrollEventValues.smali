.class final Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
.super Ljava/lang/Object;
.source "ScrollEventAdapter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/viewpager2/widget/ScrollEventAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "ScrollEventValues"
.end annotation

.field mOffset:F

.field mOffsetPx:I

.field mPosition:I

.method constructor <init>()V
  .registers 1
  .line 452
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method reset()V
  .registers 2
    const/4 v0, -1
  .line 456
    iput v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    const/4 v0, 0
  .line 457
    iput v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffset:F
    const/4 v0, 0
  .line 458
    iput v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
    return-void
.end method
