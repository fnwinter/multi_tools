.class public final Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DeviceFragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$VH;ILcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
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
    "com/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;

.method public static synthetic $r8$lambda$8UsfKcqhW7jFkRZqLaB30WAHF90(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/widget/EditText;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1;->onBind$lambda$2$lambda$1(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/widget/EditText;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$htKy_516Z3guvfRnBX7\u002d24kAEcQ(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/module/device/DeviceFragment;I)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
  .line 364
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 371
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/widget/EditText;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
  .line 375
    invoke-virtual { p1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    iget p2, p2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->id:I
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->customEquipmentName(Ljava/lang/String;Ljava/lang/String;)V
  .line 376
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 366
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
  .line 367
    sget v2, Lcom/ltwoo/estep/R$id;->et_content:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/EditText;
  .line 368
    iget-object v3, v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->remarks:Ljava/lang/String;
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v2, v3 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 369
    sget v3, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
  .line 370
    new-instance v4, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0;
    invoke-direct { v4, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 373
    sget v3, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 374
    new-instance v3, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1;
    invoke-direct { v3, v1, v2, v0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/widget/EditText;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v3 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 364
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
