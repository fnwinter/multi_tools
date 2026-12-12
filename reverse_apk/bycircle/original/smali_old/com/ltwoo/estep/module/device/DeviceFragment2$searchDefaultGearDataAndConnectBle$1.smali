.class final Lcom/ltwoo/estep/module/device/DeviceFragment2$searchDefaultGearDataAndConnectBle$1;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/functions/Consumer;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2;->searchDefaultGearDataAndConnectBle()V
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$searchDefaultGearDataAndConnectBle$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
  .registers 2
  .line 157
    check-cast p1, Ljava/util/List;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$searchDefaultGearDataAndConnectBle$1;->accept(Ljava/util/List;)V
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
  .line 158
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    const-string v1, ""
    const/4 v2, 0
    if-eqz v0, :L0
  .line 159
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$searchDefaultGearDataAndConnectBle$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$setDefaultGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;Ljava/lang/String;)V
  .line 160
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$searchDefaultGearDataAndConnectBle$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { p1, v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$setBikeGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;I)V
    goto :L3
  :L0
  .line 162
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$searchDefaultGearDataAndConnectBle$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;
    iget-object v3, v3, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->value:Ljava/lang/String;
    if-nez v3, :L1
    goto :L2
  :L1
    move-object v1, v3
  :L2
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$setDefaultGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;Ljava/lang/String;)V
  .line 163
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$searchDefaultGearDataAndConnectBle$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;
    iget p1, p1, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->gear:I
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$setBikeGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;I)V
  :L3
  .line 165
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$searchDefaultGearDataAndConnectBle$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->isAdded()Z
    move-result p1
    if-eqz p1, :L5
  .line 166
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$searchDefaultGearDataAndConnectBle$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDeviceBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    move-result-object v0
    if-nez v0, :L4
    const-string v0, "deviceBean"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L4
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->connectDevice(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  :L5
    return-void
.end method
