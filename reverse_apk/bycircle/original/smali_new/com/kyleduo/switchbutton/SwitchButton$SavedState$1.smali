.class final Lcom/kyleduo/switchbutton/SwitchButton$SavedState$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "SwitchButton.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/kyleduo/switchbutton/SwitchButton$SavedState;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 1183
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
  .registers 4
  .line 1185
    new-instance v0, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
    const/4 v1, 0
    invoke-direct { v0, p1, v1 }, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;-><init>(Landroid/os/Parcel;Lcom/kyleduo/switchbutton/SwitchButton$1;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .registers 2
  .line 1183
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton$SavedState$1;->createFromParcel(Landroid/os/Parcel;)Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
  .registers 2
  .line 1189
    new-array p1, p1, [Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .registers 2
  .line 1183
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton$SavedState$1;->newArray(I)[Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
    move-result-object p1
    return-object p1
.end method
