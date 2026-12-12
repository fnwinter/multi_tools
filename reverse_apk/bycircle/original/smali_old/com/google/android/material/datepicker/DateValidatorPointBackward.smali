.class public Lcom/google/android/material/datepicker/DateValidatorPointBackward;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/datepicker/CalendarConstraints$DateValidator;
.source "DateValidatorPointBackward.java"

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/google/android/material/datepicker/DateValidatorPointBackward;",
      ">;"
    }
  .end annotation
.end field

.field private final point:J

.method static constructor <clinit>()V
  .registers 1
  .line 58
    new-instance v0, Lcom/google/android/material/datepicker/DateValidatorPointBackward$1;
    invoke-direct { v0 }, Lcom/google/android/material/datepicker/DateValidatorPointBackward$1;-><init>()V
    sput-object v0, Lcom/google/android/material/datepicker/DateValidatorPointBackward;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method private constructor <init>(J)V
  .registers 3
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    iput-wide p1, p0, Lcom/google/android/material/datepicker/DateValidatorPointBackward;->point:J
    return-void
.end method

.method synthetic constructor <init>(JLcom/google/android/material/datepicker/DateValidatorPointBackward$1;)V
  .registers 4
  .line 31
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/datepicker/DateValidatorPointBackward;-><init>(J)V
    return-void
.end method

.method public static before(J)Lcom/google/android/material/datepicker/DateValidatorPointBackward;
  .registers 3
  .line 45
    new-instance v0, Lcom/google/android/material/datepicker/DateValidatorPointBackward;
    invoke-direct { v0, p0, p1 }, Lcom/google/android/material/datepicker/DateValidatorPointBackward;-><init>(J)V
    return-object v0
.end method

.method public static now()Lcom/google/android/material/datepicker/DateValidatorPointBackward;
  .registers 2
  .line 54
    invoke-static { }, Lcom/google/android/material/datepicker/UtcDates;->getTodayCalendar()Ljava/util/Calendar;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTimeInMillis()J
    move-result-wide v0
    invoke-static { v0, v1 }, Lcom/google/android/material/datepicker/DateValidatorPointBackward;->before(J)Lcom/google/android/material/datepicker/DateValidatorPointBackward;
    move-result-object v0
    return-object v0
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 9
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 93
    instance-of v1, p1, Lcom/google/android/material/datepicker/DateValidatorPointBackward;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 97
    check-cast p1, Lcom/google/android/material/datepicker/DateValidatorPointBackward;
  .line 98
    iget-wide v3, p0, Lcom/google/android/material/datepicker/DateValidatorPointBackward;->point:J
    iget-wide v5, p1, Lcom/google/android/material/datepicker/DateValidatorPointBackward;->point:J
    cmp-long p1, v3, v5
    if-nez p1, :L2
    goto :L3
  :L2
    move v0, v2
  :L3
    return v0
.end method

.method public hashCode()I
  .registers 3
  .line 103
    iget-wide v0, p0, Lcom/google/android/material/datepicker/DateValidatorPointBackward;->point:J
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
  .line 104
    invoke-static { v0 }, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I
    move-result v0
    return v0
.end method

.method public isValid(J)Z
  .registers 5
  .line 75
    iget-wide v0, p0, Lcom/google/android/material/datepicker/DateValidatorPointBackward;->point:J
    cmp-long p1, p1, v0
    if-gtz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 5
  .line 85
    iget-wide v0, p0, Lcom/google/android/material/datepicker/DateValidatorPointBackward;->point:J
    invoke-virtual { p1, v0, v1 }, Landroid/os/Parcel;->writeLong(J)V
    return-void
.end method
