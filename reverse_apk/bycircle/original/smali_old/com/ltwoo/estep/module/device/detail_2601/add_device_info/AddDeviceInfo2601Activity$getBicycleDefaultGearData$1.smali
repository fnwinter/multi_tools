.class final Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity$getBicycleDefaultGearData$1;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/functions/Consumer;
.source "AddDeviceInfo2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;->getBicycleDefaultGearData()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lio/reactivex/rxjava3/functions/Consumer;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity$getBicycleDefaultGearData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
  .registers 2
  .line 335
    check-cast p1, Ljava/util/List;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity$getBicycleDefaultGearData$1;->accept(Ljava/util/List;)V
    return-void
.end method

.method public final accept(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 6
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 336
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    const-string v1, ""
    const/4 v2, 0
    if-eqz v0, :L0
  .line 337
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity$getBicycleDefaultGearData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;->access$setDefaultGear$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;Ljava/lang/String;)V
  .line 338
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity$getBicycleDefaultGearData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;
    invoke-static { p1, v2 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;->access$setBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;I)V
    goto :L3
  :L0
  .line 340
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity$getBicycleDefaultGearData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;
    iget-object v3, v3, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->value:Ljava/lang/String;
    if-nez v3, :L1
    goto :L2
  :L1
    move-object v1, v3
  :L2
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;->access$setDefaultGear$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;Ljava/lang/String;)V
  .line 341
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity$getBicycleDefaultGearData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;
    iget p1, p1, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->gear:I
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;->access$setBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;I)V
  :L3
    return-void
.end method
