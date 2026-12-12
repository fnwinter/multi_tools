.class public final synthetic Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;

.field public final synthetic f$1:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;

.field public final synthetic f$2:Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;

.field public final synthetic f$3:Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;

.method public synthetic constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;)V
  .registers 5
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1;->f$2:Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;
    iput-object p4, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1;->f$3:Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;
    return-void
.end method

.method public final onLongClick(Landroid/view/View;)Z
  .registers 6
  .line 0
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1;->f$2:Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1;->f$3:Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;
    invoke-static { v0, v1, v2, v3, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;->$r8$lambda$kbNdkpaObJuTaQ5SduzHr3g6hRQ(Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;Landroid/view/View;)Z
    move-result p1
    return p1
.end method
