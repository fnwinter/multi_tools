.class public final Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
.super Lcom/aigestudio/wheelpicker/WheelPicker;
.implements Lcom/aigestudio/wheelpicker/widgets/IWheelYearPicker;
.source "WheelYearPicker.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0008\u0011\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0008\u0007\u0018\u00002\u00020\u00012\u00020\u0002B\u001b\u0008\u0007\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0018\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\t2\u0006\u0010$\u001a\u00020\tH\u0016J\u0008\u0010%\u001a\u00020\"H\u0002J\u0008\u0010&\u001a\u00020\"H\u0002R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u00020\t8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000eR0\u0010\u0011\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u00102\u000c\u0010\u000f\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u00108V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R$\u0010\u0017\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\t8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0018\u0010\u000e\"\u0004\u0008\u0019\u0010\u001aR$\u0010\u001b\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\t8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001c\u0010\u000e\"\u0004\u0008\u001d\u0010\u001aR$\u0010\u001e\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\t8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001f\u0010\u000e\"\u0004\u0008 \u0010\u001a\u00a8\u0006'"
  }
  d2 = {
    "Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "Lcom/aigestudio/wheelpicker/widgets/IWheelYearPicker;",
    "context",
    "Landroid/content/Context;",
    "attrs",
    "Landroid/util/AttributeSet;",
    "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
    "_selectedYear",
    "",
    "_yearEnd",
    "_yearStart",
    "currentYear",
    "getCurrentYear",
    "()I",
    "<anonymous parameter 0>",
    "",
    "data",
    "getData",
    "()Ljava/util/List;",
    "setData",
    "(Ljava/util/List;)V",
    "value",
    "selectedYear",
    "getSelectedYear",
    "setSelectedYear",
    "(I)V",
    "yearEnd",
    "getYearEnd",
    "setYearEnd",
    "yearStart",
    "getYearStart",
    "setYearStart",
    "setYearFrame",
    "",
    "start",
    "end",
    "updateSelectedYear",
    "updateYears",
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

.field public final static $stable:I = 8

.field private _selectedYear:I

.field private _yearEnd:I

.field private _yearStart:I

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 2
    invoke-direct { p0, p1, v0, v1, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 19
    invoke-direct { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/16 p1, 1000
  .line 21
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearStart:I
    const/16 p1, 3000
  .line 22
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearEnd:I
  .line 23
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object p1
    const/4 p2, 1
    invoke-virtual { p1, p2 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_selectedYear:I
  .line 58
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->updateYears()V
  .line 59
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->updateSelectedYear()V
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
    const/4 p2, 0
  :L0
  .line 16
    invoke-direct { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private final updateSelectedYear()V
  .registers 3
  .line 71
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_selectedYear:I
    iget v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearStart:I
    sub-int/2addr v0, v1
    invoke-virtual { p0, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setSelectedItemPosition(I)V
    return-void
.end method

.method private final updateYears()V
  .registers 5
  .line 63
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 64
    iget v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearStart:I
    iget v2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearEnd:I
    if-gt v1, v2, :L1
  :L0
  .line 65
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    if-eq v1, v2, :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 67
    check-cast v0, Ljava/util/List;
    invoke-super { p0, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
    return-void
.end method

.method public getCurrentYear()I
  .registers 3
  .line 49
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getData()Ljava/util/List;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getCurrentItemPosition()I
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
  .line 52
    invoke-super { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getSelectedYear()I
  .registers 2
  .line 42
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_selectedYear:I
    return v0
.end method

.method public getYearEnd()I
  .registers 2
  .line 35
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearEnd:I
    return v0
.end method

.method public getYearStart()I
  .registers 2
  .line 26
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearStart:I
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
  .line 54
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You can not invoke setData in WheelYearPicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setSelectedYear(I)V
  .registers 2
  .line 44
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_selectedYear:I
  .line 45
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->updateSelectedYear()V
    return-void
.end method

.method public setYearEnd(I)V
  .registers 2
  .line 37
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearEnd:I
  .line 38
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->updateYears()V
    return-void
.end method

.method public setYearFrame(II)V
  .registers 3
  .line 75
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearStart:I
  .line 76
    iput p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearEnd:I
  .line 77
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getCurrentYear()I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_selectedYear:I
  .line 78
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->updateYears()V
  .line 79
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->updateSelectedYear()V
    return-void
.end method

.method public setYearStart(I)V
  .registers 2
  .line 28
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_yearStart:I
  .line 29
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getCurrentYear()I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->_selectedYear:I
  .line 30
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->updateYears()V
  .line 31
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->updateSelectedYear()V
    return-void
.end method
