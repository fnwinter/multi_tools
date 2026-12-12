.class Lcom/google/android/material/timepicker/TimePickerView;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.implements Lcom/google/android/material/timepicker/TimePickerControls;
.source "TimePickerView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/timepicker/TimePickerView$OnDoubleTapListener;,
    Lcom/google/android/material/timepicker/TimePickerView$OnSelectionChange;,
    Lcom/google/android/material/timepicker/TimePickerView$OnPeriodChangeListener;
  }
.end annotation

.field final static GENERIC_VIEW_ACCESSIBILITY_CLASS_NAME:Ljava/lang/String; = "android.view.View"

.field private final clockFace:Lcom/google/android/material/timepicker/ClockFaceView;

.field private final clockHandView:Lcom/google/android/material/timepicker/ClockHandView;

.field private final hourView:Lcom/google/android/material/chip/Chip;

.field private final minuteView:Lcom/google/android/material/chip/Chip;

.field private onDoubleTapListener:Lcom/google/android/material/timepicker/TimePickerView$OnDoubleTapListener;

.field private onPeriodChangeListener:Lcom/google/android/material/timepicker/TimePickerView$OnPeriodChangeListener;

.field private onSelectionChangeListener:Lcom/google/android/material/timepicker/TimePickerView$OnSelectionChange;

.field private final selectionListener:Landroid/view/View$OnClickListener;

.field private final toggle:Lcom/google/android/material/button/MaterialButtonToggleGroup;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 98
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/timepicker/TimePickerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 102
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/timepicker/TimePickerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 106
    invoke-direct { p0, p1, p2, p3 }, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 83
    new-instance p2, Lcom/google/android/material/timepicker/TimePickerView$1;
    invoke-direct { p2, p0 }, Lcom/google/android/material/timepicker/TimePickerView$1;-><init>(Lcom/google/android/material/timepicker/TimePickerView;)V
    iput-object p2, p0, Lcom/google/android/material/timepicker/TimePickerView;->selectionListener:Landroid/view/View$OnClickListener;
  .line 107
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p1
    sget p2, Lcom/google/android/material/R$layout;->material_timepicker:I
    invoke-virtual { p1, p2, p0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
  .line 108
    sget p1, Lcom/google/android/material/R$id;->material_clock_face:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/timepicker/TimePickerView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/timepicker/ClockFaceView;
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockFace:Lcom/google/android/material/timepicker/ClockFaceView;
  .line 109
    sget p1, Lcom/google/android/material/R$id;->material_clock_period_toggle:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/timepicker/TimePickerView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/button/MaterialButtonToggleGroup;
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->toggle:Lcom/google/android/material/button/MaterialButtonToggleGroup;
  .line 111
    new-instance p2, Lcom/google/android/material/timepicker/TimePickerView$$ExternalSyntheticLambda0;
    invoke-direct { p2, p0 }, Lcom/google/android/material/timepicker/TimePickerView$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/timepicker/TimePickerView;)V
    invoke-virtual { p1, p2 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->addOnButtonCheckedListener(Lcom/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener;)V
  .line 122
    sget p1, Lcom/google/android/material/R$id;->material_minute_tv:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/timepicker/TimePickerView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/chip/Chip;
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->minuteView:Lcom/google/android/material/chip/Chip;
  .line 123
    sget p1, Lcom/google/android/material/R$id;->material_hour_tv:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/timepicker/TimePickerView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/chip/Chip;
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
  .line 124
    sget p1, Lcom/google/android/material/R$id;->material_clock_hand:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/timepicker/TimePickerView;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/timepicker/ClockHandView;
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockHandView:Lcom/google/android/material/timepicker/ClockHandView;
  .line 126
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerView;->setupDoubleTap()V
  .line 128
    invoke-direct { p0 }, Lcom/google/android/material/timepicker/TimePickerView;->setUpDisplay()V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/timepicker/TimePickerView;)Lcom/google/android/material/timepicker/TimePickerView$OnSelectionChange;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/google/android/material/timepicker/TimePickerView;->onSelectionChangeListener:Lcom/google/android/material/timepicker/TimePickerView$OnSelectionChange;
    return-object p0
.end method

.method static synthetic access$100(Lcom/google/android/material/timepicker/TimePickerView;)Lcom/google/android/material/timepicker/TimePickerView$OnDoubleTapListener;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/google/android/material/timepicker/TimePickerView;->onDoubleTapListener:Lcom/google/android/material/timepicker/TimePickerView$OnDoubleTapListener;
    return-object p0
.end method

.method private setUpDisplay()V
  .registers 4
  .line 173
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->minuteView:Lcom/google/android/material/chip/Chip;
    sget v1, Lcom/google/android/material/R$id;->selection_type:I
    const/16 v2, 12
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/google/android/material/chip/Chip;->setTag(ILjava/lang/Object;)V
  .line 174
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
    sget v1, Lcom/google/android/material/R$id;->selection_type:I
    const/16 v2, 10
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/google/android/material/chip/Chip;->setTag(ILjava/lang/Object;)V
  .line 176
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->minuteView:Lcom/google/android/material/chip/Chip;
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerView;->selectionListener:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/chip/Chip;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 177
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerView;->selectionListener:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/chip/Chip;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 179
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->minuteView:Lcom/google/android/material/chip/Chip;
    const-string v1, "android.view.View"
    invoke-virtual { v0, v1 }, Lcom/google/android/material/chip/Chip;->setAccessibilityClassName(Ljava/lang/CharSequence;)V
  .line 180
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/chip/Chip;->setAccessibilityClassName(Ljava/lang/CharSequence;)V
    return-void
.end method

.method private setupDoubleTap()V
  .registers 4
  .line 133
    new-instance v0, Landroid/view/GestureDetector;
  .line 135
    invoke-virtual { p0 }, Lcom/google/android/material/timepicker/TimePickerView;->getContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/google/android/material/timepicker/TimePickerView$2;
    invoke-direct { v2, p0 }, Lcom/google/android/material/timepicker/TimePickerView$2;-><init>(Lcom/google/android/material/timepicker/TimePickerView;)V
    invoke-direct { v0, v1, v2 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
  .line 148
    new-instance v1, Lcom/google/android/material/timepicker/TimePickerView$3;
    invoke-direct { v1, p0, v0 }, Lcom/google/android/material/timepicker/TimePickerView$3;-><init>(Lcom/google/android/material/timepicker/TimePickerView;Landroid/view/GestureDetector;)V
  .line 160
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->minuteView:Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/chip/Chip;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 161
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/chip/Chip;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    return-void
.end method

.method private updateSelection(Lcom/google/android/material/chip/Chip;Z)V
  .registers 3
  .line 226
    invoke-virtual { p1, p2 }, Lcom/google/android/material/chip/Chip;->setChecked(Z)V
    if-eqz p2, :L0
    const/4 p2, 2
    goto :L1
  :L0
    const/4 p2, 0
  :L1
  .line 227
    invoke-virtual { p1, p2 }, Lcom/google/android/material/chip/Chip;->setAccessibilityLiveRegion(I)V
    return-void
.end method

.method public addOnRotateListener(Lcom/google/android/material/timepicker/ClockHandView$OnRotateListener;)V
  .registers 3
  .line 233
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockHandView:Lcom/google/android/material/timepicker/ClockHandView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/timepicker/ClockHandView;->addOnRotateListener(Lcom/google/android/material/timepicker/ClockHandView$OnRotateListener;)V
    return-void
.end method

.method getCurrentLevel()I
  .registers 2
  .line 267
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockFace:Lcom/google/android/material/timepicker/ClockFaceView;
    invoke-virtual { v0 }, Lcom/google/android/material/timepicker/ClockFaceView;->getCurrentLevel()I
    move-result v0
    return v0
.end method

.method synthetic lambda$new$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dtimepicker\u002dTimePickerView(Lcom/google/android/material/button/MaterialButtonToggleGroup;IZ)V
  .registers 4
  .line 0
    if-nez p3, :L0
    return-void
  :L0
  .line 116
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->onPeriodChangeListener:Lcom/google/android/material/timepicker/TimePickerView$OnPeriodChangeListener;
    if-eqz p1, :L3
  .line 117
    sget p1, Lcom/google/android/material/R$id;->material_clock_period_pm_button:I
    if-ne p2, p1, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
  .line 118
    iget-object p2, p0, Lcom/google/android/material/timepicker/TimePickerView;->onPeriodChangeListener:Lcom/google/android/material/timepicker/TimePickerView$OnPeriodChangeListener;
    invoke-interface { p2, p1 }, Lcom/google/android/material/timepicker/TimePickerView$OnPeriodChangeListener;->onPeriodChange(I)V
  :L3
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
  .registers 3
  .line 259
    invoke-super { p0, p1, p2 }, Landroidx/constraintlayout/widget/ConstraintLayout;->onVisibilityChanged(Landroid/view/View;I)V
    if-ne p1, p0, :L0
    if-nez p2, :L0
  .line 261
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
    const/16 p2, 8
    invoke-virtual { p1, p2 }, Lcom/google/android/material/chip/Chip;->sendAccessibilityEvent(I)V
  :L0
    return-void
.end method

.method public setActiveSelection(I)V
  .registers 6
  .line 221
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->minuteView:Lcom/google/android/material/chip/Chip;
    const/16 v1, 12
    const/4 v2, 1
    const/4 v3, 0
    if-ne p1, v1, :L0
    move v1, v2
    goto :L1
  :L0
    move v1, v3
  :L1
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/timepicker/TimePickerView;->updateSelection(Lcom/google/android/material/chip/Chip;Z)V
  .line 222
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
    const/16 v1, 10
    if-ne p1, v1, :L2
    goto :L3
  :L2
    move v2, v3
  :L3
    invoke-direct { p0, v0, v2 }, Lcom/google/android/material/timepicker/TimePickerView;->updateSelection(Lcom/google/android/material/chip/Chip;Z)V
    return-void
.end method

.method public setAnimateOnTouchUp(Z)V
  .registers 3
  .line 198
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockHandView:Lcom/google/android/material/timepicker/ClockHandView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/timepicker/ClockHandView;->setAnimateOnTouchUp(Z)V
    return-void
.end method

.method setCurrentLevel(I)V
  .registers 3
  .line 271
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockFace:Lcom/google/android/material/timepicker/ClockFaceView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/timepicker/ClockFaceView;->setCurrentLevel(I)V
    return-void
.end method

.method public setHandRotation(F)V
  .registers 3
  .line 190
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockHandView:Lcom/google/android/material/timepicker/ClockHandView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/timepicker/ClockHandView;->setHandRotation(F)V
    return-void
.end method

.method public setHandRotation(FZ)V
  .registers 4
  .line 194
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockHandView:Lcom/google/android/material/timepicker/ClockHandView;
    invoke-virtual { v0, p1, p2 }, Lcom/google/android/material/timepicker/ClockHandView;->setHandRotation(FZ)V
    return-void
.end method

.method public setHourClickDelegate(Landroidx/core/view/AccessibilityDelegateCompat;)V
  .registers 3
  .line 169
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->minuteView:Lcom/google/android/material/chip/Chip;
    invoke-static { v0, p1 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
    return-void
.end method

.method public setMinuteHourDelegate(Landroidx/core/view/AccessibilityDelegateCompat;)V
  .registers 3
  .line 165
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
    invoke-static { v0, p1 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
    return-void
.end method

.method public setOnActionUpListener(Lcom/google/android/material/timepicker/ClockHandView$OnActionUpListener;)V
  .registers 3
  .line 237
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockHandView:Lcom/google/android/material/timepicker/ClockHandView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/timepicker/ClockHandView;->setOnActionUpListener(Lcom/google/android/material/timepicker/ClockHandView$OnActionUpListener;)V
    return-void
.end method

.method setOnDoubleTapListener(Lcom/google/android/material/timepicker/TimePickerView$OnDoubleTapListener;)V
  .registers 2
  .line 250
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->onDoubleTapListener:Lcom/google/android/material/timepicker/TimePickerView$OnDoubleTapListener;
    return-void
.end method

.method setOnPeriodChangeListener(Lcom/google/android/material/timepicker/TimePickerView$OnPeriodChangeListener;)V
  .registers 2
  .line 241
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->onPeriodChangeListener:Lcom/google/android/material/timepicker/TimePickerView$OnPeriodChangeListener;
    return-void
.end method

.method setOnSelectionChangeListener(Lcom/google/android/material/timepicker/TimePickerView$OnSelectionChange;)V
  .registers 2
  .line 246
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->onSelectionChangeListener:Lcom/google/android/material/timepicker/TimePickerView$OnSelectionChange;
    return-void
.end method

.method public setValues([Ljava/lang/String;I)V
  .registers 4
  .line 185
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->clockFace:Lcom/google/android/material/timepicker/ClockFaceView;
    invoke-virtual { v0, p1, p2 }, Lcom/google/android/material/timepicker/ClockFaceView;->setValues([Ljava/lang/String;I)V
    return-void
.end method

.method public showToggle()V
  .registers 3
  .line 254
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->toggle:Lcom/google/android/material/button/MaterialButtonToggleGroup;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->setVisibility(I)V
    return-void
.end method

.method public updateTime(III)V
  .registers 5
    const/4 v0, 1
    if-ne p1, v0, :L0
  .line 205
    sget p1, Lcom/google/android/material/R$id;->material_clock_period_pm_button:I
    goto :L1
  :L0
  .line 206
    sget p1, Lcom/google/android/material/R$id;->material_clock_period_am_button:I
  :L1
  .line 207
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->toggle:Lcom/google/android/material/button/MaterialButtonToggleGroup;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->check(I)V
  .line 208
    invoke-virtual { p0 }, Lcom/google/android/material/timepicker/TimePickerView;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p1
    iget-object p1, p1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;
  .line 209
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    filled-new-array { p3 }, [Ljava/lang/Object;
    move-result-object p3
    const-string v0, "%02d"
    invoke-static { p1, v0, p3 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p3
  .line 210
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { p1, v0, p2 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
  .line 211
    iget-object p2, p0, Lcom/google/android/material/timepicker/TimePickerView;->minuteView:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p2 }, Lcom/google/android/material/chip/Chip;->getText()Ljava/lang/CharSequence;
    move-result-object p2
    invoke-static { p2, p3 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p2
    if-nez p2, :L2
  .line 212
    iget-object p2, p0, Lcom/google/android/material/timepicker/TimePickerView;->minuteView:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p2, p3 }, Lcom/google/android/material/chip/Chip;->setText(Ljava/lang/CharSequence;)V
  :L2
  .line 214
    iget-object p2, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p2 }, Lcom/google/android/material/chip/Chip;->getText()Ljava/lang/CharSequence;
    move-result-object p2
    invoke-static { p2, p1 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p2
    if-nez p2, :L3
  .line 215
    iget-object p2, p0, Lcom/google/android/material/timepicker/TimePickerView;->hourView:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p2, p1 }, Lcom/google/android/material/chip/Chip;->setText(Ljava/lang/CharSequence;)V
  :L3
    return-void
.end method
