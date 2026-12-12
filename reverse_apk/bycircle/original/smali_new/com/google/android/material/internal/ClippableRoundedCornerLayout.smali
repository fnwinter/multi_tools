.class public Lcom/google/android/material/internal/ClippableRoundedCornerLayout;
.super Landroid/widget/FrameLayout;
.source "ClippableRoundedCornerLayout.java"

.field private cornerRadii:[F

.field private path:Landroid/graphics/Path;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 44
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    const/16 p1, 8
  .line 41
    new-array p1, p1, [F
    fill-array-data p1, :L0
    iput-object p1, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->cornerRadii:[F
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 48
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/16 p1, 8
  .line 41
    new-array p1, p1, [F
    fill-array-data p1, :L0
    iput-object p1, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->cornerRadii:[F
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 53
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/16 p1, 8
  .line 41
    new-array p1, p1, [F
    fill-array-data p1, :L0
    iput-object p1, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->cornerRadii:[F
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
  .end array-data
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .registers 4
  .line 58
    iget-object v0, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->path:Landroid/graphics/Path;
    if-nez v0, :L0
  .line 59
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V
    return-void
  :L0
  .line 62
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v0
  .line 63
    iget-object v1, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->path:Landroid/graphics/Path;
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
  .line 64
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V
  .line 65
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
    return-void
.end method

.method public getCornerRadii()[F
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->cornerRadii:[F
    return-object v0
.end method

.method public resetClipBoundsAndCornerRadii()V
  .registers 2
    const/4 v0, 0
  .line 69
    iput-object v0, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->path:Landroid/graphics/Path;
    const/16 v0, 8
  .line 70
    new-array v0, v0, [F
    fill-array-data v0, :L0
    iput-object v0, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->cornerRadii:[F
  .line 71
    invoke-virtual { p0 }, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->invalidate()V
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
  .end array-data
.end method

.method public updateClipBoundsAndCornerRadii(FFFF[F)V
  .registers 7
  .line 89
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0, p1, p2, p3, p4 }, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual { p0, v0, p5 }, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->updateClipBoundsAndCornerRadii(Landroid/graphics/RectF;[F)V
    return-void
.end method

.method public updateClipBoundsAndCornerRadii(Landroid/graphics/Rect;[F)V
  .registers 10
  .line 84
    iget v0, p1, Landroid/graphics/Rect;->left:I
    int-to-float v2, v0
    iget v0, p1, Landroid/graphics/Rect;->top:I
    int-to-float v3, v0
    iget v0, p1, Landroid/graphics/Rect;->right:I
    int-to-float v4, v0
    iget p1, p1, Landroid/graphics/Rect;->bottom:I
    int-to-float v5, p1
    move-object v1, p0
    move-object v6, p2
    invoke-virtual/range { v1 .. v6 }, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->updateClipBoundsAndCornerRadii(FFFF[F)V
    return-void
.end method

.method public updateClipBoundsAndCornerRadii(Landroid/graphics/RectF;[F)V
  .registers 5
  .line 93
    iget-object v0, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->path:Landroid/graphics/Path;
    if-nez v0, :L0
  .line 94
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->path:Landroid/graphics/Path;
  :L0
  .line 96
    iput-object p2, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->cornerRadii:[F
  .line 97
    iget-object v0, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->path:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->reset()V
  .line 98
    iget-object v0, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->path:Landroid/graphics/Path;
    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual { v0, p1, p2, v1 }, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V
  .line 99
    iget-object p1, p0, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->path:Landroid/graphics/Path;
    invoke-virtual { p1 }, Landroid/graphics/Path;->close()V
  .line 100
    invoke-virtual { p0 }, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->invalidate()V
    return-void
.end method

.method public updateCornerRadii([F)V
  .registers 9
  .line 80
    invoke-virtual { p0 }, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->getLeft()I
    move-result v0
    int-to-float v2, v0
    invoke-virtual { p0 }, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->getTop()I
    move-result v0
    int-to-float v3, v0
    invoke-virtual { p0 }, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->getRight()I
    move-result v0
    int-to-float v4, v0
    invoke-virtual { p0 }, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->getBottom()I
    move-result v0
    int-to-float v5, v0
    move-object v1, p0
    move-object v6, p1
    invoke-virtual/range { v1 .. v6 }, Lcom/google/android/material/internal/ClippableRoundedCornerLayout;->updateClipBoundsAndCornerRadii(FFFF[F)V
    return-void
.end method
