.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3;
.super Ljava/lang/Object;
.implements Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;
.source "SearchShifterActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->initListener()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001a\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u001a\u0010\u0008\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3",
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;",
    "onConnect",
    "",
    "bleDevice",
    "Lcom/clj/fastble/data/BleDevice;",
    "position",
    "",
    "onDisConnect",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
  .line 188
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onConnect(Lcom/clj/fastble/data/BleDevice;I)V
  .registers 9
  .line 190
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result p2
    if-nez p2, :L2
  .line 191
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/clj/fastble/BleManager;->cancelScan()V
  .line 192
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object p2
    const-string v0, "getName(...)"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/16 v1, 10
    const/16 v2, 11
    invoke-virtual { p2, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p2
    const-string v3, "substring(...)"
    invoke-static { p2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v4, "L"
    invoke-static { p2, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    const-string v4, "R"
    if-nez p2, :L1
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p2, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p2
    invoke-static { p2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L0
    goto :L1
  :L0
  .line 196
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p2
  .line 197
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p2, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p2
  .line 198
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_select_shifter:I
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-direct { v1, v2, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Lcom/clj/fastble/data/BleDevice;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p2, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 240
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
  :L1
  .line 193
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v5, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    invoke-static { p2, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->access$connect(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Lcom/clj/fastble/data/BleDevice;Z)V
  :L2
    return-void
.end method

.method public onDisConnect(Lcom/clj/fastble/data/BleDevice;I)V
  .registers 3
  .line 247
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result p2
    if-eqz p2, :L0
  .line 248
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/BleManager;->disconnect(Lcom/clj/fastble/data/BleDevice;)V
  :L0
    return-void
.end method
