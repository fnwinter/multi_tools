.class public final Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "FindDeviceActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->showPasswordDialog(Lcom/clj/fastble/data/BleDevice;)V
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
    "com/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1",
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

.field final synthetic $bleDevice:Lcom/clj/fastble/data/BleDevice;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;

.method public static synthetic $r8$lambda$Dvo570iuzQTGTP19pBAg7RzhnVQ(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1;->onBind$lambda$1$lambda$0(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;I)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1;->$bleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 777
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$1$lambda$0(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
  .line 798
    iget-object p4, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    const-string v0, ""
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p4
    if-eqz p4, :L0
  .line 799
    move-object p0, p1
    check-cast p0, Landroid/content/Context;
    sget p2, Lcom/ltwoo/estep/R$string;->input_pwd_dialog_hint:I
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string p2, "getString(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 802
    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast p0, Ljava/lang/String;
    invoke-static { p1, p2, p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$connect(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
    if-eqz p3, :L1
  .line 803
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  :L1
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 9
  .line 779
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1;->$bleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 780
    sget v2, Lcom/ltwoo/estep/R$id;->mCodeView:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Lcom/wynsbin/vciv/VerificationCodeInputView;
  .line 781
    sget v3, Lcom/ltwoo/estep/R$id;->dialog_title:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
  .line 782
    sget v4, Lcom/ltwoo/estep/R$id;->tv_pwd_remark:I
    invoke-virtual { p2, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;
    const/4 v5, 0
  .line 783
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 784
    sget v4, Lcom/ltwoo/estep/R$string;->device_password:I
    invoke-virtual { v0, v4 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 785
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;
    invoke-direct { v3 }, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V
    const-string v4, ""
    iput-object v4, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
  .line 786
    new-instance v4, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1$onBind$1$1;
    invoke-direct { v4, v3, v0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1$onBind$1$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
    check-cast v4, Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
    invoke-virtual { v2, v4 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setOnInputListener(Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;)V
  .line 796
    sget v2, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 797
    new-instance v2, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, v3, v0, v1, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 777
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
