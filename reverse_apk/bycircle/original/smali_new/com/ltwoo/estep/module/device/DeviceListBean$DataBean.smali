.class public Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
.super Ljava/lang/Object;
.source "DeviceListBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/DeviceListBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public code:Ljava/lang/String;

.field public dbcId:I

.field public deviceId:Ljava/lang/String;

.field public dmId:I

.field public downUrl:Ljava/lang/String;

.field public id:I

.field public img:Ljava/lang/String;

.field public isCheck:Ljava/lang/Boolean;

.field public isUpgrade:I

.field public mac:Ljava/lang/String;

.field public model:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public needUpdate:Ljava/lang/Boolean;

.field public password:Ljava/lang/String;

.field public pid:I

.field public remarks:Ljava/lang/String;

.field public snNumber:Ljava/lang/String;

.field public suffix:Ljava/lang/String;

.field public updateType:I

.field public version:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->downUrl:Ljava/lang/String;
  .line 29
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->remarks:Ljava/lang/String;
    const/4 v0, 0
  .line 30
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->needUpdate:Ljava/lang/Boolean;
  .line 31
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->isCheck:Ljava/lang/Boolean;
    return-void
.end method
