.class public final Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "RearDerailleur2501Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->initListener()V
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
    "com/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;

.method public static synthetic $r8$lambda$CoB8Cp4PpVHsiv3aVUqrMol\u002db1I(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1;->onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$lItcdFwxij9taem8ibx19LpTX\u002dk(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1;->onBind$lambda$0$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;
  .line 190
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 197
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 198
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_060100()Ljava/lang/String;
    move-result-object p1
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static onBind$lambda$0$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 202
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
  .line 192
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;
  .line 193
    sget v1, Lcom/ltwoo/estep/R$id;->dialog_tip:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 194
    sget v2, Lcom/ltwoo/estep/R$string;->are_you_sure_to_reset_to_zero:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 195
    sget v0, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 196
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 200
    sget v0, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 201
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1$$ExternalSyntheticLambda1;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 190
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
