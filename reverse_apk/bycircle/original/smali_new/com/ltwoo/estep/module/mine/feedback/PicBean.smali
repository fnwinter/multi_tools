.class public Lcom/ltwoo/estep/module/mine/feedback/PicBean;
.super Ljava/lang/Object;
.implements Lcom/previewlibrary/enitity/IThumbViewInfo;
.source "PicBean.java"

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/ltwoo/estep/module/mine/feedback/PicBean;",
      ">;"
    }
  .end annotation
.end field

.field private url:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .line 45
    new-instance v0, Lcom/ltwoo/estep/module/mine/feedback/PicBean$1;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/mine/feedback/PicBean$1;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/module/mine/feedback/PicBean;->CREATOR:Landroid/os/Parcelable$Creator;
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
  .registers 2
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/feedback/PicBean;->url:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "url"
    }
  .end annotation
  .registers 2
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 14
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/feedback/PicBean;->url:Ljava/lang/String;
    return-void
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public getBounds()Landroid/graphics/Rect;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
  .registers 2
  .line 19
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/feedback/PicBean;->url:Ljava/lang/String;
    return-object v0
.end method

.method public getVideoUrl()Ljava/lang/String;
  .registers 2
    const/4 v0, 0
    return-object v0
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
  .line 40
    iget-object p2, p0, Lcom/ltwoo/estep/module/mine/feedback/PicBean;->url:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    return-void
.end method
