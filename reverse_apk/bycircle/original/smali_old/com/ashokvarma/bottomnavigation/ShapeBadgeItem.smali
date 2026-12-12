.class public Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
.super Lcom/ashokvarma/bottomnavigation/BadgeItem;
.source "ShapeBadgeItem.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ashokvarma/bottomnavigation/BadgeItem<",
    "Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;",
    ">;"
  }
.end annotation

.field public final static SHAPE_HEART:I = 2

.field public final static SHAPE_OVAL:I = 0

.field public final static SHAPE_RECTANGLE:I = 1

.field public final static SHAPE_STAR_3_VERTICES:I = 3

.field public final static SHAPE_STAR_4_VERTICES:I = 4

.field public final static SHAPE_STAR_5_VERTICES:I = 5

.field public final static SHAPE_STAR_6_VERTICES:I = 6

.field private mCanvasPaint:Landroid/graphics/Paint;

.field private mCanvasRect:Landroid/graphics/RectF;

.field private mEdgeMarginInPx:I

.field private mHeightInPixels:I

.field private mPath:Landroid/graphics/Path;

.field private mShape:I

.field private mShapeColor:I

.field private mShapeColorCode:Ljava/lang/String;

.field private mShapeColorResource:I

.field private mWidthInPixels:I

.method public constructor <init>()V
  .registers 3
  .line 61
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;-><init>()V
    const/4 v0, 5
  .line 44
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShape:I
    const/high16 v0, -1
  .line 50
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShapeColor:I
  .line 57
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasRect:Landroid/graphics/RectF;
  .line 59
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
  .line 62
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasPaint:Landroid/graphics/Paint;
  .line 63
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShapeColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 67
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasPaint:Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 68
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    return-void
.end method

.method private drawHeart(Landroid/graphics/Canvas;)V
  .registers 9
  .line 330
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getHeight()I
    move-result v0
    div-int/lit8 v0, v0, 3
    int-to-float v0, v0
  .line 332
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    invoke-virtual { v1 }, Landroid/graphics/Path;->reset()V
  .line 333
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v2
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getHeight()I
    move-result v3
    int-to-float v3, v3
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 334
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    const/high16 v2, 16448
    div-float v2, v0, v2
    const/high16 v3, 16608
    mul-float/2addr v3, v0
    const/high16 v4, 16512
    div-float/2addr v3, v4
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 335
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    new-instance v2, Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v3
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    const/high16 v4, 16384
    mul-float/2addr v0, v4
    const/4 v4, 0
    invoke-direct { v2, v4, v4, v3, v0 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v3, -15519
    const/high16 v5, 17249
    invoke-virtual { v1, v2, v3, v5 }, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V
  .line 336
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    new-instance v2, Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v3
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v6
    int-to-float v6, v6
    invoke-direct { v2, v3, v4, v6, v0 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v0, -15564
    invoke-virtual { v1, v2, v0, v5 }, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V
  .line 337
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->close()V
  .line 339
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    return-void
.end method

.method private drawStar(Landroid/graphics/Canvas;I)V
  .registers 28
    move-object/from16 v0, p0
    move/from16 v1, p2
    const-wide v2, 4618760256179416344L
    int-to-double v4, v1
    div-double/2addr v2, v4
    const-wide/high16 v4, 16384
    div-double v4, v2, v4
  .line 278
    invoke-direct { v0, v1 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->getStarAntiClockRotationOffset(I)D
    move-result-wide v6
  .line 280
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v8
    int-to-float v8, v8
    const/high16 v9, 16384
    div-float/2addr v8, v9
  .line 281
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->getHeight()I
    move-result v10
    int-to-float v10, v10
    div-float/2addr v10, v9
  .line 284
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v9
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->getHeight()I
    move-result v11
    const/high16 v12, 16000
    const/high16 v13, 16128
    if-le v9, v11, :L0
  .line 285
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->getHeight()I
    move-result v9
    int-to-float v9, v9
    mul-float/2addr v9, v13
  .line 286
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->getHeight()I
    move-result v11
    goto :L1
  :L0
  .line 288
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v9
    int-to-float v9, v9
    mul-float/2addr v9, v13
  .line 289
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v11
  :L1
    int-to-float v11, v11
    mul-float/2addr v11, v12
  .line 292
    iget-object v12, v0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    invoke-virtual { v12 }, Landroid/graphics/Path;->reset()V
  .line 294
    iget-object v12, v0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    float-to-double v13, v8
    float-to-double v8, v9
    const-wide/16 v15, 0
    sub-double v17, v15, v6
  .line 295
    invoke-static/range { v17 .. v18 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v19
    mul-double v19, v19, v8
    move-wide/from16 v21, v2
    add-double v2, v13, v19
    double-to-float v2, v2
    move-wide/from16 v19, v13
    float-to-double v13, v10
  .line 296
    invoke-static/range { v17 .. v18 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v17
    mul-double v17, v17, v8
    move-wide/from16 v23, v8
    add-double v8, v13, v17
    double-to-float v3, v8
  .line 294
    invoke-virtual { v12, v2, v3 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 297
    iget-object v2, v0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    float-to-double v8, v11
    add-double/2addr v15, v4
    sub-double/2addr v15, v6
  .line 298
    invoke-static/range { v15 .. v16 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v10
    mul-double/2addr v10, v8
    add-double v10, v19, v10
    double-to-float v3, v10
  .line 299
    invoke-static/range { v15 .. v16 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v10
    mul-double/2addr v10, v8
    add-double/2addr v10, v13
    double-to-float v10, v10
  .line 297
    invoke-virtual { v2, v3, v10 }, Landroid/graphics/Path;->lineTo(FF)V
    const/4 v2, 1
  :L2
    if-ge v2, v1, :L3
  .line 302
    iget-object v3, v0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    int-to-double v10, v2
    mul-double v10, v10, v21
    sub-double v15, v10, v6
  .line 303
    invoke-static/range { v15 .. v16 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v17
    mul-double v17, v17, v23
    move v12, v2
    add-double v1, v19, v17
    double-to-float v1, v1
  .line 304
    invoke-static/range { v15 .. v16 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v15
    mul-double v15, v15, v23
    move-wide/from16 v17, v8
    add-double v8, v13, v15
    double-to-float v2, v8
  .line 302
    invoke-virtual { v3, v1, v2 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 305
    iget-object v1, v0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    add-double/2addr v10, v4
    sub-double/2addr v10, v6
  .line 306
    invoke-static { v10, v11 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    mul-double v8, v17, v2
    add-double v2, v19, v8
    double-to-float v2, v2
  .line 307
    invoke-static { v10, v11 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v8
    mul-double v8, v8, v17
    add-double/2addr v8, v13
    double-to-float v3, v8
  .line 305
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Path;->lineTo(FF)V
    add-int/lit8 v2, v12, 1
    move/from16 v1, p2
    move-wide/from16 v8, v17
    goto :L2
  :L3
  .line 310
    iget-object v1, v0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    invoke-virtual { v1 }, Landroid/graphics/Path;->close()V
  .line 312
    iget-object v1, v0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mPath:Landroid/graphics/Path;
    iget-object v2, v0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasPaint:Landroid/graphics/Paint;
    move-object/from16 v3, p1
    invoke-virtual { v3, v1, v2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    return-void
.end method

.method private getShapeColor(Landroid/content/Context;)I
  .registers 3
  .line 224
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShapeColorResource:I
    if-eqz v0, :L0
  .line 225
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    return p1
  :L0
  .line 226
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShapeColorCode:Ljava/lang/String;
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L1
  .line 227
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShapeColorCode:Ljava/lang/String;
    invoke-static { p1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p1
    return p1
  :L1
  .line 229
    iget p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShapeColor:I
    return p1
.end method

.method private getStarAntiClockRotationOffset(I)D
  .registers 4
    const/4 v0, 5
    if-ne p1, v0, :L0
    const-wide v0, 4599331010119528672L
    return-wide v0
  :L0
    const/4 v0, 6
    if-ne p1, v0, :L1
    const-wide v0, 4602891378046628709L
    return-wide v0
  :L1
    const-wide/16 v0, 0
    return-wide v0
.end method

.method private refreshColor()V
  .registers 3
  .line 242
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->isWeakReferenceValid()Z
    move-result v0
    if-eqz v0, :L0
  .line 243
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasPaint:Landroid/graphics/Paint;
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->getTextView()Ljava/lang/ref/WeakReference;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    invoke-virtual { v1 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->getShapeColor(Landroid/content/Context;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  :L0
  .line 245
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->refreshDraw()V
    return-void
.end method

.method private refreshDraw()V
  .registers 2
  .line 252
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->isWeakReferenceValid()Z
    move-result v0
    if-eqz v0, :L0
  .line 253
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->getTextView()Ljava/lang/ref/WeakReference;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    invoke-virtual { v0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->recallOnDraw()V
  :L0
    return-void
.end method

.method private refreshMargin()V
  .registers 3
  .line 261
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->isWeakReferenceValid()Z
    move-result v0
    if-eqz v0, :L0
  .line 262
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->getTextView()Ljava/lang/ref/WeakReference;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    invoke-virtual { v0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 263
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mEdgeMarginInPx:I
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  .line 264
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mEdgeMarginInPx:I
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
  .line 265
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mEdgeMarginInPx:I
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
  .line 266
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mEdgeMarginInPx:I
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
  .line 267
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->getTextView()Ljava/lang/ref/WeakReference;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    invoke-virtual { v1, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L0
    return-void
.end method

.method bindToBottomTabInternal(Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
  .registers 4
  .line 200
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mHeightInPixels:I
    const/high16 v1, 16704
    if-nez v0, :L0
  .line 201
    invoke-virtual { p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/ashokvarma/bottomnavigation/utils/Utils;->dp2px(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mHeightInPixels:I
  :L0
  .line 202
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mWidthInPixels:I
    if-nez v0, :L1
  .line 203
    invoke-virtual { p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/ashokvarma/bottomnavigation/utils/Utils;->dp2px(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mWidthInPixels:I
  :L1
  .line 204
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mEdgeMarginInPx:I
    if-nez v0, :L2
  .line 205
    invoke-virtual { p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    const/high16 v1, 16512
    invoke-static { v0, v1 }, Lcom/ashokvarma/bottomnavigation/utils/Utils;->dp2px(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mEdgeMarginInPx:I
  :L2
  .line 207
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->refreshMargin()V
  .line 208
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->refreshColor()V
  .line 210
    iget-object v0, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    invoke-virtual { v0, p0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->setShapeBadgeItem(Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;)V
  .line 212
    iget-object p1, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mWidthInPixels:I
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mHeightInPixels:I
    invoke-virtual { p1, v0, v1 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->setDimens(II)V
    return-void
.end method

.method draw(Landroid/graphics/Canvas;)V
  .registers 6
  .line 175
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasRect:Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getHeight()I
    move-result v2
    int-to-float v2, v2
    const/4 v3, 0
    invoke-virtual { v0, v3, v3, v1, v2 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 176
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShape:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 177
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasRect:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    goto :L4
  :L0
    if-nez v0, :L1
  .line 179
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasRect:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mCanvasPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    goto :L4
  :L1
    const/4 v1, 3
    if-eq v0, v1, :L3
    const/4 v1, 4
    if-eq v0, v1, :L3
    const/4 v1, 5
    if-eq v0, v1, :L3
    const/4 v1, 6
    if-ne v0, v1, :L2
    goto :L3
  :L2
    const/4 v1, 2
    if-ne v0, v1, :L4
  .line 183
    invoke-direct { p0, p1 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->drawHeart(Landroid/graphics/Canvas;)V
    goto :L4
  :L3
  .line 181
    invoke-direct { p0, p1, v0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->drawStar(Landroid/graphics/Canvas;I)V
  :L4
    return-void
.end method

.method bridge synthetic getSubInstance()Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .registers 2
  .line 29
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->getSubInstance()Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
    move-result-object v0
    return-object v0
.end method

.method getSubInstance()Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
  .registers 1
    return-object p0
.end method

.method public bridge synthetic isHidden()Z
  .registers 2
  .line 29
    invoke-super { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->isHidden()Z
    move-result v0
    return v0
.end method

.method public setEdgeMarginInDp(Landroid/content/Context;I)Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
  .registers 3
    int-to-float p2, p2
  .line 150
    invoke-static { p1, p2 }, Lcom/ashokvarma/bottomnavigation/utils/Utils;->dp2px(Landroid/content/Context;F)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mEdgeMarginInPx:I
  .line 151
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->refreshMargin()V
    return-object p0
.end method

.method public setEdgeMarginInPixels(I)Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
  .registers 2
  .line 160
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mEdgeMarginInPx:I
  .line 161
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->refreshMargin()V
    return-object p0
.end method

.method public setShape(I)Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
  .registers 2
  .line 80
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShape:I
  .line 81
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->refreshDraw()V
    return-object p0
.end method

.method public setShapeColor(I)Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
  .registers 2
  .line 110
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShapeColor:I
  .line 111
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->refreshColor()V
    return-object p0
.end method

.method public setShapeColor(Ljava/lang/String;)Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
  .registers 2
  .line 100
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShapeColorCode:Ljava/lang/String;
  .line 101
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->refreshColor()V
    return-object p0
.end method

.method public setShapeColorResource(I)Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
  .registers 2
  .line 90
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mShapeColorResource:I
  .line 91
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->refreshColor()V
    return-object p0
.end method

.method public setSizeInDp(Landroid/content/Context;II)Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
  .registers 4
    int-to-float p2, p2
  .line 122
    invoke-static { p1, p2 }, Lcom/ashokvarma/bottomnavigation/utils/Utils;->dp2px(Landroid/content/Context;F)I
    move-result p2
    iput p2, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mHeightInPixels:I
    int-to-float p2, p3
  .line 123
    invoke-static { p1, p2 }, Lcom/ashokvarma/bottomnavigation/utils/Utils;->dp2px(Landroid/content/Context;F)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mWidthInPixels:I
  .line 124
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->isWeakReferenceValid()Z
    move-result p1
    if-eqz p1, :L0
  .line 125
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->getTextView()Ljava/lang/ref/WeakReference;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    iget p2, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mWidthInPixels:I
    iget p3, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mHeightInPixels:I
    invoke-virtual { p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->setDimens(II)V
  :L0
    return-object p0
.end method

.method public setSizeInPixels(II)Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;
  .registers 4
  .line 136
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mHeightInPixels:I
  .line 137
    iput p2, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mWidthInPixels:I
  .line 138
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->isWeakReferenceValid()Z
    move-result p1
    if-eqz p1, :L0
  .line 139
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->getTextView()Ljava/lang/ref/WeakReference;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    iget p2, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mWidthInPixels:I
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;->mHeightInPixels:I
    invoke-virtual { p1, p2, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->setDimens(II)V
  :L0
    return-object p0
.end method
