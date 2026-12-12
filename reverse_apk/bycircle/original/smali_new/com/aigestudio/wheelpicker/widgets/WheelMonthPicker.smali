.class public final Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
.super Lcom/aigestudio/wheelpicker/WheelPicker;
.implements Lcom/aigestudio/wheelpicker/widgets/IWheelMonthPicker;
.source "WheelMonthPicker.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u00012\u00020\u0002B\u001b\u0008\u0007\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0008\u0010\u0019\u001a\u00020\u001aH\u0002R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u00020\t8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u000cR0\u0010\u000f\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u000e2\u000c\u0010\r\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u000e8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R$\u0010\u0015\u001a\u00020\t2\u0006\u0010\u0014\u001a\u00020\t8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0016\u0010\u000c\"\u0004\u0008\u0017\u0010\u0018\u00a8\u0006\u001b"
  }
  d2 = {
    "Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "Lcom/aigestudio/wheelpicker/widgets/IWheelMonthPicker;",
    "context",
    "Landroid/content/Context;",
    "attrs",
    "Landroid/util/AttributeSet;",
    "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
    "_selectedMonth",
    "",
    "currentMonth",
    "getCurrentMonth",
    "()I",
    "<anonymous parameter 0>",
    "",
    "data",
    "getData",
    "()Ljava/util/List;",
    "setData",
    "(Ljava/util/List;)V",
    "value",
    "selectedMonth",
    "getSelectedMonth",
    "setSelectedMonth",
    "(I)V",
    "updateSelectedYear",
    "",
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

.field private _selectedMonth:I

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
    invoke-direct { p0, p1, v0, v1, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 19
    invoke-direct { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 21
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object p1
    const/4 p2, 2
    invoke-virtual { p1, p2 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    const/4 p2, 1
    add-int/2addr p1, p2
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->_selectedMonth:I
  .line 40
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
  :L0
    const/16 v0, 13
    if-ge p2, v0, :L1
  .line 42
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 p2, p2, 1
    goto :L0
  :L1
  .line 44
    check-cast p1, Ljava/util/List;
    invoke-super { p0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 45
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->updateSelectedYear()V
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
    const/4 p2, 0
  :L0
  .line 16
    invoke-direct { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private final updateSelectedYear()V
  .registers 2
  .line 49
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->_selectedMonth:I
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setSelectedItemPosition(I)V
    return-void
.end method

.method public getCurrentMonth()I
  .registers 3
  .line 31
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getData()Ljava/util/List;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getCurrentItemPosition()I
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
  .line 34
    invoke-super { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getSelectedMonth()I
  .registers 2
  .line 24
    iget v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->_selectedMonth:I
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
  .line 36
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You can not invoke setData in WheelMonthPicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setSelectedMonth(I)V
  .registers 2
  .line 26
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->_selectedMonth:I
  .line 27
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->updateSelectedYear()V
    return-void
.end method
