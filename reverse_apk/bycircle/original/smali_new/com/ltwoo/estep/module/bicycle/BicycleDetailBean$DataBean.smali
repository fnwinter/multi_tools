.class public Lcom/ltwoo/estep/module/bicycle/BicycleDetailBean$DataBean;
.super Ljava/lang/Object;
.source "BicycleDetailBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/bicycle/BicycleDetailBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public bicycleImg:Ljava/lang/String;

.field public equipmentViewList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;",
      ">;"
    }
  .end annotation
.end field

.field public id:I

.field public name:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
