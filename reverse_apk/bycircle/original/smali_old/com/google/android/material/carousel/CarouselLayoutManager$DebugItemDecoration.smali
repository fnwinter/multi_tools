.class Lcom/google/android/material/carousel/CarouselLayoutManager$DebugItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "CarouselLayoutManager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/carousel/CarouselLayoutManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "DebugItemDecoration"
.end annotation

.field private keylines:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/carousel/KeylineState$Keyline;",
      ">;"
    }
  .end annotation
.end field

.field private final linePaint:Landroid/graphics/Paint;

.method constructor <init>()V
  .registers 3
  .line 1714
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V
  .line 1711
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$DebugItemDecoration;->linePaint:Landroid/graphics/Paint;
  .line 1712
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    invoke-static { v1 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$DebugItemDecoration;->keylines:Ljava/util/List;
    const/high16 v1, 16544
  .line 1715
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const v1, -65281
  .line 1716
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 12
  .line 1726
    invoke-super { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .line 1727
    iget-object p3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$DebugItemDecoration;->linePaint:Landroid/graphics/Paint;
  .line 1728
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$dimen;->m3_carousel_debug_keyline_width:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
  .line 1727
    invoke-virtual { p3, v0 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 1729
    iget-object p3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$DebugItemDecoration;->keylines:Ljava/util/List;
    invoke-interface { p3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L0
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/carousel/KeylineState$Keyline;
  .line 1730
    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$DebugItemDecoration;->linePaint:Landroid/graphics/Paint;
    const v2, -16776961
    iget v3, v0, Lcom/google/android/material/carousel/KeylineState$Keyline;->mask:F
    const v4, -65281
    invoke-static { v4, v2, v3 }, Landroidx/core/graphics/ColorUtils;->blendARGB(IIF)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1731
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-virtual { v1 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->isHorizontal()Z
    move-result v1
    if-eqz v1, :L1
  .line 1732
    iget v3, v0, Lcom/google/android/material/carousel/KeylineState$Keyline;->locOffset:F
  .line 1734
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-static { v1 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->access$100(Lcom/google/android/material/carousel/CarouselLayoutManager;)I
    move-result v1
    int-to-float v4, v1
    iget v5, v0, Lcom/google/android/material/carousel/KeylineState$Keyline;->locOffset:F
  .line 1736
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-static { v0 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->access$200(Lcom/google/android/material/carousel/CarouselLayoutManager;)I
    move-result v0
    int-to-float v6, v0
    iget-object v7, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$DebugItemDecoration;->linePaint:Landroid/graphics/Paint;
    move-object v2, p1
  .line 1732
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto :L0
  :L1
  .line 1740
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-static { v1 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->access$300(Lcom/google/android/material/carousel/CarouselLayoutManager;)I
    move-result v1
    int-to-float v3, v1
    iget v4, v0, Lcom/google/android/material/carousel/KeylineState$Keyline;->locOffset:F
  .line 1742
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-static { v1 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->access$400(Lcom/google/android/material/carousel/CarouselLayoutManager;)I
    move-result v1
    int-to-float v5, v1
    iget v6, v0, Lcom/google/android/material/carousel/KeylineState$Keyline;->locOffset:F
    iget-object v7, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$DebugItemDecoration;->linePaint:Landroid/graphics/Paint;
    move-object v2, p1
  .line 1739
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto :L0
  :L2
    return-void
.end method

.method setKeylines(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/carousel/KeylineState$Keyline;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 1721
    invoke-static { p1 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$DebugItemDecoration;->keylines:Ljava/util/List;
    return-void
.end method
