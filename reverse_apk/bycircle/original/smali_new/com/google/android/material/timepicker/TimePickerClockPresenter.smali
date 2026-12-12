.class Lcom/google/android/material/timepicker/TimePickerClockPresenter;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/timepicker/ClockHandView$OnRotateListener;
.implements Lcom/google/android/material/timepicker/TimePickerView$OnSelectionChange;
.implements Lcom/google/android/material/timepicker/TimePickerView$OnPeriodChangeListener;
.implements Lcom/google/android/material/timepicker/ClockHandView$OnActionUpListener;
.implements Lcom/google/android/material/timepicker/TimePickerPresenter;
.source "TimePickerClockPresenter.java"

.field private final static DEGREES_PER_HOUR:I = 30

.field private final static DEGREES_PER_MINUTE:I = 6

.field private final static HOUR_CLOCK_24_VALUES:[Ljava/lang/String;

.field private final static HOUR_CLOCK_VALUES:[Ljava/lang/String;

.field private final static MINUTE_CLOCK_VALUES:[Ljava/lang/String;

.field private broadcasting:Z

.field private hourRotation:F

.field private minuteRotation:F

.field private final time:Lcom/google/android/material/timepicker/TimeModel;

.field private final timePickerView:Lcom/google/android/material/timepicker/TimePickerView;

.method static constructor <clinit>()V
  .registers 24
    const/16 v0, 12
  .line 47
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0
    const-string v3, "12"
    aput-object v3, v1, v2
    const/4 v4, 1
    const-string v5, "1"
    aput-object v5, v1, v4
    const/4 v6, 2
    const-string v7, "2"
    aput-object v7, v1, v6
    const/4 v8, 3
    const-string v9, "3"
    aput-object v9, v1, v8
    const/4 v10, 4
    const-string v11, "4"
    aput-object v11, v1, v10
    const/4 v12, 5
    const-string v13, "5"
    aput-object v13, v1, v12
    const/4 v14, 6
    const-string v15, "6"
    aput-object v15, v1, v14
    const/16 v16, 7
    const-string v17, "7"
    aput-object v17, v1, v16
    const-string v18, "8"
    const/16 v19, 8
    aput-object v18, v1, v19
    const-string v18, "9"
    const/16 v20, 9
    aput-object v18, v1, v20
    const/16 v18, 10
    const-string v21, "10"
    aput-object v21, v1, v18
    const-string v22, "11"
    const/16 v23, 11
    aput-object v22, v1, v23
    sput-object v1, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->HOUR_CLOCK_VALUES:[Ljava/lang/String;
    const/16 v1, 24
  .line 51
    new-array v1, v1, [Ljava/lang/String;
    const-string v22, "00"
    aput-object v22, v1, v2
    aput-object v5, v1, v4
    aput-object v7, v1, v6
    aput-object v9, v1, v8
    aput-object v11, v1, v10
    aput-object v13, v1, v12
    aput-object v15, v1, v14
    aput-object v17, v1, v16
    const-string v5, "8"
    aput-object v5, v1, v19
    const-string v5, "9"
    aput-object v5, v1, v20
    aput-object v21, v1, v18
    const-string v5, "11"
    aput-object v5, v1, v23
    aput-object v3, v1, v0
    const/16 v3, 13
    const-string v5, "13"
    aput-object v5, v1, v3
    const/16 v3, 14
    const-string v5, "14"
    aput-object v5, v1, v3
    const/16 v3, 15
    const-string v5, "15"
    aput-object v5, v1, v3
    const/16 v3, 16
    const-string v5, "16"
    aput-object v5, v1, v3
    const/16 v3, 17
    const-string v5, "17"
    aput-object v5, v1, v3
    const/16 v3, 18
    const-string v5, "18"
    aput-object v5, v1, v3
    const/16 v3, 19
    const-string v5, "19"
    aput-object v5, v1, v3
    const/16 v3, 20
    const-string v5, "20"
    aput-object v5, v1, v3
    const/16 v3, 21
    const-string v5, "21"
    aput-object v5, v1, v3
    const/16 v3, 22
    const-string v5, "22"
    aput-object v5, v1, v3
    const/16 v3, 23
    const-string v5, "23"
    aput-object v5, v1, v3
    sput-object v1, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->HOUR_CLOCK_24_VALUES:[Ljava/lang/String;
  .line 56
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "00"
    aput-object v1, v0, v2
    aput-object v13, v0, v4
    aput-object v21, v0, v6
    const-string v1, "15"
    aput-object v1, v0, v8
    const-string v1, "20"
    aput-object v1, v0, v10
    const-string v1, "25"
    aput-object v1, v0, v12
    const-string v1, "30"
    aput-object v1, v0, v14
    const-string v1, "35"
    aput-object v1, v0, v16
    const-string v1, "40"
    aput-object v1, v0, v19
    const-string v1, "45"
    aput-object v1, v0, v20
    const-string v1, "50"
    aput-object v1, v0, v18
    const-string v1, "55"
    aput-object v1, v0, v23
    sput-object v0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->MINUTE_CLOCK_VALUES:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/timepicker/TimePickerView;Lcom/google/android/material/timepicker/TimeModel;)V
  .registers 4
  .line 70
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 68
    iput-boolean v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->broadcasting:Z
  .line 71
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
  .line 72
    iput-object p2, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
  .line 73
    invoke-virtual { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->initialize()V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/timepicker/TimePickerClockPresenter;)Lcom/google/android/material/timepicker/TimeModel;
  .registers 1
  .line 40
    iget-object p0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    return-object p0
.end method

.method private getHourClockValues()[Ljava/lang/String;
  .registers 3
  .line 109
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->format:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    sget-object v0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->HOUR_CLOCK_24_VALUES:[Ljava/lang/String;
    return-object v0
  :L0
    sget-object v0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->HOUR_CLOCK_VALUES:[Ljava/lang/String;
    return-object v0
.end method

.method private getHourRotation()I
  .registers 2
  .line 256
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    invoke-virtual { v0 }, Lcom/google/android/material/timepicker/TimeModel;->getHourForDisplay()I
    move-result v0
    mul-int/lit8 v0, v0, 30
    rem-int/lit16 v0, v0, 360
    return v0
.end method

.method private performHapticFeedback(II)V
  .registers 4
  .line 146
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    if-ne v0, p2, :L1
    iget-object p2, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget p2, p2, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    if-eq p2, p1, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 147
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    const/4 p2, 4
    invoke-virtual { p1, p2 }, Lcom/google/android/material/timepicker/TimePickerView;->performHapticFeedback(I)Z
    return-void
.end method

.method private updateCurrentLevel()V
  .registers 4
  .line 200
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    const/16 v1, 10
    const/4 v2, 1
    if-ne v0, v1, :L0
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->format:I
    if-ne v0, v2, :L0
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    const/16 v1, 12
    if-lt v0, v1, :L0
    const/4 v2, 2
  :L0
  .line 203
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { v0, v2 }, Lcom/google/android/material/timepicker/TimePickerView;->setCurrentLevel(I)V
    return-void
.end method

.method private updateTime()V
  .registers 5
  .line 239
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v1, v1, Lcom/google/android/material/timepicker/TimeModel;->period:I
    iget-object v2, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    invoke-virtual { v2 }, Lcom/google/android/material/timepicker/TimeModel;->getHourForDisplay()I
    move-result v2
    iget-object v3, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v3, v3, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    invoke-virtual { v0, v1, v2, v3 }, Lcom/google/android/material/timepicker/TimePickerView;->updateTime(III)V
    return-void
.end method

.method private updateValues()V
  .registers 3
  .line 244
    sget-object v0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->HOUR_CLOCK_VALUES:[Ljava/lang/String;
    const-string v1, "%d"
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->updateValues([Ljava/lang/String;Ljava/lang/String;)V
  .line 245
    sget-object v0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->HOUR_CLOCK_24_VALUES:[Ljava/lang/String;
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->updateValues([Ljava/lang/String;Ljava/lang/String;)V
  .line 246
    sget-object v0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->MINUTE_CLOCK_VALUES:[Ljava/lang/String;
    const-string v1, "%02d"
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->updateValues([Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private updateValues([Ljava/lang/String;Ljava/lang/String;)V
  .registers 6
    const/4 v0, 0
  :L0
  .line 250
    array-length v1, p1
    if-ge v0, v1, :L1
  .line 251
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { v1 }, Lcom/google/android/material/timepicker/TimePickerView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    aget-object v2, p1, v0
    invoke-static { v1, v2, p2 }, Lcom/google/android/material/timepicker/TimeModel;->formatText(Landroid/content/res/Resources;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    aput-object v1, p1, v0
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method

.method public hide()V
  .registers 3
  .line 105
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/google/android/material/timepicker/TimePickerView;->setVisibility(I)V
    return-void
.end method

.method public initialize()V
  .registers 2
  .line 78
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->format:I
    if-nez v0, :L0
  .line 79
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { v0 }, Lcom/google/android/material/timepicker/TimePickerView;->showToggle()V
  :L0
  .line 82
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { v0, p0 }, Lcom/google/android/material/timepicker/TimePickerView;->addOnRotateListener(Lcom/google/android/material/timepicker/ClockHandView$OnRotateListener;)V
  .line 83
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { v0, p0 }, Lcom/google/android/material/timepicker/TimePickerView;->setOnSelectionChangeListener(Lcom/google/android/material/timepicker/TimePickerView$OnSelectionChange;)V
  .line 84
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { v0, p0 }, Lcom/google/android/material/timepicker/TimePickerView;->setOnPeriodChangeListener(Lcom/google/android/material/timepicker/TimePickerView$OnPeriodChangeListener;)V
  .line 85
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { v0, p0 }, Lcom/google/android/material/timepicker/TimePickerView;->setOnActionUpListener(Lcom/google/android/material/timepicker/ClockHandView$OnActionUpListener;)V
  .line 86
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->updateValues()V
  .line 87
    invoke-virtual { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->invalidate()V
    return-void
.end method

.method public invalidate()V
  .registers 3
  .line 92
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->getHourRotation()I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->hourRotation:F
  .line 93
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    mul-int/lit8 v0, v0, 6
    int-to-float v0, v0
    iput v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->minuteRotation:F
  .line 94
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->setSelection(IZ)V
  .line 95
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->updateTime()V
    return-void
.end method

.method public onActionUp(FZ)V
  .registers 9
    const/4 v0, 1
  .line 208
    iput-boolean v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->broadcasting:Z
  .line 209
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v1, v1, Lcom/google/android/material/timepicker/TimeModel;->minute:I
  .line 210
    iget-object v2, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v2, v2, Lcom/google/android/material/timepicker/TimeModel;->hour:I
  .line 211
    iget-object v3, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v3, v3, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    const/16 v4, 10
    const/4 v5, 0
    if-ne v3, v4, :L1
  .line 214
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    iget p2, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->hourRotation:F
    invoke-virtual { p1, p2, v5 }, Lcom/google/android/material/timepicker/TimePickerView;->setHandRotation(FZ)V
  .line 217
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
  .line 218
    invoke-virtual { p1 }, Lcom/google/android/material/timepicker/TimePickerView;->getContext()Landroid/content/Context;
    move-result-object p1
    const-class p2, Landroid/view/accessibility/AccessibilityManager;
    invoke-static { p1, p2 }, Landroidx/core/content/ContextCompat;->getSystemService(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/accessibility/AccessibilityManager;
    if-eqz p1, :L0
  .line 219
    invoke-virtual { p1 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result p1
    if-eqz p1, :L0
    goto :L3
  :L0
    const/16 p1, 12
  .line 221
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->setSelection(IZ)V
    goto :L3
  :L1
  .line 224
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    if-nez p2, :L2
    add-int/lit8 p1, p1, 15
  .line 227
    div-int/lit8 p1, p1, 30
  .line 228
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    mul-int/lit8 p1, p1, 5
    invoke-virtual { v0, p1 }, Lcom/google/android/material/timepicker/TimeModel;->setMinute(I)V
  .line 229
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget p1, p1, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    mul-int/lit8 p1, p1, 6
    int-to-float p1, p1
    iput p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->minuteRotation:F
  :L2
  .line 231
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    iget v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->minuteRotation:F
    invoke-virtual { p1, v0, p2 }, Lcom/google/android/material/timepicker/TimePickerView;->setHandRotation(FZ)V
  :L3
  .line 233
    iput-boolean v5, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->broadcasting:Z
  .line 234
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->updateTime()V
  .line 235
    invoke-direct { p0, v2, v1 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->performHapticFeedback(II)V
    return-void
.end method

.method public onPeriodChange(I)V
  .registers 3
  .line 158
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/timepicker/TimeModel;->setPeriod(I)V
    return-void
.end method

.method public onRotate(FZ)V
  .registers 6
  .line 115
    iget-boolean v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->broadcasting:Z
    if-nez v0, :L4
    if-eqz p2, :L0
    goto :L4
  :L0
  .line 119
    iget-object p2, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget p2, p2, Lcom/google/android/material/timepicker/TimeModel;->hour:I
  .line 120
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->minute:I
  .line 121
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
  .line 122
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v1, v1, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    const/16 v2, 12
    if-ne v1, v2, :L1
  .line 124
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    add-int/lit8 p1, p1, 3
    div-int/lit8 p1, p1, 6
    invoke-virtual { v1, p1 }, Lcom/google/android/material/timepicker/TimeModel;->setMinute(I)V
  .line 125
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget p1, p1, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    mul-int/lit8 p1, p1, 6
    int-to-double v1, p1
    invoke-static { v1, v2 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v1
    double-to-float p1, v1
    iput p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->minuteRotation:F
    goto :L3
  :L1
    add-int/lit8 p1, p1, 15
  .line 129
    div-int/lit8 p1, p1, 30
  .line 130
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v1, v1, Lcom/google/android/material/timepicker/TimeModel;->format:I
    const/4 v2, 1
    if-ne v1, v2, :L2
  .line 131
    rem-int/lit8 p1, p1, 12
  .line 132
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { v1 }, Lcom/google/android/material/timepicker/TimePickerView;->getCurrentLevel()I
    move-result v1
    const/4 v2, 2
    if-ne v1, v2, :L2
    add-int/lit8 p1, p1, 12
  :L2
  .line 137
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    invoke-virtual { v1, p1 }, Lcom/google/android/material/timepicker/TimeModel;->setHour(I)V
  .line 138
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->getHourRotation()I
    move-result p1
    int-to-float p1, p1
    iput p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->hourRotation:F
  :L3
  .line 141
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->updateTime()V
  .line 142
    invoke-direct { p0, p2, v0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->performHapticFeedback(II)V
  :L4
    return-void
.end method

.method public onSelectionChanged(I)V
  .registers 3
    const/4 v0, 1
  .line 153
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->setSelection(IZ)V
    return-void
.end method

.method setSelection(IZ)V
  .registers 7
    const/16 v0, 12
    if-ne p1, v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 164
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { v1, v0 }, Lcom/google/android/material/timepicker/TimePickerView;->setAnimateOnTouchUp(Z)V
  .line 165
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    iput p1, v1, Lcom/google/android/material/timepicker/TimeModel;->selection:I
  .line 166
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    if-eqz v0, :L2
  .line 167
    sget-object v2, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->MINUTE_CLOCK_VALUES:[Ljava/lang/String;
    goto :L3
  :L2
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->getHourClockValues()[Ljava/lang/String;
    move-result-object v2
  :L3
    if-eqz v0, :L4
  .line 168
    sget v3, Lcom/google/android/material/R$string;->material_minute_suffix:I
    goto :L5
  :L4
    iget-object v3, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->time:Lcom/google/android/material/timepicker/TimeModel;
    invoke-virtual { v3 }, Lcom/google/android/material/timepicker/TimeModel;->getHourContentDescriptionResId()I
    move-result v3
  :L5
  .line 166
    invoke-virtual { v1, v2, v3 }, Lcom/google/android/material/timepicker/TimePickerView;->setValues([Ljava/lang/String;I)V
  .line 169
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->updateCurrentLevel()V
  .line 170
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    if-eqz v0, :L6
    iget v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->minuteRotation:F
    goto :L7
  :L6
    iget v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->hourRotation:F
  :L7
    invoke-virtual { v1, v0, p2 }, Lcom/google/android/material/timepicker/TimePickerView;->setHandRotation(FZ)V
  .line 171
    iget-object p2, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    invoke-virtual { p2, p1 }, Lcom/google/android/material/timepicker/TimePickerView;->setActiveSelection(I)V
  .line 172
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    new-instance p2, Lcom/google/android/material/timepicker/TimePickerClockPresenter$1;
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
  .line 173
    invoke-virtual { v0 }, Lcom/google/android/material/timepicker/TimePickerView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$string;->material_hour_selection:I
    invoke-direct { p2, p0, v0, v1 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter$1;-><init>(Lcom/google/android/material/timepicker/TimePickerClockPresenter;Landroid/content/Context;I)V
  .line 172
    invoke-virtual { p1, p2 }, Lcom/google/android/material/timepicker/TimePickerView;->setMinuteHourDelegate(Landroidx/core/view/AccessibilityDelegateCompat;)V
  .line 185
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    new-instance p2, Lcom/google/android/material/timepicker/TimePickerClockPresenter$2;
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
  .line 186
    invoke-virtual { v0 }, Lcom/google/android/material/timepicker/TimePickerView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$string;->material_minute_selection:I
    invoke-direct { p2, p0, v0, v1 }, Lcom/google/android/material/timepicker/TimePickerClockPresenter$2;-><init>(Lcom/google/android/material/timepicker/TimePickerClockPresenter;Landroid/content/Context;I)V
  .line 185
    invoke-virtual { p1, p2 }, Lcom/google/android/material/timepicker/TimePickerView;->setHourClickDelegate(Landroidx/core/view/AccessibilityDelegateCompat;)V
    return-void
.end method

.method public show()V
  .registers 3
  .line 100
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerClockPresenter;->timePickerView:Lcom/google/android/material/timepicker/TimePickerView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/google/android/material/timepicker/TimePickerView;->setVisibility(I)V
    return-void
.end method
