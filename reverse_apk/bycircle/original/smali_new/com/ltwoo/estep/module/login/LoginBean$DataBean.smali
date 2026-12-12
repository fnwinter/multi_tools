.class public Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable;
.source "LoginBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/login/LoginBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/ltwoo/estep/module/login/LoginBean$DataBean;",
      ">;"
    }
  .end annotation
.end field

.field public isFirst:I

.field public isPassword:I

.field public loginCode:Ljava/lang/String;

.field public nickName:Ljava/lang/String;

.field public token:Ljava/lang/String;

.field public userImg:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .line 29
    new-instance v0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean$1;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/login/LoginBean$DataBean$1;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "in"
    }
  .end annotation
  .registers 3
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 21
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->loginCode:Ljava/lang/String;
  .line 22
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->token:Ljava/lang/String;
  .line 23
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->userImg:Ljava/lang/String;
  .line 24
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->nickName:Ljava/lang/String;
  .line 25
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->isFirst:I
  .line 26
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    iput p1, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->isPassword:I
    return-void
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dest",
      "flags"
    }
  .end annotation
  .registers 3
  .line 48
    iget-object p2, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->loginCode:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  .line 49
    iget-object p2, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->token:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  .line 50
    iget-object p2, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->userImg:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  .line 51
    iget-object p2, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->nickName:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  .line 52
    iget p2, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->isFirst:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 53
    iget p2, p0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->isPassword:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    return-void
.end method
