.class Lcom/google/android/material/timepicker/TimeModel;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable;
.source "TimeModel.java"

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/google/android/material/timepicker/TimeModel;",
      ">;"
    }
  .end annotation
.end field

.field public final static NUMBER_FORMAT:Ljava/lang/String; = "%d"

.field public final static ZERO_LEADING_NUMBER_FORMAT:Ljava/lang/String; = "%02d"

.field final format:I

.field hour:I

.field private final hourInputValidator:Lcom/google/android/material/timepicker/MaxInputValidator;

.field minute:I

.field private final minuteInputValidator:Lcom/google/android/material/timepicker/MaxInputValidator;

.field period:I

.field selection:I

.method static constructor <clinit>()V
  .registers 1
  .line 167
    new-instance v0, Lcom/google/android/material/timepicker/TimeModel$1;
    invoke-direct { v0 }, Lcom/google/android/material/timepicker/TimeModel$1;-><init>()V
    sput-object v0, Lcom/google/android/material/timepicker/TimeModel;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 55
    invoke-direct { p0, v0 }, Lcom/google/android/material/timepicker/TimeModel;-><init>(I)V
    return-void
.end method

.method public constructor <init>(I)V
  .registers 4
    const/4 v0, 0
    const/16 v1, 10
  .line 59
    invoke-direct { p0, v0, v0, v1, p1 }, Lcom/google/android/material/timepicker/TimeModel;-><init>(IIII)V
    return-void
.end method

.method public constructor <init>(IIII)V
  .registers 5
  .line 62
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 63
    iput p1, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
  .line 64
    iput p2, p0, Lcom/google/android/material/timepicker/TimeModel;->minute:I
  .line 65
    iput p3, p0, Lcom/google/android/material/timepicker/TimeModel;->selection:I
  .line 66
    iput p4, p0, Lcom/google/android/material/timepicker/TimeModel;->format:I
  .line 67
    invoke-static { p1 }, Lcom/google/android/material/timepicker/TimeModel;->getPeriod(I)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/timepicker/TimeModel;->period:I
  .line 68
    new-instance p1, Lcom/google/android/material/timepicker/MaxInputValidator;
    const/16 p2, 59
    invoke-direct { p1, p2 }, Lcom/google/android/material/timepicker/MaxInputValidator;-><init>(I)V
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimeModel;->minuteInputValidator:Lcom/google/android/material/timepicker/MaxInputValidator;
  .line 69
    new-instance p1, Lcom/google/android/material/timepicker/MaxInputValidator;
    const/4 p2, 1
    if-ne p4, p2, :L0
    const/16 p2, 23
    goto :L1
  :L0
    const/16 p2, 12
  :L1
    invoke-direct { p1, p2 }, Lcom/google/android/material/timepicker/MaxInputValidator;-><init>(I)V
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimeModel;->hourInputValidator:Lcom/google/android/material/timepicker/MaxInputValidator;
    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
  .registers 5
  .line 73
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v1
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v2
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-direct { p0, v0, v1, v2, p1 }, Lcom/google/android/material/timepicker/TimeModel;-><init>(IIII)V
    return-void
.end method

.method public static formatText(Landroid/content/res/Resources;Ljava/lang/CharSequence;)Ljava/lang/String;
  .registers 3
  .line 192
    const-string v0, "%02d"
    invoke-static { p0, p1, v0 }, Lcom/google/android/material/timepicker/TimeModel;->formatText(Landroid/content/res/Resources;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static formatText(Landroid/content/res/Resources;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 199
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;
    invoke-static { p1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
  .line 198
    invoke-static { p0, p2, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    const/4 p0, 0
    return-object p0
.end method

.method private static getPeriod(I)I
  .registers 2
    const/16 v0, 12
    if-lt p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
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
  .line 142
    instance-of v1, p1, Lcom/google/android/material/timepicker/TimeModel;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 146
    check-cast p1, Lcom/google/android/material/timepicker/TimeModel;
  .line 147
    iget v1, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    iget v3, p1, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    if-ne v1, v3, :L2
    iget v1, p0, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    iget v3, p1, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    if-ne v1, v3, :L2
    iget v1, p0, Lcom/google/android/material/timepicker/TimeModel;->format:I
    iget v3, p1, Lcom/google/android/material/timepicker/TimeModel;->format:I
    if-ne v1, v3, :L2
    iget v1, p0, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    iget p1, p1, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    if-ne v1, p1, :L2
    goto :L3
  :L2
    move v0, v2
  :L3
    return v0
.end method

.method public getHourContentDescriptionResId()I
  .registers 3
  .line 119
    iget v0, p0, Lcom/google/android/material/timepicker/TimeModel;->format:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    sget v0, Lcom/google/android/material/R$string;->material_hour_24h_suffix:I
    goto :L1
  :L0
    sget v0, Lcom/google/android/material/R$string;->material_hour_suffix:I
  :L1
    return v0
.end method

.method public getHourForDisplay()I
  .registers 5
  .line 102
    iget v0, p0, Lcom/google/android/material/timepicker/TimeModel;->format:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 103
    iget v0, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    rem-int/lit8 v0, v0, 24
    return v0
  :L0
  .line 106
    iget v0, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    rem-int/lit8 v2, v0, 12
    const/16 v3, 12
    if-nez v2, :L1
    return v3
  :L1
  .line 110
    iget v2, p0, Lcom/google/android/material/timepicker/TimeModel;->period:I
    if-ne v2, v1, :L2
    sub-int/2addr v0, v3
  :L2
    return v0
.end method

.method public getHourInputValidator()Lcom/google/android/material/timepicker/MaxInputValidator;
  .registers 2
  .line 127
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimeModel;->hourInputValidator:Lcom/google/android/material/timepicker/MaxInputValidator;
    return-object v0
.end method

.method public getMinuteInputValidator()Lcom/google/android/material/timepicker/MaxInputValidator;
  .registers 2
  .line 123
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimeModel;->minuteInputValidator:Lcom/google/android/material/timepicker/MaxInputValidator;
    return-object v0
.end method

.method public hashCode()I
  .registers 5
  .line 132
    iget v0, p0, Lcom/google/android/material/timepicker/TimeModel;->format:I
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    iget v2, p0, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    iget v3, p0, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v0, v1, v2, v3 }, [Ljava/lang/Object;
    move-result-object v0
  .line 133
    invoke-static { v0 }, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I
    move-result v0
    return v0
.end method

.method public setHour(I)V
  .registers 5
  .line 89
    iget v0, p0, Lcom/google/android/material/timepicker/TimeModel;->format:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 90
    iput p1, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    return-void
  :L0
    const/16 v0, 12
  .line 94
    rem-int/2addr p1, v0
    iget v2, p0, Lcom/google/android/material/timepicker/TimeModel;->period:I
    if-ne v2, v1, :L1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    add-int/2addr p1, v0
    iput p1, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    return-void
.end method

.method public setHourOfDay(I)V
  .registers 3
  .line 78
    invoke-static { p1 }, Lcom/google/android/material/timepicker/TimeModel;->getPeriod(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/timepicker/TimeModel;->period:I
  .line 79
    iput p1, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    return-void
.end method

.method public setMinute(I)V
  .registers 2
  .line 98
    rem-int/lit8 p1, p1, 60
    iput p1, p0, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    return-void
.end method

.method public setPeriod(I)V
  .registers 5
  .line 180
    iget v0, p0, Lcom/google/android/material/timepicker/TimeModel;->period:I
    if-eq p1, v0, :L1
  .line 181
    iput p1, p0, Lcom/google/android/material/timepicker/TimeModel;->period:I
  .line 182
    iget v0, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    const/16 v1, 12
    if-ge v0, v1, :L0
    const/4 v2, 1
    if-ne p1, v2, :L0
    add-int/2addr v0, v1
  .line 183
    iput v0, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    goto :L1
  :L0
    if-lt v0, v1, :L1
    if-nez p1, :L1
    sub-int/2addr v0, v1
  .line 185
    iput v0, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
  :L1
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 3
  .line 160
    iget p2, p0, Lcom/google/android/material/timepicker/TimeModel;->hour:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 161
    iget p2, p0, Lcom/google/android/material/timepicker/TimeModel;->minute:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 162
    iget p2, p0, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 163
    iget p2, p0, Lcom/google/android/material/timepicker/TimeModel;->format:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    return-void
.end method
