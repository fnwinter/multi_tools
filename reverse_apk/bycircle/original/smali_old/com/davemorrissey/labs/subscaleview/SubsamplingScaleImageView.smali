.class public Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
.super Landroid/view/View;
.source "SubsamplingScaleImageView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$DefaultOnStateChangedListener;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$DefaultOnImageEventListener;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$DefaultOnAnimationEventListener;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;,
    Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TilesInitTask;
  }
.end annotation

.field public final static EASE_IN_OUT_QUAD:I = 2

.field public final static EASE_OUT_QUAD:I = 1

.field private final static MESSAGE_LONG_CLICK:I = 1

.field public final static ORIENTATION_0:I = 0

.field public final static ORIENTATION_180:I = 180

.field public final static ORIENTATION_270:I = 270

.field public final static ORIENTATION_90:I = 90

.field public final static ORIENTATION_USE_EXIF:I = -1

.field public final static ORIGIN_ANIM:I = 1

.field public final static ORIGIN_DOUBLE_TAP_ZOOM:I = 4

.field public final static ORIGIN_FLING:I = 3

.field public final static ORIGIN_TOUCH:I = 2

.field public final static PAN_LIMIT_CENTER:I = 3

.field public final static PAN_LIMIT_INSIDE:I = 1

.field public final static PAN_LIMIT_OUTSIDE:I = 2

.field public final static SCALE_TYPE_CENTER_CROP:I = 2

.field public final static SCALE_TYPE_CENTER_INSIDE:I = 1

.field public final static SCALE_TYPE_CUSTOM:I = 3

.field public final static SCALE_TYPE_START:I = 4

.field private final static TAG:Ljava/lang/String; = "SubsamplingScaleImageView"

.field public final static TILE_SIZE_AUTO:I = 2147483647

.field private final static VALID_EASING_STYLES:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final static VALID_ORIENTATIONS:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final static VALID_PAN_LIMITS:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final static VALID_SCALE_TYPES:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final static VALID_ZOOM_STYLES:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field public final static ZOOM_FOCUS_CENTER:I = 2

.field public final static ZOOM_FOCUS_CENTER_IMMEDIATE:I = 3

.field public final static ZOOM_FOCUS_FIXED:I = 1

.field private static preferredBitmapConfig:Landroid/graphics/Bitmap$Config;

.field private anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;

.field private bitmap:Landroid/graphics/Bitmap;

.field private bitmapDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory<",
      "+",
      "Lcom/davemorrissey/labs/subscaleview/decoder/ImageDecoder;",
      ">;"
    }
  .end annotation
.end field

.field private bitmapIsCached:Z

.field private bitmapIsPreview:Z

.field private bitmapPaint:Landroid/graphics/Paint;

.field private debug:Z

.field private debugLinePaint:Landroid/graphics/Paint;

.field private debugTextPaint:Landroid/graphics/Paint;

.field private decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;

.field private final decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;

.field private final density:F

.field private detector:Landroid/view/GestureDetector;

.field private doubleTapZoomDuration:I

.field private doubleTapZoomScale:F

.field private doubleTapZoomStyle:I

.field private final dstArray:[F

.field private eagerLoadingEnabled:Z

.field private executor:Ljava/util/concurrent/Executor;

.field private fullImageSampleSize:I

.field private final handler:Landroid/os/Handler;

.field private imageLoadedSent:Z

.field private isPanning:Z

.field private isQuickScaling:Z

.field private isZooming:Z

.field private matrix:Landroid/graphics/Matrix;

.field private maxScale:F

.field private maxTileHeight:I

.field private maxTileWidth:I

.field private maxTouchCount:I

.field private minScale:F

.field private minimumScaleType:I

.field private minimumTileDpi:I

.field private onImageEventListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;

.field private onLongClickListener:Landroid/view/View$OnLongClickListener;

.field private onStateChangedListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;

.field private orientation:I

.field private pRegion:Landroid/graphics/Rect;

.field private panEnabled:Z

.field private panLimit:I

.field private pendingScale:Ljava/lang/Float;

.field private quickScaleEnabled:Z

.field private quickScaleLastDistance:F

.field private quickScaleMoved:Z

.field private quickScaleSCenter:Landroid/graphics/PointF;

.field private final quickScaleThreshold:F

.field private quickScaleVLastPoint:Landroid/graphics/PointF;

.field private quickScaleVStart:Landroid/graphics/PointF;

.field private readySent:Z

.field private regionDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory<",
      "+",
      "Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;",
      ">;"
    }
  .end annotation
.end field

.field private sHeight:I

.field private sOrientation:I

.field private sPendingCenter:Landroid/graphics/PointF;

.field private sRect:Landroid/graphics/RectF;

.field private sRegion:Landroid/graphics/Rect;

.field private sRequestedCenter:Landroid/graphics/PointF;

.field private sWidth:I

.field private satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;

.field private scale:F

.field private scaleStart:F

.field private singleDetector:Landroid/view/GestureDetector;

.field private final srcArray:[F

.field private tileBgPaint:Landroid/graphics/Paint;

.field private tileMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/util/List<",
      "Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;",
      ">;>;"
    }
  .end annotation
.end field

.field private uri:Landroid/net/Uri;

.field private vCenterStart:Landroid/graphics/PointF;

.field private vDistStart:F

.field private vTranslate:Landroid/graphics/PointF;

.field private vTranslateBefore:Landroid/graphics/PointF;

.field private vTranslateStart:Landroid/graphics/PointF;

.field private zoomEnabled:Z

.method static constructor <clinit>()V
  .registers 10
    const/4 v0, 5
  .line 87
    new-array v0, v0, [Ljava/lang/Integer;
    const/4 v1, 0
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    aput-object v2, v0, v1
    const/16 v2, 90
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    const/4 v3, 1
  .line 96
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
  .line 87
    aput-object v2, v0, v3
    const/16 v2, 180
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    const/4 v5, 2
  .line 96
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
  .line 87
    aput-object v2, v0, v5
    const/16 v2, 270
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    const/4 v7, 3
  .line 96
    invoke-static { v7 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v8
  .line 87
    aput-object v2, v0, v7
    const/4 v2, -1
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    const/4 v9, 4
    aput-object v2, v0, v9
    invoke-static { v0 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    sput-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;
  .line 96
    new-array v0, v7, [Ljava/lang/Integer;
    aput-object v4, v0, v1
    aput-object v6, v0, v3
    aput-object v8, v0, v5
    invoke-static { v0 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    sput-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_ZOOM_STYLES:Ljava/util/List;
  .line 103
    new-array v0, v5, [Ljava/lang/Integer;
    aput-object v6, v0, v1
    aput-object v4, v0, v3
    invoke-static { v0 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    sput-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_EASING_STYLES:Ljava/util/List;
  .line 112
    new-array v0, v7, [Ljava/lang/Integer;
    aput-object v4, v0, v1
    aput-object v6, v0, v3
    aput-object v8, v0, v5
    invoke-static { v0 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    sput-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_PAN_LIMITS:Ljava/util/List;
  .line 123
    new-array v0, v9, [Ljava/lang/Integer;
    aput-object v6, v0, v1
    aput-object v4, v0, v3
    aput-object v8, v0, v5
    invoke-static { v9 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    aput-object v1, v0, v7
    invoke-static { v0 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    sput-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_SCALE_TYPES:Ljava/util/List;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 338
    invoke-direct { p0, p1, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 7
  .line 287
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 0
  .line 156
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->orientation:I
    const/high16 v1, 16384
  .line 159
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxScale:F
  .line 162
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale()F
    move-result v1
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale:F
    const/4 v1, -1
  .line 165
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minimumTileDpi:I
    const/4 v1, 1
  .line 168
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panLimit:I
  .line 171
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minimumScaleType:I
    const v2, 2147483647
  .line 175
    iput v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I
  .line 176
    iput v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I
  .line 179
    sget-object v2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->executor:Ljava/util/concurrent/Executor;
  .line 182
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z
  .line 185
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panEnabled:Z
  .line 186
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z
  .line 187
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleEnabled:Z
    const/high16 v2, 16256
  .line 190
    iput v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomScale:F
  .line 191
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomStyle:I
    const/16 v2, 500
  .line 192
    iput v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomDuration:I
  .line 230
    new-instance v2, Ljava/util/concurrent/locks/ReentrantReadWriteLock;
    invoke-direct { v2, v1 }, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
  .line 231
    new-instance v2, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;
    const-class v3, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageDecoder;
    invoke-direct { v2, v3 }, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
  .line 232
    new-instance v2, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;
    const-class v3, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;
    invoke-direct { v2, v3 }, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->regionDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    const/16 v2, 8
  .line 277
    new-array v3, v2, [F
    iput-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->srcArray:[F
  .line 278
    new-array v2, v2, [F
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->dstArray:[F
  .line 288
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    iput v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->density:F
    const/16 v2, 160
  .line 289
    invoke-virtual { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMinimumDpi(I)V
  .line 290
    invoke-virtual { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setDoubleTapZoomDpi(I)V
    const/16 v2, 320
  .line 291
    invoke-virtual { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMinimumTileDpi(I)V
  .line 292
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setGestureDetector(Landroid/content/Context;)V
  .line 293
    new-instance v2, Landroid/os/Handler;
    new-instance v3, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;
    invoke-direct { v3, p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)V
    invoke-direct { v2, v3 }, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;
    if-eqz p2, :L6
  .line 306
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;
    move-result-object v2
    sget-object v3, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView:[I
    invoke-virtual { v2, p2, v3 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 307
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_assetName:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L0
  .line 308
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_assetName:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L0
  .line 309
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v3
    if-lez v3, :L0
  .line 310
    invoke-static { v2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->asset(Ljava/lang/String;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tilingEnabled()Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object v2
    invoke-virtual { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;)V
  :L0
  .line 313
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_src:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L1
  .line 314
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_src:I
    invoke-virtual { p2, v2, v0 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v2
    if-lez v2, :L1
  .line 316
    invoke-static { v2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->resource(I)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->tilingEnabled()Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object v2
    invoke-virtual { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;)V
  :L1
  .line 319
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_panEnabled:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L2
  .line 320
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_panEnabled:I
    invoke-virtual { p2, v2, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v2
    invoke-virtual { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setPanEnabled(Z)V
  :L2
  .line 322
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_zoomEnabled:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L3
  .line 323
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_zoomEnabled:I
    invoke-virtual { p2, v2, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v2
    invoke-virtual { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setZoomEnabled(Z)V
  :L3
  .line 325
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_quickScaleEnabled:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L4
  .line 326
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_quickScaleEnabled:I
    invoke-virtual { p2, v2, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v2
    invoke-virtual { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setQuickScaleEnabled(Z)V
  :L4
  .line 328
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_tileBackgroundColor:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L5
  .line 329
    sget v2, Lcom/davemorrissey/labs/subscaleview/R$styleable;->SubsamplingScaleImageView_tileBackgroundColor:I
    invoke-static { v0, v0, v0, v0 }, Landroid/graphics/Color;->argb(IIII)I
    move-result v0
    invoke-virtual { p2, v2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setTileBackgroundColor(I)V
  :L5
  .line 331
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  :L6
  .line 334
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    const/high16 p2, 16800
    invoke-static { v1, p2, p1 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p1
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleThreshold:F
    return-void
.end method

.method static synthetic access$000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Landroid/view/View$OnLongClickListener;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onLongClickListener:Landroid/view/View$OnLongClickListener;
    return-object p0
.end method

.method static synthetic access$1000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)F
  .registers 1
  .line 72
    iget p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    return p0
.end method

.method static synthetic access$102(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;I)I
  .registers 2
  .line 72
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
    return p1
.end method

.method static synthetic access$1400(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Z
  .registers 1
  .line 72
    iget-boolean p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z
    return p0
.end method

.method static synthetic access$1500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;)V
  .registers 2
  .line 72
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setGestureDetector(Landroid/content/Context;)V
    return-void
.end method

.method static synthetic access$1600(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Z
  .registers 1
  .line 72
    iget-boolean p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleEnabled:Z
    return p0
.end method

.method static synthetic access$1700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/PointF;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    return-object p0
.end method

.method static synthetic access$1702(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 2
  .line 72
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    return-object p1
.end method

.method static synthetic access$1802(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 2
  .line 72
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    return-object p1
.end method

.method static synthetic access$1902(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;F)F
  .registers 2
  .line 72
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scaleStart:F
    return p1
.end method

.method static synthetic access$2002(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Z)Z
  .registers 2
  .line 72
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z
    return p1
.end method

.method static synthetic access$201(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/view/View$OnLongClickListener;)V
  .registers 2
  .line 72
    invoke-super { p0, p1 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method static synthetic access$2102(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;F)F
  .registers 2
  .line 72
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F
    return p1
.end method

.method static synthetic access$2200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/PointF;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;
    return-object p0
.end method

.method static synthetic access$2202(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 2
  .line 72
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;
    return-object p1
.end method

.method static synthetic access$2302(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 2
  .line 72
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;
    return-object p1
.end method

.method static synthetic access$2402(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 2
  .line 72
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;
    return-object p1
.end method

.method static synthetic access$2502(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Z)Z
  .registers 2
  .line 72
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z
    return p1
.end method

.method static synthetic access$2600(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
  .registers 3
  .line 72
    invoke-direct { p0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoom(Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    return-void
.end method

.method static synthetic access$301(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/view/View$OnLongClickListener;)V
  .registers 2
  .line 72
    invoke-super { p0, p1 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method static synthetic access$5100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
  .line 72
    invoke-direct { p0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method static synthetic access$5200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Ljava/lang/String;)I
  .registers 3
  .line 72
    invoke-direct { p0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getExifOrientation(Landroid/content/Context;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method static synthetic access$5300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/Rect;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;
    return-object p0
.end method

.method static synthetic access$5400()Ljava/lang/String;
  .registers 1
  .line 72
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;
    return-object v0
.end method

.method static synthetic access$5500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;III)V
  .registers 5
  .line 72
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onTilesInited(Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;III)V
    return-void
.end method

.method static synthetic access$5600(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    return-object p0
.end method

.method static synthetic access$5700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Ljava/util/concurrent/locks/ReadWriteLock;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    return-object p0
.end method

.method static synthetic access$5800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
  .registers 3
  .line 72
    invoke-direct { p0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fileSRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    return-void
.end method

.method static synthetic access$5900(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)V
  .registers 1
  .line 72
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onTileLoaded()V
    return-void
.end method

.method static synthetic access$600(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Z
  .registers 1
  .line 72
    iget-boolean p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panEnabled:Z
    return p0
.end method

.method static synthetic access$6000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/Bitmap;)V
  .registers 2
  .line 72
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onPreviewLoaded(Landroid/graphics/Bitmap;)V
    return-void
.end method

.method static synthetic access$6100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/Bitmap;IZ)V
  .registers 4
  .line 72
    invoke-direct { p0, p1, p2, p3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageLoaded(Landroid/graphics/Bitmap;IZ)V
    return-void
.end method

.method static synthetic access$6300()Ljava/util/List;
  .registers 1
  .line 72
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_EASING_STYLES:Ljava/util/List;
    return-object v0
.end method

.method static synthetic access$6400(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    return-object p0
.end method

.method static synthetic access$6402(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
  .registers 2
  .line 72
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    return-object p1
.end method

.method static synthetic access$6500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;F)F
  .registers 2
  .line 72
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->limitedScale(F)F
    move-result p0
    return p0
.end method

.method static synthetic access$6600(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 5
  .line 72
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->limitedSCenter(FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$6800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;ZLcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V
  .registers 3
  .line 72
    invoke-direct { p0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(ZLcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V
    return-void
.end method

.method static synthetic access$700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Z
  .registers 1
  .line 72
    iget-boolean p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->readySent:Z
    return p0
.end method

.method static synthetic access$800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Landroid/graphics/PointF;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    return-object p0
.end method

.method static synthetic access$900(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)Z
  .registers 1
  .line 72
    iget-boolean p0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isZooming:Z
    return p0
.end method

.method static synthetic access$902(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Z)Z
  .registers 2
  .line 72
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isZooming:Z
    return p1
.end method

.method private calculateInSampleSize(F)I
  .registers 5
  .line 1370
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minimumTileDpi:I
    if-lez v0, :L0
  .line 1371
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 1372
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F
    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F
    add-float/2addr v1, v0
    const/high16 v0, 16384
    div-float/2addr v1, v0
  .line 1373
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minimumTileDpi:I
    int-to-float v0, v0
    div-float/2addr v0, v1
    mul-float/2addr p1, v0
  :L0
  .line 1376
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v0
    int-to-float v0, v0
    mul-float/2addr v0, p1
    float-to-int v0, v0
  .line 1377
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v1, p1
    float-to-int p1, v1
    if-eqz v0, :L7
    if-nez p1, :L1
    goto :L7
  :L1
  .line 1385
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v1
    const/4 v2, 1
    if-gt v1, p1, :L3
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v1
    if-le v1, v0, :L2
    goto :L3
  :L2
    move p1, v2
    goto :L5
  :L3
  .line 1388
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v1
    int-to-float v1, v1
    int-to-float p1, p1
    div-float/2addr v1, p1
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result p1
  .line 1389
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v1
    int-to-float v1, v1
    int-to-float v0, v0
    div-float/2addr v1, v0
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v0
    if-ge p1, v0, :L4
    goto :L5
  :L4
    move p1, v0
  :L5
    mul-int/lit8 v0, v2, 2
    if-ge v0, p1, :L6
    move v2, v0
    goto :L5
  :L6
    return v2
  :L7
    const/16 p1, 32
    return p1
.end method

.method private checkImageLoaded()Z
  .registers 3
  .line 1211
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isBaseLayerReady()Z
    move-result v0
  .line 1212
    iget-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z
    if-nez v1, :L0
    if-eqz v0, :L0
  .line 1213
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->preDraw()V
    const/4 v1, 1
  .line 1214
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z
  .line 1215
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageLoaded()V
  .line 1216
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    if-eqz v1, :L0
  .line 1217
    invoke-interface { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onImageLoaded()V
  :L0
    return v0
.end method

.method private checkReady()Z
  .registers 4
  .line 1194
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    const/4 v1, 1
    if-lez v0, :L1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v0
    if-lez v0, :L1
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    if-lez v0, :L1
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    if-lez v0, :L1
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isBaseLayerReady()Z
    move-result v0
    if-eqz v0, :L1
  :L0
    move v0, v1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
  .line 1195
    iget-boolean v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->readySent:Z
    if-nez v2, :L3
    if-eqz v0, :L3
  .line 1196
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->preDraw()V
  .line 1197
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->readySent:Z
  .line 1198
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onReady()V
  .line 1199
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    if-eqz v1, :L3
  .line 1200
    invoke-interface { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onReady()V
  :L3
    return v0
.end method

.method private createPaints()V
  .registers 5
  .line 1227
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;
    const/4 v1, 1
    if-nez v0, :L0
  .line 1228
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;
  .line 1229
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 1230
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 1231
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setDither(Z)V
  :L0
  .line 1233
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    if-nez v0, :L2
  :L1
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug:Z
    if-eqz v0, :L2
  .line 1234
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
    const/16 v2, 12
  .line 1235
    invoke-direct { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 1236
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
    const v2, -65281
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1237
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 1238
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
  .line 1239
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1240
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 1241
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-direct { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  :L2
    return-void
.end method

.method private varargs debug(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 4
  .line 2345
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug:Z
    if-eqz v0, :L0
  .line 2346
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;
    invoke-static { p1, p2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method private distance(FFFF)F
  .registers 5
    sub-float/2addr p1, p2
    sub-float/2addr p3, p4
    mul-float/2addr p1, p1
    mul-float/2addr p3, p3
    add-float/2addr p1, p3
    float-to-double p1, p1
  .line 2028
    invoke-static { p1, p2 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide p1
    double-to-float p1, p1
    return p1
.end method

.method private doubleTapZoom(Landroid/graphics/PointF;Landroid/graphics/PointF;)V
  .registers 15
  .line 941
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panEnabled:Z
    const/4 v1, 2
    if-nez v0, :L1
  .line 942
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
    if-eqz v0, :L0
  .line 944
    iget v0, v0, Landroid/graphics/PointF;->x:F
    iput v0, p1, Landroid/graphics/PointF;->x:F
  .line 945
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->y:F
    iput v0, p1, Landroid/graphics/PointF;->y:F
    goto :L1
  :L0
  .line 948
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v0
    div-int/2addr v0, v1
    int-to-float v0, v0
    iput v0, p1, Landroid/graphics/PointF;->x:F
  .line 949
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v0
    div-int/2addr v0, v1
    int-to-float v0, v0
    iput v0, p1, Landroid/graphics/PointF;->y:F
  :L1
  .line 952
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxScale:F
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomScale:F
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 953
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    float-to-double v3, v2
    float-to-double v5, v0
    const-wide v7, 4606281698874543309L
    mul-double/2addr v5, v7
    cmpg-double v3, v3, v5
    const/4 v4, 1
    const/4 v5, 0
    if-lez v3, :L3
    iget v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale:F
    cmpl-float v2, v2, v3
    if-nez v2, :L2
    goto :L3
  :L2
    move v2, v5
    goto :L4
  :L3
    move v2, v4
  :L4
    if-eqz v2, :L5
    goto :L6
  :L5
  .line 954
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale()F
    move-result v0
  :L6
    move v8, v0
  .line 955
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomStyle:I
    const/4 v3, 3
    if-ne v0, v3, :L7
  .line 956
    invoke-virtual { p0, v8, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setScaleAndCenter(FLandroid/graphics/PointF;)V
    goto :L10
  :L7
    const/4 v3, 4
    if-eq v0, v1, :L9
    if-eqz v2, :L9
  .line 957
    iget-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panEnabled:Z
    if-nez v1, :L8
    goto :L9
  :L8
    if-ne v0, v4, :L10
  .line 960
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    const/4 v11, 0
    move-object v6, v0
    move-object v7, p0
    move-object v9, p1
    move-object v10, p2
    invoke-direct/range { v6 .. v11 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Landroid/graphics/PointF;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
    invoke-virtual { v0, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withInterruptible(Z)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    move-result-object p1
    iget p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomDuration:I
    int-to-long v0, p2
    invoke-virtual { p1, v0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withDuration(J)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    move-result-object p1
    invoke-static { p1, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->access$1300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;I)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->start()V
    goto :L10
  :L9
  .line 958
    new-instance p2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    const/4 v0, 0
    invoke-direct { p2, p0, v8, p1, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
    invoke-virtual { p2, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withInterruptible(Z)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    move-result-object p1
    iget p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomDuration:I
    int-to-long v0, p2
    invoke-virtual { p1, v0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->withDuration(J)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    move-result-object p1
    invoke-static { p1, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->access$1300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;I)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;->start()V
  :L10
  .line 962
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
    return-void
.end method

.method private ease(IJFFJ)F
  .registers 15
    const/4 v0, 1
    if-eq p1, v0, :L1
    const/4 v0, 2
    if-ne p1, v0, :L0
    move-object v0, p0
    move-wide v1, p2
    move v3, p4
    move v4, p5
    move-wide v5, p6
  .line 2301
    invoke-direct/range { v0 .. v6 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->easeInOutQuad(JFFJ)F
    move-result p1
    return p1
  :L0
  .line 2305
    new-instance p2, Ljava/lang/IllegalStateException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, "Unexpected easing type: "
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p2
  :L1
    move-object v0, p0
    move-wide v1, p2
    move v3, p4
    move v4, p5
    move-wide v5, p6
  .line 2303
    invoke-direct/range { v0 .. v6 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->easeOutQuad(JFFJ)F
    move-result p1
    return p1
.end method

.method private easeInOutQuad(JFFJ)F
  .registers 7
    long-to-float p1, p1
    long-to-float p2, p5
    const/high16 p5, 16384
    div-float/2addr p2, p5
    div-float/2addr p1, p2
    const/high16 p2, 16256
    cmpg-float p6, p1, p2
    if-gez p6, :L1
    div-float/2addr p4, p5
    mul-float/2addr p4, p1
  :L0
    mul-float/2addr p4, p1
    add-float/2addr p4, p3
    return p4
  :L1
    sub-float/2addr p1, p2
    neg-float p4, p4
    div-float/2addr p4, p5
    sub-float p5, p1, p5
    mul-float/2addr p1, p5
    sub-float/2addr p1, p2
    goto :L0
.end method

.method private easeOutQuad(JFFJ)F
  .registers 7
    long-to-float p1, p1
    long-to-float p2, p5
    div-float/2addr p1, p2
    neg-float p2, p4
    mul-float/2addr p2, p1
    const/high16 p4, 16384
    sub-float/2addr p1, p4
    mul-float/2addr p2, p1
    add-float/2addr p2, p3
    return p2
.end method

.method private execute(Landroid/os/AsyncTask;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/os/AsyncTask<",
      "Ljava/lang/Void;",
      "Ljava/lang/Void;",
      "*>;)V"
    }
  .end annotation
  .registers 4
  .line 1881
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->executor:Ljava/util/concurrent/Executor;
    const/4 v1, 0
    new-array v1, v1, [Ljava/lang/Void;
    invoke-virtual { p1, v0, v1 }, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    return-void
.end method

.method private fileSRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
  .registers 7
  .line 1999
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v0
    if-nez v0, :L0
  .line 2000
    invoke-virtual { p2, p1 }, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V
    goto :L3
  :L0
  .line 2001
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v0
    const/16 v1, 90
    if-ne v0, v1, :L1
  .line 2002
    iget v0, p1, Landroid/graphics/Rect;->top:I
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    iget v2, p1, Landroid/graphics/Rect;->right:I
    sub-int/2addr v1, v2
    iget v2, p1, Landroid/graphics/Rect;->bottom:I
    iget v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    iget p1, p1, Landroid/graphics/Rect;->left:I
    sub-int/2addr v3, p1
    invoke-virtual { p2, v0, v1, v2, v3 }, Landroid/graphics/Rect;->set(IIII)V
    goto :L3
  :L1
  .line 2003
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v0
    const/16 v1, 180
    if-ne v0, v1, :L2
  .line 2004
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    iget v1, p1, Landroid/graphics/Rect;->right:I
    sub-int/2addr v0, v1
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    iget v2, p1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v1, v2
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    iget v3, p1, Landroid/graphics/Rect;->left:I
    sub-int/2addr v2, v3
    iget v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    iget p1, p1, Landroid/graphics/Rect;->top:I
    sub-int/2addr v3, p1
    invoke-virtual { p2, v0, v1, v2, v3 }, Landroid/graphics/Rect;->set(IIII)V
    goto :L3
  :L2
  .line 2006
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    iget v1, p1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v0, v1
    iget v1, p1, Landroid/graphics/Rect;->left:I
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    iget v3, p1, Landroid/graphics/Rect;->top:I
    sub-int/2addr v2, v3
    iget p1, p1, Landroid/graphics/Rect;->right:I
    invoke-virtual { p2, v0, v1, v2, p1 }, Landroid/graphics/Rect;->set(IIII)V
  :L3
    return-void
.end method

.method private fitToBounds(Z)V
  .registers 7
  .line 1464
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    const/4 v1, 0
    if-nez v0, :L0
  .line 1466
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct { v0, v1, v1 }, Landroid/graphics/PointF;-><init>(FF)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 1468
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    if-nez v2, :L2
  .line 1469
    new-instance v2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    new-instance v3, Landroid/graphics/PointF;
    invoke-direct { v3, v1, v1 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v4, 0
    invoke-direct { v2, v1, v3, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
  :L2
  .line 1471
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-static { v1, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4702(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;F)F
  .line 1472
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;
    move-result-object v1
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { v1, v2 }, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V
  .line 1473
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    invoke-direct { p0, p1, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(ZLcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V
  .line 1474
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)F
    move-result p1
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
  .line 1475
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;
    move-result-object v1
    invoke-virtual { p1, v1 }, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V
    if-eqz v0, :L3
  .line 1476
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minimumScaleType:I
    const/4 v0, 4
    if-eq p1, v0, :L3
  .line 1477
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0, v0, v1, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateForSCenter(FFF)Landroid/graphics/PointF;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V
  :L3
    return-void
.end method

.method private fitToBounds(ZLcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V
  .registers 14
  .line 1414
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panLimit:I
    const/4 v1, 0
    const/4 v2, 2
    if-ne v0, v2, :L0
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result v0
    if-eqz v0, :L0
    move p1, v1
  :L0
  .line 1418
    invoke-static { p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;
    move-result-object v0
  .line 1419
    invoke-static { p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)F
    move-result v3
    invoke-direct { p0, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->limitedScale(F)F
    move-result v3
  .line 1420
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v4, v3
  .line 1421
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v5
    int-to-float v5, v5
    mul-float/2addr v5, v3
  .line 1423
    iget v6, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panLimit:I
    const/4 v7, 3
    if-ne v6, v7, :L1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result v6
    if-eqz v6, :L1
  .line 1424
    iget v6, v0, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v8
    div-int/2addr v8, v2
    int-to-float v8, v8
    sub-float/2addr v8, v4
    invoke-static { v6, v8 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    iput v6, v0, Landroid/graphics/PointF;->x:F
  .line 1425
    iget v6, v0, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v8
    div-int/2addr v8, v2
    int-to-float v8, v8
    sub-float/2addr v8, v5
    invoke-static { v6, v8 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    iput v6, v0, Landroid/graphics/PointF;->y:F
    goto :L3
  :L1
    if-eqz p1, :L2
  .line 1427
    iget v6, v0, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v8
    int-to-float v8, v8
    sub-float/2addr v8, v4
    invoke-static { v6, v8 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    iput v6, v0, Landroid/graphics/PointF;->x:F
  .line 1428
    iget v6, v0, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v8
    int-to-float v8, v8
    sub-float/2addr v8, v5
    invoke-static { v6, v8 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    iput v6, v0, Landroid/graphics/PointF;->y:F
    goto :L3
  :L2
  .line 1430
    iget v6, v0, Landroid/graphics/PointF;->x:F
    neg-float v8, v4
    invoke-static { v6, v8 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    iput v6, v0, Landroid/graphics/PointF;->x:F
  .line 1431
    iget v6, v0, Landroid/graphics/PointF;->y:F
    neg-float v8, v5
    invoke-static { v6, v8 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    iput v6, v0, Landroid/graphics/PointF;->y:F
  :L3
  .line 1435
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I
    move-result v6
    const/high16 v8, 16128
    if-gtz v6, :L5
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I
    move-result v6
    if-lez v6, :L4
    goto :L5
  :L4
    move v6, v8
    goto :L6
  :L5
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I
    move-result v6
    int-to-float v6, v6
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I
    move-result v9
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I
    move-result v10
    add-int/2addr v9, v10
    int-to-float v9, v9
    div-float/2addr v6, v9
  :L6
  .line 1436
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I
    move-result v9
    if-gtz v9, :L7
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I
    move-result v9
    if-lez v9, :L8
  :L7
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I
    move-result v8
    int-to-float v8, v8
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I
    move-result v9
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I
    move-result v10
    add-int/2addr v9, v10
    int-to-float v9, v9
    div-float/2addr v8, v9
  :L8
  .line 1440
    iget v9, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panLimit:I
    if-ne v9, v7, :L9
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result v7
    if-eqz v7, :L9
  .line 1441
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result p1
    div-int/2addr p1, v2
    invoke-static { v1, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    int-to-float p1, p1
  .line 1442
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v4
    div-int/2addr v4, v2
    invoke-static { v1, v4 }, Ljava/lang/Math;->max(II)I
    move-result v1
    goto :L11
  :L9
    if-eqz p1, :L10
  .line 1444
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result p1
    int-to-float p1, p1
    sub-float/2addr p1, v4
    mul-float/2addr p1, v6
    const/4 v1, 0
    invoke-static { v1, p1 }, Ljava/lang/Math;->max(FF)F
    move-result p1
  .line 1445
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v2, v5
    mul-float/2addr v2, v8
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    goto :L12
  :L10
  .line 1447
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result p1
    invoke-static { v1, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    int-to-float p1, p1
  .line 1448
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
  :L11
    int-to-float v1, v1
  :L12
  .line 1451
    iget v2, v0, Landroid/graphics/PointF;->x:F
    invoke-static { v2, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    iput p1, v0, Landroid/graphics/PointF;->x:F
  .line 1452
    iget p1, v0, Landroid/graphics/PointF;->y:F
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    iput p1, v0, Landroid/graphics/PointF;->y:F
  .line 1454
    invoke-static { p2, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4702(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;F)F
    return-void
.end method

.method private getExifOrientation(Landroid/content/Context;Ljava/lang/String;)I
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L5
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .catch Ljava/lang/Exception; { :L10 .. :L16 } :L17
  .registers 14
    const-string v0, "Unsupported orientation: "
    const-string v1, "Unsupported EXIF orientation: "
  .line 1836
    const-string v2, "content"
    invoke-virtual { p2, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    const/4 v3, 1
    const/4 v4, 0
    if-eqz v2, :L9
    const/4 v1, 0
  :L0
  .line 1839
    new-array v7, v3, [Ljava/lang/String;
    const-string v2, "orientation"
    aput-object v2, v7, v4
  .line 1840
    invoke-virtual { p1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v5
    invoke-static { p2 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v6
    const/4 v9, 0
    const/4 v10, 0
    const/4 v8, 0
    invoke-virtual/range { v5 .. v10 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v1
    if-eqz v1, :L2
  .line 1842
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result p1
    if-eqz p1, :L2
  .line 1843
    invoke-interface { v1, v4 }, Landroid/database/Cursor;->getInt(I)I
    move-result p1
  .line 1844
    sget-object p2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { p2, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L1
    const/4 p2, -1
    if-eq p1, p2, :L1
    move v4, p1
    goto :L2
  :L1
  .line 1847
    sget-object p2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p2, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L2
    if-eqz v1, :L18
  :L3
  .line 1855
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
    goto/16 :L18
  :L4
    move-exception p1
    goto :L7
  :L5
  .line 1852
    sget-object p1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;
    const-string p2, "Could not get orientation of image from media store"
    invoke-static { p1, p2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L6
    if-eqz v1, :L18
    goto :L3
  :L7
    if-eqz v1, :L8
  .line 1855
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L8
    throw p1
  :L9
  .line 1858
    const-string p1, "file:///"
    invoke-virtual { p2, p1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L18
    const-string v0, "file:///android_asset/"
    invoke-virtual { p2, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L18
  :L10
  .line 1860
    new-instance v0, Landroidx/exifinterface/media/ExifInterface;
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
    sub-int/2addr p1, v3
    invoke-virtual { p2, p1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/lang/String;)V
  .line 1861
    const-string p1, "Orientation"
    invoke-virtual { v0, p1, v3 }, Landroidx/exifinterface/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I
    move-result p1
    if-eq p1, v3, :L18
    if-nez p1, :L11
    goto :L18
  :L11
    const/4 p2, 6
    if-ne p1, p2, :L13
    const/16 p1, 90
  :L12
    move v4, p1
    goto :L18
  :L13
    const/4 p2, 3
    if-ne p1, p2, :L14
    const/16 p1, 180
    goto :L12
  :L14
    const/16 p2, 8
    if-ne p1, p2, :L15
    const/16 p1, 270
    goto :L12
  :L15
  .line 1871
    sget-object p2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p2, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L16
    goto :L18
  :L17
  .line 1874
    sget-object p1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;
    const-string p2, "Could not get EXIF orientation of image"
    invoke-static { p1, p2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L18
    return v4
.end method

.method private getMaxBitmapDimensions(Landroid/graphics/Canvas;)Landroid/graphics/Point;
  .registers 5
  .line 1963
    new-instance v0, Landroid/graphics/Point;
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getMaximumBitmapWidth()I
    move-result v1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getMaximumBitmapHeight()I
    move-result p1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I
    invoke-static { p1, v2 }, Ljava/lang/Math;->min(II)I
    move-result p1
    invoke-direct { v0, v1, p1 }, Landroid/graphics/Point;-><init>(II)V
    return-object v0
.end method

.method public static getPreferredBitmapConfig()Landroid/graphics/Bitmap$Config;
  .registers 1
  .line 347
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->preferredBitmapConfig:Landroid/graphics/Bitmap$Config;
    return-object v0
.end method

.method private getRequiredRotation()I
  .registers 3
  .line 2015
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->orientation:I
    const/4 v1, -1
    if-ne v0, v1, :L0
  .line 2016
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sOrientation:I
  :L0
    return v0
.end method

.method private declared-synchronized initialiseBaseLayer(Landroid/graphics/Point;)V
  .catchall { :L0 .. :L5 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 12
    monitor-enter p0
  :L0
  .line 1250
    const-string v0, "initialiseBaseLayer maxTileDimensions=%dx%d"
    iget v1, p1, Landroid/graphics/Point;->x:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    iget v2, p1, Landroid/graphics/Point;->y:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v1, v2 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-direct { p0, v0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 1252
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    new-instance v1, Landroid/graphics/PointF;
    const/4 v2, 0
    invoke-direct { v1, v2, v2 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v3, 0
    invoke-direct { v0, v2, v1, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    const/4 v1, 1
  .line 1253
    invoke-direct { p0, v1, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(ZLcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V
  .line 1257
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->calculateInSampleSize(F)I
    move-result v0
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    if-le v0, v1, :L1
  .line 1259
    div-int/lit8 v0, v0, 2
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
  :L1
  .line 1262
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    if-ne v0, v1, :L2
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;
    if-nez v0, :L2
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v0
    iget v2, p1, Landroid/graphics/Point;->x:I
    if-ge v0, v2, :L2
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v0
    iget v2, p1, Landroid/graphics/Point;->y:I
    if-ge v0, v2, :L2
  .line 1266
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    invoke-interface { p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;->recycle()V
  .line 1267
    iput-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
  .line 1268
    new-instance p1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;
    move-result-object v6
    iget-object v7, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    iget-object v8, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;
    const/4 v9, 0
    move-object v4, p1
    move-object v5, p0
    invoke-direct/range { v4 .. v9 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;Landroid/net/Uri;Z)V
  .line 1269
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V
    goto :L5
  :L2
  .line 1273
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->initialiseTileMap(Landroid/graphics/Point;)V
  .line 1275
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { p1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/util/List;
  .line 1276
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;
  .line 1277
    new-instance v2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    invoke-direct { v2, p0, v3, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)V
  .line 1278
    invoke-direct { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V
    goto :L3
  :L4
  .line 1280
    invoke-direct { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V
  :L5
  .line 1284
    monitor-exit p0
    return-void
  :L6
    move-exception p1
  :L7
    monitor-exit p0
  :L8
    throw p1
.end method

.method private initialiseTileMap(Landroid/graphics/Point;)V
  .registers 18
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 1485
    iget v2, v1, Landroid/graphics/Point;->x:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    iget v3, v1, Landroid/graphics/Point;->y:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v2, v3 }, [Ljava/lang/Object;
    move-result-object v2
    const-string v3, "initialiseTileMap maxTileDimensions=%dx%d"
    invoke-direct { v0, v3, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 1486
    new-instance v2, Ljava/util/LinkedHashMap;
    invoke-direct { v2 }, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v2, v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
  .line 1487
    iget v2, v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    const/4 v3, 1
    move v4, v3
    move v5, v4
  :L0
  .line 1491
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v6
    div-int/2addr v6, v4
  .line 1492
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v7
    div-int/2addr v7, v5
  .line 1493
    div-int v8, v6, v2
  .line 1494
    div-int v9, v7, v2
  :L1
    add-int v10, v8, v4
    add-int/2addr v10, v3
  .line 1495
    iget v11, v1, Landroid/graphics/Point;->x:I
    if-gt v10, v11, :L16
    int-to-double v10, v8
    invoke-virtual/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v8
    int-to-double v12, v8
    const-wide/high16 v14, 16372
    mul-double/2addr v12, v14
    cmpl-double v8, v10, v12
    if-lez v8, :L2
    iget v8, v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    if-ge v2, v8, :L2
    goto/16 :L16
  :L2
    add-int v8, v9, v5
    add-int/2addr v8, v3
  .line 1500
    iget v10, v1, Landroid/graphics/Point;->y:I
    if-gt v8, v10, :L15
    int-to-double v8, v9
    invoke-virtual/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v10
    int-to-double v10, v10
    mul-double/2addr v10, v14
    cmpl-double v8, v8, v10
    if-lez v8, :L3
    iget v8, v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    if-ge v2, v8, :L3
    goto/16 :L15
  :L3
  .line 1505
    new-instance v8, Ljava/util/ArrayList;
    mul-int v9, v4, v5
    invoke-direct { v8, v9 }, Ljava/util/ArrayList;-><init>(I)V
    const/4 v10, 0
  :L4
    if-ge v10, v4, :L13
    const/4 v11, 0
  :L5
    if-ge v11, v5, :L12
  .line 1508
    new-instance v12, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;
    const/4 v13, 0
    invoke-direct { v12, v13 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
  .line 1509
    invoke-static { v12, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4302(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;I)I
  .line 1510
    iget v13, v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    if-ne v2, v13, :L6
    move v13, v3
    goto :L7
  :L6
    const/4 v13, 0
  :L7
    invoke-static { v12, v13 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
  .line 1511
    new-instance v13, Landroid/graphics/Rect;
    mul-int v14, v10, v6
    mul-int v15, v11, v7
    add-int/lit8 v3, v4, -1
    if-ne v10, v3, :L8
  .line 1514
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v3
    goto :L9
  :L8
    add-int/lit8 v3, v10, 1
    mul-int/2addr v3, v6
  :L9
    add-int/lit8 v9, v5, -1
    if-ne v11, v9, :L10
  .line 1515
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v9
    goto :L11
  :L10
    add-int/lit8 v9, v11, 1
    mul-int/2addr v9, v7
  :L11
    invoke-direct { v13, v14, v15, v3, v9 }, Landroid/graphics/Rect;-><init>(IIII)V
  .line 1511
    invoke-static { v12, v13 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4102(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Rect;)Landroid/graphics/Rect;
  .line 1517
    new-instance v3, Landroid/graphics/Rect;
    const/4 v9, 0
    invoke-direct { v3, v9, v9, v9, v9 }, Landroid/graphics/Rect;-><init>(IIII)V
    invoke-static { v12, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4202(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Rect;)Landroid/graphics/Rect;
  .line 1518
    new-instance v3, Landroid/graphics/Rect;
    invoke-static { v12 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v13
    invoke-direct { v3, v13 }, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V
    invoke-static { v12, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$5002(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Rect;)Landroid/graphics/Rect;
  .line 1519
    invoke-interface { v8, v12 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v11, v11, 1
    const/4 v3, 1
    goto :L5
  :L12
    const/4 v9, 0
    add-int/lit8 v10, v10, 1
    const/4 v3, 1
    goto :L4
  :L13
  .line 1522
    iget-object v3, v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-interface { v3, v6, v8 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v3, 1
    if-ne v2, v3, :L14
    return-void
  :L14
  .line 1526
    div-int/lit8 v2, v2, 2
    goto/16 :L0
  :L15
    add-int/lit8 v5, v5, 1
  .line 1502
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v7
    div-int/2addr v7, v5
  .line 1503
    div-int v9, v7, v2
    goto/16 :L2
  :L16
    add-int/lit8 v4, v4, 1
  .line 1497
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v6
    div-int/2addr v6, v4
  .line 1498
    div-int v8, v6, v2
    goto/16 :L1
.end method

.method private isBaseLayerReady()Z
  .registers 7
  .line 1170
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    const/4 v1, 1
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z
    if-nez v0, :L0
    return v1
  :L0
  .line 1172
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    const/4 v2, 0
    if-eqz v0, :L5
  .line 1174
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  .line 1175
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Integer;
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    iget v5, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    if-ne v4, v5, :L1
  .line 1176
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;
  .line 1177
    invoke-static { v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    move-result v5
    if-nez v5, :L3
    invoke-static { v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v4
    if-nez v4, :L2
  :L3
    move v1, v2
    goto :L2
  :L4
    return v1
  :L5
    return v2
.end method

.method private limitedSCenter(FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 8
  .line 2256
    invoke-direct { p0, p1, p2, p3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateForSCenter(FFF)Landroid/graphics/PointF;
    move-result-object p1
  .line 2257
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I
    move-result p2
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    div-int/lit8 v0, v0, 2
    add-int/2addr p2, v0
  .line 2258
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I
    move-result v0
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
    div-int/lit8 v1, v1, 2
    add-int/2addr v0, v1
    int-to-float p2, p2
  .line 2259
    iget v1, p1, Landroid/graphics/PointF;->x:F
    sub-float/2addr p2, v1
    div-float/2addr p2, p3
    int-to-float v0, v0
  .line 2260
    iget p1, p1, Landroid/graphics/PointF;->y:F
    sub-float/2addr v0, p1
    div-float/2addr v0, p3
  .line 2261
    invoke-virtual { p4, p2, v0 }, Landroid/graphics/PointF;->set(FF)V
    return-object p4
.end method

.method private limitedScale(F)F
  .registers 3
  .line 2284
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale()F
    move-result v0
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(FF)F
    move-result p1
  .line 2285
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxScale:F
    invoke-static { v0, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    return p1
.end method

.method private minScale()F
  .registers 5
  .line 2269
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I
    move-result v0
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I
    move-result v1
    add-int/2addr v0, v1
  .line 2270
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I
    move-result v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
  .line 2271
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minimumScaleType:I
    const/4 v3, 2
    if-eq v2, v3, :L2
    const/4 v3, 4
    if-ne v2, v3, :L0
    goto :L2
  :L0
    const/4 v3, 3
    if-ne v2, v3, :L1
  .line 2273
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale:F
    const/4 v3, 0
    cmpl-float v3, v2, v3
    if-lez v3, :L1
    return v2
  :L1
  .line 2276
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v2
    sub-int/2addr v2, v1
    int-to-float v1, v2
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v2
    sub-int/2addr v2, v0
    int-to-float v0, v2
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v0, v2
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    return v0
  :L2
  .line 2272
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v2
    sub-int/2addr v2, v1
    int-to-float v1, v2
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v2
    sub-int/2addr v2, v0
    int-to-float v0, v2
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v0, v2
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    return v0
.end method

.method private declared-synchronized onImageLoaded(Landroid/graphics/Bitmap;IZ)V
  .catchall { :L0 .. :L6 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 7
    monitor-enter p0
  :L0
  .line 1802
    const-string v0, "onImageLoaded"
    const/4 v1, 0
    new-array v2, v1, [Ljava/lang/Object;
    invoke-direct { p0, v0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 1804
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    if-lez v0, :L2
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    if-lez v2, :L2
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    if-ne v0, v2, :L1
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    if-eq v0, v2, :L2
  :L1
  .line 1805
    invoke-direct { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->reset(Z)V
  :L2
  .line 1807
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L3
    iget-boolean v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
    if-nez v2, :L3
  .line 1808
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->recycle()V
  :L3
  .line 1811
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L4
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    if-eqz v0, :L4
  .line 1812
    invoke-interface { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onPreviewReleased()V
  :L4
  .line 1815
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z
  .line 1816
    iput-boolean p3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
  .line 1817
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
  .line 1818
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p3
    iput p3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
  .line 1819
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p1
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
  .line 1820
    iput p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sOrientation:I
  .line 1821
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->checkReady()Z
    move-result p1
  .line 1822
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->checkImageLoaded()Z
    move-result p2
    if-nez p1, :L5
    if-eqz p2, :L6
  :L5
  .line 1824
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  .line 1825
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->requestLayout()V
  :L6
  .line 1827
    monitor-exit p0
    return-void
  :L7
    move-exception p1
  :L8
    monitor-exit p0
  :L9
    throw p1
.end method

.method private declared-synchronized onPreviewLoaded(Landroid/graphics/Bitmap;)V
  .catchall { :L0 .. :L4 } :L7
  .catchall { :L5 .. :L6 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 6
    monitor-enter p0
  :L0
  .line 1781
    const-string v0, "onPreviewLoaded"
    const/4 v1, 0
    new-array v1, v1, [Ljava/lang/Object;
    invoke-direct { p0, v0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 1782
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-nez v0, :L5
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z
    if-eqz v0, :L1
    goto :L5
  :L1
  .line 1786
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;
    if-eqz v0, :L2
  .line 1787
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;
    invoke-virtual { v2 }, Landroid/graphics/Rect;->width()I
    move-result v2
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;
    invoke-virtual { v3 }, Landroid/graphics/Rect;->height()I
    move-result v3
    invoke-static { p1, v0, v1, v2, v3 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object p1
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    goto :L3
  :L2
  .line 1789
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
  :L3
    const/4 p1, 1
  .line 1791
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z
  .line 1792
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->checkReady()Z
    move-result p1
    if-eqz p1, :L4
  .line 1793
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  .line 1794
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->requestLayout()V
  :L4
  .line 1796
    monitor-exit p0
    return-void
  :L5
  .line 1783
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->recycle()V
  :L6
  .line 1784
    monitor-exit p0
    return-void
  :L7
    move-exception p1
  :L8
    monitor-exit p0
  :L9
    throw p1
.end method

.method private declared-synchronized onTileLoaded()V
  .catchall { :L0 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 4
    monitor-enter p0
  :L0
  .line 1697
    const-string v0, "onTileLoaded"
    const/4 v1, 0
    new-array v2, v1, [Ljava/lang/Object;
    invoke-direct { p0, v0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 1698
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->checkReady()Z
  .line 1699
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->checkImageLoaded()Z
  .line 1700
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isBaseLayerReady()Z
    move-result v0
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L3
  .line 1701
    iget-boolean v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
    if-nez v2, :L1
  .line 1702
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    const/4 v0, 0
  .line 1704
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
  .line 1705
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    if-eqz v0, :L2
    iget-boolean v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
    if-eqz v2, :L2
  .line 1706
    invoke-interface { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onPreviewReleased()V
  :L2
  .line 1708
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z
  .line 1709
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
  :L3
  .line 1711
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  :L4
  .line 1712
    monitor-exit p0
    return-void
  :L5
    move-exception v0
  :L6
    monitor-exit p0
  :L7
    throw v0
.end method

.method private declared-synchronized onTilesInited(Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;III)V
  .catchall { :L0 .. :L6 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 9
    monitor-enter p0
  :L0
  .line 1597
    const-string v0, "onTilesInited sWidth=%d, sHeight=%d, sOrientation=%d"
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    iget v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->orientation:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v1, v2, v3 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-direct { p0, v0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 1599
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    if-lez v0, :L4
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    if-lez v1, :L4
    if-ne v0, p2, :L1
    if-eq v1, p3, :L4
  :L1
    const/4 v0, 0
  .line 1600
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->reset(Z)V
  .line 1601
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-eqz v1, :L4
  .line 1602
    iget-boolean v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
    if-nez v2, :L2
  .line 1603
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->recycle()V
  :L2
    const/4 v1, 0
  .line 1605
    iput-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
  .line 1606
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    if-eqz v1, :L3
    iget-boolean v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
    if-eqz v2, :L3
  .line 1607
    invoke-interface { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onPreviewReleased()V
  :L3
  .line 1609
    iput-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z
  .line 1610
    iput-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
  :L4
  .line 1613
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
  .line 1614
    iput p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
  .line 1615
    iput p3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
  .line 1616
    iput p4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sOrientation:I
  .line 1617
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->checkReady()Z
  .line 1618
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->checkImageLoaded()Z
    move-result p1
    if-nez p1, :L5
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I
    if-lez p1, :L5
    const p2, 2147483647
    if-eq p1, p2, :L5
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I
    if-lez p1, :L5
    if-eq p1, p2, :L5
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result p1
    if-lez p1, :L5
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result p1
    if-lez p1, :L5
  .line 1619
    new-instance p1, Landroid/graphics/Point;
    iget p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I
    iget p3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I
    invoke-direct { p1, p2, p3 }, Landroid/graphics/Point;-><init>(II)V
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->initialiseBaseLayer(Landroid/graphics/Point;)V
  :L5
  .line 1621
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  .line 1622
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->requestLayout()V
  :L6
  .line 1623
    monitor-exit p0
    return-void
  :L7
    move-exception p1
  :L8
    monitor-exit p0
  :L9
    throw p1
.end method

.method private onTouchEventInternal(Landroid/view/MotionEvent;)Z
  .registers 12
  .line 702
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
  .line 703
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v1
    const/high16 v2, 16384
    const/4 v3, 2
    const/4 v4, 0
    const/4 v5, 1
    if-eqz v1, :L47
    if-eq v1, v5, :L38
    if-eq v1, v3, :L0
    const/4 v6, 5
    if-eq v1, v6, :L47
    const/4 v6, 6
    if-eq v1, v6, :L38
    const/16 v6, 261
    if-eq v1, v6, :L47
    const/16 v2, 262
    if-eq v1, v2, :L38
    goto/16 :L37
  :L0
  .line 735
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
    if-lez v1, :L37
    const/high16 v1, 16544
    if-lt v0, v3, :L8
  .line 738
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v6
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v7
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v8
    invoke-direct { p0, v0, v6, v7, v8 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->distance(FFFF)F
    move-result v0
  .line 739
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v6
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v7
    add-float/2addr v6, v7
    div-float/2addr v6, v2
  .line 740
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v7
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getY(I)F
    move-result p1
    add-float/2addr v7, p1
    div-float/2addr v7, v2
  .line 742
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z
    if-eqz p1, :L37
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget p1, p1, Landroid/graphics/PointF;->x:F
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    invoke-direct { p0, p1, v6, v2, v7 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->distance(FFFF)F
    move-result p1
    cmpl-float p1, p1, v1
    if-gtz p1, :L1
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vDistStart:F
    sub-float p1, v0, p1
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    cmpl-float p1, p1, v1
    if-gtz p1, :L1
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
    if-eqz p1, :L37
  :L1
  .line 743
    iput-boolean v5, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isZooming:Z
  .line 744
    iput-boolean v5, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
  .line 747
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    float-to-double v1, p1
  .line 748
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxScale:F
    iget v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vDistStart:F
    div-float v4, v0, v4
    iget v8, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scaleStart:F
    mul-float/2addr v4, v8
    invoke-static { p1, v4 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
  .line 750
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale()F
    move-result v4
    cmpg-float p1, p1, v4
    if-gtz p1, :L2
  .line 752
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vDistStart:F
  .line 753
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale()F
    move-result p1
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scaleStart:F
  .line 754
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    invoke-virtual { p1, v6, v7 }, Landroid/graphics/PointF;->set(FF)V
  .line 755
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p1, v0 }, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V
    goto/16 :L7
  :L2
  .line 756
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panEnabled:Z
    if-eqz p1, :L5
  .line 759
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget p1, p1, Landroid/graphics/PointF;->x:F
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->x:F
    sub-float/2addr p1, v3
  .line 760
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->y:F
    iget-object v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget v4, v4, Landroid/graphics/PointF;->y:F
    sub-float/2addr v3, v4
  .line 761
    iget v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget v8, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scaleStart:F
    div-float v9, v4, v8
    mul-float/2addr p1, v9
    div-float/2addr v4, v8
    mul-float/2addr v3, v4
  .line 763
    iget-object v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    sub-float p1, v6, p1
    iput p1, v4, Landroid/graphics/PointF;->x:F
  .line 764
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    sub-float v3, v7, v3
    iput v3, p1, Landroid/graphics/PointF;->y:F
  .line 765
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result p1
    int-to-double v3, p1
    mul-double/2addr v3, v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result p1
    int-to-double v8, p1
    cmpg-double p1, v3, v8
    if-gez p1, :L3
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr p1, v3
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v3
    int-to-float v3, v3
    cmpl-float p1, p1, v3
    if-gez p1, :L4
  :L3
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result p1
    int-to-double v3, p1
    mul-double/2addr v1, v3
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result p1
    int-to-double v3, p1
    cmpg-double p1, v1, v3
    if-gez p1, :L7
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr p1, v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v1
    int-to-float v1, v1
    cmpl-float p1, p1, v1
    if-ltz p1, :L7
  :L4
  .line 766
    invoke-direct { p0, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  .line 767
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    invoke-virtual { p1, v6, v7 }, Landroid/graphics/PointF;->set(FF)V
  .line 768
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p1, v1 }, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V
  .line 769
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scaleStart:F
  .line 770
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vDistStart:F
    goto :L7
  :L5
  .line 772
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
    if-eqz p1, :L6
  .line 774
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    div-int/2addr v0, v3
    int-to-float v0, v0
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    mul-float/2addr v1, v2
    sub-float/2addr v0, v1
    iput v0, p1, Landroid/graphics/PointF;->x:F
  .line 775
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v0
    div-int/2addr v0, v3
    int-to-float v0, v0
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    mul-float/2addr v1, v2
    sub-float/2addr v0, v1
    iput v0, p1, Landroid/graphics/PointF;->y:F
    goto :L7
  :L6
  .line 778
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    div-int/2addr v0, v3
    int-to-float v0, v0
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v2
    div-int/2addr v2, v3
    int-to-float v2, v2
    mul-float/2addr v1, v2
    sub-float/2addr v0, v1
    iput v0, p1, Landroid/graphics/PointF;->x:F
  .line 779
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v0
    div-int/2addr v0, v3
    int-to-float v0, v0
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v2
    div-int/2addr v2, v3
    int-to-float v2, v2
    mul-float/2addr v1, v2
    sub-float/2addr v0, v1
    iput v0, p1, Landroid/graphics/PointF;->y:F
  :L7
  .line 782
    invoke-direct { p0, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  .line 783
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V
    goto/16 :L36
  :L8
  .line 785
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z
    if-eqz v0, :L19
  .line 788
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->y:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    mul-float/2addr v0, v2
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleThreshold:F
    add-float/2addr v0, v1
  .line 790
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F
    const/high16 v2, -16512
    cmpl-float v1, v1, v2
    if-nez v1, :L9
  .line 791
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F
  :L9
  .line 793
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    cmpl-float v1, v1, v2
    if-lez v1, :L10
    move v4, v5
  :L10
  .line 794
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    const/4 v2, 0
    invoke-virtual { v1, v2, p1 }, Landroid/graphics/PointF;->set(FF)V
  .line 796
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F
    div-float p1, v0, p1
    const/high16 v1, 16256
    sub-float p1, v1, p1
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    const/high16 v6, 16128
    mul-float/2addr p1, v6
    const v6, 1022739087
    cmpl-float v6, p1, v6
    if-gtz v6, :L11
  .line 798
    iget-boolean v6, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z
    if-eqz v6, :L18
  :L11
  .line 799
    iput-boolean v5, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z
  .line 802
    iget v6, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F
    cmpl-float v6, v6, v2
    if-lez v6, :L13
    if-eqz v4, :L12
    add-float/2addr p1, v1
    move v1, p1
    goto :L13
  :L12
    sub-float/2addr v1, p1
  :L13
  .line 806
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    float-to-double v6, p1
  .line 807
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale()F
    move-result p1
    iget v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxScale:F
    iget v8, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    mul-float/2addr v8, v1
    invoke-static { v4, v8 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    invoke-static { p1, v1 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
  .line 809
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panEnabled:Z
    if-eqz p1, :L16
  .line 810
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget p1, p1, Landroid/graphics/PointF;->x:F
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    sub-float/2addr p1, v1
  .line 811
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->y:F
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->y:F
    sub-float/2addr v1, v3
  .line 812
    iget v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scaleStart:F
    div-float v8, v3, v4
    mul-float/2addr p1, v8
    div-float/2addr v3, v4
    mul-float/2addr v1, v3
  .line 814
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget-object v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v4, v4, Landroid/graphics/PointF;->x:F
    sub-float/2addr v4, p1
    iput v4, v3, Landroid/graphics/PointF;->x:F
  .line 815
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->y:F
    sub-float/2addr v3, v1
    iput v3, p1, Landroid/graphics/PointF;->y:F
  .line 816
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result p1
    int-to-double v3, p1
    mul-double/2addr v3, v6
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result p1
    int-to-double v8, p1
    cmpg-double p1, v3, v8
    if-gez p1, :L14
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr p1, v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v1
    int-to-float v1, v1
    cmpl-float p1, p1, v1
    if-gez p1, :L15
  :L14
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result p1
    int-to-double v3, p1
    mul-double/2addr v6, v3
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result p1
    int-to-double v3, p1
    cmpg-double p1, v6, v3
    if-gez p1, :L18
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr p1, v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v1
    int-to-float v1, v1
    cmpl-float p1, p1, v1
    if-ltz p1, :L18
  :L15
  .line 817
    invoke-direct { p0, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  .line 818
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;
    invoke-virtual { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V
  .line 819
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p1, v0 }, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V
  .line 820
    iget p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scaleStart:F
    move v0, v2
    goto :L18
  :L16
  .line 823
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
    if-eqz p1, :L17
  .line 825
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v1
    div-int/2addr v1, v3
    int-to-float v1, v1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget-object v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
    iget v4, v4, Landroid/graphics/PointF;->x:F
    mul-float/2addr v2, v4
    sub-float/2addr v1, v2
    iput v1, p1, Landroid/graphics/PointF;->x:F
  .line 826
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v1
    div-int/2addr v1, v3
    int-to-float v1, v1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->y:F
    mul-float/2addr v2, v3
    sub-float/2addr v1, v2
    iput v1, p1, Landroid/graphics/PointF;->y:F
    goto :L18
  :L17
  .line 829
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v1
    div-int/2addr v1, v3
    int-to-float v1, v1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v4
    div-int/2addr v4, v3
    int-to-float v4, v4
    mul-float/2addr v2, v4
    sub-float/2addr v1, v2
    iput v1, p1, Landroid/graphics/PointF;->x:F
  .line 830
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v1
    div-int/2addr v1, v3
    int-to-float v1, v1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v4
    div-int/2addr v4, v3
    int-to-float v3, v4
    mul-float/2addr v2, v3
    sub-float/2addr v1, v2
    iput v1, p1, Landroid/graphics/PointF;->y:F
  :L18
  .line 834
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F
  .line 836
    invoke-direct { p0, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  .line 837
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V
    goto/16 :L36
  :L19
  .line 840
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isZooming:Z
    if-nez v0, :L37
  .line 843
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    sub-float/2addr v0, v2
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 844
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->y:F
    sub-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 847
    iget v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->density:F
    mul-float/2addr v3, v1
    cmpl-float v1, v0, v3
    if-gtz v1, :L20
    cmpl-float v6, v2, v3
    if-gtz v6, :L20
  .line 848
    iget-boolean v6, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
    if-eqz v6, :L37
  :L20
  .line 850
    iget-object v6, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget-object v7, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget v7, v7, Landroid/graphics/PointF;->x:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v8
    iget-object v9, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v9, v9, Landroid/graphics/PointF;->x:F
    sub-float/2addr v8, v9
    add-float/2addr v7, v8
    iput v7, v6, Landroid/graphics/PointF;->x:F
  .line 851
    iget-object v6, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget-object v7, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget v7, v7, Landroid/graphics/PointF;->y:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    iget-object v8, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v8, v8, Landroid/graphics/PointF;->y:F
    sub-float/2addr p1, v8
    add-float/2addr v7, p1
    iput v7, v6, Landroid/graphics/PointF;->y:F
  .line 853
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget p1, p1, Landroid/graphics/PointF;->x:F
  .line 854
    iget-object v6, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v6, v6, Landroid/graphics/PointF;->y:F
  .line 855
    invoke-direct { p0, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  .line 856
    iget-object v7, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v7, v7, Landroid/graphics/PointF;->x:F
    cmpl-float p1, p1, v7
    if-eqz p1, :L21
    move p1, v5
    goto :L22
  :L21
    move p1, v4
  :L22
  .line 857
    iget-object v7, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v7, v7, Landroid/graphics/PointF;->y:F
    cmpl-float v7, v6, v7
    if-eqz v7, :L23
    move v7, v5
    goto :L24
  :L23
    move v7, v4
  :L24
    if-eqz p1, :L25
    cmpl-float v8, v0, v2
    if-lez v8, :L25
  .line 858
    iget-boolean v8, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
    if-nez v8, :L25
    move v8, v5
    goto :L26
  :L25
    move v8, v4
  :L26
    if-eqz v7, :L27
    cmpl-float v0, v2, v0
    if-lez v0, :L27
  .line 859
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
    if-nez v0, :L27
    move v0, v5
    goto :L28
  :L27
    move v0, v4
  :L28
  .line 860
    iget-object v9, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v9, v9, Landroid/graphics/PointF;->y:F
    cmpl-float v6, v6, v9
    if-nez v6, :L29
    const/high16 v6, 16448
    mul-float/2addr v6, v3
    cmpl-float v6, v2, v6
    if-lez v6, :L29
    move v6, v5
    goto :L30
  :L29
    move v6, v4
  :L30
    if-nez v8, :L32
    if-nez v0, :L32
    if-eqz p1, :L31
    if-eqz v7, :L31
    if-nez v6, :L31
  .line 861
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
    if-eqz p1, :L32
  :L31
  .line 862
    iput-boolean v5, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
    goto :L34
  :L32
    if-gtz v1, :L33
    cmpl-float p1, v2, v3
    if-lez p1, :L34
  :L33
  .line 865
    iput v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
  .line 866
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;
    invoke-virtual { p1, v5 }, Landroid/os/Handler;->removeMessages(I)V
  .line 867
    invoke-direct { p0, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->requestDisallowInterceptTouchEvent(Z)V
  :L34
  .line 869
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panEnabled:Z
    if-nez p1, :L35
  .line 870
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->x:F
    iput v0, p1, Landroid/graphics/PointF;->x:F
  .line 871
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->y:F
    iput v0, p1, Landroid/graphics/PointF;->y:F
  .line 872
    invoke-direct { p0, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->requestDisallowInterceptTouchEvent(Z)V
  :L35
  .line 875
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V
  :L36
  .line 880
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;
    invoke-virtual { p1, v5 }, Landroid/os/Handler;->removeMessages(I)V
  .line 881
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
    return v5
  :L37
    return v4
  :L38
  .line 888
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;
    invoke-virtual { v1, v5 }, Landroid/os/Handler;->removeMessages(I)V
  .line 889
    iget-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z
    if-eqz v1, :L39
  .line 890
    iput-boolean v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z
  .line 891
    iget-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z
    if-nez v1, :L39
  .line 892
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    invoke-direct { p0, v1, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoom(Landroid/graphics/PointF;Landroid/graphics/PointF;)V
  :L39
  .line 895
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
    if-lez v1, :L45
    iget-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isZooming:Z
    if-nez v1, :L40
    iget-boolean v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
    if-eqz v2, :L45
  :L40
    if-eqz v1, :L42
    if-ne v0, v3, :L42
  .line 898
    iput-boolean v5, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
  .line 899
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    iget-object v6, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v6, v6, Landroid/graphics/PointF;->y:F
    invoke-virtual { v1, v2, v6 }, Landroid/graphics/PointF;->set(FF)V
  .line 900
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v1
    if-ne v1, v5, :L41
  .line 901
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getY(I)F
    move-result p1
    invoke-virtual { v1, v2, p1 }, Landroid/graphics/PointF;->set(FF)V
    goto :L42
  :L41
  .line 903
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getY(I)F
    move-result p1
    invoke-virtual { v1, v2, p1 }, Landroid/graphics/PointF;->set(FF)V
  :L42
    const/4 p1, 3
    if-ge v0, p1, :L43
  .line 908
    iput-boolean v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isZooming:Z
  :L43
    if-ge v0, v3, :L44
  .line 912
    iput-boolean v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
  .line 913
    iput v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
  :L44
  .line 916
    invoke-direct { p0, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V
    return v5
  :L45
    if-ne v0, v5, :L46
  .line 920
    iput-boolean v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isZooming:Z
  .line 921
    iput-boolean v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
  .line 922
    iput v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
  :L46
    return v5
  :L47
    const/4 v1, 0
  .line 707
    iput-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
  .line 708
    invoke-direct { p0, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->requestDisallowInterceptTouchEvent(Z)V
  .line 709
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
    if-lt v0, v3, :L50
  .line 711
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z
    if-eqz v0, :L48
  .line 713
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v1
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v3
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v6
    invoke-direct { p0, v0, v1, v3, v6 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->distance(FFFF)F
    move-result v0
  .line 714
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scaleStart:F
  .line 715
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vDistStart:F
  .line 716
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->y:F
    invoke-virtual { v0, v1, v3 }, Landroid/graphics/PointF;->set(FF)V
  .line 717
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v1
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v3
    add-float/2addr v1, v3
    div-float/2addr v1, v2
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v3
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getY(I)F
    move-result p1
    add-float/2addr v3, p1
    div-float/2addr v3, v2
    invoke-virtual { v0, v1, v3 }, Landroid/graphics/PointF;->set(FF)V
    goto :L49
  :L48
  .line 720
    iput v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
  :L49
  .line 723
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;
    invoke-virtual { p1, v5 }, Landroid/os/Handler;->removeMessages(I)V
    goto :L51
  :L50
  .line 724
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z
    if-nez v0, :L51
  .line 726
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/PointF;->set(FF)V
  .line 727
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    invoke-virtual { v0, v1, p1 }, Landroid/graphics/PointF;->set(FF)V
  .line 730
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->handler:Landroid/os/Handler;
    const-wide/16 v0, 600
    invoke-virtual { p1, v5, v0, v1 }, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
  :L51
    return v5
.end method

.method private preDraw()V
  .registers 5
  .line 1344
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    if-eqz v0, :L3
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v0
    if-eqz v0, :L3
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    if-lez v0, :L3
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    if-gtz v0, :L0
    goto :L3
  :L0
  .line 1349
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;
    if-eqz v0, :L2
  .line 1350
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
  .line 1351
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-nez v0, :L1
  .line 1352
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct { v0 }, Landroid/graphics/PointF;-><init>()V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
  :L1
  .line 1354
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->x:F
    mul-float/2addr v2, v3
    sub-float/2addr v1, v2
    iput v1, v0, Landroid/graphics/PointF;->x:F
  .line 1355
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->y:F
    mul-float/2addr v2, v3
    sub-float/2addr v1, v2
    iput v1, v0, Landroid/graphics/PointF;->y:F
    const/4 v0, 0
  .line 1356
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
  .line 1357
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;
    const/4 v0, 1
  .line 1358
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  .line 1359
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V
  :L2
    const/4 v0, 0
  .line 1363
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  :L3
    return-void
.end method

.method private px(I)I
  .registers 3
  .line 2354
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->density:F
    int-to-float p1, p1
    mul-float/2addr v0, p1
    float-to-int p1, v0
    return p1
.end method

.method private refreshRequiredTiles(Z)V
  .registers 10
  .line 1292
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    if-eqz v0, :L7
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    if-nez v0, :L0
    goto/16 :L7
  :L0
  .line 1294
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->calculateInSampleSize(F)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 1298
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    invoke-interface { v1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L7
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 1299
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;
  .line 1300
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    move-result v4
    const/4 v5, 0
    const/4 v6, 0
    if-lt v4, v0, :L3
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    move-result v4
    if-le v4, v0, :L4
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    move-result v4
    iget v7, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    if-eq v4, v7, :L4
  :L3
  .line 1301
    invoke-static { v3, v6 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
  .line 1302
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v4
    if-eqz v4, :L4
  .line 1303
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->recycle()V
  .line 1304
    invoke-static { v3, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$502(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  :L4
  .line 1307
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    move-result v4
    const/4 v7, 1
    if-ne v4, v0, :L6
  .line 1308
    invoke-direct { p0, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileVisible(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    move-result v4
    if-eqz v4, :L5
  .line 1309
    invoke-static { v3, v7 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
  .line 1310
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    move-result v4
    if-nez v4, :L2
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v4
    if-nez v4, :L2
    if-eqz p1, :L2
  .line 1311
    new-instance v4, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;
    iget-object v5, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    invoke-direct { v4, p0, v5, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)V
  .line 1312
    invoke-direct { p0, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V
    goto :L2
  :L5
  .line 1314
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    move-result v4
    iget v7, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    if-eq v4, v7, :L2
  .line 1315
    invoke-static { v3, v6 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
  .line 1316
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v4
    if-eqz v4, :L2
  .line 1317
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->recycle()V
  .line 1318
    invoke-static { v3, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$502(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    goto :L2
  :L6
  .line 1321
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    move-result v4
    iget v5, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    if-ne v4, v5, :L2
  .line 1322
    invoke-static { v3, v7 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
    goto/16 :L2
  :L7
    return-void
.end method

.method private requestDisallowInterceptTouchEvent(Z)V
  .registers 3
  .line 930
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L0
  .line 932
    invoke-interface { v0, p1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L0
    return-void
.end method

.method private reset(Z)V
  .catchall { :L0 .. :L1 } :L4
  .registers 7
  .line 480
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "reset newImage="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    new-array v2, v1, [Ljava/lang/Object;
    invoke-direct { p0, v0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
    const/4 v0, 0
  .line 481
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
  .line 482
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scaleStart:F
    const/4 v2, 0
  .line 483
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
  .line 484
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
  .line 485
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;
  .line 486
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v3
    iput-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;
  .line 487
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
  .line 488
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
  .line 489
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isZooming:Z
  .line 490
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
  .line 491
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z
  .line 492
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
  .line 493
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
  .line 494
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
  .line 495
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vDistStart:F
  .line 496
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleLastDistance:F
  .line 497
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleMoved:Z
  .line 498
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;
  .line 499
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;
  .line 500
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;
  .line 501
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
  .line 502
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
  .line 503
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
  .line 504
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;
    if-eqz p1, :L5
  .line 506
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;
  .line 507
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { p1 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 509
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    if-eqz p1, :L1
  .line 510
    invoke-interface { p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;->recycle()V
  .line 511
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
  :L1
  .line 514
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { p1 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 516
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-eqz p1, :L2
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
    if-nez v0, :L2
  .line 517
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->recycle()V
  :L2
  .line 519
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-eqz p1, :L3
    iget-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
    if-eqz p1, :L3
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    if-eqz p1, :L3
  .line 520
    invoke-interface { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;->onPreviewReleased()V
  :L3
  .line 522
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
  .line 523
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
  .line 524
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sOrientation:I
  .line 525
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;
  .line 526
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;
  .line 527
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->readySent:Z
  .line 528
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z
  .line 529
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
  .line 530
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z
  .line 531
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
    goto :L5
  :L4
    move-exception p1
  .line 514
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw p1
  :L5
  .line 533
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    if-eqz p1, :L9
  .line 534
    invoke-interface { p1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L6
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 535
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L7
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L6
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;
  .line 536
    invoke-static { v3, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$402(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Z)Z
  .line 537
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v4
    if-eqz v4, :L7
  .line 538
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->recycle()V
  .line 539
    invoke-static { v3, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$502(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    goto :L7
  :L8
  .line 543
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
  :L9
  .line 545
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setGestureDetector(Landroid/content/Context;)V
    return-void
.end method

.method private restoreState(Lcom/davemorrissey/labs/subscaleview/ImageViewState;)V
  .registers 4
    if-eqz p1, :L0
  .line 1929
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->getOrientation()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1930
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->getOrientation()I
    move-result v0
    iput v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->orientation:I
  .line 1931
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->getScale()F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;
  .line 1932
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->getCenter()Landroid/graphics/PointF;
    move-result-object p1
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
  .line 1933
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  :L0
    return-void
.end method

.method private sHeight()I
  .registers 3
  .line 1984
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v0
    const/16 v1, 90
    if-eq v0, v1, :L1
    const/16 v1, 270
    if-ne v0, v1, :L0
    goto :L1
  :L0
  .line 1988
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    return v0
  :L1
  .line 1986
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    return v0
.end method

.method private sWidth()I
  .registers 3
  .line 1971
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v0
    const/16 v1, 90
    if-eq v0, v1, :L1
    const/16 v1, 270
    if-ne v0, v1, :L0
    goto :L1
  :L0
  .line 1975
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    return v0
  :L1
  .line 1973
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    return v0
.end method

.method private sendStateChanged(FLandroid/graphics/PointF;I)V
  .registers 6
  .line 2881
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onStateChangedListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;
    if-eqz v0, :L0
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    cmpl-float p1, v1, p1
    if-eqz p1, :L0
  .line 2882
    invoke-interface { v0, v1, p3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;->onScaleChanged(FI)V
  :L0
  .line 2884
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onStateChangedListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p1, p2 }, Landroid/graphics/PointF;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L1
  .line 2885
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onStateChangedListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;
    move-result-object p2
    invoke-interface { p1, p2, p3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;->onCenterChanged(Landroid/graphics/PointF;I)V
  :L1
    return-void
.end method

.method private setGestureDetector(Landroid/content/Context;)V
  .registers 4
  .line 549
    new-instance v0, Landroid/view/GestureDetector;
    new-instance v1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$2;
    invoke-direct { v1, p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$2;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;)V
    invoke-direct { v0, p1, v1 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->detector:Landroid/view/GestureDetector;
  .line 600
    new-instance v0, Landroid/view/GestureDetector;
    new-instance v1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$3;
    invoke-direct { v1, p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$3;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;)V
    invoke-direct { v0, p1, v1 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->singleDetector:Landroid/view/GestureDetector;
    return-void
.end method

.method private setMatrixArray([FFFFFFFFF)V
  .registers 11
    const/4 v0, 0
  .line 1156
    aput p2, p1, v0
    const/4 p2, 1
  .line 1157
    aput p3, p1, p2
    const/4 p2, 2
  .line 1158
    aput p4, p1, p2
    const/4 p2, 3
  .line 1159
    aput p5, p1, p2
    const/4 p2, 4
  .line 1160
    aput p6, p1, p2
    const/4 p2, 5
  .line 1161
    aput p7, p1, p2
    const/4 p2, 6
  .line 1162
    aput p8, p1, p2
    const/4 p2, 7
  .line 1163
    aput p9, p1, p2
    return-void
.end method

.method public static setPreferredBitmapConfig(Landroid/graphics/Bitmap$Config;)V
  .registers 1
  .line 358
    sput-object p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->preferredBitmapConfig:Landroid/graphics/Bitmap$Config;
    return-void
.end method

.method private sourceToViewRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
  .registers 6
  .line 2224
    iget v0, p1, Landroid/graphics/Rect;->left:I
    int-to-float v0, v0
  .line 2225
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F
    move-result v0
    float-to-int v0, v0
    iget v1, p1, Landroid/graphics/Rect;->top:I
    int-to-float v1, v1
  .line 2226
    invoke-direct { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F
    move-result v1
    float-to-int v1, v1
    iget v2, p1, Landroid/graphics/Rect;->right:I
    int-to-float v2, v2
  .line 2227
    invoke-direct { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F
    move-result v2
    float-to-int v2, v2
    iget p1, p1, Landroid/graphics/Rect;->bottom:I
    int-to-float p1, p1
  .line 2228
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F
    move-result p1
    float-to-int p1, p1
  .line 2224
    invoke-virtual { p2, v0, v1, v2, p1 }, Landroid/graphics/Rect;->set(IIII)V
    return-void
.end method

.method private sourceToViewX(F)F
  .registers 4
  .line 2159
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-nez v0, :L0
    const/high16 p1, 32704
    return p1
  :L0
  .line 2160
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    mul-float/2addr p1, v1
    iget v0, v0, Landroid/graphics/PointF;->x:F
    add-float/2addr p1, v0
    return p1
.end method

.method private sourceToViewY(F)F
  .registers 4
  .line 2167
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-nez v0, :L0
    const/high16 p1, 32704
    return p1
  :L0
  .line 2168
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    mul-float/2addr p1, v1
    iget v0, v0, Landroid/graphics/PointF;->y:F
    add-float/2addr p1, v0
    return p1
.end method

.method private tileVisible(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
  .registers 7
    const/4 v0, 0
  .line 1333
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F
    move-result v1
  .line 1334
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v2
    int-to-float v2, v2
    invoke-direct { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F
    move-result v2
  .line 1335
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F
    move-result v0
  .line 1336
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v3
    int-to-float v3, v3
    invoke-direct { p0, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F
    move-result v3
  .line 1337
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v4
    iget v4, v4, Landroid/graphics/Rect;->right:I
    int-to-float v4, v4
    cmpl-float v1, v1, v4
    if-gtz v1, :L0
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v1, v1
    cmpl-float v1, v1, v2
    if-gtz v1, :L0
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-gtz v0, :L0
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object p1
    iget p1, p1, Landroid/graphics/Rect;->top:I
    int-to-float p1, p1
    cmpl-float p1, p1, v3
    if-gtz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private vTranslateForSCenter(FFF)Landroid/graphics/PointF;
  .registers 10
  .line 2239
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I
    move-result v0
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v1, v2
    div-int/lit8 v1, v1, 2
    add-int/2addr v0, v1
  .line 2240
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I
    move-result v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    div-int/lit8 v2, v2, 2
    add-int/2addr v1, v2
  .line 2241
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    if-nez v2, :L0
  .line 2242
    new-instance v2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    new-instance v3, Landroid/graphics/PointF;
    const/4 v4, 0
    invoke-direct { v3, v4, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v5, 0
    invoke-direct { v2, v4, v3, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
    iput-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
  :L0
  .line 2244
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    invoke-static { v2, p3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4702(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;F)F
  .line 2245
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    invoke-static { v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;
    move-result-object v2
    int-to-float v0, v0
    mul-float/2addr p1, p3
    sub-float/2addr v0, p1
    int-to-float p1, v1
    mul-float/2addr p2, p3
    sub-float/2addr p1, p2
    invoke-virtual { v2, v0, p1 }, Landroid/graphics/PointF;->set(FF)V
    const/4 p1, 1
  .line 2246
    iget-object p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    invoke-direct { p0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(ZLcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V
  .line 2247
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->satTemp:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;->access$4800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;
    move-result-object p1
    return-object p1
.end method

.method private viewToSourceX(F)F
  .registers 3
  .line 2048
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-nez v0, :L0
    const/high16 p1, 32704
    return p1
  :L0
  .line 2049
    iget v0, v0, Landroid/graphics/PointF;->x:F
    sub-float/2addr p1, v0
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    div-float/2addr p1, v0
    return p1
.end method

.method private viewToSourceY(F)F
  .registers 3
  .line 2056
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-nez v0, :L0
    const/high16 p1, 32704
    return p1
  :L0
  .line 2057
    iget v0, v0, Landroid/graphics/PointF;->y:F
    sub-float/2addr p1, v0
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    div-float/2addr p1, v0
    return p1
.end method

.method public animateCenter(Landroid/graphics/PointF;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
  .registers 4
  .line 2899
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 2902
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    invoke-direct { v0, p0, p1, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/graphics/PointF;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
    return-object v0
.end method

.method public animateScale(F)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
  .registers 4
  .line 2913
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 2916
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    invoke-direct { v0, p0, p1, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;FLcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
    return-object v0
.end method

.method public animateScaleAndCenter(FLandroid/graphics/PointF;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
  .registers 5
  .line 2928
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 2931
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;
    invoke-direct { v0, p0, p1, p2, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$AnimationBuilder;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;FLandroid/graphics/PointF;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
    return-object v0
.end method

.method public final getAppliedOrientation()I
  .registers 2
  .line 2670
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v0
    return v0
.end method

.method public final getCenter()Landroid/graphics/PointF;
  .registers 3
  .line 2557
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 2558
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v0, v0
    int-to-float v1, v1
  .line 2559
    invoke-virtual { p0, v0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceCoord(FF)Landroid/graphics/PointF;
    move-result-object v0
    return-object v0
.end method

.method public getMaxScale()F
  .registers 2
  .line 2522
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxScale:F
    return v0
.end method

.method public final getMinScale()F
  .registers 2
  .line 2530
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale()F
    move-result v0
    return v0
.end method

.method public final getOrientation()I
  .registers 2
  .line 2661
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->orientation:I
    return v0
.end method

.method public final getPanRemaining(Landroid/graphics/RectF;)V
  .registers 8
  .line 2420
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 2424
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v0, v1
  .line 2425
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v1, v2
  .line 2427
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panLimit:I
    const/4 v3, 3
    const/4 v4, 2
    const/4 v5, 0
    if-ne v2, v3, :L1
  .line 2428
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v3
    div-int/2addr v3, v4
    int-to-float v3, v3
    sub-float/2addr v2, v3
    neg-float v2, v2
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, p1, Landroid/graphics/RectF;->top:F
  .line 2429
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v3
    div-int/2addr v3, v4
    int-to-float v3, v3
    sub-float/2addr v2, v3
    neg-float v2, v2
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, p1, Landroid/graphics/RectF;->left:F
  .line 2430
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v3
    div-int/2addr v3, v4
    int-to-float v3, v3
    sub-float/2addr v3, v1
    sub-float/2addr v2, v3
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p1, Landroid/graphics/RectF;->bottom:F
  .line 2431
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v2
    div-int/2addr v2, v4
    int-to-float v2, v2
    sub-float/2addr v2, v0
    sub-float/2addr v1, v2
    invoke-static { v5, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p1, Landroid/graphics/RectF;->right:F
    goto :L3
  :L1
    if-ne v2, v4, :L2
  .line 2433
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr v2, v3
    neg-float v2, v2
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, p1, Landroid/graphics/RectF;->top:F
  .line 2434
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr v2, v3
    neg-float v2, v2
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, p1, Landroid/graphics/RectF;->left:F
  .line 2435
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    add-float/2addr v2, v1
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p1, Landroid/graphics/RectF;->bottom:F
  .line 2436
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    add-float/2addr v1, v0
    invoke-static { v5, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p1, Landroid/graphics/RectF;->right:F
    goto :L3
  :L2
  .line 2438
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    neg-float v2, v2
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, p1, Landroid/graphics/RectF;->top:F
  .line 2439
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    neg-float v2, v2
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, p1, Landroid/graphics/RectF;->left:F
  .line 2440
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    add-float/2addr v1, v2
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    invoke-static { v5, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p1, Landroid/graphics/RectF;->bottom:F
  .line 2441
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    add-float/2addr v0, v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v1
    int-to-float v1, v1
    sub-float/2addr v0, v1
    invoke-static { v5, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p1, Landroid/graphics/RectF;->right:F
  :L3
    return-void
.end method

.method public final getSHeight()I
  .registers 2
  .line 2652
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    return v0
.end method

.method public final getSWidth()I
  .registers 2
  .line 2643
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    return v0
.end method

.method public final getScale()F
  .registers 2
  .line 2567
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    return v0
.end method

.method public final getState()Lcom/davemorrissey/labs/subscaleview/ImageViewState;
  .registers 5
  .line 2680
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-eqz v0, :L0
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    if-lez v0, :L0
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    if-lez v0, :L0
  .line 2682
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/ImageViewState;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getScale()F
    move-result v1
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getOrientation()I
    move-result v3
    invoke-direct { v0, v1, v2, v3 }, Lcom/davemorrissey/labs/subscaleview/ImageViewState;-><init>(FLandroid/graphics/PointF;I)V
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method public hasImage()Z
  .registers 2
  .line 2851
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    return v0
.end method

.method public final isImageLoaded()Z
  .registers 2
  .line 2626
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->imageLoadedSent:Z
    return v0
.end method

.method public final isPanEnabled()Z
  .registers 2
  .line 2724
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panEnabled:Z
    return v0
.end method

.method public final isQuickScaleEnabled()Z
  .registers 2
  .line 2708
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleEnabled:Z
    return v0
.end method

.method public final isReady()Z
  .registers 2
  .line 2607
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->readySent:Z
    return v0
.end method

.method public final isZoomEnabled()Z
  .registers 2
  .line 2692
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .catch Ljava/lang/Exception; { :L9 .. :L10 } :L11
  .registers 32
    move-object/from16 v11, p0
    move-object/from16 v12, p1
  .line 971
    invoke-super/range { p0 .. p1 }, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
  .line 972
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->createPaints()V
  .line 975
    iget v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    if-eqz v0, :L53
    iget v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    if-eqz v0, :L53
    invoke-virtual/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    if-eqz v0, :L53
    invoke-virtual/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v0
    if-nez v0, :L0
    goto/16 :L53
  :L0
  .line 980
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    if-nez v0, :L1
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->decoder:Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    if-eqz v0, :L1
  .line 981
    invoke-direct/range { p0 .. p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getMaxBitmapDimensions(Landroid/graphics/Canvas;)Landroid/graphics/Point;
    move-result-object v0
    invoke-direct { v11, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->initialiseBaseLayer(Landroid/graphics/Point;)V
  :L1
  .line 987
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->checkReady()Z
    move-result v0
    if-nez v0, :L2
    return-void
  :L2
  .line 992
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->preDraw()V
  .line 995
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    const/4 v9, 1
    const/4 v10, 0
    const/4 v13, 0
    if-eqz v0, :L14
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v0
    if-eqz v0, :L14
  .line 997
    iget v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
  .line 998
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;
    if-nez v1, :L3
    new-instance v1, Landroid/graphics/PointF;
    invoke-direct { v1, v13, v13 }, Landroid/graphics/PointF;-><init>(FF)V
    iput-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;
  :L3
  .line 999
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { v1, v2 }, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V
  .line 1001
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    move-result-wide v3
    sub-long/2addr v1, v3
  .line 1002
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    move-result-wide v3
    cmp-long v3, v1, v3
    if-lez v3, :L4
    move v14, v9
    goto :L5
  :L4
    move v14, v10
  :L5
  .line 1003
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    move-result-wide v3
    invoke-static { v1, v2, v3, v4 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide v15
  .line 1004
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3400(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)I
    move-result v2
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    move-result v5
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3600(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    move-result v1
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    move-result v3
    sub-float v6, v1, v3
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    move-result-wide v7
    move-object/from16 v1, p0
    move-wide v3, v15
    invoke-direct/range { v1 .. v8 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->ease(IJFFJ)F
    move-result v1
    iput v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
  .line 1007
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3400(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)I
    move-result v2
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v1
    iget v5, v1, Landroid/graphics/PointF;->x:F
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v1
    iget v1, v1, Landroid/graphics/PointF;->x:F
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v3
    iget v3, v3, Landroid/graphics/PointF;->x:F
    sub-float v6, v1, v3
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    move-result-wide v7
    move-object/from16 v1, p0
    move-wide v3, v15
    invoke-direct/range { v1 .. v8 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->ease(IJFFJ)F
    move-result v17
  .line 1008
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3400(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)I
    move-result v2
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v1
    iget v5, v1, Landroid/graphics/PointF;->y:F
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v1
    iget v1, v1, Landroid/graphics/PointF;->y:F
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v3
    iget v3, v3, Landroid/graphics/PointF;->y:F
    sub-float v6, v1, v3
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    move-result-wide v7
    move-object/from16 v1, p0
    move-wide v3, v15
    invoke-direct/range { v1 .. v8 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->ease(IJFFJ)F
    move-result v1
  .line 1010
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v3, v2, Landroid/graphics/PointF;->x:F
    iget-object v4, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v4
    iget v4, v4, Landroid/graphics/PointF;->x:F
    invoke-direct { v11, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F
    move-result v4
    sub-float v4, v4, v17
    sub-float/2addr v3, v4
    iput v3, v2, Landroid/graphics/PointF;->x:F
  .line 1011
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v3, v2, Landroid/graphics/PointF;->y:F
    iget-object v4, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v4
    iget v4, v4, Landroid/graphics/PointF;->y:F
    invoke-direct { v11, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F
    move-result v4
    sub-float/2addr v4, v1
    sub-float/2addr v3, v4
    iput v3, v2, Landroid/graphics/PointF;->y:F
    if-nez v14, :L7
  .line 1014
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    move-result v1
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3600(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    move-result v2
    cmpl-float v1, v1, v2
    if-nez v1, :L6
    goto :L7
  :L6
    move v1, v10
    goto :L8
  :L7
    move v1, v9
  :L8
    invoke-direct { v11, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  .line 1015
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3900(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)I
    move-result v2
    invoke-direct { v11, v0, v1, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sendStateChanged(FLandroid/graphics/PointF;I)V
  .line 1016
    invoke-direct { v11, v14 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V
    if-eqz v14, :L13
  .line 1018
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;
    move-result-object v0
    if-eqz v0, :L12
  :L9
  .line 1020
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;
    move-result-object v0
    invoke-interface { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;->onComplete()V
  :L10
    goto :L12
  :L11
    move-exception v0
  .line 1022
    sget-object v1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;
    const-string v2, "Error thrown by animation listener"
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L12
    const/4 v0, 0
  .line 1025
    iput-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
  :L13
  .line 1027
    invoke-virtual/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  :L14
  .line 1030
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    const/16 v14, 270
    const/16 v8, 90
    const/16 v7, 180
    const/16 v6, 15
    const/4 v5, 5
    if-eqz v0, :L35
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isBaseLayerReady()Z
    move-result v0
    if-eqz v0, :L35
  .line 1033
    iget v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fullImageSampleSize:I
    iget v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { v11, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->calculateInSampleSize(F)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 1037
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    invoke-interface { v1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
    move v13, v10
  :L15
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L18
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 1038
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    if-ne v3, v0, :L15
  .line 1039
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L16
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L15
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;
  .line 1040
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$400(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    move-result v4
    if-eqz v4, :L16
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    move-result v4
    if-nez v4, :L17
    invoke-static { v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v3
    if-nez v3, :L16
  :L17
    move v13, v9
    goto :L16
  :L18
  .line 1048
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileMap:Ljava/util/Map;
    invoke-interface { v1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v16
  :L19
    invoke-interface/range { v16 .. v16 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L34
    invoke-interface/range { v16 .. v16 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 1049
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    if-eq v2, v0, :L21
    if-eqz v13, :L20
    goto :L21
  :L20
    move v4, v6
    move v15, v7
    move/from16 v20, v13
    move v13, v8
    goto/16 :L33
  :L21
  .line 1050
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v17
  :L22
    invoke-interface/range { v17 .. v17 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L20
    invoke-interface/range { v17 .. v17 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    move-object/from16 v18, v1
    check-cast v18, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;
  .line 1051
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v2
    invoke-direct { v11, v1, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
  .line 1052
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    move-result v1
    if-nez v1, :L29
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v1
    if-eqz v1, :L29
  .line 1053
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;
    if-eqz v1, :L23
  .line 1054
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v1, v2 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  :L23
  .line 1056
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    if-nez v1, :L24
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
  :L24
  .line 1057
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    invoke-virtual { v1 }, Landroid/graphics/Matrix;->reset()V
  .line 1058
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->srcArray:[F
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    int-to-float v9, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    int-to-float v10, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    int-to-float v4, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    int-to-float v3, v1
    const/16 v19, 0
    const/16 v20, 0
    const/16 v21, 0
    const/16 v22, 0
    move-object/from16 v1, p0
    move/from16 v23, v3
    move/from16 v3, v19
    move/from16 v19, v4
    move/from16 v4, v20
    move/from16 v20, v13
    move v13, v5
    move v5, v9
    move v9, v6
    move/from16 v6, v21
    move v15, v7
    move v7, v10
    move v10, v8
    move/from16 v8, v19
    move/from16 v9, v22
    move v13, v10
    move/from16 v10, v23
    invoke-direct/range { v1 .. v10 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V
  .line 1059
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v1
    if-nez v1, :L25
  .line 1060
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->dstArray:[F
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v3, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v4, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v5, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v6, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v7, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v8, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v9, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v10, v1
    move-object/from16 v1, p0
    invoke-direct/range { v1 .. v10 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V
    goto/16 :L28
  :L25
  .line 1061
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v1
    if-ne v1, v13, :L26
  .line 1062
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->dstArray:[F
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v3, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v4, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v5, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v6, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v7, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v8, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v9, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v10, v1
    move-object/from16 v1, p0
    invoke-direct/range { v1 .. v10 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V
    goto/16 :L28
  :L26
  .line 1063
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v1
    if-ne v1, v15, :L27
  .line 1064
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->dstArray:[F
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v3, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v4, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v5, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v6, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v7, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v8, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v9, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v10, v1
    move-object/from16 v1, p0
    invoke-direct/range { v1 .. v10 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V
    goto :L28
  :L27
  .line 1065
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v1
    if-ne v1, v14, :L28
  .line 1066
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->dstArray:[F
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v3, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v4, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v5, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v6, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v7, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v8, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v9, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v10, v1
    move-object/from16 v1, p0
    invoke-direct/range { v1 .. v10 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMatrixArray([FFFFFFFFF)V
  :L28
  .line 1068
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->srcArray:[F
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->dstArray:[F
    const/16 v28, 0
    const/16 v29, 4
    const/16 v26, 0
    move-object/from16 v24, v1
    move-object/from16 v25, v2
    move-object/from16 v27, v3
    invoke-virtual/range { v24 .. v29 }, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z
  .line 1069
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    move-result-object v1
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v1, v2, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 1070
    iget-boolean v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug:Z
    if-eqz v1, :L30
  .line 1071
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v1, v2 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    goto :L30
  :L29
    move v15, v7
    move/from16 v20, v13
    move v13, v8
  .line 1073
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4000(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    move-result v1
    if-eqz v1, :L30
    iget-boolean v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug:Z
    if-eqz v1, :L30
  .line 1074
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    const/4 v2, 5
    invoke-direct { v11, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v3
    add-int/2addr v1, v3
    int-to-float v1, v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v2
    iget v2, v2, Landroid/graphics/Rect;->top:I
    const/16 v3, 35
    invoke-direct { v11, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v4
    add-int/2addr v2, v4
    int-to-float v2, v2
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
    const-string v4, "LOADING"
    invoke-virtual { v12, v4, v1, v2, v3 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  :L30
  .line 1076
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$400(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    move-result v1
    if-eqz v1, :L31
    iget-boolean v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug:Z
    if-eqz v1, :L31
  .line 1077
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "ISS "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4300(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " RECT "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v2
    iget v2, v2, Landroid/graphics/Rect;->top:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ","
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v3
    iget v3, v3, Landroid/graphics/Rect;->left:I
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v3
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4100(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v2
    iget v2, v2, Landroid/graphics/Rect;->right:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v2
    iget v2, v2, Landroid/graphics/Rect;->left:I
    const/4 v3, 5
    invoke-direct { v11, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v4
    add-int/2addr v2, v4
    int-to-float v2, v2
    invoke-static/range { v18 .. v18 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;->access$4200(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    move-result-object v3
    iget v3, v3, Landroid/graphics/Rect;->top:I
    const/16 v4, 15
    invoke-direct { v11, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v5
    add-int/2addr v3, v5
    int-to-float v3, v3
    iget-object v5, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v1, v2, v3, v5 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    goto :L32
  :L31
    const/16 v4, 15
  :L32
    move v6, v4
    move v8, v13
    move v7, v15
    move/from16 v13, v20
    const/4 v5, 5
    goto/16 :L22
  :L33
    move v6, v4
    move v8, v13
    move v7, v15
    move/from16 v13, v20
    const/4 v5, 5
    goto/16 :L19
  :L34
    move v4, v6
    goto/16 :L48
  :L35
    move v4, v6
    move v15, v7
    move v1, v13
    move v13, v8
  .line 1083
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L48
  .line 1085
    iget v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
  .line 1086
    iget-boolean v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z
    if-eqz v3, :L36
  .line 1087
    iget v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    int-to-float v3, v3
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v3, v0
    mul-float/2addr v2, v3
  .line 1088
    iget v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    int-to-float v3, v3
    iget-object v5, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v5 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v5
    int-to-float v5, v5
    div-float/2addr v3, v5
    mul-float/2addr v0, v3
    goto :L37
  :L36
    move v0, v2
  :L37
  .line 1091
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    if-nez v3, :L38
    new-instance v3, Landroid/graphics/Matrix;
    invoke-direct { v3 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
  :L38
  .line 1092
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    invoke-virtual { v3 }, Landroid/graphics/Matrix;->reset()V
  .line 1093
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    invoke-virtual { v3, v2, v0 }, Landroid/graphics/Matrix;->postScale(FF)Z
  .line 1094
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Landroid/graphics/Matrix;->postRotate(F)Z
  .line 1095
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v3, v3, Landroid/graphics/PointF;->y:F
    invoke-virtual { v0, v2, v3 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 1097
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v0
    if-ne v0, v15, :L39
  .line 1098
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    iget v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    int-to-float v3, v3
    mul-float/2addr v3, v2
    iget v5, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    int-to-float v5, v5
    mul-float/2addr v2, v5
    invoke-virtual { v0, v3, v2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
    goto :L41
  :L39
  .line 1099
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v0
    if-ne v0, v13, :L40
  .line 1100
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    iget v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    int-to-float v3, v3
    mul-float/2addr v2, v3
    invoke-virtual { v0, v2, v1 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
    goto :L41
  :L40
  .line 1101
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getRequiredRotation()I
    move-result v0
    if-ne v0, v14, :L41
  .line 1102
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    iget v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    iget v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    int-to-float v3, v3
    mul-float/2addr v2, v3
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  :L41
  .line 1105
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;
    if-eqz v0, :L47
  .line 1106
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;
    if-nez v0, :L42
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;
  :L42
  .line 1107
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;
    iget-boolean v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z
    if-eqz v2, :L43
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    goto :L44
  :L43
    iget v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
  :L44
    int-to-float v2, v2
    iget-boolean v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsPreview:Z
    if-eqz v3, :L45
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    goto :L46
  :L45
    iget v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
  :L46
    int-to-float v3, v3
    invoke-virtual { v0, v1, v1, v2, v3 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 1108
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  .line 1109
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRect:Landroid/graphics/RectF;
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  :L47
  .line 1111
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmap:Landroid/graphics/Bitmap;
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->matrix:Landroid/graphics/Matrix;
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  :L48
  .line 1115
    iget-boolean v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug:Z
    if-eqz v0, :L53
  .line 1116
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Scale: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    iget v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    const-string v3, "%.2f"
    invoke-static { v1, v3, v2 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " ("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    invoke-direct/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale()F
    move-result v2
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-static { v1, v3, v2 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " - "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    iget v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxScale:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-static { v1, v3, v2 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 5
    invoke-direct { v11, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v2
    int-to-float v1, v2
    invoke-direct { v11, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v2
    int-to-float v2, v2
    iget-object v4, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v1, v2, v4 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 1117
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Translate: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-static { v1, v3, v2 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ":"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    iget-object v4, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    iget v4, v4, Landroid/graphics/PointF;->y:F
    invoke-static { v4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-static { v2, v3, v4 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v2, 5
    invoke-direct { v11, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v4
    int-to-float v2, v4
    const/16 v4, 30
    invoke-direct { v11, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v5
    int-to-float v5, v5
    iget-object v6, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v2, v5, v6 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 1118
    invoke-virtual/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;
    move-result-object v0
  .line 1120
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v5, "Source center: "
    invoke-direct { v2, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    iget v6, v0, Landroid/graphics/PointF;->x:F
    invoke-static { v6 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    filled-new-array { v6 }, [Ljava/lang/Object;
    move-result-object v6
    invoke-static { v5, v3, v6 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    iget v0, v0, Landroid/graphics/PointF;->y:F
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { v2, v3, v0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 5
    invoke-direct { v11, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v1
    int-to-float v1, v1
    const/16 v2, 45
    invoke-direct { v11, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v2
    int-to-float v2, v2
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 1121
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    const v1, -16711681
    const v2, -16776961
    const/16 v3, 20
    const/high16 v5, -1
    if-eqz v0, :L49
  .line 1122
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$4400(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v0
    invoke-virtual { v11, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object v0
  .line 1123
    iget-object v6, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v6 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$4500(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v6
    invoke-virtual { v11, v6 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object v6
  .line 1124
    iget-object v7, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v7 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$3800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    move-result-object v7
    invoke-virtual { v11, v7 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object v7
  .line 1126
    iget v8, v0, Landroid/graphics/PointF;->x:F
    iget v0, v0, Landroid/graphics/PointF;->y:F
    const/16 v9, 10
    invoke-direct { v11, v9 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v9
    int-to-float v9, v9
    iget-object v10, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v8, v0, v9, v10 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 1127
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v5 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1129
    iget v0, v6, Landroid/graphics/PointF;->x:F
    iget v6, v6, Landroid/graphics/PointF;->y:F
    invoke-direct { v11, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v8
    int-to-float v8, v8
    iget-object v9, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v6, v8, v9 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 1130
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1132
    iget v0, v7, Landroid/graphics/PointF;->x:F
    iget v6, v7, Landroid/graphics/PointF;->y:F
    const/16 v7, 25
    invoke-direct { v11, v7 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v7
    int-to-float v7, v7
    iget-object v8, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v6, v7, v8 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 1133
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1134
    invoke-virtual/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    invoke-virtual/range { p0 .. p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v6
    div-int/lit8 v6, v6, 2
    int-to-float v6, v6
    invoke-direct { v11, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v7
    int-to-float v7, v7
    iget-object v8, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v6, v7, v8 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L49
  .line 1136
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    if-eqz v0, :L50
  .line 1137
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v5 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1138
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->x:F
    iget-object v5, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    iget v5, v5, Landroid/graphics/PointF;->y:F
    invoke-direct { v11, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v3
    int-to-float v3, v3
    iget-object v6, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v5, v3, v6 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L50
  .line 1140
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;
    if-eqz v0, :L51
  .line 1141
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1142
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->x:F
    invoke-direct { v11, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F
    move-result v0
    iget-object v2, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->y:F
    invoke-direct { v11, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F
    move-result v2
    const/16 v3, 35
    invoke-direct { v11, v3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v3
    int-to-float v3, v3
    iget-object v5, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v2, v3, v5 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L51
  .line 1144
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;
    if-eqz v0, :L52
    iget-boolean v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z
    if-eqz v0, :L52
  .line 1145
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1146
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->x:F
    iget-object v1, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->y:F
    invoke-direct { v11, v4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->px(I)I
    move-result v2
    int-to-float v2, v2
    iget-object v3, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    invoke-virtual { v12, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L52
  .line 1148
    iget-object v0, v11, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
    const v1, -65281
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  :L53
    return-void
.end method

.method protected onImageLoaded()V
  .registers 1
    return-void
.end method

.method protected onMeasure(II)V
  .registers 8
  .line 629
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 630
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
  .line 631
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
  .line 632
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p2
    const/4 v2, 1
    const/4 v3, 0
    const/high16 v4, 16384
    if-eq v0, v4, :L0
    move v0, v2
    goto :L1
  :L0
    move v0, v3
  :L1
    if-eq v1, v4, :L2
    goto :L3
  :L2
    move v2, v3
  :L3
  .line 637
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    if-lez v1, :L6
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    if-lez v1, :L6
    if-eqz v0, :L4
    if-eqz v2, :L4
  .line 639
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result p1
  .line 640
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result p2
    goto :L6
  :L4
    if-eqz v2, :L5
  .line 642
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result p2
    int-to-double v0, p2
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result p2
    int-to-double v2, p2
    div-double/2addr v0, v2
    int-to-double v2, p1
    mul-double/2addr v0, v2
    double-to-int p2, v0
    goto :L6
  :L5
    if-eqz v0, :L6
  .line 644
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result p1
    int-to-double v0, p1
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result p1
    int-to-double v2, p1
    div-double/2addr v0, v2
    int-to-double v2, p2
    mul-double/2addr v0, v2
    double-to-int p1, v0
  :L6
  .line 647
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getSuggestedMinimumWidth()I
    move-result v0
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result p1
  .line 648
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getSuggestedMinimumHeight()I
    move-result v0
    invoke-static { p2, v0 }, Ljava/lang/Math;->max(II)I
    move-result p2
  .line 649
    invoke-virtual { p0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMeasuredDimension(II)V
    return-void
.end method

.method protected onReady()V
  .registers 1
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 5
  .line 614
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    filled-new-array { p3, p4, p1, p2 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p2, "onSizeChanged %dx%d -> %dx%d"
    invoke-direct { p0, p2, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 615
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getCenter()Landroid/graphics/PointF;
    move-result-object p1
  .line 616
    iget-boolean p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->readySent:Z
    if-eqz p2, :L0
    if-eqz p1, :L0
    const/4 p2, 0
  .line 617
    iput-object p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
  .line 618
    iget p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-static { p2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p2
    iput-object p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;
  .line 619
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
  :L0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 8
  .line 658
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    const/4 v1, 1
    if-eqz v0, :L0
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$2700(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Z
    move-result v0
    if-nez v0, :L0
  .line 659
    invoke-direct { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->requestDisallowInterceptTouchEvent(Z)V
    return v1
  :L0
  .line 662
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    if-eqz v0, :L4
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;
    move-result-object v0
    if-eqz v0, :L4
  :L1
  .line 664
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;->access$2800(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;
    move-result-object v0
    invoke-interface { v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;->onInterruptedByUser()V
  :L2
    goto :L4
  :L3
    move-exception v0
  .line 666
    sget-object v2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->TAG:Ljava/lang/String;
    const-string v3, "Error thrown by animation listener"
    invoke-static { v2, v3, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L4
    const/4 v0, 0
  .line 669
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
  .line 673
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-nez v0, :L6
  .line 674
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->singleDetector:Landroid/view/GestureDetector;
    if-eqz v0, :L5
  .line 675
    invoke-virtual { v0, p1 }, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
  :L5
    return v1
  :L6
  .line 680
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isQuickScaling:Z
    const/4 v2, 0
    if-nez v0, :L8
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->detector:Landroid/view/GestureDetector;
    if-eqz v0, :L7
    invoke-virtual { v0, p1 }, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L8
  :L7
  .line 681
    iput-boolean v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isZooming:Z
  .line 682
    iput-boolean v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isPanning:Z
  .line 683
    iput v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTouchCount:I
    return v1
  :L8
  .line 687
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
    const/4 v3, 0
    if-nez v0, :L9
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct { v0, v3, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateStart:Landroid/graphics/PointF;
  :L9
  .line 688
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;
    if-nez v0, :L10
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct { v0, v3, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;
  :L10
  .line 689
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
    if-nez v0, :L11
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct { v0, v3, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vCenterStart:Landroid/graphics/PointF;
  :L11
  .line 692
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
  .line 693
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;
    iget-object v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { v3, v4 }, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V
  .line 695
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onTouchEventInternal(Landroid/view/MotionEvent;)Z
    move-result v3
  .line 696
    iget-object v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;
    const/4 v5, 2
    invoke-direct { p0, v0, v4, v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sendStateChanged(FLandroid/graphics/PointF;I)V
    if-nez v3, :L13
  .line 697
    invoke-super { p0, p1 }, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-eqz p1, :L12
    goto :L13
  :L12
    move v1, v2
  :L13
    return v1
.end method

.method public recycle()V
  .registers 2
    const/4 v0, 1
  .line 2037
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->reset(Z)V
    const/4 v0, 0
  .line 2038
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapPaint:Landroid/graphics/Paint;
  .line 2039
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugTextPaint:Landroid/graphics/Paint;
  .line 2040
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debugLinePaint:Landroid/graphics/Paint;
  .line 2041
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;
    return-void
.end method

.method public final resetScaleAndCenter()V
  .registers 4
    const/4 v0, 0
  .line 2589
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    const/4 v0, 0
  .line 2590
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->limitedScale(F)F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    iput-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;
  .line 2591
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result v1
    if-eqz v1, :L0
  .line 2592
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v2
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    invoke-direct { v0, v1, v2 }, Landroid/graphics/PointF;-><init>(FF)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
    goto :L1
  :L0
  .line 2594
    new-instance v1, Landroid/graphics/PointF;
    invoke-direct { v1, v0, v0 }, Landroid/graphics/PointF;-><init>(FF)V
    iput-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
  :L1
  .line 2596
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
    return-void
.end method

.method public final setBitmapDecoderClass(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+",
      "Lcom/davemorrissey/labs/subscaleview/decoder/ImageDecoder;",
      ">;)V"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
  .line 2397
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;
    invoke-direct { v0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    return-void
  :L0
  .line 2395
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Decoder class cannot be set to null"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final setBitmapDecoderFactory(Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory<",
      "+",
      "Lcom/davemorrissey/labs/subscaleview/decoder/ImageDecoder;",
      ">;)V"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
  .line 2410
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    return-void
  :L0
  .line 2408
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Decoder factory cannot be set to null"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final setDebug(Z)V
  .registers 2
  .line 2843
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->debug:Z
    return-void
.end method

.method public final setDoubleTapZoomDpi(I)V
  .registers 4
  .line 2776
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 2777
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F
    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F
    add-float/2addr v1, v0
    const/high16 v0, 16384
    div-float/2addr v1, v0
    int-to-float p1, p1
    div-float/2addr v1, p1
  .line 2778
    invoke-virtual { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setDoubleTapZoomScale(F)V
    return-void
.end method

.method public final setDoubleTapZoomDuration(I)V
  .registers 3
    const/4 v0, 0
  .line 2797
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomDuration:I
    return-void
.end method

.method public final setDoubleTapZoomScale(F)V
  .registers 2
  .line 2766
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomScale:F
    return-void
.end method

.method public final setDoubleTapZoomStyle(I)V
  .registers 5
  .line 2786
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_ZOOM_STYLES:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 2789
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->doubleTapZoomStyle:I
    return-void
  :L0
  .line 2787
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Invalid zoom style: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public setEagerLoadingEnabled(Z)V
  .registers 2
  .line 2835
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->eagerLoadingEnabled:Z
    return-void
.end method

.method public setExecutor(Ljava/util/concurrent/Executor;)V
  .registers 3
    if-eqz p1, :L0
  .line 2822
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->executor:Ljava/util/concurrent/Executor;
    return-void
  :L0
  .line 2820
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "Executor must not be null"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;)V
  .registers 3
    const/4 v0, 0
  .line 381
    invoke-virtual { p0, p1, v0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageViewState;)V
    return-void
.end method

.method public final setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageSource;)V
  .registers 4
    const/4 v0, 0
  .line 406
    invoke-virtual { p0, p1, p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageViewState;)V
    return-void
.end method

.method public final setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageViewState;)V
  .registers 12
    if-eqz p1, :L12
    const/4 v0, 1
  .line 428
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->reset(Z)V
    if-eqz p3, :L0
  .line 429
    invoke-direct { p0, p3 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->restoreState(Lcom/davemorrissey/labs/subscaleview/ImageViewState;)V
  :L0
  .line 431
    const-string p3, "/"
    const-string v0, "android.resource://"
    if-eqz p2, :L5
  .line 432
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v1
    if-nez v1, :L4
  .line 435
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSWidth()I
    move-result v1
    if-lez v1, :L3
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSHeight()I
    move-result v1
    if-lez v1, :L3
  .line 438
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSWidth()I
    move-result v1
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
  .line 439
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSHeight()I
    move-result v1
    iput v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
  .line 440
    invoke-virtual { p2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;
    move-result-object v1
    iput-object v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pRegion:Landroid/graphics/Rect;
  .line 441
    invoke-virtual { p2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v1
    if-eqz v1, :L1
  .line 442
    invoke-virtual { p2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->isCached()Z
    move-result v1
    iput-boolean v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapIsCached:Z
  .line 443
    invoke-virtual { p2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object p2
    invoke-direct { p0, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onPreviewLoaded(Landroid/graphics/Bitmap;)V
    goto :L5
  :L1
  .line 445
    invoke-virtual { p2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getUri()Landroid/net/Uri;
    move-result-object v1
    if-nez v1, :L2
  .line 446
    invoke-virtual { p2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getResource()Ljava/lang/Integer;
    move-result-object v2
    if-eqz v2, :L2
  .line 447
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getResource()Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
  :L2
    move-object v6, v1
  .line 449
    new-instance p2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;
    move-result-object v4
    iget-object v5, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    const/4 v7, 1
    move-object v2, p2
    move-object v3, p0
    invoke-direct/range { v2 .. v7 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;Landroid/net/Uri;Z)V
  .line 450
    invoke-direct { p0, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V
    goto :L5
  :L3
  .line 436
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Preview image cannot be used unless dimensions are provided for the main image"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
  .line 433
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Preview image cannot be used when a bitmap is provided for the main image"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
  .line 454
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object p2
    const/4 v1, 0
    if-eqz p2, :L6
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;
    move-result-object p2
    if-eqz p2, :L6
  .line 455
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object p2
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;
    move-result-object p3
    iget p3, p3, Landroid/graphics/Rect;->left:I
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->top:I
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/graphics/Rect;->width()I
    move-result v2
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result p1
    invoke-static { p2, p3, v0, v2, p1 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object p1
    invoke-direct { p0, p1, v1, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageLoaded(Landroid/graphics/Bitmap;IZ)V
    goto/16 :L11
  :L6
  .line 456
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object p2
    if-eqz p2, :L7
  .line 457
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object p2
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->isCached()Z
    move-result p1
    invoke-direct { p0, p2, v1, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageLoaded(Landroid/graphics/Bitmap;IZ)V
    goto :L11
  :L7
  .line 459
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getSRegion()Landroid/graphics/Rect;
    move-result-object p2
    iput-object p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;
  .line 460
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getUri()Landroid/net/Uri;
    move-result-object p2
    iput-object p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;
    if-nez p2, :L8
  .line 461
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getResource()Ljava/lang/Integer;
    move-result-object p2
    if-eqz p2, :L8
  .line 462
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getResource()Ljava/lang/Integer;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p2
    iput-object p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;
  :L8
  .line 464
    invoke-virtual { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->getTile()Z
    move-result p1
    if-nez p1, :L10
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;
    if-eqz p1, :L9
    goto :L10
  :L9
  .line 470
    new-instance p1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->bitmapDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    iget-object v4, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;
    const/4 v5, 0
    move-object v0, p1
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$BitmapLoadTask;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;Landroid/net/Uri;Z)V
  .line 471
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V
    goto :L11
  :L10
  .line 466
    new-instance p1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TilesInitTask;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getContext()Landroid/content/Context;
    move-result-object p2
    iget-object p3, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->regionDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->uri:Landroid/net/Uri;
    invoke-direct { p1, p0, p2, p3, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TilesInitTask;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;Landroid/net/Uri;)V
  .line 467
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->execute(Landroid/os/AsyncTask;)V
  :L11
    return-void
  :L12
  .line 425
    new-instance p1, Ljava/lang/NullPointerException;
    const-string p2, "imageSource must not be null"
    invoke-direct { p1, p2 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageViewState;)V
  .registers 4
    const/4 v0, 0
  .line 392
    invoke-virtual { p0, p1, v0, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageViewState;)V
    return-void
.end method

.method public final setMaxScale(F)V
  .registers 2
  .line 2482
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxScale:F
    return-void
.end method

.method public setMaxTileSize(I)V
  .registers 2
  .line 1943
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I
  .line 1944
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I
    return-void
.end method

.method public setMaxTileSize(II)V
  .registers 3
  .line 1954
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileWidth:I
  .line 1955
    iput p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->maxTileHeight:I
    return-void
.end method

.method public final setMaximumDpi(I)V
  .registers 4
  .line 2512
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 2513
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F
    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F
    add-float/2addr v1, v0
    const/high16 v0, 16384
    div-float/2addr v1, v0
    int-to-float p1, p1
    div-float/2addr v1, p1
  .line 2514
    invoke-virtual { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMinScale(F)V
    return-void
.end method

.method public final setMinScale(F)V
  .registers 2
  .line 2491
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minScale:F
    return-void
.end method

.method public final setMinimumDpi(I)V
  .registers 4
  .line 2501
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 2502
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F
    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F
    add-float/2addr v1, v0
    const/high16 v0, 16384
    div-float/2addr v1, v0
    int-to-float p1, p1
    div-float/2addr v1, p1
  .line 2503
    invoke-virtual { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMaxScale(F)V
    return-void
.end method

.method public final setMinimumScaleType(I)V
  .registers 5
  .line 2465
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_SCALE_TYPES:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 2468
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minimumScaleType:I
  .line 2469
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
  .line 2470
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  .line 2471
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  :L0
    return-void
  :L1
  .line 2466
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Invalid scale type: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public setMinimumTileDpi(I)V
  .registers 4
  .line 2542
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 2543
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F
    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F
    add-float/2addr v1, v0
    const/high16 v0, 16384
    div-float/2addr v1, v0
    int-to-float p1, p1
  .line 2544
    invoke-static { v1, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    float-to-int p1, p1
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->minimumTileDpi:I
  .line 2545
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 0
  .line 2546
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->reset(Z)V
  .line 2547
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  :L0
    return-void
.end method

.method public setOnImageEventListener(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;)V
  .registers 2
  .line 2868
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onImageEventListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 2
  .line 2859
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onLongClickListener:Landroid/view/View$OnLongClickListener;
    return-void
.end method

.method public setOnStateChangedListener(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;)V
  .registers 2
  .line 2877
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->onStateChangedListener:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;
    return-void
.end method

.method public final setOrientation(I)V
  .registers 5
  .line 367
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 370
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->orientation:I
    const/4 p1, 0
  .line 371
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->reset(Z)V
  .line 372
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  .line 373
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->requestLayout()V
    return-void
  :L0
  .line 368
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Invalid orientation: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final setPanEnabled(Z)V
  .registers 5
  .line 2733
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panEnabled:Z
    if-nez p1, :L0
  .line 2734
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-eqz p1, :L0
  .line 2735
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth()I
    move-result v2
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    mul-float/2addr v1, v2
    sub-float/2addr v0, v1
    iput v0, p1, Landroid/graphics/PointF;->x:F
  .line 2736
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->scale:F
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight()I
    move-result v2
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    mul-float/2addr v1, v2
    sub-float/2addr v0, v1
    iput v0, p1, Landroid/graphics/PointF;->y:F
  .line 2737
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
  .line 2738
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->refreshRequiredTiles(Z)V
  .line 2739
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  :L0
    return-void
.end method

.method public final setPanLimit(I)V
  .registers 5
  .line 2450
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->VALID_PAN_LIMITS:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 2453
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->panLimit:I
  .line 2454
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->isReady()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
  .line 2455
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fitToBounds(Z)V
  .line 2456
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
  :L0
    return-void
  :L1
  .line 2451
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Invalid pan limit: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final setQuickScaleEnabled(Z)V
  .registers 2
  .line 2716
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->quickScaleEnabled:Z
    return-void
.end method

.method public final setRegionDecoderClass(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+",
      "Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;",
      ">;)V"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
  .line 2369
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;
    invoke-direct { v0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->regionDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    return-void
  :L0
  .line 2367
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Decoder class cannot be set to null"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final setRegionDecoderFactory(Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory<",
      "+",
      "Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;",
      ">;)V"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
  .line 2383
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->regionDecoderFactory:Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    return-void
  :L0
  .line 2381
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Decoder factory cannot be set to null"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final setScaleAndCenter(FLandroid/graphics/PointF;)V
  .registers 4
    const/4 v0, 0
  .line 2577
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->anim:Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
  .line 2578
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->pendingScale:Ljava/lang/Float;
  .line 2579
    iput-object p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sPendingCenter:Landroid/graphics/PointF;
  .line 2580
    iput-object p2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;
  .line 2581
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
    return-void
.end method

.method public final setTileBackgroundColor(I)V
  .registers 4
  .line 2749
    invoke-static { p1 }, Landroid/graphics/Color;->alpha(I)I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
  .line 2750
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;
    goto :L1
  :L0
  .line 2752
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;
  .line 2753
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 2754
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->tileBgPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  :L1
  .line 2756
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->invalidate()V
    return-void
.end method

.method public final setZoomEnabled(Z)V
  .registers 2
  .line 2700
    iput-boolean p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->zoomEnabled:Z
    return-void
.end method

.method public final sourceToViewCoord(FF)Landroid/graphics/PointF;
  .registers 4
  .line 2189
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct { v0 }, Landroid/graphics/PointF;-><init>()V
    invoke-virtual { p0, p1, p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object p1
    return-object p1
.end method

.method public final sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 5
  .line 2213
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 2216
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewX(F)F
    move-result p1
    invoke-direct { p0, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewY(F)F
    move-result p2
    invoke-virtual { p3, p1, p2 }, Landroid/graphics/PointF;->set(FF)V
    return-object p3
.end method

.method public final sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 4
  .line 2178
    iget v0, p1, Landroid/graphics/PointF;->x:F
    iget p1, p1, Landroid/graphics/PointF;->y:F
    new-instance v1, Landroid/graphics/PointF;
    invoke-direct { v1 }, Landroid/graphics/PointF;-><init>()V
    invoke-virtual { p0, v0, p1, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object p1
    return-object p1
.end method

.method public final sourceToViewCoord(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 4
  .line 2201
    iget v0, p1, Landroid/graphics/PointF;->x:F
    iget p1, p1, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0, v0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object p1
    return-object p1
.end method

.method public viewToFileRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
  .registers 7
  .line 2073
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->readySent:Z
    if-nez v0, :L0
    goto :L1
  :L0
  .line 2076
    iget v0, p1, Landroid/graphics/Rect;->left:I
    int-to-float v0, v0
  .line 2077
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F
    move-result v0
    float-to-int v0, v0
    iget v1, p1, Landroid/graphics/Rect;->top:I
    int-to-float v1, v1
  .line 2078
    invoke-direct { p0, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F
    move-result v1
    float-to-int v1, v1
    iget v2, p1, Landroid/graphics/Rect;->right:I
    int-to-float v2, v2
  .line 2079
    invoke-direct { p0, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F
    move-result v2
    float-to-int v2, v2
    iget p1, p1, Landroid/graphics/Rect;->bottom:I
    int-to-float p1, p1
  .line 2080
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F
    move-result p1
    float-to-int p1, p1
  .line 2076
    invoke-virtual { p2, v0, v1, v2, p1 }, Landroid/graphics/Rect;->set(IIII)V
  .line 2081
    invoke-direct { p0, p2, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->fileSRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
  .line 2082
    iget p1, p2, Landroid/graphics/Rect;->left:I
    const/4 v0, 0
  .line 2083
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    iget v1, p2, Landroid/graphics/Rect;->top:I
  .line 2084
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sWidth:I
    iget v2, p2, Landroid/graphics/Rect;->right:I
  .line 2085
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sHeight:I
    iget v3, p2, Landroid/graphics/Rect;->bottom:I
  .line 2086
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
  .line 2082
    invoke-virtual { p2, p1, v0, v1, v2 }, Landroid/graphics/Rect;->set(IIII)V
  .line 2088
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;
    if-eqz p1, :L1
  .line 2089
    iget p1, p1, Landroid/graphics/Rect;->left:I
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->sRegion:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    invoke-virtual { p2, p1, v0 }, Landroid/graphics/Rect;->offset(II)V
  :L1
    return-void
.end method

.method public final viewToSourceCoord(FF)Landroid/graphics/PointF;
  .registers 4
  .line 2125
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct { v0 }, Landroid/graphics/PointF;-><init>()V
    invoke-virtual { p0, p1, p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object p1
    return-object p1
.end method

.method public final viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 5
  .line 2148
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 2151
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceX(F)F
    move-result p1
    invoke-direct { p0, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceY(F)F
    move-result p2
    invoke-virtual { p3, p1, p2 }, Landroid/graphics/PointF;->set(FF)V
    return-object p3
.end method

.method public final viewToSourceCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 4
  .line 2114
    iget v0, p1, Landroid/graphics/PointF;->x:F
    iget p1, p1, Landroid/graphics/PointF;->y:F
    new-instance v1, Landroid/graphics/PointF;
    invoke-direct { v1 }, Landroid/graphics/PointF;-><init>()V
    invoke-virtual { p0, v0, p1, v1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object p1
    return-object p1
.end method

.method public final viewToSourceCoord(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;
  .registers 4
  .line 2136
    iget v0, p1, Landroid/graphics/PointF;->x:F
    iget p1, p1, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0, v0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    move-result-object p1
    return-object p1
.end method

.method public visibleFileRect(Landroid/graphics/Rect;)V
  .registers 5
  .line 2100
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->vTranslate:Landroid/graphics/PointF;
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->readySent:Z
    if-nez v0, :L0
    goto :L1
  :L0
  .line 2103
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getHeight()I
    move-result v1
    const/4 v2, 0
    invoke-virtual { p1, v2, v2, v0, v1 }, Landroid/graphics/Rect;->set(IIII)V
  .line 2104
    invoke-virtual { p0, p1, p1 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->viewToFileRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
  :L1
    return-void
.end method
