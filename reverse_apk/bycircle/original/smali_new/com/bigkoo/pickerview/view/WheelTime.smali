.class public Lcom/bigkoo/pickerview/view/WheelTime;
.super Ljava/lang/Object;
.source "WheelTime.java"

.field private final static DEFAULT_END_DAY:I = 31

.field private final static DEFAULT_END_MONTH:I = 12

.field private final static DEFAULT_END_YEAR:I = 2100

.field private final static DEFAULT_START_DAY:I = 1

.field private final static DEFAULT_START_MONTH:I = 1

.field private final static DEFAULT_START_YEAR:I = 1900

.field public static dateFormat:Ljava/text/DateFormat;

.field private currentYear:I

.field private endDay:I

.field private endMonth:I

.field private endYear:I

.field private gravity:I

.field private isLunarCalendar:Z

.field private mSelectChangeCallback:Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;

.field private startDay:I

.field private startMonth:I

.field private startYear:I

.field private textSize:I

.field private type:[Z

.field private view:Landroid/view/View;

.field private wv_day:Lcom/contrarywind/view/WheelView;

.field private wv_hours:Lcom/contrarywind/view/WheelView;

.field private wv_minutes:Lcom/contrarywind/view/WheelView;

.field private wv_month:Lcom/contrarywind/view/WheelView;

.field private wv_seconds:Lcom/contrarywind/view/WheelView;

.field private wv_year:Lcom/contrarywind/view/WheelView;

.method static constructor <clinit>()V
  .registers 2
  .line 22
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/bigkoo/pickerview/view/WheelTime;->dateFormat:Ljava/text/DateFormat;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;[ZII)V
  .registers 7
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 1900
  .line 40
    iput v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    const/16 v0, 2100
  .line 41
    iput v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
    const/4 v0, 1
  .line 42
    iput v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    const/16 v1, 12
  .line 43
    iput v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
  .line 44
    iput v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    const/16 v0, 31
  .line 45
    iput v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    const/4 v0, 0
  .line 50
    iput-boolean v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->isLunarCalendar:Z
  .line 55
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
  .line 56
    iput-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
  .line 57
    iput p3, p0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
  .line 58
    iput p4, p0, Lcom/bigkoo/pickerview/view/WheelTime;->textSize:I
    return-void
.end method

.method static synthetic access$000(Lcom/bigkoo/pickerview/view/WheelTime;)I
  .registers 1
  .line 21
    iget p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    return p0
.end method

.method static synthetic access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
  .registers 1
  .line 21
    iget-object p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    return-object p0
.end method

.method static synthetic access$1000(Lcom/bigkoo/pickerview/view/WheelTime;)I
  .registers 1
  .line 21
    iget p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    return p0
.end method

.method static synthetic access$1100(Lcom/bigkoo/pickerview/view/WheelTime;IIIILjava/util/List;Ljava/util/List;)V
  .registers 7
  .line 21
    invoke-direct/range { p0 .. p6 }, Lcom/bigkoo/pickerview/view/WheelTime;->setReDay(IIIILjava/util/List;Ljava/util/List;)V
    return-void
.end method

.method static synthetic access$200(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
  .registers 1
  .line 21
    iget-object p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    return-object p0
.end method

.method static synthetic access$300(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;
  .registers 1
  .line 21
    iget-object p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->mSelectChangeCallback:Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;
    return-object p0
.end method

.method static synthetic access$400(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
  .registers 1
  .line 21
    iget-object p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    return-object p0
.end method

.method static synthetic access$500(Lcom/bigkoo/pickerview/view/WheelTime;)I
  .registers 1
  .line 21
    iget p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->currentYear:I
    return p0
.end method

.method static synthetic access$502(Lcom/bigkoo/pickerview/view/WheelTime;I)I
  .registers 2
  .line 21
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->currentYear:I
    return p1
.end method

.method static synthetic access$600(Lcom/bigkoo/pickerview/view/WheelTime;)I
  .registers 1
  .line 21
    iget p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
    return p0
.end method

.method static synthetic access$700(Lcom/bigkoo/pickerview/view/WheelTime;)I
  .registers 1
  .line 21
    iget p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    return p0
.end method

.method static synthetic access$800(Lcom/bigkoo/pickerview/view/WheelTime;)I
  .registers 1
  .line 21
    iget p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
    return p0
.end method

.method static synthetic access$900(Lcom/bigkoo/pickerview/view/WheelTime;)I
  .registers 1
  .line 21
    iget p0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    return p0
.end method

.method private getLunarTime()Ljava/lang/String;
  .registers 8
  .line 691
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 692
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    iget v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    add-int/2addr v1, v2
  .line 695
    invoke-static { v1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v2
    const/4 v3, 1
    const/4 v4, 0
    if-nez v2, :L2
  .line 696
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
  :L0
    add-int/2addr v2, v3
  :L1
    move v5, v4
    goto :L5
  :L2
  .line 698
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    add-int/2addr v2, v3
    invoke-static { v1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v5
    sub-int/2addr v2, v5
    if-gtz v2, :L3
  .line 699
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    goto :L0
  :L3
  .line 700
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    add-int/2addr v2, v3
    invoke-static { v1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v5
    sub-int/2addr v2, v5
    if-ne v2, v3, :L4
  .line 701
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    move v5, v3
    goto :L5
  :L4
  .line 704
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    goto :L1
  :L5
  .line 707
    iget-object v6, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v6 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v6
    add-int/2addr v6, v3
  .line 708
    invoke-static { v1, v2, v6, v5 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->lunarToSolar(IIIZ)[I
    move-result-object v1
  .line 710
    aget v2, v1, v4
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, "-"
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    aget v3, v1, v3
  .line 711
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const/4 v3, 2
    aget v1, v1, v3
  .line 712
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
  .line 713
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ":"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v3, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
  .line 714
    invoke-virtual { v3 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
  .line 715
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  .line 716
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private setChangedListener(Lcom/contrarywind/view/WheelView;)V
  .registers 3
  .line 523
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->mSelectChangeCallback:Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;
    if-eqz v0, :L0
  .line 524
    new-instance v0, Lcom/bigkoo/pickerview/view/WheelTime$5;
    invoke-direct { v0, p0 }, Lcom/bigkoo/pickerview/view/WheelTime$5;-><init>(Lcom/bigkoo/pickerview/view/WheelTime;)V
    invoke-virtual { p1, v0 }, Lcom/contrarywind/view/WheelView;->setOnItemSelectedListener(Lcom/contrarywind/listener/OnItemSelectedListener;)V
  :L0
    return-void
.end method

.method private setContentTextSize()V
  .registers 3
  .line 576
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->textSize:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/contrarywind/view/WheelView;->setTextSize(F)V
  .line 577
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->textSize:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/contrarywind/view/WheelView;->setTextSize(F)V
  .line 578
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->textSize:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/contrarywind/view/WheelView;->setTextSize(F)V
  .line 579
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->textSize:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/contrarywind/view/WheelView;->setTextSize(F)V
  .line 580
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->textSize:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/contrarywind/view/WheelView;->setTextSize(F)V
  .line 581
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->textSize:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/contrarywind/view/WheelView;->setTextSize(F)V
    return-void
.end method

.method private setLunar(IIIZIII)V
  .registers 11
  .line 94
    iget-object p7, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget v0, Lcom/bigkoo/pickerview/R$id;->year:I
    invoke-virtual { p7, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p7
    check-cast p7, Lcom/contrarywind/view/WheelView;
    iput-object p7, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
  .line 95
    new-instance v0, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    iget v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
    invoke-static { v1, v2 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getYears(II)Ljava/util/ArrayList;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;-><init>(Ljava/util/List;)V
    invoke-virtual { p7, v0 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 96
    iget-object p7, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    const-string v0, ""
    invoke-virtual { p7, v0 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
  .line 97
    iget-object p7, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    sub-int v1, p1, v1
    invoke-virtual { p7, v1 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  .line 98
    iget-object p7, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { p7, v1 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 101
    iget-object p7, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget v1, Lcom/bigkoo/pickerview/R$id;->month:I
    invoke-virtual { p7, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p7
    check-cast p7, Lcom/contrarywind/view/WheelView;
    iput-object p7, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
  .line 102
    new-instance v1, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getMonths(I)Ljava/util/ArrayList;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;-><init>(Ljava/util/List;)V
    invoke-virtual { p7, v1 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 103
    iget-object p7, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p7, v0 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
  .line 105
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result p7
    const/4 v1, 1
    if-eqz p7, :L1
    sub-int/2addr p7, v1
    if-gt p2, p7, :L0
    if-eqz p4, :L1
  :L0
  .line 107
    iget-object p4, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    add-int/lit8 p7, p2, 1
    invoke-virtual { p4, p7 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
    goto :L2
  :L1
  .line 109
    iget-object p4, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p4, p2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  :L2
  .line 112
    iget-object p4, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    iget p7, p0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { p4, p7 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 115
    iget-object p4, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget p7, Lcom/bigkoo/pickerview/R$id;->day:I
    invoke-virtual { p4, p7 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p4
    check-cast p4, Lcom/contrarywind/view/WheelView;
    iput-object p4, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
  .line 117
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result p4
    if-nez p4, :L3
  .line 118
    iget-object p4, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance p7, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;
    invoke-static { p1, p2 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->monthDays(II)I
    move-result p1
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getLunarDays(I)Ljava/util/ArrayList;
    move-result-object p1
    invoke-direct { p7, p1 }, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;-><init>(Ljava/util/List;)V
    invoke-virtual { p4, p7 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L4
  :L3
  .line 120
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance p4, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapDays(I)I
    move-result p1
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getLunarDays(I)Ljava/util/ArrayList;
    move-result-object p1
    invoke-direct { p4, p1 }, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;-><init>(Ljava/util/List;)V
    invoke-virtual { p2, p4 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  :L4
  .line 122
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, v0 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
  .line 123
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    sub-int/2addr p3, v1
    invoke-virtual { p1, p3 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  .line 124
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    iget p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 126
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget p2, Lcom/bigkoo/pickerview/R$id;->hour:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/contrarywind/view/WheelView;
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
  .line 127
    new-instance p2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    const/16 p3, 23
    const/4 p4, 0
    invoke-direct { p2, p4, p3 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 129
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p5 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  .line 130
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    iget p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 132
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget p2, Lcom/bigkoo/pickerview/R$id;->min:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/contrarywind/view/WheelView;
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
  .line 133
    new-instance p2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    const/16 p3, 59
    invoke-direct { p2, p4, p3 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 135
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p6 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  .line 136
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    iget p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 138
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget p2, Lcom/bigkoo/pickerview/R$id;->second:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/contrarywind/view/WheelView;
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
  .line 139
    new-instance p2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    invoke-direct { p2, p4, p3 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 141
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p6 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  .line 142
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    iget p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 145
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    new-instance p2, Lcom/bigkoo/pickerview/view/WheelTime$1;
    invoke-direct { p2, p0 }, Lcom/bigkoo/pickerview/view/WheelTime$1;-><init>(Lcom/bigkoo/pickerview/view/WheelTime;)V
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setOnItemSelectedListener(Lcom/contrarywind/listener/OnItemSelectedListener;)V
  .line 183
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    new-instance p2, Lcom/bigkoo/pickerview/view/WheelTime$2;
    invoke-direct { p2, p0 }, Lcom/bigkoo/pickerview/view/WheelTime$2;-><init>(Lcom/bigkoo/pickerview/view/WheelTime;)V
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setOnItemSelectedListener(Lcom/contrarywind/listener/OnItemSelectedListener;)V
  .line 213
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-direct { p0, p1 }, Lcom/bigkoo/pickerview/view/WheelTime;->setChangedListener(Lcom/contrarywind/view/WheelView;)V
  .line 214
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-direct { p0, p1 }, Lcom/bigkoo/pickerview/view/WheelTime;->setChangedListener(Lcom/contrarywind/view/WheelView;)V
  .line 215
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-direct { p0, p1 }, Lcom/bigkoo/pickerview/view/WheelTime;->setChangedListener(Lcom/contrarywind/view/WheelView;)V
  .line 216
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-direct { p0, p1 }, Lcom/bigkoo/pickerview/view/WheelTime;->setChangedListener(Lcom/contrarywind/view/WheelView;)V
  .line 218
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    array-length p2, p1
    const/4 p3, 6
    if-ne p2, p3, :L17
  .line 221
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    aget-boolean p1, p1, p4
    const/16 p3, 8
    if-eqz p1, :L5
    move p1, p4
    goto :L6
  :L5
    move p1, p3
  :L6
    invoke-virtual { p2, p1 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 222
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    aget-boolean p2, p2, v1
    if-eqz p2, :L7
    move p2, p4
    goto :L8
  :L7
    move p2, p3
  :L8
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 223
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    const/4 p5, 2
    aget-boolean p2, p2, p5
    if-eqz p2, :L9
    move p2, p4
    goto :L10
  :L9
    move p2, p3
  :L10
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 224
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    const/4 p5, 3
    aget-boolean p2, p2, p5
    if-eqz p2, :L11
    move p2, p4
    goto :L12
  :L11
    move p2, p3
  :L12
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 225
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    const/4 p5, 4
    aget-boolean p2, p2, p5
    if-eqz p2, :L13
    move p2, p4
    goto :L14
  :L13
    move p2, p3
  :L14
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 226
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    const/4 p5, 5
    aget-boolean p2, p2, p5
    if-eqz p2, :L15
    goto :L16
  :L15
    move p4, p3
  :L16
    invoke-virtual { p1, p4 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 227
    invoke-direct { p0 }, Lcom/bigkoo/pickerview/view/WheelTime;->setContentTextSize()V
    return-void
  :L17
  .line 219
    new-instance p1, Ljava/lang/RuntimeException;
    const-string/jumbo p2, "type[] length is not 6"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private setReDay(IIIILjava/util/List;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IIII",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 536
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v0
  .line 539
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-interface { p5, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p5
    if-eqz p5, :L1
    const/16 p1, 31
    if-le p4, p1, :L0
    move p4, p1
  :L0
  .line 543
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance p2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    invoke-direct { p2, p3, p4 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L9
  :L1
  .line 545
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p2
    invoke-interface { p6, p2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L3
    const/16 p1, 30
    if-le p4, p1, :L2
    move p4, p1
  :L2
  .line 549
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance p2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    invoke-direct { p2, p3, p4 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L9
  :L3
  .line 552
    rem-int/lit8 p2, p1, 4
    if-nez p2, :L4
    rem-int/lit8 p2, p1, 100
    if-nez p2, :L5
  :L4
    rem-int/lit16 p1, p1, 400
    if-nez p1, :L7
  :L5
    const/16 p1, 29
    if-le p4, p1, :L6
    move p4, p1
  :L6
  .line 557
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance p2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    invoke-direct { p2, p3, p4 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L9
  :L7
    const/16 p1, 28
    if-le p4, p1, :L8
    move p4, p1
  :L8
  .line 563
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance p2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    invoke-direct { p2, p3, p4 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  :L9
  .line 568
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1 }, Lcom/contrarywind/view/WheelView;->getAdapter()Lcom/contrarywind/adapter/WheelAdapter;
    move-result-object p1
    invoke-interface { p1 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result p1
    add-int/lit8 p1, p1, -1
    if-le v0, p1, :L10
  .line 569
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1 }, Lcom/contrarywind/view/WheelView;->getAdapter()Lcom/contrarywind/adapter/WheelAdapter;
    move-result-object p1
    invoke-interface { p1 }, Lcom/contrarywind/adapter/WheelAdapter;->getItemsCount()I
    move-result p1
    add-int/lit8 p1, p1, -1
  .line 570
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p2, p1 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  :L10
    return-void
.end method

.method private setSolar(IIIIII)V
  .registers 27
    move-object/from16 v0, p0
    move/from16 v1, p1
    move/from16 v2, p2
    const/4 v3, 7
  .line 242
    new-array v3, v3, [Ljava/lang/String;
    const-string v4, "1"
    const/4 v5, 0
    aput-object v4, v3, v5
    const-string v4, "3"
    const/4 v6, 1
    aput-object v4, v3, v6
    const-string v4, "5"
    const/4 v7, 2
    aput-object v4, v3, v7
    const-string v4, "7"
    const/4 v8, 3
    aput-object v4, v3, v8
    const-string v4, "8"
    const/4 v9, 4
    aput-object v4, v3, v9
    const-string v4, "10"
    const/4 v10, 5
    aput-object v4, v3, v10
    const-string v4, "12"
    const/4 v11, 6
    aput-object v4, v3, v11
  .line 243
    new-array v4, v9, [Ljava/lang/String;
    const-string v12, "4"
    aput-object v12, v4, v5
    const-string v12, "6"
    aput-object v12, v4, v6
    const-string v12, "9"
    aput-object v12, v4, v7
    const-string v12, "11"
    aput-object v12, v4, v8
  .line 245
    invoke-static { v3 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v3
  .line 246
    invoke-static { v4 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v4
  .line 248
    iput v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->currentYear:I
  .line 250
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget v13, Lcom/bigkoo/pickerview/R$id;->year:I
    invoke-virtual { v12, v13 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v12
    check-cast v12, Lcom/contrarywind/view/WheelView;
    iput-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
  .line 251
    new-instance v13, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v14, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    iget v15, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
    invoke-direct { v13, v14, v15 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 254
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    iget v13, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    sub-int v13, v1, v13
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  .line 255
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    iget v13, v0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 257
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget v13, Lcom/bigkoo/pickerview/R$id;->month:I
    invoke-virtual { v12, v13 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v12
    check-cast v12, Lcom/contrarywind/view/WheelView;
    iput-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
  .line 258
    iget v13, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    iget v14, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
    if-ne v13, v14, :L0
  .line 259
    new-instance v13, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v14, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    iget v15, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
    invoke-direct { v13, v14, v15 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 260
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    add-int/lit8 v13, v2, 1
    iget v14, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    sub-int/2addr v13, v14
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
    goto :L3
  :L0
    const/16 v15, 12
    if-ne v1, v13, :L1
  .line 263
    new-instance v13, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v14, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    invoke-direct { v13, v14, v15 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 264
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    add-int/lit8 v13, v2, 1
    iget v14, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    sub-int/2addr v13, v14
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
    goto :L3
  :L1
    if-ne v1, v14, :L2
  .line 267
    new-instance v13, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v14, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
    invoke-direct { v13, v6, v14 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 268
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v12, v2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
    goto :L3
  :L2
  .line 270
    new-instance v13, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    invoke-direct { v13, v6, v15 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 271
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v12, v2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  :L3
  .line 273
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    iget v13, v0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { v12, v13 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 275
    iget-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget v13, Lcom/bigkoo/pickerview/R$id;->day:I
    invoke-virtual { v12, v13 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v12
    check-cast v12, Lcom/contrarywind/view/WheelView;
    iput-object v12, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
  .line 277
    rem-int/lit8 v12, v1, 4
    if-nez v12, :L4
    rem-int/lit8 v12, v1, 100
    if-nez v12, :L5
  :L4
    rem-int/lit16 v12, v1, 400
    if-nez v12, :L6
  :L5
    move v12, v6
    goto :L7
  :L6
    move v12, v5
  :L7
  .line 278
    iget v13, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    iget v14, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
    const/16 v15, 29
    move/from16 v16, v7
    const/16 v7, 28
    move/from16 v17, v8
    const/16 v8, 30
    move/from16 v18, v9
    const/16 v9, 31
    move/from16 v19, v10
    if-ne v13, v14, :L16
    iget v10, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    iget v11, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
    if-ne v10, v11, :L16
    add-int/lit8 v1, v2, 1
  .line 279
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v3, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L9
  .line 280
    iget v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    if-le v1, v9, :L8
  .line 281
    iput v9, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
  :L8
  .line 283
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    iget v8, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    invoke-direct { v2, v7, v8 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L15
  :L9
  .line 284
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-interface { v4, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L11
  .line 285
    iget v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    if-le v1, v8, :L10
  .line 286
    iput v8, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
  :L10
  .line 288
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    iget v8, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    invoke-direct { v2, v7, v8 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L15
  :L11
    if-eqz v12, :L13
  .line 292
    iget v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    if-le v1, v15, :L12
  .line 293
    iput v15, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
  :L12
  .line 295
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    iget v8, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    invoke-direct { v2, v7, v8 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L15
  :L13
  .line 297
    iget v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    if-le v1, v7, :L14
  .line 298
    iput v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
  :L14
  .line 300
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    iget v8, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    invoke-direct { v2, v7, v8 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  :L15
  .line 303
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    iget v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    sub-int v2, p3, v2
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
    goto/16 :L37
  :L16
    if-ne v1, v13, :L22
    add-int/lit8 v10, v2, 1
  .line 304
    iget v11, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    if-ne v10, v11, :L22
  .line 306
    invoke-static { v10 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-interface { v3, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L17
  .line 308
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    invoke-direct { v2, v7, v9 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L21
  :L17
  .line 309
    invoke-static { v10 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-interface { v4, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L18
  .line 311
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    invoke-direct { v2, v7, v8 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L21
  :L18
  .line 314
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v8, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    if-eqz v12, :L19
    goto :L20
  :L19
    move v15, v7
  :L20
    invoke-direct { v2, v8, v15 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  :L21
  .line 316
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    iget v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    sub-int v2, p3, v2
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
    goto/16 :L37
  :L22
    if-ne v1, v14, :L31
    add-int/lit8 v1, v2, 1
  .line 317
    iget v10, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
    if-ne v1, v10, :L31
  .line 319
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v3, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L24
  .line 320
    iget v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    if-le v1, v9, :L23
  .line 321
    iput v9, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
  :L23
  .line 323
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    invoke-direct { v2, v6, v7 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L30
  :L24
  .line 324
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-interface { v4, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L26
  .line 325
    iget v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    if-le v1, v8, :L25
  .line 326
    iput v8, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
  :L25
  .line 328
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    invoke-direct { v2, v6, v7 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L30
  :L26
    if-eqz v12, :L28
  .line 332
    iget v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    if-le v1, v15, :L27
  .line 333
    iput v15, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
  :L27
  .line 335
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    invoke-direct { v2, v6, v7 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L30
  :L28
  .line 337
    iget v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    if-le v1, v7, :L29
  .line 338
    iput v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
  :L29
  .line 340
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v7, v0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    invoke-direct { v2, v6, v7 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  :L30
  .line 343
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    add-int/lit8 v2, p3, -1
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
    goto :L37
  :L31
    add-int/lit8 v1, v2, 1
  .line 346
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v3, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L32
  .line 347
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    invoke-direct { v2, v6, v9 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L36
  :L32
  .line 348
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-interface { v4, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L33
  .line 349
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    invoke-direct { v2, v6, v8 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
    goto :L36
  :L33
  .line 352
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    iget v8, v0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    if-eqz v12, :L34
    goto :L35
  :L34
    move v15, v7
  :L35
    invoke-direct { v2, v8, v15 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  :L36
  .line 354
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    add-int/lit8 v2, p3, -1
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  :L37
  .line 357
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    iget v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 359
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget v2, Lcom/bigkoo/pickerview/R$id;->hour:I
    invoke-virtual { v1, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/contrarywind/view/WheelView;
    iput-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
  .line 360
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    const/16 v7, 23
    invoke-direct { v2, v5, v7 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 362
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    move/from16 v2, p4
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  .line 363
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    iget v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 365
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget v2, Lcom/bigkoo/pickerview/R$id;->min:I
    invoke-virtual { v1, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/contrarywind/view/WheelView;
    iput-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
  .line 366
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    const/16 v7, 59
    invoke-direct { v2, v5, v7 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 368
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    move/from16 v2, p5
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  .line 369
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    iget v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 371
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    sget v2, Lcom/bigkoo/pickerview/R$id;->second:I
    invoke-virtual { v1, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/contrarywind/view/WheelView;
    iput-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
  .line 372
    new-instance v2, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
    invoke-direct { v2, v5, v7 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;-><init>(II)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 374
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    move/from16 v2, p6
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  .line 375
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    iget v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->gravity:I
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setGravity(I)V
  .line 378
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/view/WheelTime$3;
    invoke-direct { v2, v0, v3, v4 }, Lcom/bigkoo/pickerview/view/WheelTime$3;-><init>(Lcom/bigkoo/pickerview/view/WheelTime;Ljava/util/List;Ljava/util/List;)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setOnItemSelectedListener(Lcom/contrarywind/listener/OnItemSelectedListener;)V
  .line 457
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    new-instance v2, Lcom/bigkoo/pickerview/view/WheelTime$4;
    invoke-direct { v2, v0, v3, v4 }, Lcom/bigkoo/pickerview/view/WheelTime$4;-><init>(Lcom/bigkoo/pickerview/view/WheelTime;Ljava/util/List;Ljava/util/List;)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setOnItemSelectedListener(Lcom/contrarywind/listener/OnItemSelectedListener;)V
  .line 505
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-direct { v0, v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->setChangedListener(Lcom/contrarywind/view/WheelView;)V
  .line 506
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-direct { v0, v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->setChangedListener(Lcom/contrarywind/view/WheelView;)V
  .line 507
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-direct { v0, v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->setChangedListener(Lcom/contrarywind/view/WheelView;)V
  .line 508
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-direct { v0, v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->setChangedListener(Lcom/contrarywind/view/WheelView;)V
  .line 510
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    array-length v2, v1
    const/4 v3, 6
    if-ne v2, v3, :L50
  .line 513
    iget-object v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    aget-boolean v1, v1, v5
    const/16 v3, 8
    if-eqz v1, :L38
    move v1, v5
    goto :L39
  :L38
    move v1, v3
  :L39
    invoke-virtual { v2, v1 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 514
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    iget-object v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    aget-boolean v2, v2, v6
    if-eqz v2, :L40
    move v2, v5
    goto :L41
  :L40
    move v2, v3
  :L41
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 515
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    iget-object v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    aget-boolean v2, v2, v16
    if-eqz v2, :L42
    move v2, v5
    goto :L43
  :L42
    move v2, v3
  :L43
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 516
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    iget-object v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    aget-boolean v2, v2, v17
    if-eqz v2, :L44
    move v2, v5
    goto :L45
  :L44
    move v2, v3
  :L45
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 517
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    iget-object v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    aget-boolean v2, v2, v18
    if-eqz v2, :L46
    move v2, v5
    goto :L47
  :L46
    move v2, v3
  :L47
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 518
    iget-object v1, v0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    iget-object v2, v0, Lcom/bigkoo/pickerview/view/WheelTime;->type:[Z
    aget-boolean v2, v2, v19
    if-eqz v2, :L48
    goto :L49
  :L48
    move v5, v3
  :L49
    invoke-virtual { v1, v5 }, Lcom/contrarywind/view/WheelView;->setVisibility(I)V
  .line 519
    invoke-direct { v0 }, Lcom/bigkoo/pickerview/view/WheelTime;->setContentTextSize()V
    return-void
  :L50
  .line 511
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string/jumbo v2, "type[] length is not 6"
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public getEndYear()I
  .registers 2
  .line 732
    iget v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
    return v0
.end method

.method public getStartYear()I
  .registers 2
  .line 724
    iget v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    return v0
.end method

.method public getTime()Ljava/lang/String;
  .registers 8
  .line 648
    iget-boolean v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->isLunarCalendar:Z
    if-eqz v0, :L0
  .line 650
    invoke-direct { p0 }, Lcom/bigkoo/pickerview/view/WheelTime;->getLunarTime()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 652
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 653
    iget v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->currentYear:I
    iget v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    const-string v3, " "
    const-string v4, ":"
    const-string v5, "-"
    if-ne v1, v2, :L2
  .line 656
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    iget v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    add-int/2addr v1, v2
    if-ne v1, v2, :L1
  .line 657
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    iget v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    add-int/2addr v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
  .line 658
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    iget v6, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    add-int/2addr v2, v6
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
  .line 659
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    iget v5, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    add-int/2addr v2, v5
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
  .line 660
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
  .line 661
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
  .line 662
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    goto/16 :L3
  :L1
  .line 664
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    iget v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    add-int/2addr v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
  .line 665
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    iget v6, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    add-int/2addr v2, v6
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
  .line 666
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    add-int/lit8 v2, v2, 1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
  .line 667
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
  .line 668
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
  .line 669
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    goto :L3
  :L2
  .line 673
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    iget v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    add-int/2addr v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
  .line 674
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    add-int/lit8 v2, v2, 1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
  .line 675
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    add-int/lit8 v2, v2, 1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
  .line 676
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
  .line 677
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
  .line 678
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  :L3
  .line 681
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getView()Landroid/view/View;
  .registers 2
  .line 720
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    return-object v0
.end method

.method public isCenterLabel(Z)V
  .registers 3
  .line 871
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->isCenterLabel(Z)V
  .line 872
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->isCenterLabel(Z)V
  .line 873
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->isCenterLabel(Z)V
  .line 874
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->isCenterLabel(Z)V
  .line 875
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->isCenterLabel(Z)V
  .line 876
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->isCenterLabel(Z)V
    return-void
.end method

.method public isLunarMode()Z
  .registers 2
  .line 66
    iget-boolean v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->isLunarCalendar:Z
    return v0
.end method

.method public setAlphaGradient(Z)V
  .registers 3
  .line 893
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setAlphaGradient(Z)V
  .line 894
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setAlphaGradient(Z)V
  .line 895
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setAlphaGradient(Z)V
  .line 896
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setAlphaGradient(Z)V
  .line 897
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setAlphaGradient(Z)V
  .line 898
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setAlphaGradient(Z)V
    return-void
.end method

.method public setCyclic(Z)V
  .registers 3
  .line 639
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setCyclic(Z)V
  .line 640
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setCyclic(Z)V
  .line 641
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setCyclic(Z)V
  .line 642
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setCyclic(Z)V
  .line 643
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setCyclic(Z)V
  .line 644
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setCyclic(Z)V
    return-void
.end method

.method public setDividerColor(I)V
  .registers 3
  .line 817
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerColor(I)V
  .line 818
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerColor(I)V
  .line 819
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerColor(I)V
  .line 820
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerColor(I)V
  .line 821
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerColor(I)V
  .line 822
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerColor(I)V
    return-void
.end method

.method public setDividerType(Lcom/contrarywind/view/WheelView$DividerType;)V
  .registers 3
  .line 831
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerType(Lcom/contrarywind/view/WheelView$DividerType;)V
  .line 832
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerType(Lcom/contrarywind/view/WheelView$DividerType;)V
  .line 833
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerType(Lcom/contrarywind/view/WheelView$DividerType;)V
  .line 834
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerType(Lcom/contrarywind/view/WheelView$DividerType;)V
  .line 835
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerType(Lcom/contrarywind/view/WheelView$DividerType;)V
  .line 836
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setDividerType(Lcom/contrarywind/view/WheelView$DividerType;)V
    return-void
.end method

.method public setEndYear(I)V
  .registers 2
  .line 736
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
    return-void
.end method

.method public setItemsVisible(I)V
  .registers 3
  .line 884
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setItemsVisibleCount(I)V
  .line 885
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setItemsVisibleCount(I)V
  .line 886
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setItemsVisibleCount(I)V
  .line 887
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setItemsVisibleCount(I)V
  .line 888
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setItemsVisibleCount(I)V
  .line 889
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setItemsVisibleCount(I)V
    return-void
.end method

.method public setLabels(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 9
  .line 586
    iget-boolean v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->isLunarCalendar:Z
    if-eqz v0, :L0
    return-void
  :L0
    if-eqz p1, :L1
  .line 591
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
    goto :L2
  :L1
  .line 593
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/bigkoo/pickerview/R$string;->pickerview_year:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
  :L2
    if-eqz p2, :L3
  .line 596
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
    goto :L4
  :L3
  .line 598
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p2
    sget v0, Lcom/bigkoo/pickerview/R$string;->pickerview_month:I
    invoke-virtual { p2, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
  :L4
    if-eqz p3, :L5
  .line 601
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p3 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
    goto :L6
  :L5
  .line 603
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p2
    sget p3, Lcom/bigkoo/pickerview/R$string;->pickerview_day:I
    invoke-virtual { p2, p3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
  :L6
    if-eqz p4, :L7
  .line 606
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p4 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
    goto :L8
  :L7
  .line 608
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p2
    sget p3, Lcom/bigkoo/pickerview/R$string;->pickerview_hours:I
    invoke-virtual { p2, p3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
  :L8
    if-eqz p5, :L9
  .line 611
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p5 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
    goto :L10
  :L9
  .line 613
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p2
    sget p3, Lcom/bigkoo/pickerview/R$string;->pickerview_minutes:I
    invoke-virtual { p2, p3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
  :L10
    if-eqz p6, :L11
  .line 616
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p6 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
    return-void
  :L11
  .line 618
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    iget-object p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->view:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p2
    sget p3, Lcom/bigkoo/pickerview/R$string;->pickerview_seconds:I
    invoke-virtual { p2, p3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setLabel(Ljava/lang/String;)V
    return-void
.end method

.method public setLineSpacingMultiplier(F)V
  .registers 3
  .line 803
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setLineSpacingMultiplier(F)V
  .line 804
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setLineSpacingMultiplier(F)V
  .line 805
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setLineSpacingMultiplier(F)V
  .line 806
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setLineSpacingMultiplier(F)V
  .line 807
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setLineSpacingMultiplier(F)V
  .line 808
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setLineSpacingMultiplier(F)V
    return-void
.end method

.method public setLunarMode(Z)V
  .registers 2
  .line 62
    iput-boolean p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->isLunarCalendar:Z
    return-void
.end method

.method public setPicker(III)V
  .registers 11
    const/4 v5, 0
    const/4 v6, 0
    const/4 v4, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
  .line 70
    invoke-virtual/range { v0 .. v6 }, Lcom/bigkoo/pickerview/view/WheelTime;->setPicker(IIIIII)V
    return-void
.end method

.method public setPicker(IIIIII)V
  .registers 16
  .line 74
    iget-boolean v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->isLunarCalendar:Z
    if-eqz v0, :L2
    const/4 v0, 1
    add-int/2addr p2, v0
  .line 75
    invoke-static { p1, p2, p3 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->solarToLunar(III)[I
    move-result-object p1
    const/4 p2, 0
  .line 76
    aget v2, p1, p2
    aget p3, p1, v0
    add-int/lit8 v3, p3, -1
    const/4 p3, 2
    aget v4, p1, p3
    const/4 p3, 3
    aget p1, p1, p3
    if-ne p1, v0, :L0
    move v5, v0
    goto :L1
  :L0
    move v5, p2
  :L1
    move-object v1, p0
    move v6, p4
    move v7, p5
    move v8, p6
    invoke-direct/range { v1 .. v8 }, Lcom/bigkoo/pickerview/view/WheelTime;->setLunar(IIIZIII)V
    return-void
  :L2
  .line 78
    invoke-direct/range { p0 .. p6 }, Lcom/bigkoo/pickerview/view/WheelTime;->setSolar(IIIIII)V
    return-void
.end method

.method public setRangDate(Ljava/util/Calendar;Ljava/util/Calendar;)V
  .registers 7
    const/4 v0, 5
    const/4 v1, 2
    const/4 v2, 1
    if-nez p1, :L2
    if-eqz p2, :L2
  .line 743
    invoke-virtual { p2, v2 }, Ljava/util/Calendar;->get(I)I
    move-result p1
  .line 744
    invoke-virtual { p2, v1 }, Ljava/util/Calendar;->get(I)I
    move-result v1
    add-int/2addr v1, v2
  .line 745
    invoke-virtual { p2, v0 }, Ljava/util/Calendar;->get(I)I
    move-result p2
  .line 746
    iget v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    if-le p1, v0, :L0
  .line 747
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
  .line 748
    iput v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
  .line 749
    iput p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    return-void
  :L0
    if-ne p1, v0, :L6
  .line 751
    iget v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
    if-le v1, v0, :L1
  .line 752
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
  .line 753
    iput v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
  .line 754
    iput p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    return-void
  :L1
    if-ne v1, v0, :L6
  .line 756
    iget v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
    if-le p2, v0, :L6
  .line 757
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
  .line 758
    iput v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
  .line 759
    iput p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    return-void
  :L2
    if-eqz p1, :L5
    if-nez p2, :L5
  .line 765
    invoke-virtual { p1, v2 }, Ljava/util/Calendar;->get(I)I
    move-result p2
  .line 766
    invoke-virtual { p1, v1 }, Ljava/util/Calendar;->get(I)I
    move-result v1
    add-int/2addr v1, v2
  .line 767
    invoke-virtual { p1, v0 }, Ljava/util/Calendar;->get(I)I
    move-result p1
  .line 768
    iget v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
    if-ge p2, v0, :L3
  .line 769
    iput v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
  .line 770
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
  .line 771
    iput p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    return-void
  :L3
    if-ne p2, v0, :L6
  .line 773
    iget v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
    if-ge v1, v0, :L4
  .line 774
    iput v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
  .line 775
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
  .line 776
    iput p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    return-void
  :L4
    if-ne v1, v0, :L6
  .line 778
    iget v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
    if-ge p1, v0, :L6
  .line 779
    iput v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
  .line 780
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
  .line 781
    iput p2, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    return-void
  :L5
    if-eqz p1, :L6
    if-eqz p2, :L6
  .line 787
    invoke-virtual { p1, v2 }, Ljava/util/Calendar;->get(I)I
    move-result v3
    iput v3, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
  .line 788
    invoke-virtual { p2, v2 }, Ljava/util/Calendar;->get(I)I
    move-result v3
    iput v3, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endYear:I
  .line 789
    invoke-virtual { p1, v1 }, Ljava/util/Calendar;->get(I)I
    move-result v3
    add-int/2addr v3, v2
    iput v3, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startMonth:I
  .line 790
    invoke-virtual { p2, v1 }, Ljava/util/Calendar;->get(I)I
    move-result v1
    add-int/2addr v1, v2
    iput v1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endMonth:I
  .line 791
    invoke-virtual { p1, v0 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startDay:I
  .line 792
    invoke-virtual { p2, v0 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->endDay:I
  :L6
    return-void
.end method

.method public setSelectChangeCallback(Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;)V
  .registers 2
  .line 880
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->mSelectChangeCallback:Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;
    return-void
.end method

.method public setStartYear(I)V
  .registers 2
  .line 728
    iput p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->startYear:I
    return-void
.end method

.method public setTextColorCenter(I)V
  .registers 3
  .line 845
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorCenter(I)V
  .line 846
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorCenter(I)V
  .line 847
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorCenter(I)V
  .line 848
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorCenter(I)V
  .line 849
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorCenter(I)V
  .line 850
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorCenter(I)V
    return-void
.end method

.method public setTextColorOut(I)V
  .registers 3
  .line 859
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorOut(I)V
  .line 860
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorOut(I)V
  .line 861
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorOut(I)V
  .line 862
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorOut(I)V
  .line 863
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorOut(I)V
  .line 864
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextColorOut(I)V
    return-void
.end method

.method public setTextXOffset(IIIIII)V
  .registers 8
  .line 625
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_year:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setTextXOffset(I)V
  .line 626
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_month:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p2 }, Lcom/contrarywind/view/WheelView;->setTextXOffset(I)V
  .line 627
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_day:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p3 }, Lcom/contrarywind/view/WheelView;->setTextXOffset(I)V
  .line 628
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_hours:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p4 }, Lcom/contrarywind/view/WheelView;->setTextXOffset(I)V
  .line 629
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_minutes:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p5 }, Lcom/contrarywind/view/WheelView;->setTextXOffset(I)V
  .line 630
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime;->wv_seconds:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p6 }, Lcom/contrarywind/view/WheelView;->setTextXOffset(I)V
    return-void
.end method
