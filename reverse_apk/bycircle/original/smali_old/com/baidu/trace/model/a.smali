.class final Lcom/baidu/trace/model/a;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/baidu/trace/model/TraceLocation;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .registers 4
    new-instance v0, Lcom/baidu/trace/model/TraceLocation;
    const/4 v1, 0
    invoke-direct { v0, p1, v1 }, Lcom/baidu/trace/model/TraceLocation;-><init>(Landroid/os/Parcel;Lcom/baidu/trace/model/TraceLocation-IA;)V
    return-object v0
.end method

.method public final bridge synthetic newArray(I)[Ljava/lang/Object;
  .registers 2
    new-array p1, p1, [Lcom/baidu/trace/model/TraceLocation;
    return-object p1
.end method
