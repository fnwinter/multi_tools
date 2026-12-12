.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->initListener()V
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
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method public static synthetic $r8$lambda$b5N0LvQfzadV7h9NZqzTEATMPkQ(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1;->onBind$lambda$1$lambda$0(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
  .line 209
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$1$lambda$0(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
  .line 228
    iget-object p3, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast p3, Ljava/lang/String;
    invoke-virtual { p3 }, Ljava/lang/String;->length()I
    move-result p3
    const/4 v0, 3
    if-ne p3, v0, :L0
  .line 229
    sget-object p3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/ble/BleTool;->getPassword()Ljava/lang/String;
    move-result-object p3
    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast p0, Ljava/lang/String;
    invoke-virtual { p1, p3, p0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->updatePassword(Ljava/lang/String;Ljava/lang/String;)V
    if-eqz p2, :L0
  .line 230
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  :L0
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 7
  .line 211
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
  .line 212
    sget v1, Lcom/ltwoo/estep/R$id;->mCodeView:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/wynsbin/vciv/VerificationCodeInputView;
  .line 213
    sget v2, Lcom/ltwoo/estep/R$id;->dialog_title:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
  .line 214
    sget v3, Lcom/ltwoo/estep/R$string;->new_device_password:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 215
    new-instance v2, Lkotlin/jvm/internal/Ref$ObjectRef;
    invoke-direct { v2 }, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V
    const-string v3, ""
    iput-object v3, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
  .line 216
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1$onBind$1$1;
    invoke-direct { v3, v2, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1$onBind$1$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)V
    check-cast v3, Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
    invoke-virtual { v1, v3 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setOnInputListener(Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;)V
  .line 226
    sget v1, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 227
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, v2, v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 209
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
