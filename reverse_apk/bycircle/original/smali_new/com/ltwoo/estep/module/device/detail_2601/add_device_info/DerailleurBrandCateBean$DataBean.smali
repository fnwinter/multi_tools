.class public Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean$DataBean;
.super Ljava/lang/Object;
.implements Lcom/contrarywind/interfaces/IPickerViewData;
.source "DerailleurBrandCateBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public id:I

.field public name:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getPickerViewText()Ljava/lang/String;
  .registers 2
  .line 18
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean$DataBean;->name:Ljava/lang/String;
    return-object v0
.end method
