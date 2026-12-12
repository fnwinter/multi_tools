.class Lcom/luck/picture/lib/magical/ViewParams$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "ViewParams.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/magical/ViewParams;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/luck/picture/lib/magical/ViewParams;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/luck/picture/lib/magical/ViewParams;
  .registers 3
  .line 70
    new-instance v0, Lcom/luck/picture/lib/magical/ViewParams;
    invoke-direct { v0, p1 }, Lcom/luck/picture/lib/magical/ViewParams;-><init>(Landroid/os/Parcel;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .registers 2
  .line 67
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/magical/ViewParams$1;->createFromParcel(Landroid/os/Parcel;)Lcom/luck/picture/lib/magical/ViewParams;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/luck/picture/lib/magical/ViewParams;
  .registers 2
  .line 75
    new-array p1, p1, [Lcom/luck/picture/lib/magical/ViewParams;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .registers 2
  .line 67
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/magical/ViewParams$1;->newArray(I)[Lcom/luck/picture/lib/magical/ViewParams;
    move-result-object p1
    return-object p1
.end method
