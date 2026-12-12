.class Lcom/google/android/material/timepicker/TimeModel$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "TimeModel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/timepicker/TimeModel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/google/android/material/timepicker/TimeModel;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 167
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/google/android/material/timepicker/TimeModel;
  .registers 3
  .line 170
    new-instance v0, Lcom/google/android/material/timepicker/TimeModel;
    invoke-direct { v0, p1 }, Lcom/google/android/material/timepicker/TimeModel;-><init>(Landroid/os/Parcel;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 167
    invoke-virtual { p0, p1 }, Lcom/google/android/material/timepicker/TimeModel$1;->createFromParcel(Landroid/os/Parcel;)Lcom/google/android/material/timepicker/TimeModel;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/google/android/material/timepicker/TimeModel;
  .registers 2
  .line 175
    new-array p1, p1, [Lcom/google/android/material/timepicker/TimeModel;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 167
    invoke-virtual { p0, p1 }, Lcom/google/android/material/timepicker/TimeModel$1;->newArray(I)[Lcom/google/android/material/timepicker/TimeModel;
    move-result-object p1
    return-object p1
.end method
