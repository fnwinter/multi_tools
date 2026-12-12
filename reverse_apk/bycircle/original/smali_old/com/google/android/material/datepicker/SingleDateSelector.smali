.class public Lcom/google/android/material/datepicker/SingleDateSelector;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/datepicker/DateSelector;
.source "SingleDateSelector.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/google/android/material/datepicker/DateSelector<",
    "Ljava/lang/Long;",
    ">;"
  }
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/google/android/material/datepicker/SingleDateSelector;",
      ">;"
    }
  .end annotation
.end field

.field private error:Ljava/lang/CharSequence;

.field private selectedItem:Ljava/lang/Long;

.field private textInputFormat:Ljava/text/SimpleDateFormat;

.method static constructor <clinit>()V
  .registers 1
  .line 211
    new-instance v0, Lcom/google/android/material/datepicker/SingleDateSelector$2;
    invoke-direct { v0 }, Lcom/google/android/material/datepicker/SingleDateSelector$2;-><init>()V
    sput-object v0, Lcom/google/android/material/datepicker/SingleDateSelector;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 50
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/datepicker/SingleDateSelector;)V
  .registers 1
  .line 50
    invoke-direct { p0 }, Lcom/google/android/material/datepicker/SingleDateSelector;->clearSelection()V
    return-void
.end method

.method static synthetic access$102(Lcom/google/android/material/datepicker/SingleDateSelector;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
  .line 50
    iput-object p1, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->error:Ljava/lang/CharSequence;
    return-object p1
.end method

.method static synthetic access$202(Lcom/google/android/material/datepicker/SingleDateSelector;Ljava/lang/Long;)Ljava/lang/Long;
  .registers 2
  .line 50
    iput-object p1, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    return-object p1
.end method

.method private clearSelection()V
  .registers 2
    const/4 v0, 0
  .line 62
    iput-object v0, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    return-void
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public getDefaultThemeResId(Landroid/content/Context;)I
  .registers 4
  .line 171
    sget v0, Lcom/google/android/material/R$attr;->materialCalendarTheme:I
    const-class v1, Lcom/google/android/material/datepicker/MaterialDatePicker;
  .line 172
    invoke-virtual { v1 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object v1
  .line 171
    invoke-static { p1, v0, v1 }, Lcom/google/android/material/resources/MaterialAttributes;->resolveOrThrow(Landroid/content/Context;ILjava/lang/String;)I
    move-result p1
    return p1
.end method

.method public getDefaultTitleResId()I
  .registers 2
  .line 205
    sget v0, Lcom/google/android/material/R$string;->mtrl_picker_date_header_title:I
    return v0
.end method

.method public getError()Ljava/lang/String;
  .registers 2
  .line 200
    iget-object v0, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->error:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->error:Ljava/lang/CharSequence;
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
.end method

.method public getSelectedDays()Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Collection<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 84
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 85
    iget-object v1, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    if-eqz v1, :L0
  .line 86
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
    return-object v0
.end method

.method public getSelectedRanges()Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Collection<",
      "Landroidx/core/util/Pair<",
      "Ljava/lang/Long;",
      "Ljava/lang/Long;",
      ">;>;"
    }
  .end annotation
  .registers 2
  .line 78
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public getSelection()Ljava/lang/Long;
  .registers 2
  .line 94
    iget-object v0, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    return-object v0
.end method

.method public bridge synthetic getSelection()Ljava/lang/Object;
  .registers 2
  .line 49
    invoke-virtual { p0 }, Lcom/google/android/material/datepicker/SingleDateSelector;->getSelection()Ljava/lang/Long;
    move-result-object v0
    return-object v0
.end method

.method public getSelectionContentDescription(Landroid/content/Context;)Ljava/lang/String;
  .registers 4
  .line 189
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
  .line 191
    iget-object v0, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    if-nez v0, :L0
  .line 192
    sget v0, Lcom/google/android/material/R$string;->mtrl_picker_announce_current_selection_none:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L0
  .line 193
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    invoke-static { v0, v1 }, Lcom/google/android/material/datepicker/DateStrings;->getYearMonthDay(J)Ljava/lang/String;
    move-result-object v0
  :L1
  .line 194
    sget v1, Lcom/google/android/material/R$string;->mtrl_picker_announce_current_selection:I
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getSelectionDisplayString(Landroid/content/Context;)Ljava/lang/String;
  .registers 4
  .line 178
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
  .line 179
    iget-object v0, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    if-nez v0, :L0
  .line 180
    sget v0, Lcom/google/android/material/R$string;->mtrl_picker_date_header_unselected:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 182
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    invoke-static { v0, v1 }, Lcom/google/android/material/datepicker/DateStrings;->getYearMonthDay(J)Ljava/lang/String;
    move-result-object v0
  .line 183
    sget v1, Lcom/google/android/material/R$string;->mtrl_picker_date_header_selected:I
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public isSelectionComplete()Z
  .registers 2
  .line 72
    iget-object v0, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public onCreateTextInputView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;Lcom/google/android/material/datepicker/CalendarConstraints;Lcom/google/android/material/datepicker/OnSelectionChangedListener;)Landroid/view/View;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/LayoutInflater;",
      "Landroid/view/ViewGroup;",
      "Landroid/os/Bundle;",
      "Lcom/google/android/material/datepicker/CalendarConstraints;",
      "Lcom/google/android/material/datepicker/OnSelectionChangedListener<",
      "Ljava/lang/Long;",
      ">;)",
      "Landroid/view/View;"
    }
  .end annotation
  .registers 16
  .line 113
    sget p3, Lcom/google/android/material/R$layout;->mtrl_picker_text_input_date:I
    const/4 v0, 0
    invoke-virtual { p1, p3, p2, v0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
  .line 115
    sget p2, Lcom/google/android/material/R$id;->mtrl_picker_text_input_date:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    move-object v8, p2
    check-cast v8, Lcom/google/android/material/textfield/TextInputLayout;
  .line 116
    invoke-virtual { v8 }, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;
    move-result-object p2
  .line 118
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p3
    sget v1, Lcom/google/android/material/R$attr;->colorOnSurfaceVariant:I
    invoke-static { p3, v1 }, Lcom/google/android/material/color/MaterialColors;->getColorOrNull(Landroid/content/Context;I)Ljava/lang/Integer;
    move-result-object p3
    if-eqz p3, :L0
  .line 120
    invoke-virtual { p3 }, Ljava/lang/Integer;->intValue()I
    move-result p3
    invoke-virtual { p2, p3 }, Landroid/widget/EditText;->setHintTextColor(I)V
  :L0
  .line 122
    invoke-static { }, Lcom/google/android/material/internal/ManufacturerUtils;->isDateInputKeyboardMissingSeparatorCharacters()Z
    move-result p3
    if-eqz p3, :L1
    const/16 p3, 17
  .line 124
    invoke-virtual { p2, p3 }, Landroid/widget/EditText;->setInputType(I)V
  :L1
  .line 127
    iget-object p3, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->textInputFormat:Ljava/text/SimpleDateFormat;
    const/4 v9, 1
    if-eqz p3, :L2
    move v1, v9
    goto :L3
  :L2
    move v1, v0
  :L3
    if-eqz v1, :L4
    goto :L5
  :L4
  .line 129
    invoke-static { }, Lcom/google/android/material/datepicker/UtcDates;->getDefaultTextInputFormat()Ljava/text/SimpleDateFormat;
    move-result-object p3
  :L5
    move-object v4, p3
    if-eqz v1, :L6
  .line 132
    invoke-virtual { v4 }, Ljava/text/SimpleDateFormat;->toPattern()Ljava/lang/String;
    move-result-object p3
    goto :L7
  :L6
  .line 133
    invoke-virtual { p1 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p3
    invoke-static { p3, v4 }, Lcom/google/android/material/datepicker/UtcDates;->getDefaultTextInputHint(Landroid/content/res/Resources;Ljava/text/SimpleDateFormat;)Ljava/lang/String;
    move-result-object p3
  :L7
    move-object v3, p3
  .line 135
    invoke-virtual { v8, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setPlaceholderText(Ljava/lang/CharSequence;)V
  .line 136
    iget-object p3, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    if-eqz p3, :L8
  .line 137
    invoke-virtual { v4, p3 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, p3 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  :L8
  .line 140
    new-instance p3, Lcom/google/android/material/datepicker/SingleDateSelector$1;
    move-object v1, p3
    move-object v2, p0
    move-object v5, v8
    move-object v6, p4
    move-object v7, p5
    invoke-direct/range { v1 .. v8 }, Lcom/google/android/material/datepicker/SingleDateSelector$1;-><init>(Lcom/google/android/material/datepicker/SingleDateSelector;Ljava/lang/String;Ljava/text/DateFormat;Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/datepicker/CalendarConstraints;Lcom/google/android/material/datepicker/OnSelectionChangedListener;Lcom/google/android/material/textfield/TextInputLayout;)V
    invoke-virtual { p2, p3 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  .line 162
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p3
    invoke-static { p3 }, Lcom/google/android/material/datepicker/DateSelector;->isTouchExplorationEnabled(Landroid/content/Context;)Z
    move-result p3
    if-nez p3, :L9
  .line 163
    new-array p3, v9, [Landroid/widget/EditText;
    aput-object p2, p3, v0
    invoke-static { p3 }, Lcom/google/android/material/datepicker/DateSelector;->showKeyboardWithAutoHideBehavior([Landroid/widget/EditText;)V
  :L9
    return-object p1
.end method

.method public select(J)V
  .registers 3
  .line 58
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    return-void
.end method

.method public setSelection(Ljava/lang/Long;)V
  .registers 4
    if-nez p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
  .line 67
    invoke-virtual { p1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    invoke-static { v0, v1 }, Lcom/google/android/material/datepicker/UtcDates;->canonicalYearMonthDay(J)J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
  :L1
    iput-object p1, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    return-void
.end method

.method public bridge synthetic setSelection(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 49
    check-cast p1, Ljava/lang/Long;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/datepicker/SingleDateSelector;->setSelection(Ljava/lang/Long;)V
    return-void
.end method

.method public setTextInputFormat(Ljava/text/SimpleDateFormat;)V
  .registers 2
    if-eqz p1, :L0
  .line 100
    invoke-static { p1 }, Lcom/google/android/material/datepicker/UtcDates;->getNormalizedFormat(Ljava/text/DateFormat;)Ljava/text/DateFormat;
    move-result-object p1
    check-cast p1, Ljava/text/SimpleDateFormat;
  :L0
  .line 103
    iput-object p1, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->textInputFormat:Ljava/text/SimpleDateFormat;
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 3
  .line 235
    iget-object p2, p0, Lcom/google/android/material/datepicker/SingleDateSelector;->selectedItem:Ljava/lang/Long;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V
    return-void
.end method
