.class public final Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "BicycleDetailActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->showDeviceUpdateDialog(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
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
    "com/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;

.method public static synthetic $r8$lambda$WxR5aKuP\u002dNw_ShMT9V8iYQrBP_I(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;->onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$uDxf8stHwRdThXmJ2lkbmVbVokA(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;->onBind$lambda$2$lambda$0(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(ZLcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;I)V
  .registers 5
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;->$isForceUpdate:Z
    iput-object p2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    iput-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 486
    invoke-direct { p0, p4 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
  .line 494
    invoke-static { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$hasBlePermission(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
  .line 495
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Landroid/view/View;)V
  .registers 9
  .line 499
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 501
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    const-string p3, "snNumber"
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Ljava/lang/CharSequence;
    const-string v0, "LTOED2601"
    check-cast v0, Ljava/lang/CharSequence;
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    const-string v0, "LTOED2202"
    if-nez p0, :L6
  .line 502
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Ljava/lang/CharSequence;
    const-string v4, "LTOED00"
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { p0, v4, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    goto/16 :L6
  :L0
  .line 505
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Ljava/lang/CharSequence;
    const-string v4, "LTOED2606"
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { p0, v4, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L1
  .line 506
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2606:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/ble/BleTool;->setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
    goto/16 :L7
  :L1
  .line 508
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Ljava/lang/CharSequence;
    const-string v4, "2501"
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { p0, v4, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L2
  .line 509
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2501:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/ble/BleTool;->setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
    goto :L7
  :L2
  .line 511
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Ljava/lang/CharSequence;
    const-string v4, "2503"
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { p0, v4, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L3
  .line 512
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/ble/BleTool;->setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
    goto :L7
  :L3
  .line 514
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Ljava/lang/CharSequence;
    const-string v4, "LTOED2201"
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { p0, v4, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L4
  .line 515
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2201:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/ble/BleTool;->setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
    goto :L7
  :L4
  .line 517
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Ljava/lang/CharSequence;
    move-object v4, v0
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { p0, v4, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L5
  .line 518
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2202:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/ble/BleTool;->setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
    goto :L7
  :L5
  .line 520
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Ljava/lang/CharSequence;
    const-string v4, "LTOED7402"
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { p0, v4, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L7
  .line 521
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_7402:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/ble/BleTool;->setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
    goto :L7
  :L6
  .line 503
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2601:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/ble/BleTool;->setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
  :L7
    const/4 p0, 1
  .line 524
    invoke-static { p0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p0
    iput-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->needUpdate:Ljava/lang/Boolean;
  .line 525
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Ljava/lang/CharSequence;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    const-string v0, "version"
    if-eqz p0, :L8
  .line 526
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->version:Ljava/lang/String;
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2, p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getSoftRollTwoVersion(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/String;Ljava/lang/String;)V
    goto :L9
  :L8
  .line 528
    iget-object p0, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->version:Ljava/lang/String;
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2, p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getSoftRollVersion(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/String;Ljava/lang/String;)V
  :L9
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 7
  .line 488
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;->$isForceUpdate:Z
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    iget-object v2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 489
    sget v3, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
    if-eqz v0, :L0
    const/16 v0, 8
  .line 491
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
  .line 493
    new-instance v0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v0, v1, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 497
    sget v0, Lcom/ltwoo/estep/R$id;->tv_update:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 498
    new-instance v0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1$$ExternalSyntheticLambda1;
    invoke-direct { v0, p1, v2, v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 486
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
