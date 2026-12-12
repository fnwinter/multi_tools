.class abstract Lcom/google/android/material/datepicker/DateFormatTextWatcher;
.super Lcom/google/android/material/internal/TextWatcherAdapter;
.source "DateFormatTextWatcher.java"

.field private final constraints:Lcom/google/android/material/datepicker/CalendarConstraints;

.field private final dateFormat:Ljava/text/DateFormat;

.field private final formatHint:Ljava/lang/String;

.field private lastLength:I

.field private final outOfRange:Ljava/lang/String;

.field private final setErrorCallback:Ljava/lang/Runnable;

.field private setRangeErrorCallback:Ljava/lang/Runnable;

.field private final textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;

.method constructor <init>(Ljava/lang/String;Ljava/text/DateFormat;Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/datepicker/CalendarConstraints;)V
  .registers 6
  .line 50
    invoke-direct { p0 }, Lcom/google/android/material/internal/TextWatcherAdapter;-><init>()V
    const/4 v0, 0
  .line 44
    iput v0, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->lastLength:I
  .line 52
    iput-object p1, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->formatHint:Ljava/lang/String;
  .line 53
    iput-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->dateFormat:Ljava/text/DateFormat;
  .line 54
    iput-object p3, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
  .line 55
    iput-object p4, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->constraints:Lcom/google/android/material/datepicker/CalendarConstraints;
  .line 56
    invoke-virtual { p3 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object p2
    sget p3, Lcom/google/android/material/R$string;->mtrl_picker_out_of_range:I
    invoke-virtual { p2, p3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p2
    iput-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->outOfRange:Ljava/lang/String;
  .line 57
    new-instance p2, Lcom/google/android/material/datepicker/DateFormatTextWatcher$$ExternalSyntheticLambda0;
    invoke-direct { p2, p0, p1 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/datepicker/DateFormatTextWatcher;Ljava/lang/String;)V
    iput-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->setErrorCallback:Ljava/lang/Runnable;
    return-void
.end method

.method private createRangeErrorCallback(J)Ljava/lang/Runnable;
  .registers 4
  .line 132
    new-instance v0, Lcom/google/android/material/datepicker/DateFormatTextWatcher$$ExternalSyntheticLambda1;
    invoke-direct { v0, p0, p1, p2 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/material/datepicker/DateFormatTextWatcher;J)V
    return-object v0
.end method

.method private sanitizeDateString(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
    const/16 v0, 32
    const/16 v1, 160
  .line 141
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .registers 4
  .line 117
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Ljava/util/Locale;->KOREAN:Ljava/util/Locale;
    invoke-virtual { v1 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L2
  :L0
  .line 121
    invoke-interface { p1 }, Landroid/text/Editable;->length()I
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p1 }, Landroid/text/Editable;->length()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->formatHint:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    if-ge v0, v1, :L2
    invoke-interface { p1 }, Landroid/text/Editable;->length()I
    move-result v0
    iget v1, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->lastLength:I
    if-ge v0, v1, :L1
    goto :L2
  :L1
  .line 125
    iget-object v0, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->formatHint:Ljava/lang/String;
    invoke-interface { p1 }, Landroid/text/Editable;->length()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v0
  .line 126
    invoke-static { v0 }, Ljava/lang/Character;->isLetterOrDigit(C)Z
    move-result v1
    if-nez v1, :L2
  .line 127
    invoke-interface { p1, v0 }, Landroid/text/Editable;->append(C)Landroid/text/Editable;
  :L2
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .line 111
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->lastLength:I
    return-void
.end method

.method synthetic lambda$createRangeErrorCallback$1$com\u002dgoogle\u002dandroid\u002dmaterial\u002ddatepicker\u002dDateFormatTextWatcher(J)V
  .registers 4
  .line 133
    invoke-static { p1, p2 }, Lcom/google/android/material/datepicker/DateStrings;->getDateString(J)Ljava/lang/String;
    move-result-object p1
  .line 134
    iget-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v0, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->outOfRange:Ljava/lang/String;
    invoke-direct { p0, p1 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->sanitizeDateString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { v0, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setError(Ljava/lang/CharSequence;)V
  .line 135
    invoke-virtual { p0 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->onInvalidDate()V
    return-void
.end method

.method synthetic lambda$new$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002ddatepicker\u002dDateFormatTextWatcher(Ljava/lang/String;)V
  .registers 9
  .line 59
    iget-object v0, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
  .line 60
    iget-object v1, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->dateFormat:Ljava/text/DateFormat;
  .line 61
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v2
  .line 62
    sget v3, Lcom/google/android/material/R$string;->mtrl_picker_invalid_format:I
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v3
  .line 63
    sget v4, Lcom/google/android/material/R$string;->mtrl_picker_invalid_format_use:I
  .line 65
    invoke-virtual { v2, v4 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v4
  .line 66
    invoke-direct { p0, p1 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->sanitizeDateString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
  .line 64
    invoke-static { v4, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
  .line 67
    sget v4, Lcom/google/android/material/R$string;->mtrl_picker_invalid_format_example:I
  .line 69
    invoke-virtual { v2, v4 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v2
    new-instance v4, Ljava/util/Date;
  .line 71
    invoke-static { }, Lcom/google/android/material/datepicker/UtcDates;->getTodayCalendar()Ljava/util/Calendar;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/util/Calendar;->getTimeInMillis()J
    move-result-wide v5
    invoke-direct { v4, v5, v6 }, Ljava/util/Date;-><init>(J)V
    invoke-virtual { v1, v4 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v1
  .line 70
    invoke-direct { p0, v1 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->sanitizeDateString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
  .line 68
    invoke-static { v2, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
  .line 72
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\n"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setError(Ljava/lang/CharSequence;)V
  .line 73
    invoke-virtual { p0 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->onInvalidDate()V
    return-void
.end method

.method onInvalidDate()V
  .registers 1
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .catch Ljava/text/ParseException; { :L0 .. :L2 } :L3
  .registers 5
  .line 83
    iget-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object p3, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->setErrorCallback:Ljava/lang/Runnable;
    invoke-virtual { p2, p3 }, Lcom/google/android/material/textfield/TextInputLayout;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 84
    iget-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object p3, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->setRangeErrorCallback:Ljava/lang/Runnable;
    invoke-virtual { p2, p3 }, Lcom/google/android/material/textfield/TextInputLayout;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 85
    iget-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    const/4 p3, 0
    invoke-virtual { p2, p3 }, Lcom/google/android/material/textfield/TextInputLayout;->setError(Ljava/lang/CharSequence;)V
  .line 86
    invoke-virtual { p0, p3 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->onValidDate(Ljava/lang/Long;)V
  .line 88
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    if-nez p2, :L4
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result p2
    iget-object p4, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->formatHint:Ljava/lang/String;
    invoke-virtual { p4 }, Ljava/lang/String;->length()I
    move-result p4
    if-ge p2, p4, :L0
    goto :L4
  :L0
  .line 93
    iget-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->dateFormat:Ljava/text/DateFormat;
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object p1
  .line 94
    iget-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { p2, p3 }, Lcom/google/android/material/textfield/TextInputLayout;->setError(Ljava/lang/CharSequence;)V
  .line 95
    invoke-virtual { p1 }, Ljava/util/Date;->getTime()J
    move-result-wide p2
  .line 96
    iget-object p4, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->constraints:Lcom/google/android/material/datepicker/CalendarConstraints;
    invoke-virtual { p4 }, Lcom/google/android/material/datepicker/CalendarConstraints;->getDateValidator()Lcom/google/android/material/datepicker/CalendarConstraints$DateValidator;
    move-result-object p4
    invoke-interface { p4, p2, p3 }, Lcom/google/android/material/datepicker/CalendarConstraints$DateValidator;->isValid(J)Z
    move-result p4
    if-eqz p4, :L1
    iget-object p4, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->constraints:Lcom/google/android/material/datepicker/CalendarConstraints;
  .line 97
    invoke-virtual { p4, p2, p3 }, Lcom/google/android/material/datepicker/CalendarConstraints;->isWithinBounds(J)Z
    move-result p4
    if-eqz p4, :L1
  .line 98
    invoke-virtual { p1 }, Ljava/util/Date;->getTime()J
    move-result-wide p1
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->onValidDate(Ljava/lang/Long;)V
    return-void
  :L1
  .line 102
    invoke-direct { p0, p2, p3 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->createRangeErrorCallback(J)Ljava/lang/Runnable;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->setRangeErrorCallback:Ljava/lang/Runnable;
  .line 103
    iget-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { p0, p2, p1 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->runValidation(Landroid/view/View;Ljava/lang/Runnable;)V
  :L2
    return-void
  :L3
  .line 105
    iget-object p1, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object p2, p0, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->setErrorCallback:Ljava/lang/Runnable;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/datepicker/DateFormatTextWatcher;->runValidation(Landroid/view/View;Ljava/lang/Runnable;)V
  :L4
    return-void
.end method

.method abstract onValidDate(Ljava/lang/Long;)V
.end method

.method public runValidation(Landroid/view/View;Ljava/lang/Runnable;)V
  .registers 3
  .line 145
    invoke-virtual { p1, p2 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method
