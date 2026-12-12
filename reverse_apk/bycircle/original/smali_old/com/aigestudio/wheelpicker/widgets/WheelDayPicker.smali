.class public Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
.super Lcom/aigestudio/wheelpicker/WheelPicker;
.implements Lcom/aigestudio/wheelpicker/widgets/IWheelDayPicker;
.source "WheelDayPicker.java"

.field private final static DAYS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;>;"
    }
  .end annotation
.end field

.field private mCalendar:Ljava/util/Calendar;

.field private mMonth:I

.field private mSelectedDay:I

.field private mYear:I

.method static constructor <clinit>()V
  .registers 1
  .line 23
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->DAYS:Ljava/util/Map;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 31
    invoke-direct { p0, p1, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 35
    invoke-direct { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 37
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object p1
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mCalendar:Ljava/util/Calendar;
    const/4 p2, 1
  .line 39
    invoke-virtual { p1, p2 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mYear:I
  .line 40
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mCalendar:Ljava/util/Calendar;
    const/4 p2, 2
    invoke-virtual { p1, p2 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mMonth:I
  .line 42
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateDays()V
  .line 44
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mCalendar:Ljava/util/Calendar;
    const/4 p2, 5
    invoke-virtual { p1, p2 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mSelectedDay:I
  .line 46
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateSelectedDay()V
    return-void
.end method

.method private updateDays()V
  .registers 5
  .line 50
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mCalendar:Ljava/util/Calendar;
    iget v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mYear:I
    const/4 v2, 1
    invoke-virtual { v0, v2, v1 }, Ljava/util/Calendar;->set(II)V
  .line 51
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mCalendar:Ljava/util/Calendar;
    const/4 v1, 2
    iget v3, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mMonth:I
    invoke-virtual { v0, v1, v3 }, Ljava/util/Calendar;->set(II)V
  .line 53
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mCalendar:Ljava/util/Calendar;
    const/4 v1, 5
    invoke-virtual { v0, v1 }, Ljava/util/Calendar;->getActualMaximum(I)I
    move-result v0
  .line 54
    sget-object v1, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->DAYS:Ljava/util/Map;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { v1, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    if-nez v1, :L2
  .line 56
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  :L0
    if-gt v2, v0, :L1
  .line 58
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { v1, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 59
    sget-object v2, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->DAYS:Ljava/util/Map;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { v2, v0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 61
    invoke-super { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
    return-void
.end method

.method private updateSelectedDay()V
  .registers 2
  .line 65
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mSelectedDay:I
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setSelectedItemPosition(I)V
    return-void
.end method

.method public getCurrentDay()I
  .registers 3
  .line 86
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getData()Ljava/util/List;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getCurrentItemPosition()I
    move-result v1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method public getMonth()I
  .registers 2
  .line 109
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mMonth:I
    return v0
.end method

.method public getSelectedDay()I
  .registers 2
  .line 75
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mSelectedDay:I
    return v0
.end method

.method public getYear()I
  .registers 2
  .line 98
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mYear:I
    return v0
.end method

.method public setData(Ljava/util/List;)V
  .registers 3
  .line 70
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You can not invoke setData in WheelDayPicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setMonth(I)V
  .registers 2
    add-int/lit8 p1, p1, -1
  .line 114
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mMonth:I
  .line 115
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateDays()V
    return-void
.end method

.method public setSelectedDay(I)V
  .registers 2
  .line 80
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mSelectedDay:I
  .line 81
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateSelectedDay()V
    return-void
.end method

.method public setYear(I)V
  .registers 2
  .line 103
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mYear:I
  .line 104
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateDays()V
    return-void
.end method

.method public setYearAndMonth(II)V
  .registers 3
  .line 91
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mYear:I
    add-int/lit8 p2, p2, -1
  .line 92
    iput p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->mMonth:I
  .line 93
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateDays()V
    return-void
.end method
