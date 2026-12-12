.class Lcom/google/android/material/datepicker/RangeDateSelector$3;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "RangeDateSelector.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/datepicker/RangeDateSelector;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/google/android/material/datepicker/RangeDateSelector;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 342
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/google/android/material/datepicker/RangeDateSelector;
  .registers 4
  .line 346
    new-instance v0, Lcom/google/android/material/datepicker/RangeDateSelector;
    invoke-direct { v0 }, Lcom/google/android/material/datepicker/RangeDateSelector;-><init>()V
  .line 347
    const-class v1, Ljava/lang/Long;
  .line 348
    invoke-virtual { v1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
    invoke-virtual { p1, v1 }, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Long;
  .line 347
    invoke-static { v0, v1 }, Lcom/google/android/material/datepicker/RangeDateSelector;->access$302(Lcom/google/android/material/datepicker/RangeDateSelector;Ljava/lang/Long;)Ljava/lang/Long;
  .line 349
    const-class v1, Ljava/lang/Long;
    invoke-virtual { v1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
    invoke-virtual { p1, v1 }, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Long;
    invoke-static { v0, p1 }, Lcom/google/android/material/datepicker/RangeDateSelector;->access$402(Lcom/google/android/material/datepicker/RangeDateSelector;Ljava/lang/Long;)Ljava/lang/Long;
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
  .line 342
    invoke-virtual { p0, p1 }, Lcom/google/android/material/datepicker/RangeDateSelector$3;->createFromParcel(Landroid/os/Parcel;)Lcom/google/android/material/datepicker/RangeDateSelector;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/google/android/material/datepicker/RangeDateSelector;
  .registers 2
  .line 356
    new-array p1, p1, [Lcom/google/android/material/datepicker/RangeDateSelector;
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
  .line 342
    invoke-virtual { p0, p1 }, Lcom/google/android/material/datepicker/RangeDateSelector$3;->newArray(I)[Lcom/google/android/material/datepicker/RangeDateSelector;
    move-result-object p1
    return-object p1
.end method
