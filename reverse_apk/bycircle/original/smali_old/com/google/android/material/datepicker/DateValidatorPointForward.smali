.class public Lcom/google/android/material/datepicker/DateValidatorPointForward;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/datepicker/CalendarConstraints$DateValidator;
.source "DateValidatorPointForward.java"

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/google/android/material/datepicker/DateValidatorPointForward;",
      ">;"
    }
  .end annotation
.end field

.field private final point:J

.method static constructor <clinit>()V
  .registers 1
  .line 57
    new-instance v0, Lcom/google/android/material/datepicker/DateValidatorPointForward$1;
    invoke-direct { v0 }, Lcom/google/android/material/datepicker/DateValidatorPointForward$1;-><init>()V
    sput-object v0, Lcom/google/android/material/datepicker/DateValidatorPointForward;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method private constructor <init>(J)V
  .registers 3
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-wide p1, p0, Lcom/google/android/material/datepicker/DateValidatorPointForward;->point:J
    return-void
.end method

.method synthetic constructor <init>(JLcom/google/android/material/datepicker/DateValidatorPointForward$1;)V
  .registers 4
  .line 30
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/datepicker/DateValidatorPointForward;-><init>(J)V
    return-void
.end method

.method public static from(J)Lcom/google/android/material/datepicker/DateValidatorPointForward;
  .registers 3
  .line 44
    new-instance v0, Lcom/google/android/material/datepicker/DateValidatorPointForward;
    invoke-direct { v0, p0, p1 }, Lcom/google/android/material/datepicker/DateValidatorPointForward;-><init>(J)V
    return-object v0
.end method

.method public static now()Lcom/google/android/material/datepicker/DateValidatorPointForward;
  .registers 2
  .line 53
    invoke-static { }, Lcom/google/android/material/datepicker/UtcDates;->getTodayCalendar()Ljava/util/Calendar;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTimeInMillis()J
    move-result-wide v0
    invoke-static { v0, v1 }, Lcom/google/android/material/datepicker/DateValidatorPointForward;->from(J)Lcom/google/android/material/datepicker/DateValidatorPointForward;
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
  .line 92
    instance-of v1, p1, Lcom/google/android/material/datepicker/DateValidatorPointForward;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 95
    check-cast p1, Lcom/google/android/material/datepicker/DateValidatorPointForward;
  .line 96
    iget-wide v3, p0, Lcom/google/android/material/datepicker/DateValidatorPointForward;->point:J
    iget-wide v5, p1, Lcom/google/android/material/datepicker/DateValidatorPointForward;->point:J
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
  .line 101
    iget-wide v0, p0, Lcom/google/android/material/datepicker/DateValidatorPointForward;->point:J
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
  .line 102
    invoke-static { v0 }, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I
    move-result v0
    return v0
.end method

.method public isValid(J)Z
  .registers 5
  .line 74
    iget-wide v0, p0, Lcom/google/android/material/datepicker/DateValidatorPointForward;->point:J
    cmp-long p1, p1, v0
    if-ltz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 5
  .line 84
    iget-wide v0, p0, Lcom/google/android/material/datepicker/DateValidatorPointForward;->point:J
    invoke-virtual { p1, v0, v1 }, Landroid/os/Parcel;->writeLong(J)V
    return-void
.end method
