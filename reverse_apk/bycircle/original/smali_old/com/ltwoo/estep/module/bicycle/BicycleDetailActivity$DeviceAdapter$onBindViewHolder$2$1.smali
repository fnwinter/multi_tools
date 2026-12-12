.class public final Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "BicycleDetailActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;ILcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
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
    "com/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1",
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

.field final synthetic $item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;

.field final synthetic this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;

.method public static synthetic $r8$lambda$i4yjcQ_mrgWIZYZoKZ672NcScfY(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$m5XXKZkBs0cMRUrRsk_dxLiatT4(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;->onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;I)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 239
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 247
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Landroid/view/View;)V
  .registers 4
  .line 251
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 252
    iget p0, p2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->id:I
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getIntent()Landroid/content/Intent;
    move-result-object p2
    const-string p3, "bicycleId"
    invoke-virtual { p2, p3 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, p0, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->removeEquipment(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 7
  .line 241
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 242
    sget v2, Lcom/ltwoo/estep/R$id;->dialog_tip:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
  .line 243
    sget v3, Lcom/ltwoo/estep/R$string;->unbinding_device_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v3, 17
  .line 244
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 245
    sget v2, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
  .line 246
    new-instance v3, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0;
    invoke-direct { v3, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 249
    sget v2, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 250
    new-instance v2, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1;
    invoke-direct { v2, p1, v0, v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
    invoke-virtual { p2, v2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 239
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
