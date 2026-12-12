.class Lcom/ltwoo/estep/module/login/LoginBean$DataBean$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "LoginBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/ltwoo/estep/module/login/LoginBean$DataBean;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "in"
    }
  .end annotation
  .registers 3
  .line 32
    new-instance v0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;-><init>(Landroid/os/Parcel;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "in"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/LoginBean$DataBean$1;->createFromParcel(Landroid/os/Parcel;)Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "size"
    }
  .end annotation
  .registers 2
  .line 37
    new-array p1, p1, [Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "size"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/LoginBean$DataBean$1;->newArray(I)[Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    move-result-object p1
    return-object p1
.end method
