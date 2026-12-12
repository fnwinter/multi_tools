.class public final synthetic Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;

.field public final synthetic f$1:Lcom/clj/fastble/data/BleDevice;

.field public final synthetic f$2:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;

.method public synthetic constructor <init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;)V
  .registers 4
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0;->f$1:Lcom/clj/fastble/data/BleDevice;
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0;->f$2:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;
    return-void
.end method

.method public final onClick(Landroid/view/View;)V
  .registers 5
  .line 0
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0;->f$1:Lcom/clj/fastble/data/BleDevice;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0;->f$2:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;
    invoke-static { v0, v1, v2, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->$r8$lambda$eKRQFNHv0JjYJWBaCBsb\u002dnTCepk(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;Landroid/view/View;)V
    return-void
.end method
