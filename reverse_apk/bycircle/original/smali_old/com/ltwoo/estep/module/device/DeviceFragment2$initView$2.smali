.class public final Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;
.super Ljava/lang/Object;
.implements Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDeviceFragment2.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$initView$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1071:1\n1863#2,2:1072\n*S KotlinDebug\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$initView$2\n*L\n237#1:1072,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016J\u0008\u0010\u0005\u001a\u00020\u0003H\u0016\u00a8\u0006\u0006"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment2$initView$2",
    "Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;",
    "onDelete",
    "",
    "onReName",
    "onMove",
    "app_ltwooGoogleRelease"
  }
  k = 1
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
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 234
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDelete()V
  .registers 5
  .line 237
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getEquipmentAdapter()Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/lang/Iterable;
  .line 1072
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
    move v2, v1
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 238
    iget-object v3, v3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->isCheck:Ljava/lang/Boolean;
    invoke-virtual { v3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v3
    if-eqz v3, :L0
    const/4 v2, 1
    goto :L0
  :L1
    if-nez v2, :L2
  .line 243
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    sget v2, Lcom/ltwoo/estep/R$string;->please_select_the_device_to_unbind:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getString(I)Ljava/lang/String;
    move-result-object v0
    new-array v1, v1, [Ljava/lang/Object;
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/ToastUtils;->showShort(Ljava/lang/String;[Ljava/lang/Object;)V
    goto :L3
  :L2
  .line 246
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 247
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 248
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onDelete$2;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-direct { v2, v3, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onDelete$2;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 275
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  :L3
    return-void
.end method

.method public onMove()V
  .registers 2
  .line 318
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getBicycleList()V
    return-void
.end method

.method public onReName()V
  .registers 5
  .line 284
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 285
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 286
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_input:I
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-direct { v2, v3, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 314
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method
