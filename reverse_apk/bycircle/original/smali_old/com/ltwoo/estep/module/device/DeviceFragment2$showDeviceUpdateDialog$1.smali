.class public final Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2;->showDeviceUpdateDialog(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/OnBindView<",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1",
    "Lcom/kongzue/dialogx/interfaces/OnBindView;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onBind",
    "",
    "dialog",
    "v",
    "Landroid/view/View;",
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

.field final synthetic $isForceUpdate:Z

.field final synthetic $item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;

.method public static synthetic $r8$lambda$N_eANJlL3GnWKHv7GxOyru3p1hM(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/module/device/DeviceFragment2;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;->onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/module/device/DeviceFragment2;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$s2mjsm1SFivlDrGNAroI1loJpZs(Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;->onBind$lambda$2$lambda$0(Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(ZLcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;I)V
  .registers 5
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;->$isForceUpdate:Z
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 856
    invoke-direct { p0, p4 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
  .line 864
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$hasBlePermission(Lcom/ltwoo/estep/module/device/DeviceFragment2;)V
  .line 865
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/module/device/DeviceFragment2;Landroid/view/View;)V
  .registers 6
  .line 869
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    const/4 p0, 1
  .line 871
    invoke-static { p0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p0
    iput-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->needUpdate:Ljava/lang/Boolean;
  .line 873
    sget-object p0, Lcom/ltwoo/estep/ble/DeviceType;->Companion:Lcom/ltwoo/estep/ble/DeviceType$Companion;
    iget-object p3, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->code:Ljava/lang/String;
    const-string v0, "code"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 2
    invoke-static { p0, p3, v0, v1, v0 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;->getType$default(Lcom/ltwoo/estep/ble/DeviceType$Companion;Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;ILjava/lang/Object;)Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p0
    sget-object p3, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2202:Lcom/ltwoo/estep/ble/DeviceType;
    const-string v0, "version"
    const-string v1, "snNumber"
    if-ne p0, p3, :L0
  .line 874
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->version:Ljava/lang/String;
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2, p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getSoftRollTwoVersion(Lcom/ltwoo/estep/module/device/DeviceFragment2;Ljava/lang/String;Ljava/lang/String;)V
    goto :L1
  :L0
  .line 876
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->version:Ljava/lang/String;
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2, p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getSoftRollVersion(Lcom/ltwoo/estep/module/device/DeviceFragment2;Ljava/lang/String;Ljava/lang/String;)V
  :L1
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 7
  .line 858
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;->$isForceUpdate:Z
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 859
    sget v3, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
    if-eqz v0, :L0
    const/16 v0, 8
  .line 861
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
  .line 863
    new-instance v0, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v0, v1, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 867
    sget v0, Lcom/ltwoo/estep/R$id;->tv_update:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 868
    new-instance v0, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1$$ExternalSyntheticLambda1;
    invoke-direct { v0, p1, v2, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/module/device/DeviceFragment2;)V
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 856
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
