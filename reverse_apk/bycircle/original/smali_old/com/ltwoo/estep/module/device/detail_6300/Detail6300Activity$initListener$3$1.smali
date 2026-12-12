.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->initListener()V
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
    "com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;

.method public static synthetic $r8$lambda$Ikv2cmG4XXPyleGIMreTHeVRx2A(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1;->onBind$lambda$3$lambda$1(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ayX6fyUQgvd38Kn9h_X1EjZ4Mhc(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1;->onBind$lambda$3$lambda$1$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    return-void
.end method

.method public static synthetic $r8$lambda$sZtbwCKkFidpEyGJoJGP2UdHStg(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1;->onBind$lambda$3$lambda$2(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 315
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$3$lambda$1(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
  .line 324
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 v0, 0
    const/4 v1, 2
    const-string v2, "ca"
    invoke-static { p2, v2, v0, v1, v0 }, Lcom/ltwoo/estep/ble/BleTool;->sendTxt$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
  .line 325
    new-instance p2, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1$$ExternalSyntheticLambda2;
    invoke-direct { p2, p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    const-wide/16 p0, 200
    invoke-static { p2, p0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method

.method private final static onBind$lambda$3$lambda$1$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 6
  .line 326
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 v1, 0
    const/4 v2, 2
    const-string v3, "cg"
    invoke-static { v0, v3, v1, v2, v1 }, Lcom/ltwoo/estep/ble/BleTool;->sendTxt$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
  .line 327
    check-cast p0, Landroid/content/Context;
    const-string/jumbo v0, "\u6821\u51c6\u5b8c\u6210\uff01"
    invoke-static { p0, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 328
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$3$lambda$2(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 333
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
  .line 317
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 318
    sget v1, Lcom/ltwoo/estep/R$id;->dialog_tip:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 319
    const-string/jumbo v2, "\u8bf7\u786e\u4fdd\u5728\u65e0\u8d1f\u8f7d\u4e0b\u70b9\u51fb\u786e\u8ba4\u5f00\u59cb\u6821\u51c6"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v2, 8388611
  .line 320
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 322
    sget v1, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 323
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, v0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 331
    sget v0, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 332
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1$$ExternalSyntheticLambda1;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 315
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
