.class public Lcom/king/view/viewfinderview/ViewfinderView;
.super Landroid/view/View;
.source "ViewfinderView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/view/viewfinderview/ViewfinderView$ViewfinderStyle;,
    Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;,
    Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;,
    Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;,
    Lcom/king/view/viewfinderview/ViewfinderView$OnItemClickListener;
  }
.end annotation

.field private final static DEFAULT_RANGE_RATIO:F = 1.2F

.field private final static MAX_ZOOM_RATIO:F = 1.2F

.field private final static POINT_ANIMATION_INTERVAL:I = 3000

.field private currentZoomRatio:F

.field private frame:Landroid/graphics/RectF;

.field private frameBitmap:Landroid/graphics/Bitmap;

.field private frameColor:I

.field private frameCornerColor:I

.field private frameCornerRadius:F

.field private frameCornerSize:F

.field private frameCornerStrokeWidth:F

.field private frameGravity:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;

.field private frameHeight:I

.field private frameLineStrokeWidth:F

.field private framePaddingBottom:F

.field private framePaddingLeft:F

.field private framePaddingRight:F

.field private framePaddingTop:F

.field private frameRatio:F

.field private frameWidth:I

.field private fullRefresh:Z

.field private gestureDetector:Landroid/view/GestureDetector;

.field private isPointAnimation:Z

.field private isShowPoints:Z

.field private labelText:Ljava/lang/String;

.field private labelTextColor:I

.field private labelTextLocation:Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;

.field private labelTextPadding:F

.field private labelTextSize:F

.field private labelTextWidth:I

.field private laserAnimationInterval:I

.field private laserBitmap:Landroid/graphics/Bitmap;

.field private laserBitmapRatio:F

.field private laserBitmapWidth:F

.field private laserColor:I

.field private laserGridColumn:I

.field private laserGridHeight:F

.field private laserGridStrokeWidth:F

.field private laserLineHeight:F

.field private laserMovementSpeed:F

.field private laserStyle:Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;

.field private lastZoomRatio:F

.field private maskColor:I

.field private minDimension:I

.field private onItemClickListener:Lcom/king/view/viewfinderview/ViewfinderView$OnItemClickListener;

.field private paint:Landroid/graphics/Paint;

.field private pointAnimationInterval:I

.field private pointBitmap:Landroid/graphics/Bitmap;

.field private pointColor:I

.field private pointList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/graphics/Point;",
      ">;"
    }
  .end annotation
.end field

.field private pointRadius:F

.field private pointRangeRadius:F

.field private pointStrokeColor:I

.field private pointStrokeRadius:F

.field private pointStrokeRatio:F

.field private scannerEnd:F

.field private scannerStart:F

.field private textPaint:Landroid/text/TextPaint;

.field private viewfinderStyle:I

.field private zoomCount:I

.field private zoomSpeed:F

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 397
    invoke-direct { p0, p1, v0 }, Lcom/king/view/viewfinderview/ViewfinderView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 401
    invoke-direct { p0, p1, p2, v0 }, Lcom/king/view/viewfinderview/ViewfinderView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 405
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p3, 1
  .line 242
    iput-boolean p3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isPointAnimation:Z
    const/high16 p3, 16256
  .line 264
    iput p3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->currentZoomRatio:F
    const p3, 1017370378
  .line 272
    iput p3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomSpeed:F
    const/4 p3, 0
  .line 287
    iput p3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->viewfinderStyle:I
  .line 291
    iput-boolean p3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isShowPoints:Z
  .line 406
    invoke-direct { p0, p1, p2 }, Lcom/king/view/viewfinderview/ViewfinderView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$500(Lcom/king/view/viewfinderview/ViewfinderView;)Z
  .registers 1
  .line 66
    iget-boolean p0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isShowPoints:Z
    return p0
.end method

.method static synthetic access$600(Lcom/king/view/viewfinderview/ViewfinderView;FF)Z
  .registers 3
  .line 66
    invoke-direct { p0, p1, p2 }, Lcom/king/view/viewfinderview/ViewfinderView;->checkSingleTap(FF)Z
    move-result p0
    return p0
.end method

.method private calcPointZoomAnimation()V
  .registers 5
  .line 901
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->currentZoomRatio:F
    const/high16 v1, 16256
    cmpg-float v2, v0, v1
    if-gtz v2, :L1
  .line 902
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->lastZoomRatio:F
  .line 903
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomSpeed:F
    add-float/2addr v0, v2
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->currentZoomRatio:F
  .line 905
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomCount:I
    const/4 v2, 2
    if-ge v0, v2, :L0
    add-int/lit8 v0, v0, 1
  .line 907
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomCount:I
    goto :L4
  :L0
    const/4 v0, 0
  .line 909
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomCount:I
    goto :L4
  :L1
    const v2, 1067030938
    cmpl-float v2, v0, v2
    if-ltz v2, :L2
  .line 912
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->lastZoomRatio:F
  .line 913
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomSpeed:F
    sub-float/2addr v0, v2
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->currentZoomRatio:F
    goto :L4
  :L2
  .line 915
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->lastZoomRatio:F
    cmpl-float v2, v2, v0
    if-lez v2, :L3
  .line 916
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->lastZoomRatio:F
  .line 917
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomSpeed:F
    sub-float/2addr v0, v2
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->currentZoomRatio:F
    goto :L4
  :L3
  .line 919
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->lastZoomRatio:F
  .line 920
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomSpeed:F
    add-float/2addr v0, v2
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->currentZoomRatio:F
  :L4
  .line 925
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomCount:I
    if-nez v0, :L5
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->lastZoomRatio:F
    cmpl-float v0, v0, v1
    if-nez v0, :L5
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointAnimationInterval:I
    int-to-long v0, v0
    goto :L6
  :L5
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserAnimationInterval:I
    int-to-long v0, v0
    const-wide/16 v2, 2
    mul-long/2addr v0, v2
  :L6
    invoke-virtual { p0, v0, v1 }, Lcom/king/view/viewfinderview/ViewfinderView;->postInvalidateDelayed(J)V
    return-void
.end method

.method private checkSingleTap(FF)Z
  .registers 7
  .line 964
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointList:Ljava/util/List;
    const/4 v1, 0
    if-eqz v0, :L3
    move v0, v1
  :L0
  .line 965
    iget-object v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointList:Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v2
    if-ge v0, v2, :L3
  .line 966
    iget-object v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointList:Ljava/util/List;
    invoke-interface { v2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/graphics/Point;
  .line 967
    iget v3, v2, Landroid/graphics/Point;->x:I
    int-to-float v3, v3
    iget v2, v2, Landroid/graphics/Point;->y:I
    int-to-float v2, v2
    invoke-direct { p0, p1, p2, v3, v2 }, Lcom/king/view/viewfinderview/ViewfinderView;->getDistance(FFFF)F
    move-result v2
  .line 968
    iget v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRangeRadius:F
    cmpg-float v2, v2, v3
    if-gtz v2, :L2
  .line 969
    iget-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->onItemClickListener:Lcom/king/view/viewfinderview/ViewfinderView$OnItemClickListener;
    if-eqz p1, :L1
  .line 970
    invoke-interface { p1, v0 }, Lcom/king/view/viewfinderview/ViewfinderView$OnItemClickListener;->onItemClick(I)V
  :L1
    const/4 p1, 1
    return p1
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    return v1
.end method

.method private drawExterior(Landroid/graphics/Canvas;Landroid/graphics/RectF;II)V
  .registers 13
  .line 855
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->maskColor:I
    if-nez v0, :L0
    return-void
  :L0
  .line 858
    iget-object v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 859
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 861
    new-instance v2, Landroid/graphics/Path;
    invoke-direct { v2 }, Landroid/graphics/Path;-><init>()V
    int-to-float v5, p3
    int-to-float v6, p4
  .line 862
    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V
  .line 864
    new-instance p3, Landroid/graphics/Path;
    invoke-direct { p3 }, Landroid/graphics/Path;-><init>()V
  .line 865
    iget p4, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual { p3, p2, p4, p4, v0 }, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V
  .line 868
    sget-object p2, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;
    invoke-virtual { v2, p3, p2 }, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z
  .line 870
    iget-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v2, p2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    return-void
.end method

.method private drawFrame(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .registers 6
  .line 838
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 839
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 840
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameBitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L0
    const/4 v1, 0
  .line 841
    iget-object v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, p2, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    return-void
  :L0
  .line 843
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameLineStrokeWidth:F
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 845
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    iget-object v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, p2, v0, v0, v1 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 847
    invoke-direct { p0, p1, p2 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawFrameCorner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    return-void
.end method

.method private drawFrameCorner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .registers 21
    move-object/from16 v0, p0
    move-object/from16 v1, p2
  .line 670
    iget-object v2, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerColor:I
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 671
    iget-object v2, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 672
    iget-object v2, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerStrokeWidth:F
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 674
    iget v2, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerStrokeWidth:F
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameLineStrokeWidth:F
    sub-float/2addr v2, v3
    const/high16 v3, 16384
    div-float/2addr v2, v3
  .line 675
    new-instance v4, Landroid/graphics/RectF;
    iget v5, v1, Landroid/graphics/RectF;->left:F
    add-float/2addr v5, v2
    iget v6, v1, Landroid/graphics/RectF;->top:F
    add-float/2addr v6, v2
    iget v7, v1, Landroid/graphics/RectF;->right:F
    sub-float/2addr v7, v2
    iget v1, v1, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v1, v2
    invoke-direct { v4, v5, v6, v7, v1 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 679
    iget v1, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    const/4 v5, 0
    cmpl-float v6, v1, v5
    if-lez v6, :L0
    mul-float/2addr v1, v3
  .line 682
    new-instance v7, Landroid/graphics/RectF;
    iget v3, v4, Landroid/graphics/RectF;->left:F
    iget v6, v4, Landroid/graphics/RectF;->top:F
    iget v8, v4, Landroid/graphics/RectF;->left:F
    add-float/2addr v8, v1
    iget v9, v4, Landroid/graphics/RectF;->top:F
    add-float/2addr v9, v1
    invoke-direct { v7, v3, v6, v8, v9 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/4 v10, 0
  .line 684
    iget-object v11, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    const/high16 v8, 17204
    const/high16 v9, 17076
    move-object/from16 v6, p1
    invoke-virtual/range { v6 .. v11 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 687
    new-instance v13, Landroid/graphics/RectF;
    iget v3, v4, Landroid/graphics/RectF;->right:F
    sub-float/2addr v3, v1
    iget v6, v4, Landroid/graphics/RectF;->top:F
    iget v7, v4, Landroid/graphics/RectF;->right:F
    iget v8, v4, Landroid/graphics/RectF;->top:F
    add-float/2addr v8, v1
    invoke-direct { v13, v3, v6, v7, v8 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/16 v16, 0
  .line 689
    iget-object v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    const/high16 v14, 17287
    const/high16 v15, 17076
    move-object/from16 v12, p1
    move-object/from16 v17, v3
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 692
    new-instance v13, Landroid/graphics/RectF;
    iget v3, v4, Landroid/graphics/RectF;->right:F
    sub-float/2addr v3, v1
    iget v6, v4, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v6, v1
    iget v7, v4, Landroid/graphics/RectF;->right:F
    iget v8, v4, Landroid/graphics/RectF;->bottom:F
    invoke-direct { v13, v3, v6, v7, v8 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 694
    iget-object v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    const/4 v14, 0
    move-object/from16 v17, v3
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 697
    new-instance v13, Landroid/graphics/RectF;
    iget v3, v4, Landroid/graphics/RectF;->left:F
    iget v6, v4, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v6, v1
    iget v7, v4, Landroid/graphics/RectF;->left:F
    add-float/2addr v7, v1
    iget v1, v4, Landroid/graphics/RectF;->bottom:F
    invoke-direct { v13, v3, v6, v7, v1 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 699
    iget-object v1, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    const/high16 v14, 17076
    move-object/from16 v17, v1
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  :L0
  .line 702
    iget v1, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    sub-float/2addr v1, v3
    cmpl-float v1, v1, v5
    if-lez v1, :L1
  .line 706
    iget v1, v4, Landroid/graphics/RectF;->left:F
    sub-float/2addr v1, v2
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    add-float v13, v1, v3
    iget v14, v4, Landroid/graphics/RectF;->top:F
    iget v1, v4, Landroid/graphics/RectF;->left:F
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    add-float v15, v1, v3
    iget v1, v4, Landroid/graphics/RectF;->top:F
    iget-object v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    move-object/from16 v12, p1
    move/from16 v16, v1
    move-object/from16 v17, v3
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 707
    iget v13, v4, Landroid/graphics/RectF;->left:F
    iget v1, v4, Landroid/graphics/RectF;->top:F
    sub-float/2addr v1, v2
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    add-float v14, v1, v3
    iget v15, v4, Landroid/graphics/RectF;->left:F
    iget v1, v4, Landroid/graphics/RectF;->top:F
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    add-float v16, v1, v3
    iget-object v1, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    move-object/from16 v17, v1
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 710
    iget v1, v4, Landroid/graphics/RectF;->right:F
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    sub-float v13, v1, v3
    iget v14, v4, Landroid/graphics/RectF;->top:F
    iget v1, v4, Landroid/graphics/RectF;->right:F
    add-float/2addr v1, v2
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    sub-float v15, v1, v3
    iget v1, v4, Landroid/graphics/RectF;->top:F
    iget-object v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    move/from16 v16, v1
    move-object/from16 v17, v3
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 711
    iget v13, v4, Landroid/graphics/RectF;->right:F
    iget v1, v4, Landroid/graphics/RectF;->top:F
    sub-float/2addr v1, v2
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    add-float v14, v1, v3
    iget v15, v4, Landroid/graphics/RectF;->right:F
    iget v1, v4, Landroid/graphics/RectF;->top:F
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    add-float v16, v1, v3
    iget-object v1, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    move-object/from16 v17, v1
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 714
    iget v1, v4, Landroid/graphics/RectF;->right:F
    add-float/2addr v1, v2
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    sub-float v13, v1, v3
    iget v14, v4, Landroid/graphics/RectF;->bottom:F
    iget v1, v4, Landroid/graphics/RectF;->right:F
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    sub-float v15, v1, v3
    iget v1, v4, Landroid/graphics/RectF;->bottom:F
    iget-object v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    move/from16 v16, v1
    move-object/from16 v17, v3
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 715
    iget v13, v4, Landroid/graphics/RectF;->right:F
    iget v1, v4, Landroid/graphics/RectF;->bottom:F
    add-float/2addr v1, v2
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    sub-float v14, v1, v3
    iget v15, v4, Landroid/graphics/RectF;->right:F
    iget v1, v4, Landroid/graphics/RectF;->bottom:F
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    sub-float v16, v1, v3
    iget-object v1, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    move-object/from16 v17, v1
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 718
    iget v1, v4, Landroid/graphics/RectF;->left:F
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    add-float v13, v1, v3
    iget v14, v4, Landroid/graphics/RectF;->bottom:F
    iget v1, v4, Landroid/graphics/RectF;->left:F
    sub-float/2addr v1, v2
    iget v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    add-float v15, v1, v3
    iget v1, v4, Landroid/graphics/RectF;->bottom:F
    iget-object v3, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    move/from16 v16, v1
    move-object/from16 v17, v3
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 719
    iget v13, v4, Landroid/graphics/RectF;->left:F
    iget v1, v4, Landroid/graphics/RectF;->bottom:F
    add-float/2addr v1, v2
    iget v2, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    sub-float v14, v1, v2
    iget v15, v4, Landroid/graphics/RectF;->left:F
    iget v1, v4, Landroid/graphics/RectF;->bottom:F
    iget v2, v0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    sub-float v16, v1, v2
    iget-object v1, v0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    move-object/from16 v17, v1
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  :L1
    return-void
.end method

.method private drawGridScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .registers 12
  .line 787
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridStrokeWidth:F
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 788
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 791
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridHeight:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L0
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    iget v1, p2, Landroid/graphics/RectF;->top:F
    sub-float/2addr v0, v1
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridHeight:F
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  .line 792
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    sub-float/2addr v0, v1
    goto :L1
  :L0
    iget v0, p2, Landroid/graphics/RectF;->top:F
  :L1
    move v3, v0
  .line 795
    new-instance v1, Landroid/graphics/LinearGradient;
  .line 796
    invoke-virtual { p2 }, Landroid/graphics/RectF;->centerX()F
    move-result v2
  .line 797
    invoke-virtual { p2 }, Landroid/graphics/RectF;->centerX()F
    move-result v4
    iget v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserColor:I
  .line 798
    invoke-static { v0 }, Lcom/king/view/viewfinderview/ViewfinderView;->shadeColor(I)I
    move-result v0
    iget v6, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserColor:I
    filled-new-array { v0, v6 }, [I
    move-result-object v6
    const/4 v7, 0
    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct/range { v1 .. v8 }, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V
  .line 802
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 804
    invoke-virtual { p2 }, Landroid/graphics/RectF;->width()F
    move-result v0
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridColumn:I
    int-to-float v1, v1
    div-float/2addr v0, v1
  .line 805
    new-instance v1, Landroid/graphics/Path;
    invoke-direct { v1 }, Landroid/graphics/Path;-><init>()V
    const/4 v2, 1
  :L2
  .line 808
    iget v4, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridColumn:I
    if-ge v2, v4, :L3
  .line 809
    iget v4, p2, Landroid/graphics/RectF;->left:F
    int-to-float v5, v2
    mul-float/2addr v5, v0
    add-float/2addr v4, v5
  .line 810
    invoke-virtual { v1, v4, v3 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 811
    iget v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    invoke-virtual { v1, v4, v5 }, Landroid/graphics/Path;->lineTo(FF)V
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
  .line 815
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    sub-float/2addr v2, v3
    div-float/2addr v2, v0
    float-to-double v2, v2
  .line 816
    invoke-static { v2, v3 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v2
    double-to-int v2, v2
  .line 817
    iget v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameLineStrokeWidth:F
    const/high16 v4, 16384
    div-float/2addr v3, v4
    const/4 v4, 0
  :L4
    if-gt v4, v2, :L5
  .line 819
    iget v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    int-to-float v6, v4
    mul-float/2addr v6, v0
    sub-float/2addr v5, v6
  .line 820
    iget v6, p2, Landroid/graphics/RectF;->left:F
    add-float/2addr v6, v3
    invoke-virtual { v1, v6, v5 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 821
    iget v6, p2, Landroid/graphics/RectF;->right:F
    sub-float/2addr v6, v3
    invoke-virtual { v1, v6, v5 }, Landroid/graphics/Path;->lineTo(FF)V
    add-int/lit8 v4, v4, 1
    goto :L4
  :L5
  .line 824
    iget-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, p2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    return-void
.end method

.method private drawImageScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .registers 6
  .line 728
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L0
  .line 729
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getWidth()I
    move-result p2
    iget-object v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    sub-int/2addr p2, v1
    int-to-float p2, p2
    const/high16 v1, 16384
    div-float/2addr p2, v1
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    iget-object v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, p2, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    return-void
  :L0
  .line 731
    invoke-direct { p0, p1, p2 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawLineScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    return-void
.end method

.method private drawLaserScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .registers 5
  .line 739
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserStyle:Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
    if-nez v0, :L0
    return-void
  :L0
  .line 742
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 743
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 744
    sget-object v0, Lcom/king/view/viewfinderview/ViewfinderView$2;->$SwitchMap$com$king$view$viewfinderview$ViewfinderView$LaserStyle:[I
    iget-object v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserStyle:Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
    invoke-virtual { v1 }, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L1
    goto :L4
  :L1
  .line 752
    invoke-direct { p0, p1, p2 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawImageScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    goto :L4
  :L2
  .line 749
    invoke-direct { p0, p1, p2 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawGridScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    goto :L4
  :L3
  .line 746
    invoke-direct { p0, p1, p2 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawLineScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  :L4
  .line 756
    iget p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerEnd:F
    cmpg-float v0, p1, v0
    if-gez v0, :L5
  .line 757
    iget p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserMovementSpeed:F
    add-float/2addr p1, p2
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    goto :L6
  :L5
  .line 759
    iget p1, p2, Landroid/graphics/RectF;->top:F
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
  :L6
  .line 762
    iget-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    return-void
.end method

.method private drawLineScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .registers 11
  .line 770
    new-instance v0, Landroid/graphics/LinearGradient;
  .line 771
    invoke-virtual { p2 }, Landroid/graphics/RectF;->centerX()F
    move-result v1
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
  .line 772
    invoke-virtual { p2 }, Landroid/graphics/RectF;->centerX()F
    move-result v3
    iget v4, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    iget v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserLineHeight:F
    add-float/2addr v4, v5
    iget v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserColor:I
  .line 773
    invoke-static { v5 }, Lcom/king/view/viewfinderview/ViewfinderView;->shadeColor(I)I
    move-result v5
    iget v6, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserColor:I
    filled-new-array { v5, v6 }, [I
    move-result-object v5
    const/4 v6, 0
    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct/range { v0 .. v7 }, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V
  .line 777
    iget-object v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 779
    new-instance v0, Landroid/graphics/RectF;
    iget v1, p2, Landroid/graphics/RectF;->left:F
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    add-float/2addr v1, v2
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    iget p2, p2, Landroid/graphics/RectF;->right:F
    iget v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    sub-float/2addr p2, v3
    iget v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    iget v4, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserLineHeight:F
    add-float/2addr v3, v4
    invoke-direct { v0, v1, v2, p2, v3 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 780
    iget-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, p2 }, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    return-void
.end method

.method private drawMask(Landroid/graphics/Canvas;II)V
  .registers 12
  .line 877
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->maskColor:I
    if-eqz v0, :L0
  .line 878
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 879
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->maskColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
    int-to-float v5, p2
    int-to-float v6, p3
  .line 880
    iget-object v7, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    const/4 v3, 0
    const/4 v4, 0
    move-object v2, p1
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L0
    return-void
.end method

.method private drawResultPoint(Landroid/graphics/Canvas;Landroid/graphics/Point;F)V
  .registers 8
  .line 933
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L1
  .line 934
    iget v0, p2, Landroid/graphics/Point;->x:I
    int-to-float v0, v0
    iget-object v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    sub-float/2addr v0, v1
  .line 935
    iget v1, p2, Landroid/graphics/Point;->y:I
    int-to-float v1, v1
    iget-object v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v3, v2
    sub-float/2addr v1, v3
  .line 936
    iget-boolean v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isPointAnimation:Z
    if-eqz v3, :L0
  .line 937
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    int-to-float v0, v0
    mul-float/2addr v0, p3
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
  .line 938
    iget-object v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v1, p3
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result p3
  .line 939
    iget v1, p2, Landroid/graphics/Point;->x:I
    int-to-float v3, v0
    div-float/2addr v3, v2
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    sub-int/2addr v1, v3
  .line 940
    iget p2, p2, Landroid/graphics/Point;->y:I
    int-to-float v3, p3
    div-float/2addr v3, v2
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v2
    sub-int/2addr p2, v2
  .line 941
    new-instance v2, Landroid/graphics/Rect;
    add-int/2addr v0, v1
    add-int/2addr p3, p2
    invoke-direct { v2, v1, p2, v0, p3 }, Landroid/graphics/Rect;-><init>(IIII)V
  .line 942
    iget-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
    const/4 p3, 0
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, p2, p3, v2, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    return-void
  :L0
  .line 944
    iget-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
    iget-object p3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, p2, v0, v1, p3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    return-void
  :L1
  .line 947
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointStrokeColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 948
    iget v0, p2, Landroid/graphics/Point;->x:I
    int-to-float v0, v0
    iget v1, p2, Landroid/graphics/Point;->y:I
    int-to-float v1, v1
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointStrokeRadius:F
    mul-float/2addr v2, p3
    iget-object v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 950
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 951
    iget v0, p2, Landroid/graphics/Point;->x:I
    int-to-float v0, v0
    iget p2, p2, Landroid/graphics/Point;->y:I
    int-to-float p2, p2
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRadius:F
    mul-float/2addr v1, p3
    iget-object p3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, p2, v1, p3 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    return-void
.end method

.method private drawResultPoints(Landroid/graphics/Canvas;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/Canvas;",
      "Ljava/util/List<",
      "Landroid/graphics/Point;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 888
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 889
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    if-eqz p2, :L1
  .line 891
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Point;
  .line 892
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->currentZoomRatio:F
    invoke-direct { p0, p1, v0, v1 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawResultPoint(Landroid/graphics/Canvas;Landroid/graphics/Point;F)V
    goto :L0
  :L1
    return-void
.end method

.method private drawTextInfo(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .catchall { :L0 .. :L3 } :L4
  .registers 13
  .line 645
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelText:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L5
  .line 646
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->textPaint:Landroid/text/TextPaint;
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextColor:I
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setColor(I)V
  .line 647
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->textPaint:Landroid/text/TextPaint;
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextSize:F
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setTextSize(F)V
  .line 648
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->textPaint:Landroid/text/TextPaint;
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 650
    new-instance v2, Landroid/text/StaticLayout;
    iget-object v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelText:Ljava/lang/String;
    iget-object v4, p0, Lcom/king/view/viewfinderview/ViewfinderView;->textPaint:Landroid/text/TextPaint;
    iget v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextWidth:I
    sget-object v6, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;
    const/4 v8, 0
    const/4 v9, 1
    const v7, 1067030938
    invoke-direct/range { v2 .. v9 }, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V
  .line 652
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  :L0
  .line 654
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextLocation:Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;
    sget-object v3, Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;->BOTTOM:Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;
    if-ne v0, v3, :L1
  .line 655
    invoke-virtual { p2 }, Landroid/graphics/RectF;->centerX()F
    move-result v0
    iget p2, p2, Landroid/graphics/RectF;->bottom:F
    iget v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextPadding:F
    add-float/2addr p2, v3
    invoke-virtual { p1, v0, p2 }, Landroid/graphics/Canvas;->translate(FF)V
    goto :L2
  :L1
  .line 657
    invoke-virtual { p2 }, Landroid/graphics/RectF;->centerX()F
    move-result v0
    iget p2, p2, Landroid/graphics/RectF;->top:F
    iget v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextPadding:F
    sub-float/2addr p2, v3
    invoke-virtual { v2 }, Landroid/text/StaticLayout;->getHeight()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr p2, v3
    invoke-virtual { p1, v0, p2 }, Landroid/graphics/Canvas;->translate(FF)V
  :L2
  .line 659
    invoke-virtual { v2, p1 }, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V
  :L3
  .line 661
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
    return-void
  :L4
    move-exception v0
    move-object p2, v0
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 662
    throw p2
  :L5
    return-void
.end method

.method private getBitmapFormDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
  .registers 7
  .line 517
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getOpacity()I
    move-result v2
    const/4 v3, -1
    if-eq v2, v3, :L0
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    goto :L1
  :L0
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
  :L1
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 518
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 519
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    const/4 v4, 0
    invoke-virtual { p1, v4, v4, v2, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 520
    invoke-virtual { p1, v1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    return-object v0
.end method

.method private getColor(Landroid/content/Context;I)I
  .registers 3
  .line 507
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getColor(I)I
    move-result p1
    return p1
.end method

.method private getDistance(FFFF)F
  .registers 9
    sub-float/2addr p1, p3
    float-to-double v0, p1
    const-wide/high16 v2, 16384
  .line 984
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    sub-float/2addr p2, p4
    float-to-double p1, p2
    invoke-static { p1, p2, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide p1
    add-double/2addr v0, p1
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide p1
    double-to-float p1, p1
    return p1
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 12
  .line 414
    sget-object v0, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 415
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 417
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvViewfinderStyle:I
    const/4 v2, 0
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->viewfinderStyle:I
  .line 418
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvMaskColor:I
    sget v3, Lcom/king/view/viewfinderview/R$color;->viewfinder_mask:I
    invoke-direct { p0, p1, v3 }, Lcom/king/view/viewfinderview/ViewfinderView;->getColor(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual { p2, v1, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->maskColor:I
  .line 420
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameColor:I
    sget v3, Lcom/king/view/viewfinderview/R$color;->viewfinder_frame:I
    invoke-direct { p0, p1, v3 }, Lcom/king/view/viewfinderview/ViewfinderView;->getColor(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual { p2, v1, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameColor:I
  .line 421
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameWidth:I
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameWidth:I
  .line 422
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameHeight:I
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameHeight:I
  .line 423
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameRatio:I
    const/high16 v3, 16160
    invoke-virtual { p2, v1, v3 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameRatio:F
  .line 424
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameLineStrokeWidth:I
    const/4 v4, 1
    const/high16 v5, 16256
    invoke-static { v4, v5, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v6
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameLineStrokeWidth:F
  .line 425
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFramePaddingLeft:I
    const/4 v6, 0
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingLeft:F
  .line 426
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFramePaddingTop:I
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingTop:F
  .line 427
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFramePaddingRight:I
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingRight:F
  .line 428
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFramePaddingBottom:I
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingBottom:F
  .line 429
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameGravity:I
    sget-object v7, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->CENTER:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    invoke-static { v7 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->access$000(Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;)I
    move-result v7
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    invoke-static { v1 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->access$100(I)Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    move-result-object v1
    iput-object v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameGravity:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
  .line 430
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameCornerColor:I
    sget v7, Lcom/king/view/viewfinderview/R$color;->viewfinder_corner:I
    invoke-direct { p0, p1, v7 }, Lcom/king/view/viewfinderview/ViewfinderView;->getColor(Landroid/content/Context;I)I
    move-result v7
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerColor:I
  .line 431
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameCornerSize:I
    const/high16 v7, 16768
    invoke-static { v4, v7, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v7
    invoke-virtual { p2, v1, v7 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
  .line 432
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameCornerStrokeWidth:I
    const/high16 v7, 16512
    invoke-static { v4, v7, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v8
    invoke-virtual { p2, v1, v8 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerStrokeWidth:F
  .line 433
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameCornerRadius:I
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
  .line 434
    sget v1, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFrameDrawable:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 436
    sget v6, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserLineHeight:I
    const/high16 v8, 16544
    invoke-static { v4, v8, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v8
    invoke-virtual { p2, v6, v8 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v6
    iput v6, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserLineHeight:F
  .line 437
    sget v6, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserMovementSpeed:I
    const/high16 v8, 16384
    invoke-static { v4, v8, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v8
    invoke-virtual { p2, v6, v8 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v6
    iput v6, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserMovementSpeed:F
  .line 438
    sget v6, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserAnimationInterval:I
    const/16 v8, 20
    invoke-virtual { p2, v6, v8 }, Landroid/content/res/TypedArray;->getInteger(II)I
    move-result v6
    iput v6, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserAnimationInterval:I
  .line 440
    sget v6, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserGridColumn:I
    invoke-virtual { p2, v6, v8 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v6
    iput v6, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridColumn:I
  .line 441
    sget v6, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserGridHeight:I
    const/high16 v8, 16928
    invoke-static { v4, v8, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v8
    invoke-virtual { p2, v6, v8 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v6
    iput v6, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridHeight:F
  .line 442
    sget v6, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserGridStrokeWidth:I
    invoke-static { v4, v5, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v5
    invoke-virtual { p2, v6, v5 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v5
    iput v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridStrokeWidth:F
  .line 444
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserColor:I
    sget v6, Lcom/king/view/viewfinderview/R$color;->viewfinder_laser:I
    invoke-direct { p0, p1, v6 }, Lcom/king/view/viewfinderview/ViewfinderView;->getColor(Landroid/content/Context;I)I
    move-result v6
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v5
    iput v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserColor:I
  .line 445
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserStyle:I
    sget-object v6, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->LINE:Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
    invoke-static { v6 }, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->access$200(Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;)I
    move-result v6
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v5
    invoke-static { v5 }, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->access$300(I)Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
    move-result-object v5
    iput-object v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserStyle:Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
  .line 446
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserDrawableRatio:I
    invoke-virtual { p2, v5, v3 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result v3
    iput v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmapRatio:F
  .line 447
    sget v3, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLaserDrawable:I
    invoke-virtual { p2, v3 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v3
  .line 449
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLabelText:I
    invoke-virtual { p2, v5 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v5
    iput-object v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelText:Ljava/lang/String;
  .line 450
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLabelTextColor:I
    sget v6, Lcom/king/view/viewfinderview/R$color;->viewfinder_label_text:I
    invoke-direct { p0, p1, v6 }, Lcom/king/view/viewfinderview/ViewfinderView;->getColor(Landroid/content/Context;I)I
    move-result v6
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v5
    iput v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextColor:I
  .line 451
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLabelTextSize:I
    const/4 v6, 2
    const/high16 v8, 16736
    invoke-static { v6, v8, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v6
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v5
    iput v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextSize:F
  .line 452
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLabelTextPadding:I
    const/high16 v6, 16832
    invoke-static { v4, v6, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v6
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v5
    iput v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextPadding:F
  .line 453
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLabelTextWidth:I
    invoke-virtual { p2, v5, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v5
    iput v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextWidth:I
  .line 454
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvLabelTextLocation:I
    invoke-virtual { p2, v5, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v5
    invoke-static { v5 }, Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;->access$400(I)Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;
    move-result-object v5
    iput-object v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextLocation:Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;
  .line 456
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvPointColor:I
    sget v6, Lcom/king/view/viewfinderview/R$color;->viewfinder_point:I
    invoke-direct { p0, p1, v6 }, Lcom/king/view/viewfinderview/ViewfinderView;->getColor(Landroid/content/Context;I)I
    move-result v6
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v5
    iput v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointColor:I
  .line 457
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvPointStrokeColor:I
    sget v6, Lcom/king/view/viewfinderview/R$color;->viewfinder_point_stroke:I
    invoke-direct { p0, p1, v6 }, Lcom/king/view/viewfinderview/ViewfinderView;->getColor(Landroid/content/Context;I)I
    move-result v6
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v5
    iput v5, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointStrokeColor:I
  .line 458
    sget v5, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvPointRadius:I
    const/high16 v6, 16752
    invoke-static { v4, v6, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v0
    invoke-virtual { p2, v5, v0 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRadius:F
  .line 459
    sget v0, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvPointStrokeRatio:I
    const v5, 1067030938
    invoke-virtual { p2, v0, v5 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result v0
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointStrokeRatio:F
  .line 460
    sget v0, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvPointDrawable:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 462
    sget v6, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvPointAnimation:I
    invoke-virtual { p2, v6, v4 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v6
    iput-boolean v6, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isPointAnimation:Z
  .line 463
    sget v6, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvPointAnimationInterval:I
    const/16 v8, 3000
    invoke-virtual { p2, v6, v8 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v6
    iput v6, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointAnimationInterval:I
  .line 464
    sget v6, Lcom/king/view/viewfinderview/R$styleable;->ViewfinderView_vvFullRefresh:I
    invoke-virtual { p2, v6, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v2
    iput-boolean v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->fullRefresh:Z
  .line 466
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
    if-eqz v1, :L0
  .line 469
    invoke-direct { p0, v1 }, Lcom/king/view/viewfinderview/ViewfinderView;->getBitmapFormDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    move-result-object p2
    iput-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameBitmap:Landroid/graphics/Bitmap;
  :L0
    if-eqz v3, :L1
  .line 473
    invoke-direct { p0, v3 }, Lcom/king/view/viewfinderview/ViewfinderView;->getBitmapFormDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    move-result-object p2
    iput-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmap:Landroid/graphics/Bitmap;
  :L1
    if-eqz v0, :L2
  .line 477
    invoke-direct { p0, v0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getBitmapFormDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    move-result-object p2
    iput-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
  .line 478
    invoke-virtual { p2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p2
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    add-int/2addr p2, v0
    int-to-float p2, p2
    div-float/2addr p2, v7
    mul-float/2addr p2, v5
    iput p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRangeRadius:F
    goto :L3
  :L2
  .line 480
    iget p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRadius:F
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointStrokeRatio:F
    mul-float/2addr p2, v0
    iput p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointStrokeRadius:F
    mul-float/2addr p2, v5
  .line 481
    iput p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRangeRadius:F
  :L3
  .line 484
    new-instance p2, Landroid/graphics/Paint;
    invoke-direct { p2, v4 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->paint:Landroid/graphics/Paint;
  .line 485
    invoke-virtual { p2, v4 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 486
    new-instance p2, Landroid/text/TextPaint;
    invoke-direct { p2, v4 }, Landroid/text/TextPaint;-><init>(I)V
    iput-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->textPaint:Landroid/text/TextPaint;
  .line 487
    invoke-virtual { p2, v4 }, Landroid/text/TextPaint;->setAntiAlias(Z)V
  .line 489
    new-instance p2, Landroid/view/GestureDetector;
    new-instance v0, Lcom/king/view/viewfinderview/ViewfinderView$1;
    invoke-direct { v0, p0 }, Lcom/king/view/viewfinderview/ViewfinderView$1;-><init>(Lcom/king/view/viewfinderview/ViewfinderView;)V
    invoke-direct { p2, p1, v0 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    iput-object p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->gestureDetector:Landroid/view/GestureDetector;
    return-void
.end method

.method private initFrame(II)V
  .registers 7
  .line 548
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(II)I
    move-result v0
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->minDimension:I
    int-to-float v1, v0
  .line 549
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameRatio:F
    mul-float/2addr v1, v2
    float-to-int v1, v1
  .line 551
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmapWidth:F
    const/4 v3, 0
    cmpg-float v2, v2, v3
    if-gtz v2, :L0
    int-to-float v0, v0
  .line 552
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmapRatio:F
    mul-float/2addr v0, v2
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmapWidth:F
  .line 553
    invoke-direct { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->scaleLaserBitmap()V
  :L0
  .line 556
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameWidth:I
    if-lez v0, :L1
    if-le v0, p1, :L2
  :L1
  .line 557
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameWidth:I
  :L2
  .line 560
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameHeight:I
    if-lez v0, :L3
    if-le v0, p2, :L4
  :L3
  .line 561
    iput v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameHeight:I
  :L4
  .line 564
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextWidth:I
    if-gtz v0, :L5
  .line 565
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getPaddingLeft()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextWidth:I
  :L5
  .line 568
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameWidth:I
    sub-int v0, p1, v0
    int-to-float v0, v0
    const/high16 v1, 16384
    div-float/2addr v0, v1
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingLeft:F
    add-float/2addr v0, v2
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingRight:F
    sub-float/2addr v0, v2
  .line 569
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameHeight:I
    sub-int v2, p2, v2
    int-to-float v2, v2
    div-float/2addr v2, v1
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingTop:F
    add-float/2addr v2, v1
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingBottom:F
    sub-float/2addr v2, v1
  .line 570
    sget-object v1, Lcom/king/view/viewfinderview/ViewfinderView$2;->$SwitchMap$com$king$view$viewfinderview$ViewfinderView$FrameGravity:[I
    iget-object v3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameGravity:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    invoke-virtual { v3 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->ordinal()I
    move-result v3
    aget v1, v1, v3
    const/4 v3, 1
    if-eq v1, v3, :L9
    const/4 v3, 2
    if-eq v1, v3, :L8
    const/4 v3, 3
    if-eq v1, v3, :L7
    const/4 p1, 4
    if-eq v1, p1, :L6
    goto :L10
  :L6
  .line 581
    iget p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameHeight:I
    sub-int/2addr p2, p1
    int-to-float p1, p2
    iget p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingBottom:F
    add-float v2, p1, p2
    goto :L10
  :L7
  .line 578
    iget p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameWidth:I
    sub-int/2addr p1, p2
    int-to-float p1, p1
    iget p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingRight:F
    add-float v0, p1, p2
    goto :L10
  :L8
  .line 575
    iget v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingTop:F
    goto :L10
  :L9
  .line 572
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingLeft:F
  :L10
  .line 585
    new-instance p1, Landroid/graphics/RectF;
    iget p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameWidth:I
    int-to-float p2, p2
    add-float/2addr p2, v0
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameHeight:I
    int-to-float v1, v1
    add-float/2addr v1, v2
    invoke-direct { p1, v0, v2, p2, v1 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    return-void
.end method

.method private scaleLaserBitmap()V
  .registers 10
  .line 534
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L0
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmapWidth:F
    const/4 v2, 0
    cmpl-float v2, v1, v2
    if-lez v2, :L0
  .line 535
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v1, v0
  .line 536
    new-instance v7, Landroid/graphics/Matrix;
    invoke-direct { v7 }, Landroid/graphics/Matrix;-><init>()V
  .line 537
    invoke-virtual { v7, v1, v1 }, Landroid/graphics/Matrix;->postScale(FF)Z
  .line 538
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v5
  .line 539
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v6
  .line 540
    iget-object v2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmap:Landroid/graphics/Bitmap;
    const/4 v4, 0
    const/4 v8, 1
    const/4 v3, 0
    invoke-static/range { v2 .. v8 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmap:Landroid/graphics/Bitmap;
  :L0
    return-void
.end method

.method private static shadeColor(I)I
  .registers 2
    const v0, 16777215
    and-int/2addr p0, v0
    const/high16 v0, 256
    or-int/2addr p0, v0
    return p0
.end method

.method public isShowPoints()Z
  .registers 2
  .line 993
    iget-boolean v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isShowPoints:Z
    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
  .registers 9
  .line 590
    iget-boolean v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isShowPoints:Z
    if-eqz v0, :L0
  .line 592
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getHeight()I
    move-result v1
    invoke-direct { p0, p1, v0, v1 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawMask(Landroid/graphics/Canvas;II)V
  .line 593
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointList:Ljava/util/List;
    invoke-direct { p0, p1, v0 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawResultPoints(Landroid/graphics/Canvas;Ljava/util/List;)V
  .line 594
    iget-boolean p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isPointAnimation:Z
    if-eqz p1, :L1
  .line 596
    invoke-direct { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->calcPointZoomAnimation()V
    return-void
  :L0
  .line 601
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    if-nez v0, :L2
  :L1
    move-object v1, p0
    goto :L6
  :L2
  .line 605
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
    const/4 v2, 0
    cmpl-float v1, v1, v2
    if-nez v1, :L3
  .line 606
    iget v0, v0, Landroid/graphics/RectF;->top:F
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerStart:F
  :L3
  .line 609
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->bottom:F
    iget v1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserLineHeight:F
    sub-float/2addr v0, v1
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->scannerEnd:F
  .line 612
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->viewfinderStyle:I
    if-nez v0, :L5
  .line 614
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getHeight()I
    move-result v2
    invoke-direct { p0, p1, v0, v1, v2 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawExterior(Landroid/graphics/Canvas;Landroid/graphics/RectF;II)V
  .line 616
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    invoke-direct { p0, p1, v0 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawLaserScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .line 618
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    invoke-direct { p0, p1, v0 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawFrame(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .line 620
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    invoke-direct { p0, p1, v0 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawTextInfo(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .line 622
    iget-boolean p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->fullRefresh:Z
    if-eqz p1, :L4
  .line 624
    iget p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserAnimationInterval:I
    int-to-long v0, p1
    invoke-virtual { p0, v0, v1 }, Lcom/king/view/viewfinderview/ViewfinderView;->postInvalidateDelayed(J)V
    return-void
  :L4
  .line 627
    iget p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserAnimationInterval:I
    int-to-long v1, p1
    iget-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    iget p1, p1, Landroid/graphics/RectF;->left:F
    float-to-int v3, p1
    iget-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    iget p1, p1, Landroid/graphics/RectF;->top:F
    float-to-int v4, p1
    iget-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    iget p1, p1, Landroid/graphics/RectF;->right:F
    float-to-int v5, p1
    iget-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    iget p1, p1, Landroid/graphics/RectF;->bottom:F
    float-to-int v6, p1
    move-object v0, p0
    invoke-virtual/range { v0 .. v6 }, Lcom/king/view/viewfinderview/ViewfinderView;->postInvalidateDelayed(JIIII)V
    move-object v1, v0
    return-void
  :L5
    move-object v1, p0
    const/4 v2, 1
    if-ne v0, v2, :L6
  .line 632
    iget-object v0, v1, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    invoke-direct { p0, p1, v0 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawLaserScanner(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .line 634
    iget-object v0, v1, Lcom/king/view/viewfinderview/ViewfinderView;->frame:Landroid/graphics/RectF;
    invoke-direct { p0, p1, v0 }, Lcom/king/view/viewfinderview/ViewfinderView;->drawTextInfo(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
  .line 636
    iget p1, v1, Lcom/king/view/viewfinderview/ViewfinderView;->laserAnimationInterval:I
    int-to-long v2, p1
    invoke-virtual { p0, v2, v3 }, Lcom/king/view/viewfinderview/ViewfinderView;->postInvalidateDelayed(J)V
  :L6
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 526
    invoke-super/range { p0 .. p5 }, Landroid/view/View;->onLayout(ZIIII)V
    move-object p1, p0
  .line 527
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getWidth()I
    move-result p2
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getHeight()I
    move-result p3
    invoke-direct { p0, p2, p3 }, Lcom/king/view/viewfinderview/ViewfinderView;->initFrame(II)V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .line 959
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->gestureDetector:Landroid/view/GestureDetector;
    invoke-virtual { v0, p1 }, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 960
    iget-boolean v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isShowPoints:Z
    if-nez v0, :L1
    invoke-super { p0, p1 }, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    return p1
  :L1
    const/4 p1, 1
    return p1
.end method

.method public setFrameBitmap(Landroid/graphics/Bitmap;)V
  .registers 2
  .line 1254
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameBitmap:Landroid/graphics/Bitmap;
    return-void
.end method

.method public setFrameColor(I)V
  .registers 2
  .line 1033
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameColor:I
    return-void
.end method

.method public setFrameCornerColor(I)V
  .registers 2
  .line 1051
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerColor:I
    return-void
.end method

.method public setFrameCornerRadius(I)V
  .registers 2
    int-to-float p1, p1
  .line 1198
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    return-void
.end method

.method public setFrameCornerRadius(II)V
  .registers 4
    int-to-float p1, p1
  .line 1208
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    invoke-static { p2, p1, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p1
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerRadius:F
    return-void
.end method

.method public setFrameCornerSize(I)V
  .registers 2
    int-to-float p1, p1
  .line 1179
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    return-void
.end method

.method public setFrameCornerSize(II)V
  .registers 4
    int-to-float p1, p1
  .line 1189
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    invoke-static { p2, p1, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p1
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerSize:F
    return-void
.end method

.method public setFrameCornerStrokeWidth(I)V
  .registers 2
    int-to-float p1, p1
  .line 1170
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameCornerStrokeWidth:F
    return-void
.end method

.method public setFrameDrawable(I)V
  .registers 3
  .line 1245
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/king/view/viewfinderview/ViewfinderView;->setFrameBitmap(Landroid/graphics/Bitmap;)V
    return-void
.end method

.method public setFrameGravity(Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;)V
  .registers 2
  .line 1443
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameGravity:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    return-void
.end method

.method public setFrameHeight(I)V
  .registers 2
  .line 1374
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameHeight:I
    return-void
.end method

.method public setFrameLineStrokeWidth(I)V
  .registers 2
    int-to-float p1, p1
  .line 1236
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameLineStrokeWidth:F
    return-void
.end method

.method public setFramePadding(FFFF)V
  .registers 5
  .line 1422
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingLeft:F
  .line 1423
    iput p2, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingTop:F
  .line 1424
    iput p3, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingRight:F
  .line 1425
    iput p4, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingBottom:F
    return-void
.end method

.method public setFramePaddingBottom(F)V
  .registers 2
  .line 1434
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingBottom:F
    return-void
.end method

.method public setFramePaddingLeft(F)V
  .registers 2
  .line 1392
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingLeft:F
    return-void
.end method

.method public setFramePaddingRight(F)V
  .registers 2
  .line 1410
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingRight:F
    return-void
.end method

.method public setFramePaddingTop(F)V
  .registers 2
  .line 1401
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->framePaddingTop:F
    return-void
.end method

.method public setFrameRatio(F)V
  .registers 2
  .line 1383
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameRatio:F
    return-void
.end method

.method public setFrameWidth(I)V
  .registers 2
  .line 1365
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->frameWidth:I
    return-void
.end method

.method public setFullRefresh(Z)V
  .registers 2
  .line 1516
    iput-boolean p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->fullRefresh:Z
    return-void
.end method

.method public setLabelText(Ljava/lang/String;)V
  .registers 2
  .line 1097
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelText:Ljava/lang/String;
    return-void
.end method

.method public setLabelTextColor(I)V
  .registers 2
  .line 1106
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextColor:I
    return-void
.end method

.method public setLabelTextColorResource(I)V
  .registers 3
  .line 1115
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0, p1 }, Lcom/king/view/viewfinderview/ViewfinderView;->getColor(Landroid/content/Context;I)I
    move-result p1
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextColor:I
    return-void
.end method

.method public setLabelTextLocation(Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;)V
  .registers 2
  .line 1088
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextLocation:Lcom/king/view/viewfinderview/ViewfinderView$TextLocation;
    return-void
.end method

.method public setLabelTextPadding(F)V
  .registers 2
  .line 1060
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextPadding:F
    return-void
.end method

.method public setLabelTextPadding(FI)V
  .registers 4
  .line 1070
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    invoke-static { p2, p1, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p1
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextPadding:F
    return-void
.end method

.method public setLabelTextSize(F)V
  .registers 2
  .line 1124
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextSize:F
    return-void
.end method

.method public setLabelTextSize(FI)V
  .registers 4
  .line 1134
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    invoke-static { p2, p1, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p1
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextSize:F
    return-void
.end method

.method public setLabelTextWidth(I)V
  .registers 2
  .line 1079
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->labelTextWidth:I
    return-void
.end method

.method public setLaserAnimationInterval(I)V
  .registers 2
  .line 1263
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserAnimationInterval:I
    return-void
.end method

.method public setLaserBitmap(Landroid/graphics/Bitmap;)V
  .registers 2
  .line 1318
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmap:Landroid/graphics/Bitmap;
  .line 1319
    invoke-direct { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->scaleLaserBitmap()V
    return-void
.end method

.method public setLaserBitmapRatio(F)V
  .registers 3
  .line 1490
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmapRatio:F
  .line 1491
    iget v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->minDimension:I
    if-lez v0, :L0
    int-to-float v0, v0
    mul-float/2addr v0, p1
  .line 1492
    iput v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmapWidth:F
  .line 1493
    invoke-direct { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->scaleLaserBitmap()V
  :L0
    return-void
.end method

.method public setLaserBitmapWidth(F)V
  .registers 2
  .line 1503
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserBitmapWidth:F
  .line 1504
    invoke-direct { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->scaleLaserBitmap()V
    return-void
.end method

.method public setLaserColor(I)V
  .registers 2
  .line 1042
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserColor:I
    return-void
.end method

.method public setLaserDrawable(I)V
  .registers 3
  .line 1309
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/king/view/viewfinderview/ViewfinderView;->setLaserBitmap(Landroid/graphics/Bitmap;)V
    return-void
.end method

.method public setLaserGridColumn(I)V
  .registers 2
  .line 1152
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridColumn:I
    return-void
.end method

.method public setLaserGridHeight(I)V
  .registers 2
    int-to-float p1, p1
  .line 1161
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserGridHeight:F
    return-void
.end method

.method public setLaserLineHeight(I)V
  .registers 2
    int-to-float p1, p1
  .line 1227
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserLineHeight:F
    return-void
.end method

.method public setLaserMovementSpeed(I)V
  .registers 2
    int-to-float p1, p1
  .line 1218
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserMovementSpeed:F
    return-void
.end method

.method public setLaserStyle(Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;)V
  .registers 2
  .line 1143
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->laserStyle:Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
    return-void
.end method

.method public setMaskColor(I)V
  .registers 2
  .line 1024
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->maskColor:I
    return-void
.end method

.method public setOnItemClickListener(Lcom/king/view/viewfinderview/ViewfinderView$OnItemClickListener;)V
  .registers 2
  .line 1525
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->onItemClickListener:Lcom/king/view/viewfinderview/ViewfinderView$OnItemClickListener;
    return-void
.end method

.method public setPointAnimation(Z)V
  .registers 2
  .line 1452
    iput-boolean p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isPointAnimation:Z
    return-void
.end method

.method public setPointAnimationInterval(I)V
  .registers 2
  .line 1347
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointAnimationInterval:I
    return-void
.end method

.method public setPointBitmap(Landroid/graphics/Bitmap;)V
  .registers 3
  .line 1337
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
  .line 1338
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p1
    iget-object v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    add-int/2addr p1, v0
    int-to-float p1, p1
    const/high16 v0, 16512
    div-float/2addr p1, v0
    const v0, 1067030938
    mul-float/2addr p1, v0
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRangeRadius:F
    return-void
.end method

.method public setPointColor(I)V
  .registers 2
  .line 1272
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointColor:I
    return-void
.end method

.method public setPointDrawable(I)V
  .registers 3
  .line 1328
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/king/view/viewfinderview/ViewfinderView;->setPointBitmap(Landroid/graphics/Bitmap;)V
    return-void
.end method

.method public setPointRadius(F)V
  .registers 2
  .line 1290
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRadius:F
    return-void
.end method

.method public setPointRadius(FI)V
  .registers 4
  .line 1300
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    invoke-static { p2, p1, v0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p1
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRadius:F
    return-void
.end method

.method public setPointRangeRadius(F)V
  .registers 2
  .line 1481
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointRangeRadius:F
    return-void
.end method

.method public setPointStrokeColor(I)V
  .registers 2
  .line 1281
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointStrokeColor:I
    return-void
.end method

.method public setPointStrokeRadius(F)V
  .registers 2
  .line 1461
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointStrokeRadius:F
    return-void
.end method

.method public setViewfinderStyle(I)V
  .registers 2
  .line 1356
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->viewfinderStyle:I
    return-void
.end method

.method public setZoomSpeed(F)V
  .registers 2
  .line 1470
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomSpeed:F
    return-void
.end method

.method public showResultPoints(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/graphics/Point;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 1010
    iput-object p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->pointList:Ljava/util/List;
    const/4 p1, 1
  .line 1011
    iput-boolean p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isShowPoints:Z
    const/4 p1, 0
  .line 1012
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->zoomCount:I
    const/4 p1, 0
  .line 1013
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->lastZoomRatio:F
    const/high16 p1, 16256
  .line 1014
    iput p1, p0, Lcom/king/view/viewfinderview/ViewfinderView;->currentZoomRatio:F
  .line 1015
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->invalidate()V
    return-void
.end method

.method public showScanner()V
  .registers 2
    const/4 v0, 0
  .line 1000
    iput-boolean v0, p0, Lcom/king/view/viewfinderview/ViewfinderView;->isShowPoints:Z
  .line 1001
    invoke-virtual { p0 }, Lcom/king/view/viewfinderview/ViewfinderView;->invalidate()V
    return-void
.end method
