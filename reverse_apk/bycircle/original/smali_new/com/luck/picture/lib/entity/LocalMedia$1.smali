.class Lcom/luck/picture/lib/entity/LocalMedia$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "LocalMedia.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/entity/LocalMedia;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 287
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/luck/picture/lib/entity/LocalMedia;
  .registers 3
  .line 290
    new-instance v0, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-direct { v0, p1 }, Lcom/luck/picture/lib/entity/LocalMedia;-><init>(Landroid/os/Parcel;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .registers 2
  .line 287
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/entity/LocalMedia$1;->createFromParcel(Landroid/os/Parcel;)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/luck/picture/lib/entity/LocalMedia;
  .registers 2
  .line 295
    new-array p1, p1, [Lcom/luck/picture/lib/entity/LocalMedia;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .registers 2
  .line 287
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/entity/LocalMedia$1;->newArray(I)[Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object p1
    return-object p1
.end method
