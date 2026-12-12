.class Lcom/google/android/material/slider/BaseSlider$SliderState$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "BaseSlider.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/slider/BaseSlider$SliderState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/google/android/material/slider/BaseSlider$SliderState;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 4056
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/google/android/material/slider/BaseSlider$SliderState;
  .registers 4
  .line 4061
    new-instance v0, Lcom/google/android/material/slider/BaseSlider$SliderState;
    const/4 v1, 0
    invoke-direct { v0, p1, v1 }, Lcom/google/android/material/slider/BaseSlider$SliderState;-><init>(Landroid/os/Parcel;Lcom/google/android/material/slider/BaseSlider$1;)V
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
  .line 4056
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider$SliderState$1;->createFromParcel(Landroid/os/Parcel;)Lcom/google/android/material/slider/BaseSlider$SliderState;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/google/android/material/slider/BaseSlider$SliderState;
  .registers 2
  .line 4067
    new-array p1, p1, [Lcom/google/android/material/slider/BaseSlider$SliderState;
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
  .line 4056
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider$SliderState$1;->newArray(I)[Lcom/google/android/material/slider/BaseSlider$SliderState;
    move-result-object p1
    return-object p1
.end method
