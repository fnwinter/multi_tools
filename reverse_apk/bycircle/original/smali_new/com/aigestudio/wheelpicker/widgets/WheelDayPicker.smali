.class public final Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
.super Lcom/aigestudio/wheelpicker/WheelPicker;
.implements Lcom/aigestudio/wheelpicker/widgets/IWheelDayPicker;
.source "WheelDayPicker.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0008\u0011\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u0000 (2\u00020\u00012\u00020\u0002:\u0001(B\u001b\u0008\u0007\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0018\u0010$\u001a\u00020%2\u0006\u0010!\u001a\u00020\t2\u0006\u0010\u001a\u001a\u00020\tH\u0016J\u0008\u0010&\u001a\u00020%H\u0002J\u0008\u0010'\u001a\u00020%H\u0002R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000c\u001a\n \u000e*\u0004\u0018\u00010\r0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\u00020\t8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011R0\u0010\u0014\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u00132\u000c\u0010\u0012\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u00138V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R$\u0010\u001a\u001a\u00020\t2\u0006\u0010\u0019\u001a\u00020\t8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001b\u0010\u0011\"\u0004\u0008\u001c\u0010\u001dR$\u0010\u001e\u001a\u00020\t2\u0006\u0010\u0019\u001a\u00020\t8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001f\u0010\u0011\"\u0004\u0008 \u0010\u001dR$\u0010!\u001a\u00020\t2\u0006\u0010\u0019\u001a\u00020\t8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\"\u0010\u0011\"\u0004\u0008#\u0010\u001d\u00a8\u0006)"
  }
  d2 = {
    "Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "Lcom/aigestudio/wheelpicker/widgets/IWheelDayPicker;",
    "context",
    "Landroid/content/Context;",
    "attrs",
    "Landroid/util/AttributeSet;",
    "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
    "_month",
    "",
    "_selectedDay",
    "_year",
    "calendar",
    "Ljava/util/Calendar;",
    "kotlin.jvm.PlatformType",
    "currentDay",
    "getCurrentDay",
    "()I",
    "<anonymous parameter 0>",
    "",
    "data",
    "getData",
    "()Ljava/util/List;",
    "setData",
    "(Ljava/util/List;)V",
    "value",
    "month",
    "getMonth",
    "setMonth",
    "(I)V",
    "selectedDay",
    "getSelectedDay",
    "setSelectedDay",
    "year",
    "getYear",
    "setYear",
    "setYearAndMonth",
    "",
    "updateDays",
    "updateSelectedDay",
    "Companion",
    "WheelPicker_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static $stable:I

.field public final static Companion:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker$Companion;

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

.field private _month:I

.field private _selectedDay:I

.field private _year:I

.field private final calendar:Ljava/util/Calendar;

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->Companion:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker$Companion;
    const/16 v0, 8
    sput v0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->$stable:I
  .line 22
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    check-cast v0, Ljava/util/Map;
    sput-object v0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->DAYS:Ljava/util/Map;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 2
    invoke-direct { p0, p1, v0, v1, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 19
    invoke-direct { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 25
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object p1
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->calendar:Ljava/util/Calendar;
    const/4 p2, 1
  .line 27
    invoke-virtual { p1, p2 }, Ljava/util/Calendar;->get(I)I
    move-result p2
    iput p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_year:I
    const/4 p2, 2
  .line 28
    invoke-virtual { p1, p2 }, Ljava/util/Calendar;->get(I)I
    move-result p2
    iput p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_month:I
    const/4 p2, 5
  .line 29
    invoke-virtual { p1, p2 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_selectedDay:I
  .line 62
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateDays()V
  .line 63
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateSelectedDay()V
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
    const/4 p2, 0
  :L0
  .line 16
    invoke-direct { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private final updateDays()V
  .registers 6
  .line 67
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->calendar:Ljava/util/Calendar;
    iget v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_year:I
    const/4 v2, 1
    invoke-virtual { v0, v2, v1 }, Ljava/util/Calendar;->set(II)V
  .line 68
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->calendar:Ljava/util/Calendar;
    const/4 v1, 2
    iget v3, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_month:I
    invoke-virtual { v0, v1, v3 }, Ljava/util/Calendar;->set(II)V
  .line 70
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->calendar:Ljava/util/Calendar;
    const/4 v1, 5
    invoke-virtual { v0, v1 }, Ljava/util/Calendar;->getActualMaximum(I)I
    move-result v0
  .line 71
    sget-object v1, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->DAYS:Ljava/util/Map;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { v1, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    if-nez v1, :L2
  .line 73
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    if-gt v2, v0, :L1
  :L0
  .line 75
    move-object v3, v1
    check-cast v3, Ljava/util/ArrayList;
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    if-eq v2, v0, :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 74
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
  .line 77
    sget-object v2, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->DAYS:Ljava/util/Map;
    invoke-interface { v2, v0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 79
    invoke-super { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
    return-void
.end method

.method private final updateSelectedDay()V
  .registers 2
  .line 83
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_selectedDay:I
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setSelectedItemPosition(I)V
    return-void
.end method

.method public getCurrentDay()I
  .registers 3
  .line 39
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getData()Ljava/util/List;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getCurrentItemPosition()I
    move-result v1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v0
    const-string/jumbo v1, "valueOf(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/Number;
    invoke-virtual { v0 }, Ljava/lang/Number;->intValue()I
    move-result v0
    return v0
.end method

.method public getData()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "*>;"
    }
  .end annotation
  .registers 2
  .line 56
    invoke-super { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getMonth()I
  .registers 2
  .line 49
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_month:I
    return v0
.end method

.method public getSelectedDay()I
  .registers 2
  .line 32
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_selectedDay:I
    return v0
.end method

.method public getYear()I
  .registers 2
  .line 42
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_year:I
    return v0
.end method

.method public setData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "*>;)V"
    }
  .end annotation
  .registers 3
  .line 58
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You can not invoke setData in WheelDayPicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setMonth(I)V
  .registers 2
    add-int/lit8 p1, p1, -1
  .line 51
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_month:I
  .line 52
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateDays()V
    return-void
.end method

.method public setSelectedDay(I)V
  .registers 2
  .line 34
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_selectedDay:I
  .line 35
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateSelectedDay()V
    return-void
.end method

.method public setYear(I)V
  .registers 2
  .line 44
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_year:I
  .line 45
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateDays()V
    return-void
.end method

.method public setYearAndMonth(II)V
  .registers 3
  .line 87
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_year:I
    add-int/lit8 p2, p2, -1
  .line 88
    iput p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->_month:I
  .line 89
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->updateDays()V
    return-void
.end method
