.class public final Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "MultiConfigActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->showAlterNameDialog(Ljava/lang/String;I)V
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
    "com/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic $index:I

.field final synthetic $text:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;

.method public static synthetic $r8$lambda$lkkbmen4Fmi\u002d7YKvxDvrCqpedj8(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/widget/EditText;ILcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;->onBind$lambda$0$1(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/widget/EditText;ILcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$peYB4CUdEqg9KuY4WtSkt\u002dOdaow(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;->onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Ljava/lang/String;II)V
  .registers 5
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;->$text:Ljava/lang/String;
    iput p3, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;->$index:I
  .line 77
    invoke-direct { p0, p4 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 87
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$0$1(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/widget/EditText;ILcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
  .line 92
    invoke-virtual { p1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$saveDeviceConfig(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Ljava/lang/String;I)V
  .line 93
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 79
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;->$text:Ljava/lang/String;
    iget v2, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;->$index:I
  .line 80
    sget v3, Lcom/ltwoo/estep/R$id;->dialog_title:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
  .line 81
    sget v4, Lcom/ltwoo/estep/R$string;->change_configuration_name:I
    invoke-virtual { v0, v4 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 83
    sget v3, Lcom/ltwoo/estep/R$id;->et_content:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/EditText;
  .line 84
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v3, v1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 85
    sget v1, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 86
    new-instance v4, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v4, p1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v1, v4 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 89
    sget v1, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 90
    new-instance v1, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1$$ExternalSyntheticLambda1;
    invoke-direct { v1, v0, v3, v2, p1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/widget/EditText;ILcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 77
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
