.class public Lcom/contrarywind/view/WheelView;
.super Landroid/view/View;
.source "WheelView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/contrarywind/view/WheelView$DividerType;,
    Lcom/contrarywind/view/WheelView$ACTION;
  }
.end annotation

.field private final static SCALE_CONTENT:F = 0.8F

.field private final static TIME_NUM:[Ljava/lang/String;

.field private final static VELOCITY_FLING:I = 5

.field private CENTER_CONTENT_OFFSET:F

.field private adapter:Lcom/contrarywind/adapter/WheelAdapter;

.field private centerY:F

.field private context:Landroid/content/Context;

.field private dividerColor:I

.field private dividerType:Lcom/contrarywind/view/WheelView$DividerType;

.field private dividerWidth:I

.field private drawCenterContentStart:I

.field private drawOutContentStart:I

.field private firstLineY:F

.field private gestureDetector:Landroid/view/GestureDetector;

.field private handler:Landroid/os/Handler;

.field private initPosition:I

.field private isAlphaGradient:Z

.field private isCenterLabel:Z

.field private isLoop:Z

.field private isOptions:Z

.field private itemHeight:F

.field private itemsVisible:I

.field private label:Ljava/lang/String;

.field private lineSpacingMultiplier:F

.field private mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private mFuture:Ljava/util/concurrent/ScheduledFuture;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/ScheduledFuture<",
      "*>;"
    }
  .end annotation
.end field

.field private mGravity:I

.field private mOffset:I

.field private maxTextHeight:I

.field private maxTextWidth:I

.field private measuredHeight:I

.field private measuredWidth:I

.field private onItemSelectedListener:Lcom/contrarywind/listener/OnItemSelectedListener;

.field private paintCenterText:Landroid/graphics/Paint;

.field private paintIndicator:Landroid/graphics/Paint;

.field private paintOuterText:Landroid/graphics/Paint;

.field private preCurrentIndex:I

.field private previousY:F

.field private radius:I

.field private secondLineY:F

.field private selectedItem:I

.field private startTime:J

.field private textColorCenter:I

.field private textColorOut:I

.field private textSize:I

.field private textXOffset:I

.field private totalScrollY:F

.field private typeface:Landroid/graphics/Typeface;

.field private widthMeasureSpec:I

.method static constructor <clinit>()V
  .registers 3
    const/16 v0, 10
  .line 45
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "00"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "01"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "02"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "03"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "04"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "05"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "06"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "07"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "08"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "09"
    aput-object v2, v0, v1
    sput-object v0, Lcom/contrarywind/view/WheelView;->TIME_NUM:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 128
    invoke-direct { p0, p1, v0 }, Lcom/contrarywind/view/WheelView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 8
  .line 132
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 0
  .line 54
    iput-boolean v0, p0, Lcom/contrarywind/view/WheelView;->isOptions:Z
    const/4 v1, 1
  .line 55
    iput-boolean v1, p0, Lcom/contrarywind/view/WheelView;->isCenterLabel:Z
  .line 58
    invoke-static { }, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;
    move-result-object v1
    iput-object v1, p0, Lcom/contrarywind/view/WheelView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;
  .line 75
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;
    iput-object v1, p0, Lcom/contrarywind/view/WheelView;->typeface:Landroid/graphics/Typeface;
    const v1, 1070386381
  .line 82
    iput v1, p0, Lcom/contrarywind/view/WheelView;->lineSpacingMultiplier:F
    const/16 v1, 11
  .line 103
    iput v1, p0, Lcom/contrarywind/view/WheelView;->itemsVisible:I
  .line 111
    iput v0, p0, Lcom/contrarywind/view/WheelView;->mOffset:I
    const/4 v1, 0
  .line 112
    iput v1, p0, Lcom/contrarywind/view/WheelView;->previousY:F
    const-wide/16 v1, 0
  .line 113
    iput-wide v1, p0, Lcom/contrarywind/view/WheelView;->startTime:J
    const/16 v1, 17
  .line 119
    iput v1, p0, Lcom/contrarywind/view/WheelView;->mGravity:I
  .line 120
    iput v0, p0, Lcom/contrarywind/view/WheelView;->drawCenterContentStart:I
  .line 121
    iput v0, p0, Lcom/contrarywind/view/WheelView;->drawOutContentStart:I
  .line 125
    iput-boolean v0, p0, Lcom/contrarywind/view/WheelView;->isAlphaGradient:Z
  .line 134
    invoke-virtual { p0 }, Lcom/contrarywind/view/WheelView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/contrarywind/view/R$dimen;->pickerview_textsize:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    iput v2, p0, Lcom/contrarywind/view/WheelView;->textSize:I
  .line 136
    invoke-virtual { p0 }, Lcom/contrarywind/view/WheelView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
  .line 137
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    const/high16 v3, 16256
    cmpg-float v4, v2, v3
    if-gez v4, :L0
    const v2, 1075419546
  .line 140
    iput v2, p0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    goto :L3
  :L0
    cmpg-float v3, v3, v2
    const/high16 v4, 16384
    if-gtz v3, :L1
    cmpg-float v3, v2, v4
    if-gez v3, :L1
    const/high16 v2, 16512
  .line 142
    iput v2, p0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    goto :L3
  :L1
    cmpg-float v3, v4, v2
    const/high16 v4, 16448
    if-gtz v3, :L2
    cmpg-float v3, v2, v4
    if-gez v3, :L2
    const/high16 v2, 16576
  .line 144
    iput v2, p0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    goto :L3
  :L2
    cmpl-float v3, v2, v4
    if-ltz v3, :L3
    const/high16 v3, 16416
    mul-float/2addr v2, v3
  .line 146
    iput v2, p0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
  :L3
    if-eqz p2, :L4
  .line 150
    sget-object v2, Lcom/contrarywind/view/R$styleable;->pickerview:[I
    invoke-virtual { p1, p2, v2, v0, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 151
    sget v0, Lcom/contrarywind/view/R$styleable;->pickerview_wheelview_gravity:I
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->mGravity:I
  .line 152
    sget v0, Lcom/contrarywind/view/R$styleable;->pickerview_wheelview_textColorOut:I
    const v1, -5723992
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->textColorOut:I
  .line 153
    sget v0, Lcom/contrarywind/view/R$styleable;->pickerview_wheelview_textColorCenter:I
    const v1, -14013910
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->textColorCenter:I
  .line 154
    sget v0, Lcom/contrarywind/view/R$styleable;->pickerview_wheelview_dividerColor:I
    const v1, -2763307
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->dividerColor:I
  .line 155
    sget v0, Lcom/contrarywind/view/R$styleable;->pickerview_wheelview_dividerWidth:I
    const/4 v1, 2
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->dividerWidth:I
  .line 156
    sget v0, Lcom/contrarywind/view/R$styleable;->pickerview_wheelview_textSize:I
    iget v1, p0, Lcom/contrarywind/view/WheelView;->textSize:I
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->textSize:I
  .line 157
    sget v0, Lcom/contrarywind/view/R$styleable;->pickerview_wheelview_lineSpacingMultiplier:I
    iget v1, p0, Lcom/contrarywind/view/WheelView;->lineSpacingMultiplier:F
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->lineSpacingMultiplier:F
  .line 158
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  :L4
  .line 161
    invoke-direct { p0 }, Lcom/contrarywind/view/WheelView;->judgeLineSpace()V
  .line 162
    invoke-direct { p0, p1 }, Lcom/contrarywind/view/WheelView;->initLoopView(Landroid/content/Context;)V
    return-void
.end method

.method static synthetic access$000(Lcom/contrarywind/view/WheelView;)Lcom/contrarywind/listener/OnItemSelectedListener;
  .registers 1
  .line 35
    iget-object p0, p0, Lcom/contrarywind/view/WheelView;->onItemSelectedListener:Lcom/contrarywind/listener/OnItemSelectedListener;
    return-object p0
.end method

.method private getContentText(Ljava/lang/Object;)Ljava/lang/String;
  .registers 3
    if-nez p1, :L0
  .line 609
    const-string p1, ""
    return-object p1
  :L0
  .line 610
    instance-of v0, p1, Lcom/contrarywind/interfaces/IPickerViewData;
    if-eqz v0, :L1
  .line 611
    check-cast p1, Lcom/contrarywind/interfaces/IPickerViewData;
    invoke-interface { p1 }, Lcom/contrarywind/interfaces/IPickerViewData;->getPickerViewText()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
  .line 612
    instance-of v0, p1, Ljava/lang/Integer;
    if-eqz v0, :L2
  .line 614
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    invoke-direct { p0, p1 }, Lcom/contrarywind/view/WheelView;->getFixNum(I)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L2
  .line 616
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private getFixNum(I)Ljava/lang/String;
  .registers 3
    if-ltz p1, :L0
    const/16 v0, 10
    if-ge p1, v0, :L0
  .line 620
    sget-object v0, Lcom/contrarywind/view/WheelView;->TIME_NUM:[Ljava/lang/String;
    aget-object p1, v0, p1
    goto :L1
  :L0
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
  :L1
    return-object p1
.end method

.method private getLoopMappingIndex(I)I
  .registers 3
    if-gez p1, :L0
  .line 592
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v0 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v0
    add-int/2addr p1, v0
  .line 593
    invoke-direct { p0, p1 }, Lcom/contrarywind/view/WheelView;->getLoopMappingIndex(I)I
    move-result p1
    goto :L1
  :L0
  .line 594
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v0 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-le p1, v0, :L1
  .line 595
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v0 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v0
    sub-int/2addr p1, v0
  .line 596
    invoke-direct { p0, p1 }, Lcom/contrarywind/view/WheelView;->getLoopMappingIndex(I)I
    move-result p1
  :L1
    return p1
.end method

.method private initLoopView(Landroid/content/Context;)V
  .registers 4
  .line 177
    iput-object p1, p0, Lcom/contrarywind/view/WheelView;->context:Landroid/content/Context;
  .line 178
    new-instance v0, Lcom/contrarywind/timer/MessageHandler;
    invoke-direct { v0, p0 }, Lcom/contrarywind/timer/MessageHandler;-><init>(Lcom/contrarywind/view/WheelView;)V
    iput-object v0, p0, Lcom/contrarywind/view/WheelView;->handler:Landroid/os/Handler;
  .line 179
    new-instance v0, Landroid/view/GestureDetector;
    new-instance v1, Lcom/contrarywind/listener/LoopViewGestureListener;
    invoke-direct { v1, p0 }, Lcom/contrarywind/listener/LoopViewGestureListener;-><init>(Lcom/contrarywind/view/WheelView;)V
    invoke-direct { v0, p1, v1 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    iput-object v0, p0, Lcom/contrarywind/view/WheelView;->gestureDetector:Landroid/view/GestureDetector;
    const/4 p1, 0
  .line 180
    invoke-virtual { v0, p1 }, Landroid/view/GestureDetector;->setIsLongpressEnabled(Z)V
    const/4 p1, 1
  .line 181
    iput-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isLoop:Z
    const/4 p1, 0
  .line 183
    iput p1, p0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
    const/4 p1, -1
  .line 184
    iput p1, p0, Lcom/contrarywind/view/WheelView;->initPosition:I
  .line 185
    invoke-direct { p0 }, Lcom/contrarywind/view/WheelView;->initPaints()V
    return-void
.end method

.method private initPaints()V
  .registers 4
  .line 189
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
  .line 190
    iget v1, p0, Lcom/contrarywind/view/WheelView;->textColorOut:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 191
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 192
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    iget-object v2, p0, Lcom/contrarywind/view/WheelView;->typeface:Landroid/graphics/Typeface;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 193
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    iget v2, p0, Lcom/contrarywind/view/WheelView;->textSize:I
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 195
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
  .line 196
    iget v2, p0, Lcom/contrarywind/view/WheelView;->textColorCenter:I
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 197
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 198
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    const v2, 1066192077
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setTextScaleX(F)V
  .line 199
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    iget-object v2, p0, Lcom/contrarywind/view/WheelView;->typeface:Landroid/graphics/Typeface;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 200
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    iget v2, p0, Lcom/contrarywind/view/WheelView;->textSize:I
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 202
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
  .line 203
    iget v2, p0, Lcom/contrarywind/view/WheelView;->dividerColor:I
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 204
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
    const/4 v0, 0
  .line 206
    invoke-virtual { p0, v1, v0 }, Lcom/contrarywind/view/WheelView;->setLayerType(ILandroid/graphics/Paint;)V
    return-void
.end method

.method private judgeLineSpace()V
  .registers 4
  .line 169
    iget v0, p0, Lcom/contrarywind/view/WheelView;->lineSpacingMultiplier:F
    const/high16 v1, 16256
    cmpg-float v2, v0, v1
    if-gez v2, :L0
  .line 170
    iput v1, p0, Lcom/contrarywind/view/WheelView;->lineSpacingMultiplier:F
    goto :L1
  :L0
    const/high16 v1, 16512
    cmpl-float v0, v0, v1
    if-lez v0, :L1
  .line 172
    iput v1, p0, Lcom/contrarywind/view/WheelView;->lineSpacingMultiplier:F
  :L1
    return-void
.end method

.method private measureTextWidthHeight()V
  .registers 7
  .line 244
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    const/4 v1, 0
    move v2, v1
  :L0
  .line 245
    iget-object v3, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v3 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v3
    if-ge v2, v3, :L2
  .line 246
    iget-object v3, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v3, v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItem(I)Ljava/lang/Object;
    move-result-object v3
    invoke-direct { p0, v3 }, Lcom/contrarywind/view/WheelView;->getContentText(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
  .line 247
    iget-object v4, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v5
    invoke-virtual { v4, v3, v1, v5, v0 }, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V
  .line 249
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v3
  .line 250
    iget v4, p0, Lcom/contrarywind/view/WheelView;->maxTextWidth:I
    if-le v3, v4, :L1
  .line 251
    iput v3, p0, Lcom/contrarywind/view/WheelView;->maxTextWidth:I
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 254
    iget-object v2, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    const-string/jumbo v3, "\u661f\u671f"
    const/4 v4, 2
    invoke-virtual { v2, v3, v1, v4, v0 }, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V
  .line 255
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
    add-int/2addr v0, v4
    iput v0, p0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
  .line 256
    iget v1, p0, Lcom/contrarywind/view/WheelView;->lineSpacingMultiplier:F
    int-to-float v0, v0
    mul-float/2addr v1, v0
    iput v1, p0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    return-void
.end method

.method private measuredCenterContentStart(Ljava/lang/String;)V
  .registers 6
  .line 624
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
  .line 625
    iget-object v1, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    const/4 v3, 0
    invoke-virtual { v1, p1, v3, v2, v0 }, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V
  .line 626
    iget p1, p0, Lcom/contrarywind/view/WheelView;->mGravity:I
    const/4 v1, 3
    if-eq p1, v1, :L4
    const/4 v1, 5
    if-eq p1, v1, :L3
    const/16 v1, 17
    if-eq p1, v1, :L0
    goto :L5
  :L0
  .line 628
    iget-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isOptions:Z
    if-nez p1, :L2
    iget-object p1, p0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    if-eqz p1, :L2
    const-string v1, ""
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L2
    iget-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isCenterLabel:Z
    if-nez p1, :L1
    goto :L2
  :L1
  .line 631
    iget p1, p0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    sub-int/2addr p1, v0
    int-to-double v0, p1
    const-wide/high16 v2, 16336
    mul-double/2addr v0, v2
    double-to-int p1, v0
    iput p1, p0, Lcom/contrarywind/view/WheelView;->drawCenterContentStart:I
    goto :L5
  :L2
  .line 629
    iget p1, p0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    sub-int/2addr p1, v0
    int-to-double v0, p1
    const-wide/high16 v2, 16352
    mul-double/2addr v0, v2
    double-to-int p1, v0
    iput p1, p0, Lcom/contrarywind/view/WheelView;->drawCenterContentStart:I
    goto :L5
  :L3
  .line 638
    iget p1, p0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    sub-int/2addr p1, v0
    iget v0, p0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    float-to-int v0, v0
    sub-int/2addr p1, v0
    iput p1, p0, Lcom/contrarywind/view/WheelView;->drawCenterContentStart:I
    goto :L5
  :L4
  .line 635
    iput v3, p0, Lcom/contrarywind/view/WheelView;->drawCenterContentStart:I
  :L5
    return-void
.end method

.method private measuredOutContentStart(Ljava/lang/String;)V
  .registers 6
  .line 644
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
  .line 645
    iget-object v1, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    const/4 v3, 0
    invoke-virtual { v1, p1, v3, v2, v0 }, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V
  .line 646
    iget p1, p0, Lcom/contrarywind/view/WheelView;->mGravity:I
    const/4 v1, 3
    if-eq p1, v1, :L4
    const/4 v1, 5
    if-eq p1, v1, :L3
    const/16 v1, 17
    if-eq p1, v1, :L0
    goto :L5
  :L0
  .line 648
    iget-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isOptions:Z
    if-nez p1, :L2
    iget-object p1, p0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    if-eqz p1, :L2
    const-string v1, ""
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L2
    iget-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isCenterLabel:Z
    if-nez p1, :L1
    goto :L2
  :L1
  .line 651
    iget p1, p0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    sub-int/2addr p1, v0
    int-to-double v0, p1
    const-wide/high16 v2, 16336
    mul-double/2addr v0, v2
    double-to-int p1, v0
    iput p1, p0, Lcom/contrarywind/view/WheelView;->drawOutContentStart:I
    goto :L5
  :L2
  .line 649
    iget p1, p0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    sub-int/2addr p1, v0
    int-to-double v0, p1
    const-wide/high16 v2, 16352
    mul-double/2addr v0, v2
    double-to-int p1, v0
    iput p1, p0, Lcom/contrarywind/view/WheelView;->drawOutContentStart:I
    goto :L5
  :L3
  .line 658
    iget p1, p0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    sub-int/2addr p1, v0
    iget v0, p0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    float-to-int v0, v0
    sub-int/2addr p1, v0
    iput p1, p0, Lcom/contrarywind/view/WheelView;->drawOutContentStart:I
    goto :L5
  :L4
  .line 655
    iput v3, p0, Lcom/contrarywind/view/WheelView;->drawOutContentStart:I
  :L5
    return-void
.end method

.method private reMeasure()V
  .registers 6
  .line 210
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    if-nez v0, :L0
    return-void
  :L0
  .line 214
    invoke-direct { p0 }, Lcom/contrarywind/view/WheelView;->measureTextWidthHeight()V
  .line 217
    iget v0, p0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    iget v1, p0, Lcom/contrarywind/view/WheelView;->itemsVisible:I
    add-int/lit8 v1, v1, -1
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    mul-int/lit8 v1, v0, 2
    int-to-double v1, v1
    const-wide v3, 4614256656552045848L
    div-double/2addr v1, v3
    double-to-int v1, v1
  .line 219
    iput v1, p0, Lcom/contrarywind/view/WheelView;->measuredHeight:I
    int-to-double v0, v0
    div-double/2addr v0, v3
    double-to-int v0, v0
  .line 221
    iput v0, p0, Lcom/contrarywind/view/WheelView;->radius:I
  .line 223
    iget v0, p0, Lcom/contrarywind/view/WheelView;->widthMeasureSpec:I
    invoke-static { v0 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
  .line 225
    iget v0, p0, Lcom/contrarywind/view/WheelView;->measuredHeight:I
    int-to-float v1, v0
    iget v2, p0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    sub-float/2addr v1, v2
    const/high16 v3, 16384
    div-float/2addr v1, v3
    iput v1, p0, Lcom/contrarywind/view/WheelView;->firstLineY:F
    int-to-float v0, v0
    add-float/2addr v0, v2
    div-float/2addr v0, v3
  .line 226
    iput v0, p0, Lcom/contrarywind/view/WheelView;->secondLineY:F
  .line 227
    iget v1, p0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-float v1, v1
    sub-float/2addr v2, v1
    div-float/2addr v2, v3
    sub-float/2addr v0, v2
    iget v1, p0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    sub-float/2addr v0, v1
    iput v0, p0, Lcom/contrarywind/view/WheelView;->centerY:F
  .line 230
    iget v0, p0, Lcom/contrarywind/view/WheelView;->initPosition:I
    const/4 v1, -1
    if-ne v0, v1, :L2
  .line 231
    iget-boolean v0, p0, Lcom/contrarywind/view/WheelView;->isLoop:Z
    if-eqz v0, :L1
  .line 232
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v0 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v0
    add-int/lit8 v0, v0, 1
    div-int/lit8 v0, v0, 2
    iput v0, p0, Lcom/contrarywind/view/WheelView;->initPosition:I
    goto :L2
  :L1
    const/4 v0, 0
  .line 234
    iput v0, p0, Lcom/contrarywind/view/WheelView;->initPosition:I
  :L2
  .line 237
    iget v0, p0, Lcom/contrarywind/view/WheelView;->initPosition:I
    iput v0, p0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    return-void
.end method

.method private reMeasureTextSize(Ljava/lang/String;)V
  .registers 7
  .line 573
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
  .line 574
    iget-object v1, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    const/4 v3, 0
    invoke-virtual { v1, p1, v3, v2, v0 }, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V
  .line 575
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v1
  .line 576
    iget v2, p0, Lcom/contrarywind/view/WheelView;->textSize:I
  :L0
  .line 577
    iget v4, p0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    if-le v1, v4, :L1
    add-int/lit8 v2, v2, -1
  .line 580
    iget-object v1, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    int-to-float v4, v2
    invoke-virtual { v1, v4 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 581
    iget-object v1, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v4
    invoke-virtual { v1, p1, v3, v4, v0 }, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V
  .line 582
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v1
    goto :L0
  :L1
  .line 585
    iget-object p1, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    int-to-float v0, v2
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setTextSize(F)V
    return-void
.end method

.method private setOutPaintStyle(FF)V
  .registers 8
  .line 554
    iget v0, p0, Lcom/contrarywind/view/WheelView;->textXOffset:I
    const/4 v1, -1
    const/4 v2, 1
    if-lez v0, :L0
    move v0, v2
    goto :L2
  :L0
    if-gez v0, :L1
    move v0, v1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
  .line 559
    iget-object v3, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    const/4 v4, 0
    cmpl-float v4, p2, v4
    if-lez v4, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    mul-int/2addr v0, v1
    int-to-float v0, v0
    const/high16 v1, 16128
    mul-float/2addr v0, v1
    mul-float/2addr v0, p1
    invoke-virtual { v3, v0 }, Landroid/graphics/Paint;->setTextSkewX(F)V
  .line 562
    iget-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isAlphaGradient:Z
    if-eqz p1, :L5
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    const/high16 p2, 17076
    sub-float p1, p2, p1
    div-float/2addr p1, p2
    const/high16 p2, 17279
    mul-float/2addr p1, p2
    float-to-int p1, p1
    goto :L6
  :L5
    const/16 p1, 255
  :L6
  .line 564
    iget-object p2, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    invoke-virtual { p2, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
    return-void
.end method

.method public cancelFuture()V
  .registers 3
  .line 279
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->mFuture:Ljava/util/concurrent/ScheduledFuture;
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/concurrent/ScheduledFuture;->isCancelled()Z
    move-result v0
    if-nez v0, :L0
  .line 280
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->mFuture:Ljava/util/concurrent/ScheduledFuture;
    const/4 v1, 1
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z
    const/4 v0, 0
  .line 281
    iput-object v0, p0, Lcom/contrarywind/view/WheelView;->mFuture:Ljava/util/concurrent/ScheduledFuture;
  :L0
    return-void
.end method

.method public final getAdapter()Lcom/contrarywind/adapter/WheelAdapter;
  .registers 2
  .line 338
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    return-object v0
.end method

.method public final getCurrentItem()I
  .registers 4
  .line 343
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 346
    iget-boolean v2, p0, Lcom/contrarywind/view/WheelView;->isLoop:Z
    if-eqz v2, :L2
    iget v2, p0, Lcom/contrarywind/view/WheelView;->selectedItem:I
    if-ltz v2, :L1
    invoke-interface { v0 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v0
    if-lt v2, v0, :L2
  :L1
  .line 347
    iget v0, p0, Lcom/contrarywind/view/WheelView;->selectedItem:I
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    iget-object v2, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v2
    sub-int/2addr v0, v2
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    iget-object v2, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
  :L2
  .line 349
    iget v0, p0, Lcom/contrarywind/view/WheelView;->selectedItem:I
    iget-object v2, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
.end method

.method public getHandler()Landroid/os/Handler;
  .registers 2
  .line 838
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->handler:Landroid/os/Handler;
    return-object v0
.end method

.method public getInitPosition()I
  .registers 2
  .line 833
    iget v0, p0, Lcom/contrarywind/view/WheelView;->initPosition:I
    return v0
.end method

.method public getItemHeight()F
  .registers 2
  .line 829
    iget v0, p0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    return v0
.end method

.method public getItemsCount()I
  .registers 2
  .line 745
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getTextWidth(Landroid/graphics/Paint;Ljava/lang/String;)I
  .registers 8
    const/4 v0, 0
    if-eqz p2, :L2
  .line 762
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :L2
  .line 763
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v1
  .line 764
    new-array v2, v1, [F
  .line 765
    invoke-virtual { p1, p2, v2 }, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I
    move p1, v0
  :L0
    if-ge v0, v1, :L1
  .line 767
    aget p2, v2, v0
    float-to-double v3, p2
    invoke-static { v3, v4 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v3
    double-to-int p2, v3
    add-int/2addr p1, p2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    move v0, p1
  :L2
    return v0
.end method

.method public getTotalScrollY()F
  .registers 2
  .line 821
    iget v0, p0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
    return v0
.end method

.method public isCenterLabel(Z)V
  .registers 2
  .line 753
    iput-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isCenterLabel:Z
    return-void
.end method

.method public isLoop()Z
  .registers 2
  .line 817
    iget-boolean v0, p0, Lcom/contrarywind/view/WheelView;->isLoop:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .catch Ljava/lang/ArithmeticException; { :L1 .. :L2 } :L3
  .registers 19
    move-object/from16 v0, p0
    move-object/from16 v7, p1
  .line 365
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    if-nez v1, :L0
    return-void
  :L0
  .line 369
    iget v1, v0, Lcom/contrarywind/view/WheelView;->initPosition:I
    const/4 v8, 0
    invoke-static { v8, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iget-object v2, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
    iput v1, v0, Lcom/contrarywind/view/WheelView;->initPosition:I
  .line 373
    iget v2, v0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
    iget v3, v0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    div-float/2addr v2, v3
    float-to-int v2, v2
  :L1
  .line 378
    iget-object v3, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v3 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v3
    rem-int/2addr v2, v3
    add-int/2addr v1, v2
    iput v1, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
  :L2
    goto :L4
  :L3
  .line 381
    const-string v1, "WheelView"
    const-string/jumbo v2, "\u51fa\u9519\u4e86\uff01adapter.getItemsCount() == 0\uff0c\u8054\u52a8\u6570\u636e\u4e0d\u5339\u914d"
    invoke-static { v1, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L4
  .line 383
    iget-boolean v1, v0, Lcom/contrarywind/view/WheelView;->isLoop:Z
    if-nez v1, :L6
  .line 384
    iget v1, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    if-gez v1, :L5
  .line 385
    iput v8, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
  :L5
  .line 387
    iget v1, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    iget-object v2, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-le v1, v2, :L8
  .line 388
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v1 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    iput v1, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    goto :L8
  :L6
  .line 391
    iget v1, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    if-gez v1, :L7
  .line 392
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v1 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v1
    iget v2, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    add-int/2addr v1, v2
    iput v1, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
  :L7
  .line 394
    iget v1, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    iget-object v2, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-le v1, v2, :L8
  .line 395
    iget v1, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    iget-object v2, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v2
    sub-int/2addr v1, v2
    iput v1, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
  :L8
  .line 399
    iget v1, v0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
    iget v2, v0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    rem-float v9, v1, v2
  .line 403
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->dividerType:Lcom/contrarywind/view/WheelView$DividerType;
    sget-object v2, Lcom/contrarywind/view/WheelView$DividerType;->WRAP:Lcom/contrarywind/view/WheelView$DividerType;
    const/high16 v3, 16672
    const/4 v10, 0
    if-ne v1, v2, :L13
  .line 407
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L9
  .line 408
    iget v1, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    iget v2, v0, Lcom/contrarywind/view/WheelView;->maxTextWidth:I
    sub-int/2addr v1, v2
    div-int/lit8 v1, v1, 2
    goto :L10
  :L9
  .line 410
    iget v1, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    iget v2, v0, Lcom/contrarywind/view/WheelView;->maxTextWidth:I
    sub-int/2addr v1, v2
    div-int/lit8 v1, v1, 4
  :L10
    add-int/lit8 v1, v1, -12
    int-to-float v1, v1
    cmpg-float v2, v1, v10
    if-gtz v2, :L11
    move v11, v3
    goto :L12
  :L11
    move v11, v1
  :L12
  .line 416
    iget v1, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    int-to-float v1, v1
    sub-float v12, v1, v11
  .line 417
    iget v5, v0, Lcom/contrarywind/view/WheelView;->firstLineY:F
    iget-object v6, v0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    move v2, v11
    move v3, v5
    move v4, v12
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 418
    iget v5, v0, Lcom/contrarywind/view/WheelView;->secondLineY:F
    iget-object v6, v0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    move v3, v5
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto/16 :L19
  :L13
  .line 419
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->dividerType:Lcom/contrarywind/view/WheelView$DividerType;
    sget-object v2, Lcom/contrarywind/view/WheelView$DividerType;->CIRCLE:Lcom/contrarywind/view/WheelView$DividerType;
    if-ne v1, v2, :L18
  .line 421
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 422
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    iget v2, v0, Lcom/contrarywind/view/WheelView;->dividerWidth:I
    int-to-float v2, v2
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 425
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    const/high16 v2, 16704
    const/high16 v4, 16384
    if-eqz v1, :L14
  .line 426
    iget v1, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    iget v5, v0, Lcom/contrarywind/view/WheelView;->maxTextWidth:I
    sub-int/2addr v1, v5
    int-to-float v1, v1
    div-float/2addr v1, v4
    goto :L15
  :L14
  .line 428
    iget v1, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    iget v5, v0, Lcom/contrarywind/view/WheelView;->maxTextWidth:I
    sub-int/2addr v1, v5
    int-to-float v1, v1
    const/high16 v5, 16512
    div-float/2addr v1, v5
  :L15
    sub-float/2addr v1, v2
    cmpg-float v2, v1, v10
    if-gtz v2, :L16
    goto :L17
  :L16
    move v3, v1
  :L17
  .line 433
    iget v1, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    int-to-float v1, v1
    sub-float/2addr v1, v3
    sub-float/2addr v1, v3
  .line 435
    iget v2, v0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    const v2, 1072064102
    div-float/2addr v1, v2
  .line 436
    iget v2, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    int-to-float v2, v2
    div-float/2addr v2, v4
    iget v3, v0, Lcom/contrarywind/view/WheelView;->measuredHeight:I
    int-to-float v3, v3
    div-float/2addr v3, v4
    iget-object v4, v0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    invoke-virtual { v7, v2, v3, v1, v4 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    goto :L19
  :L18
  .line 438
    iget v5, v0, Lcom/contrarywind/view/WheelView;->firstLineY:F
    iget v1, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    int-to-float v4, v1
    iget-object v6, v0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    const/4 v2, 0
    move-object/from16 v1, p1
    move v3, v5
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 439
    iget v5, v0, Lcom/contrarywind/view/WheelView;->secondLineY:F
    iget v1, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    int-to-float v4, v1
    iget-object v6, v0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    move v3, v5
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  :L19
  .line 443
    iget-object v1, v0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L20
    iget-boolean v1, v0, Lcom/contrarywind/view/WheelView;->isCenterLabel:Z
    if-eqz v1, :L20
  .line 445
    iget v1, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    iget-object v2, v0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    iget-object v3, v0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    invoke-virtual { v0, v2, v3 }, Lcom/contrarywind/view/WheelView;->getTextWidth(Landroid/graphics/Paint;Ljava/lang/String;)I
    move-result v2
    sub-int/2addr v1, v2
  .line 446
    iget-object v2, v0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    int-to-float v1, v1
    iget v3, v0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    sub-float/2addr v1, v3
    iget v3, v0, Lcom/contrarywind/view/WheelView;->centerY:F
    iget-object v4, v0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { v7, v2, v1, v3, v4 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  :L20
    move v1, v8
  :L21
  .line 451
    iget v2, v0, Lcom/contrarywind/view/WheelView;->itemsVisible:I
    if-ge v1, v2, :L36
  .line 453
    iget v3, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    div-int/lit8 v2, v2, 2
    sub-int/2addr v2, v1
    sub-int/2addr v3, v2
  .line 456
    iget-boolean v2, v0, Lcom/contrarywind/view/WheelView;->isLoop:Z
    if-eqz v2, :L22
  .line 457
    invoke-direct { v0, v3 }, Lcom/contrarywind/view/WheelView;->getLoopMappingIndex(I)I
    move-result v2
  .line 458
    iget-object v3, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v3, v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItem(I)Ljava/lang/Object;
    move-result-object v2
    goto :L25
  :L22
  .line 459
    const-string v2, ""
    if-gez v3, :L23
    goto :L25
  :L23
  .line 461
    iget-object v4, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v4 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v4
    add-int/lit8 v4, v4, -1
    if-le v3, v4, :L24
    goto :L25
  :L24
  .line 464
    iget-object v2, v0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v2, v3 }, Lcom/contrarywind/adapter/WheelAdapter;->getItem(I)Ljava/lang/Object;
    move-result-object v2
  :L25
  .line 467
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->save()I
  .line 470
    iget v3, v0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    int-to-float v4, v1
    mul-float/2addr v3, v4
    sub-float/2addr v3, v9
    iget v4, v0, Lcom/contrarywind/view/WheelView;->radius:I
    int-to-float v4, v4
    div-float/2addr v3, v4
    float-to-double v3, v3
    const-wide v5, 4614256656552045848L
    div-double v5, v3, v5
    const-wide v11, 4640537203540230144L
    mul-double/2addr v5, v11
    const-wide v11, 4636033603912859648L
    sub-double/2addr v11, v5
    double-to-float v5, v11
    const/high16 v6, 17076
    cmpl-float v11, v5, v6
    if-gtz v11, :L34
    const/high16 v11, -15692
    cmpg-float v11, v5, v11
    if-gez v11, :L26
    goto/16 :L34
  :L26
  .line 483
    iget-boolean v11, v0, Lcom/contrarywind/view/WheelView;->isCenterLabel:Z
    if-nez v11, :L27
    iget-object v11, v0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    invoke-static { v11 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v11
    if-nez v11, :L27
    invoke-direct { v0, v2 }, Lcom/contrarywind/view/WheelView;->getContentText(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v11
    invoke-static { v11 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v11
    if-nez v11, :L27
  .line 484
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-direct { v0, v2 }, Lcom/contrarywind/view/WheelView;->getContentText(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v11, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v11, v0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    invoke-virtual { v2, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto :L28
  :L27
  .line 486
    invoke-direct { v0, v2 }, Lcom/contrarywind/view/WheelView;->getContentText(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
  :L28
  .line 489
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v11
    div-float/2addr v11, v6
    float-to-double v11, v11
    const-wide v13, 4612136378390124954L
    invoke-static { v11, v12, v13, v14 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v11
    double-to-float v6, v11
  .line 491
    invoke-direct { v0, v2 }, Lcom/contrarywind/view/WheelView;->reMeasureTextSize(Ljava/lang/String;)V
  .line 493
    invoke-direct { v0, v2 }, Lcom/contrarywind/view/WheelView;->measuredCenterContentStart(Ljava/lang/String;)V
  .line 494
    invoke-direct { v0, v2 }, Lcom/contrarywind/view/WheelView;->measuredOutContentStart(Ljava/lang/String;)V
  .line 495
    iget v11, v0, Lcom/contrarywind/view/WheelView;->radius:I
    int-to-double v11, v11
    invoke-static { v3, v4 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v13
    iget v15, v0, Lcom/contrarywind/view/WheelView;->radius:I
    move/from16 v16, v9
    int-to-double v8, v15
    mul-double/2addr v13, v8
    sub-double/2addr v11, v13
    invoke-static { v3, v4 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v8
    iget v13, v0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-double v13, v13
    mul-double/2addr v8, v13
    const-wide/high16 v13, 16384
    div-double/2addr v8, v13
    sub-double/2addr v11, v8
    double-to-float v8, v11
  .line 497
    invoke-virtual { v7, v10, v8 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 498
    iget v9, v0, Lcom/contrarywind/view/WheelView;->firstLineY:F
    cmpg-float v11, v8, v9
    const v12, 1061997773
    const/high16 v13, 16256
    if-gtz v11, :L30
    iget v11, v0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-float v11, v11
    add-float/2addr v11, v8
    cmpl-float v11, v11, v9
    if-ltz v11, :L30
  .line 500
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->save()I
  .line 501
    iget v9, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    int-to-float v9, v9
    iget v11, v0, Lcom/contrarywind/view/WheelView;->firstLineY:F
    sub-float/2addr v11, v8
    invoke-virtual { v7, v10, v10, v9, v11 }, Landroid/graphics/Canvas;->clipRect(FFFF)Z
  .line 502
    invoke-static { v3, v4 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v14
    double-to-float v9, v14
    mul-float/2addr v9, v12
    invoke-virtual { v7, v13, v9 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 503
    invoke-direct { v0, v6, v5 }, Lcom/contrarywind/view/WheelView;->setOutPaintStyle(FF)V
  .line 504
    iget v5, v0, Lcom/contrarywind/view/WheelView;->drawOutContentStart:I
    int-to-float v5, v5
    iget v6, v0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-float v6, v6
    iget-object v9, v0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    invoke-virtual { v7, v2, v5, v6, v9 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 505
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->restore()V
  .line 506
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->save()I
  .line 507
    iget v5, v0, Lcom/contrarywind/view/WheelView;->firstLineY:F
    sub-float/2addr v5, v8
    iget v6, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    int-to-float v6, v6
    iget v8, v0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    float-to-int v8, v8
    int-to-float v8, v8
    invoke-virtual { v7, v10, v5, v6, v8 }, Landroid/graphics/Canvas;->clipRect(FFFF)Z
  .line 508
    invoke-static { v3, v4 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v3
    double-to-float v3, v3
    mul-float/2addr v3, v13
    invoke-virtual { v7, v13, v3 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 509
    iget v3, v0, Lcom/contrarywind/view/WheelView;->drawCenterContentStart:I
    int-to-float v3, v3
    iget v4, v0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-float v4, v4
    iget v5, v0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    sub-float/2addr v4, v5
    iget-object v5, v0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { v7, v2, v3, v4, v5 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 510
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->restore()V
  :L29
    const/4 v11, 0
    goto/16 :L33
  :L30
  .line 511
    iget v11, v0, Lcom/contrarywind/view/WheelView;->secondLineY:F
    cmpg-float v14, v8, v11
    if-gtz v14, :L31
    iget v14, v0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-float v14, v14
    add-float/2addr v14, v8
    cmpl-float v14, v14, v11
    if-ltz v14, :L31
  .line 513
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->save()I
  .line 514
    iget v9, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    int-to-float v9, v9
    iget v11, v0, Lcom/contrarywind/view/WheelView;->secondLineY:F
    sub-float/2addr v11, v8
    invoke-virtual { v7, v10, v10, v9, v11 }, Landroid/graphics/Canvas;->clipRect(FFFF)Z
  .line 515
    invoke-static { v3, v4 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v14
    double-to-float v9, v14
    mul-float/2addr v9, v13
    invoke-virtual { v7, v13, v9 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 516
    iget v9, v0, Lcom/contrarywind/view/WheelView;->drawCenterContentStart:I
    int-to-float v9, v9
    iget v11, v0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-float v11, v11
    iget v14, v0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    sub-float/2addr v11, v14
    iget-object v14, v0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { v7, v2, v9, v11, v14 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 517
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->restore()V
  .line 518
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->save()I
  .line 519
    iget v9, v0, Lcom/contrarywind/view/WheelView;->secondLineY:F
    sub-float/2addr v9, v8
    iget v8, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    int-to-float v8, v8
    iget v11, v0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    float-to-int v11, v11
    int-to-float v11, v11
    invoke-virtual { v7, v10, v9, v8, v11 }, Landroid/graphics/Canvas;->clipRect(FFFF)Z
  .line 520
    invoke-static { v3, v4 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v3
    double-to-float v3, v3
    mul-float/2addr v3, v12
    invoke-virtual { v7, v13, v3 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 521
    invoke-direct { v0, v6, v5 }, Lcom/contrarywind/view/WheelView;->setOutPaintStyle(FF)V
  .line 522
    iget v3, v0, Lcom/contrarywind/view/WheelView;->drawOutContentStart:I
    int-to-float v3, v3
    iget v4, v0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-float v4, v4
    iget-object v5, v0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    invoke-virtual { v7, v2, v3, v4, v5 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 523
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->restore()V
    goto :L29
  :L31
    cmpl-float v9, v8, v9
    if-ltz v9, :L32
  .line 524
    iget v9, v0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-float v14, v9
    add-float/2addr v14, v8
    cmpg-float v8, v14, v11
    if-gtz v8, :L32
    int-to-float v3, v9
  .line 528
    iget v4, v0, Lcom/contrarywind/view/WheelView;->CENTER_CONTENT_OFFSET:F
    sub-float/2addr v3, v4
  .line 529
    iget v4, v0, Lcom/contrarywind/view/WheelView;->drawCenterContentStart:I
    int-to-float v4, v4
    iget-object v5, v0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { v7, v2, v4, v3, v5 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 531
    iget v2, v0, Lcom/contrarywind/view/WheelView;->preCurrentIndex:I
    iget v3, v0, Lcom/contrarywind/view/WheelView;->itemsVisible:I
    div-int/lit8 v3, v3, 2
    sub-int/2addr v3, v1
    sub-int/2addr v2, v3
    iput v2, v0, Lcom/contrarywind/view/WheelView;->selectedItem:I
    goto/16 :L29
  :L32
  .line 534
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->save()I
  .line 535
    iget v8, v0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    iget v9, v0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    float-to-int v9, v9
    const/4 v11, 0
    invoke-virtual { v7, v11, v11, v8, v9 }, Landroid/graphics/Canvas;->clipRect(IIII)Z
  .line 536
    invoke-static { v3, v4 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v3
    double-to-float v3, v3
    mul-float/2addr v3, v12
    invoke-virtual { v7, v13, v3 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 537
    invoke-direct { v0, v6, v5 }, Lcom/contrarywind/view/WheelView;->setOutPaintStyle(FF)V
  .line 539
    iget v3, v0, Lcom/contrarywind/view/WheelView;->drawOutContentStart:I
    int-to-float v3, v3
    iget v4, v0, Lcom/contrarywind/view/WheelView;->textXOffset:I
    int-to-float v4, v4
    mul-float/2addr v4, v6
    add-float/2addr v3, v4
    iget v4, v0, Lcom/contrarywind/view/WheelView;->maxTextHeight:I
    int-to-float v4, v4
    iget-object v5, v0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    invoke-virtual { v7, v2, v3, v4, v5 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 540
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->restore()V
  :L33
  .line 542
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->restore()V
  .line 543
    iget-object v2, v0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    iget v3, v0, Lcom/contrarywind/view/WheelView;->textSize:I
    int-to-float v3, v3
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setTextSize(F)V
    goto :L35
  :L34
    move v11, v8
    move/from16 v16, v9
  .line 477
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->restore()V
  :L35
    add-int/lit8 v1, v1, 1
    move v8, v11
    move/from16 v9, v16
    goto/16 :L21
  :L36
    return-void
.end method

.method public final onItemSelected()V
  .registers 4
  .line 353
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->onItemSelectedListener:Lcom/contrarywind/listener/OnItemSelectedListener;
    if-eqz v0, :L0
  .line 354
    new-instance v0, Lcom/contrarywind/view/WheelView$1;
    invoke-direct { v0, p0 }, Lcom/contrarywind/view/WheelView$1;-><init>(Lcom/contrarywind/view/WheelView;)V
    const-wide/16 v1, 200
    invoke-virtual { p0, v0, v1, v2 }, Lcom/contrarywind/view/WheelView;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
    return-void
.end method

.method protected onMeasure(II)V
  .registers 3
  .line 665
    iput p1, p0, Lcom/contrarywind/view/WheelView;->widthMeasureSpec:I
  .line 666
    invoke-direct { p0 }, Lcom/contrarywind/view/WheelView;->reMeasure()V
  .line 667
    iget p1, p0, Lcom/contrarywind/view/WheelView;->measuredWidth:I
    iget p2, p0, Lcom/contrarywind/view/WheelView;->measuredHeight:I
    invoke-virtual { p0, p1, p2 }, Lcom/contrarywind/view/WheelView;->setMeasuredDimension(II)V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 10
  .line 672
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->gestureDetector:Landroid/view/GestureDetector;
    invoke-virtual { v0, p1 }, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  .line 675
    iget v1, p0, Lcom/contrarywind/view/WheelView;->initPosition:I
    neg-int v1, v1
    int-to-float v1, v1
    iget v2, p0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    mul-float/2addr v1, v2
  .line 676
    iget-object v2, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
    invoke-interface { v2 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result v2
    const/4 v3, 1
    sub-int/2addr v2, v3
    iget v4, p0, Lcom/contrarywind/view/WheelView;->initPosition:I
    sub-int/2addr v2, v4
    int-to-float v2, v2
    iget v4, p0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    mul-float/2addr v2, v4
  .line 679
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v4
    if-eqz v4, :L4
    const/4 v5, 2
    if-eq v4, v5, :L1
    if-nez v0, :L5
  .line 720
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
  .line 721
    iget v1, p0, Lcom/contrarywind/view/WheelView;->radius:I
    int-to-float v2, v1
    sub-float/2addr v2, v0
    int-to-float v0, v1
    div-float/2addr v2, v0
    float-to-double v0, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->acos(D)D
    move-result-wide v0
    iget v2, p0, Lcom/contrarywind/view/WheelView;->radius:I
    int-to-double v6, v2
    mul-double/2addr v0, v6
  .line 723
    iget v2, p0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    const/high16 v4, 16384
    div-float v4, v2, v4
    float-to-double v6, v4
    add-double/2addr v0, v6
    float-to-double v6, v2
    div-double/2addr v0, v6
    double-to-int v0, v0
  .line 724
    iget v1, p0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
    rem-float/2addr v1, v2
    add-float/2addr v1, v2
    rem-float/2addr v1, v2
  .line 726
    iget v4, p0, Lcom/contrarywind/view/WheelView;->itemsVisible:I
    div-int/2addr v4, v5
    sub-int/2addr v0, v4
    int-to-float v0, v0
    mul-float/2addr v0, v2
    sub-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->mOffset:I
  .line 728
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v4, p0, Lcom/contrarywind/view/WheelView;->startTime:J
    sub-long/2addr v0, v4
    const-wide/16 v4, 120
    cmp-long v0, v0, v4
    if-lez v0, :L0
  .line 730
    sget-object v0, Lcom/contrarywind/view/WheelView$ACTION;->DAGGLE:Lcom/contrarywind/view/WheelView$ACTION;
    invoke-virtual { p0, v0 }, Lcom/contrarywind/view/WheelView;->smoothScroll(Lcom/contrarywind/view/WheelView$ACTION;)V
    goto :L5
  :L0
  .line 733
    sget-object v0, Lcom/contrarywind/view/WheelView$ACTION;->CLICK:Lcom/contrarywind/view/WheelView$ACTION;
    invoke-virtual { p0, v0 }, Lcom/contrarywind/view/WheelView;->smoothScroll(Lcom/contrarywind/view/WheelView$ACTION;)V
    goto :L5
  :L1
  .line 687
    iget v0, p0, Lcom/contrarywind/view/WheelView;->previousY:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v4
    sub-float/2addr v0, v4
  .line 688
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v4
    iput v4, p0, Lcom/contrarywind/view/WheelView;->previousY:F
  .line 689
    iget v4, p0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
    add-float/2addr v4, v0
    iput v4, p0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
  .line 692
    iget-boolean v5, p0, Lcom/contrarywind/view/WheelView;->isLoop:Z
    if-nez v5, :L5
  .line 693
    iget v5, p0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    const/high16 v6, 16000
    mul-float v7, v5, v6
    sub-float v7, v4, v7
    cmpg-float v1, v7, v1
    const/4 v7, 0
    if-gez v1, :L2
    cmpg-float v1, v0, v7
    if-ltz v1, :L3
  :L2
    mul-float/2addr v5, v6
    add-float/2addr v5, v4
    cmpl-float v1, v5, v2
    if-lez v1, :L5
    cmpl-float v1, v0, v7
    if-lez v1, :L5
  :L3
    sub-float/2addr v4, v0
  .line 696
    iput v4, p0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
    goto :L6
  :L4
  .line 681
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/contrarywind/view/WheelView;->startTime:J
  .line 682
    invoke-virtual { p0 }, Lcom/contrarywind/view/WheelView;->cancelFuture()V
  .line 683
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/contrarywind/view/WheelView;->previousY:F
  :L5
  .line 738
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    if-eqz p1, :L6
  .line 739
    invoke-virtual { p0 }, Lcom/contrarywind/view/WheelView;->invalidate()V
  :L6
    return v3
.end method

.method public final scrollBy(F)V
  .registers 9
  .line 274
    invoke-virtual { p0 }, Lcom/contrarywind/view/WheelView;->cancelFuture()V
  .line 275
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;
    new-instance v1, Lcom/contrarywind/timer/InertiaTimerTask;
    invoke-direct { v1, p0, p1 }, Lcom/contrarywind/timer/InertiaTimerTask;-><init>(Lcom/contrarywind/view/WheelView;F)V
    const-wide/16 v4, 5
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    const-wide/16 v2, 0
    invoke-interface/range { v0 .. v6 }, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    move-result-object p1
    iput-object p1, p0, Lcom/contrarywind/view/WheelView;->mFuture:Ljava/util/concurrent/ScheduledFuture;
    return-void
.end method

.method public final setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .registers 2
  .line 321
    iput-object p1, p0, Lcom/contrarywind/view/WheelView;->adapter:Lcom/contrarywind/adapter/WheelAdapter;
  .line 322
    invoke-direct { p0 }, Lcom/contrarywind/view/WheelView;->reMeasure()V
  .line 323
    invoke-virtual { p0 }, Lcom/contrarywind/view/WheelView;->invalidate()V
    return-void
.end method

.method public setAlphaGradient(Z)V
  .registers 2
  .line 334
    iput-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isAlphaGradient:Z
    return-void
.end method

.method public final setCurrentItem(I)V
  .registers 2
  .line 310
    iput p1, p0, Lcom/contrarywind/view/WheelView;->selectedItem:I
  .line 311
    iput p1, p0, Lcom/contrarywind/view/WheelView;->initPosition:I
    const/4 p1, 0
  .line 312
    iput p1, p0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
  .line 313
    invoke-virtual { p0 }, Lcom/contrarywind/view/WheelView;->invalidate()V
    return-void
.end method

.method public final setCyclic(Z)V
  .registers 2
  .line 291
    iput-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isLoop:Z
    return-void
.end method

.method public setDividerColor(I)V
  .registers 3
  .line 801
    iput p1, p0, Lcom/contrarywind/view/WheelView;->dividerColor:I
  .line 802
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public setDividerType(Lcom/contrarywind/view/WheelView$DividerType;)V
  .registers 2
  .line 806
    iput-object p1, p0, Lcom/contrarywind/view/WheelView;->dividerType:Lcom/contrarywind/view/WheelView$DividerType;
    return-void
.end method

.method public setDividerWidth(I)V
  .registers 3
  .line 796
    iput p1, p0, Lcom/contrarywind/view/WheelView;->dividerWidth:I
  .line 797
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintIndicator:Landroid/graphics/Paint;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    return-void
.end method

.method public setGravity(I)V
  .registers 2
  .line 757
    iput p1, p0, Lcom/contrarywind/view/WheelView;->mGravity:I
    return-void
.end method

.method public setIsOptions(Z)V
  .registers 2
  .line 774
    iput-boolean p1, p0, Lcom/contrarywind/view/WheelView;->isOptions:Z
    return-void
.end method

.method public setItemsVisibleCount(I)V
  .registers 3
  .line 327
    rem-int/lit8 v0, p1, 2
    if-nez v0, :L0
    add-int/lit8 p1, p1, 1
  :L0
    add-int/lit8 p1, p1, 2
  .line 330
    iput p1, p0, Lcom/contrarywind/view/WheelView;->itemsVisible:I
    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
  .registers 2
  .line 749
    iput-object p1, p0, Lcom/contrarywind/view/WheelView;->label:Ljava/lang/String;
    return-void
.end method

.method public setLineSpacingMultiplier(F)V
  .registers 3
    const/4 v0, 0
    cmpl-float v0, p1, v0
    if-eqz v0, :L0
  .line 811
    iput p1, p0, Lcom/contrarywind/view/WheelView;->lineSpacingMultiplier:F
  .line 812
    invoke-direct { p0 }, Lcom/contrarywind/view/WheelView;->judgeLineSpace()V
  :L0
    return-void
.end method

.method public final setOnItemSelectedListener(Lcom/contrarywind/listener/OnItemSelectedListener;)V
  .registers 2
  .line 317
    iput-object p1, p0, Lcom/contrarywind/view/WheelView;->onItemSelectedListener:Lcom/contrarywind/listener/OnItemSelectedListener;
    return-void
.end method

.method public setTextColorCenter(I)V
  .registers 3
  .line 784
    iput p1, p0, Lcom/contrarywind/view/WheelView;->textColorCenter:I
  .line 785
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public setTextColorOut(I)V
  .registers 3
  .line 779
    iput p1, p0, Lcom/contrarywind/view/WheelView;->textColorOut:I
  .line 780
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public final setTextSize(F)V
  .registers 3
    const/4 v0, 0
    cmpl-float v0, p1, v0
    if-lez v0, :L0
  .line 302
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    float-to-int p1, v0
    iput p1, p0, Lcom/contrarywind/view/WheelView;->textSize:I
  .line 303
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 304
    iget-object p1, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    iget v0, p0, Lcom/contrarywind/view/WheelView;->textSize:I
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setTextSize(F)V
  :L0
    return-void
.end method

.method public setTextXOffset(I)V
  .registers 3
  .line 789
    iput p1, p0, Lcom/contrarywind/view/WheelView;->textXOffset:I
    if-eqz p1, :L0
  .line 791
    iget-object p1, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    const/high16 v0, 16256
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setTextScaleX(F)V
  :L0
    return-void
.end method

.method public setTotalScrollY(F)V
  .registers 2
  .line 825
    iput p1, p0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
    return-void
.end method

.method public final setTypeface(Landroid/graphics/Typeface;)V
  .registers 3
  .line 295
    iput-object p1, p0, Lcom/contrarywind/view/WheelView;->typeface:Landroid/graphics/Typeface;
  .line 296
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->paintOuterText:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 297
    iget-object p1, p0, Lcom/contrarywind/view/WheelView;->paintCenterText:Landroid/graphics/Paint;
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->typeface:Landroid/graphics/Typeface;
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    return-void
.end method

.method public smoothScroll(Lcom/contrarywind/view/WheelView$ACTION;)V
  .registers 9
  .line 260
    invoke-virtual { p0 }, Lcom/contrarywind/view/WheelView;->cancelFuture()V
  .line 261
    sget-object v0, Lcom/contrarywind/view/WheelView$ACTION;->FLING:Lcom/contrarywind/view/WheelView$ACTION;
    if-eq p1, v0, :L0
    sget-object v0, Lcom/contrarywind/view/WheelView$ACTION;->DAGGLE:Lcom/contrarywind/view/WheelView$ACTION;
    if-ne p1, v0, :L2
  :L0
  .line 262
    iget p1, p0, Lcom/contrarywind/view/WheelView;->totalScrollY:F
    iget v0, p0, Lcom/contrarywind/view/WheelView;->itemHeight:F
    rem-float/2addr p1, v0
    add-float/2addr p1, v0
    rem-float/2addr p1, v0
    float-to-int p1, p1
    iput p1, p0, Lcom/contrarywind/view/WheelView;->mOffset:I
    int-to-float v1, p1
    const/high16 v2, 16384
    div-float v2, v0, v2
    cmpl-float v1, v1, v2
    if-lez v1, :L1
    int-to-float p1, p1
    sub-float/2addr v0, p1
    float-to-int p1, v0
  .line 264
    iput p1, p0, Lcom/contrarywind/view/WheelView;->mOffset:I
    goto :L2
  :L1
    neg-int p1, p1
  .line 266
    iput p1, p0, Lcom/contrarywind/view/WheelView;->mOffset:I
  :L2
  .line 270
    iget-object v0, p0, Lcom/contrarywind/view/WheelView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;
    new-instance v1, Lcom/contrarywind/timer/SmoothScrollTimerTask;
    iget p1, p0, Lcom/contrarywind/view/WheelView;->mOffset:I
    invoke-direct { v1, p0, p1 }, Lcom/contrarywind/timer/SmoothScrollTimerTask;-><init>(Lcom/contrarywind/view/WheelView;I)V
    const-wide/16 v4, 10
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    const-wide/16 v2, 0
    invoke-interface/range { v0 .. v6 }, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    move-result-object p1
    iput-object p1, p0, Lcom/contrarywind/view/WheelView;->mFuture:Ljava/util/concurrent/ScheduledFuture;
    return-void
.end method
