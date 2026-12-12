.class public Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList$DataBean;
.super Ljava/lang/Object;
.implements Lcom/contrarywind/interfaces/IPickerViewData;
.source "DerailleurBrandList.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DataBean"
.end annotation

.field public id:I

.field public name:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList;

.method public constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 12
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList$DataBean;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getPickerViewText()Ljava/lang/String;
  .registers 2
  .line 17
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList$DataBean;->name:Ljava/lang/String;
    return-object v0
.end method
