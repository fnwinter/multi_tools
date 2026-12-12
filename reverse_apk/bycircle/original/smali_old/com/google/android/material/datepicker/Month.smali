.class final Lcom/google/android/material/datepicker/Month;
.super Ljava/lang/Object;
.implements Ljava/lang/Comparable;
.implements Landroid/os/Parcelable;
.source "Month.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/lang/Comparable<",
    "Lcom/google/android/material/datepicker/Month;",
    ">;",
    "Landroid/os/Parcelable;"
  }
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/google/android/material/datepicker/Month;",
      ">;"
    }
  .end annotation
.end field

.field final daysInMonth:I

.field final daysInWeek:I

.field private final firstOfMonth:Ljava/util/Calendar;

.field private longName:Ljava/lang/String;

.field final month:I

.field final timeInMillis:J

.field final year:I

.method static constructor <clinit>()V
  .registers 1
  .line 203
    new-instance v0, Lcom/google/android/material/datepicker/Month$1;
    invoke-direct { v0 }, Lcom/google/android/material/datepicker/Month$1;-><init>()V
    sput-object v0, Lcom/google/android/material/datepicker/Month;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method private constructor <init>(Ljava/util/Calendar;)V
  .registers 5
  .line 59
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 5
    const/4 v1, 1
  .line 60
    invoke-virtual { p1, v0, v1 }, Ljava/util/Calendar;->set(II)V
  .line 61
    invoke-static { p1 }, Lcom/google/android/material/datepicker/UtcDates;->getDayCopy(Ljava/util/Calendar;)Ljava/util/Calendar;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    const/4 v2, 2
  .line 62
    invoke-virtual { p1, v2 }, Ljava/util/Calendar;->get(I)I
    move-result v2
    iput v2, p0, Lcom/google/android/material/datepicker/Month;->month:I
  .line 63
    invoke-virtual { p1, v1 }, Ljava/util/Calendar;->get(I)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/datepicker/Month;->year:I
    const/4 v1, 7
  .line 64
    invoke-virtual { p1, v1 }, Ljava/util/Calendar;->getMaximum(I)I
    move-result v1
    iput v1, p0, Lcom/google/android/material/datepicker/Month;->daysInWeek:I
  .line 65
    invoke-virtual { p1, v0 }, Ljava/util/Calendar;->getActualMaximum(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/datepicker/Month;->daysInMonth:I
  .line 66
    invoke-virtual { p1 }, Ljava/util/Calendar;->getTimeInMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/google/android/material/datepicker/Month;->timeInMillis:J
    return-void
.end method

.method static create(II)Lcom/google/android/material/datepicker/Month;
  .registers 4
  .line 90
    invoke-static { }, Lcom/google/android/material/datepicker/UtcDates;->getUtcCalendar()Ljava/util/Calendar;
    move-result-object v0
    const/4 v1, 1
  .line 91
    invoke-virtual { v0, v1, p0 }, Ljava/util/Calendar;->set(II)V
    const/4 p0, 2
  .line 92
    invoke-virtual { v0, p0, p1 }, Ljava/util/Calendar;->set(II)V
  .line 93
    new-instance p0, Lcom/google/android/material/datepicker/Month;
    invoke-direct { p0, v0 }, Lcom/google/android/material/datepicker/Month;-><init>(Ljava/util/Calendar;)V
    return-object p0
.end method

.method static create(J)Lcom/google/android/material/datepicker/Month;
  .registers 3
  .line 75
    invoke-static { }, Lcom/google/android/material/datepicker/UtcDates;->getUtcCalendar()Ljava/util/Calendar;
    move-result-object v0
  .line 76
    invoke-virtual { v0, p0, p1 }, Ljava/util/Calendar;->setTimeInMillis(J)V
  .line 77
    new-instance p0, Lcom/google/android/material/datepicker/Month;
    invoke-direct { p0, v0 }, Lcom/google/android/material/datepicker/Month;-><init>(Ljava/util/Calendar;)V
    return-object p0
.end method

.method static current()Lcom/google/android/material/datepicker/Month;
  .registers 2
  .line 102
    new-instance v0, Lcom/google/android/material/datepicker/Month;
    invoke-static { }, Lcom/google/android/material/datepicker/UtcDates;->getTodayCalendar()Ljava/util/Calendar;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/google/android/material/datepicker/Month;-><init>(Ljava/util/Calendar;)V
    return-object v0
.end method

.method public compareTo(Lcom/google/android/material/datepicker/Month;)I
  .registers 3
  .line 135
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    iget-object p1, p1, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    invoke-virtual { v0, p1 }, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I
    move-result p1
    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 30
    check-cast p1, Lcom/google/android/material/datepicker/Month;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/datepicker/Month;->compareTo(Lcom/google/android/material/datepicker/Month;)I
    move-result p1
    return p1
.end method

.method daysFromStartOfWeekToFirstOfMonth(I)I
  .registers 4
  .line 106
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    const/4 v1, 7
  .line 107
    invoke-virtual { v0, v1 }, Ljava/util/Calendar;->get(I)I
    move-result v0
    if-lez p1, :L0
    goto :L1
  :L0
  .line 108
    iget-object p1, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    invoke-virtual { p1 }, Ljava/util/Calendar;->getFirstDayOfWeek()I
    move-result p1
  :L1
    sub-int/2addr v0, p1
    if-gez v0, :L2
  .line 110
    iget p1, p0, Lcom/google/android/material/datepicker/Month;->daysInWeek:I
    add-int/2addr v0, p1
  :L2
    return v0
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 120
    instance-of v1, p1, Lcom/google/android/material/datepicker/Month;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 123
    check-cast p1, Lcom/google/android/material/datepicker/Month;
  .line 124
    iget v1, p0, Lcom/google/android/material/datepicker/Month;->month:I
    iget v3, p1, Lcom/google/android/material/datepicker/Month;->month:I
    if-ne v1, v3, :L2
    iget v1, p0, Lcom/google/android/material/datepicker/Month;->year:I
    iget p1, p1, Lcom/google/android/material/datepicker/Month;->year:I
    if-ne v1, p1, :L2
    goto :L3
  :L2
    move v0, v2
  :L3
    return v0
.end method

.method getDay(I)J
  .registers 4
  .line 169
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    invoke-static { v0 }, Lcom/google/android/material/datepicker/UtcDates;->getDayCopy(Ljava/util/Calendar;)Ljava/util/Calendar;
    move-result-object v0
    const/4 v1, 5
  .line 170
    invoke-virtual { v0, v1, p1 }, Ljava/util/Calendar;->set(II)V
  .line 171
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTimeInMillis()J
    move-result-wide v0
    return-wide v0
.end method

.method getDayOfMonth(J)I
  .registers 4
  .line 175
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    invoke-static { v0 }, Lcom/google/android/material/datepicker/UtcDates;->getDayCopy(Ljava/util/Calendar;)Ljava/util/Calendar;
    move-result-object v0
  .line 176
    invoke-virtual { v0, p1, p2 }, Ljava/util/Calendar;->setTimeInMillis(J)V
    const/4 p1, 5
  .line 177
    invoke-virtual { v0, p1 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    return p1
.end method

.method getLongName()Ljava/lang/String;
  .registers 3
  .line 194
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->longName:Ljava/lang/String;
    if-nez v0, :L0
  .line 195
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTimeInMillis()J
    move-result-wide v0
    invoke-static { v0, v1 }, Lcom/google/android/material/datepicker/DateStrings;->getYearMonth(J)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/datepicker/Month;->longName:Ljava/lang/String;
  :L0
  .line 197
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->longName:Ljava/lang/String;
    return-object v0
.end method

.method getStableId()J
  .registers 3
  .line 156
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTimeInMillis()J
    move-result-wide v0
    return-wide v0
.end method

.method public hashCode()I
  .registers 3
  .line 129
    iget v0, p0, Lcom/google/android/material/datepicker/Month;->month:I
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/datepicker/Month;->year:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    filled-new-array { v0, v1 }, [Ljava/lang/Object;
    move-result-object v0
  .line 130
    invoke-static { v0 }, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I
    move-result v0
    return v0
.end method

.method monthsLater(I)Lcom/google/android/material/datepicker/Month;
  .registers 4
  .line 186
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    invoke-static { v0 }, Lcom/google/android/material/datepicker/UtcDates;->getDayCopy(Ljava/util/Calendar;)Ljava/util/Calendar;
    move-result-object v0
    const/4 v1, 2
  .line 187
    invoke-virtual { v0, v1, p1 }, Ljava/util/Calendar;->add(II)V
  .line 188
    new-instance p1, Lcom/google/android/material/datepicker/Month;
    invoke-direct { p1, v0 }, Lcom/google/android/material/datepicker/Month;-><init>(Ljava/util/Calendar;)V
    return-object p1
.end method

.method monthsUntil(Lcom/google/android/material/datepicker/Month;)I
  .registers 4
  .line 148
    iget-object v0, p0, Lcom/google/android/material/datepicker/Month;->firstOfMonth:Ljava/util/Calendar;
    instance-of v0, v0, Ljava/util/GregorianCalendar;
    if-eqz v0, :L0
  .line 149
    iget v0, p1, Lcom/google/android/material/datepicker/Month;->year:I
    iget v1, p0, Lcom/google/android/material/datepicker/Month;->year:I
    sub-int/2addr v0, v1
    mul-int/lit8 v0, v0, 12
    iget p1, p1, Lcom/google/android/material/datepicker/Month;->month:I
    iget v1, p0, Lcom/google/android/material/datepicker/Month;->month:I
    sub-int/2addr p1, v1
    add-int/2addr v0, p1
    return v0
  :L0
  .line 151
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Only Gregorian calendars are supported."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 3
  .line 227
    iget p2, p0, Lcom/google/android/material/datepicker/Month;->year:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 228
    iget p2, p0, Lcom/google/android/material/datepicker/Month;->month:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    return-void
.end method
