.class public final Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2;->onReName()V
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
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDeviceFragment2.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1071:1\n1863#2,2:1072\n*S KotlinDebug\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1\n*L\n290#1:1072,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;

.method public static synthetic $r8$lambda$cENOIOfJeoVMbGdb5rf3VmpS0Ck(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1;->onBind$lambda$3$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$qQu_15wIF43XIN9BhxoygoFZ__s(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/DeviceFragment2;Landroid/widget/EditText;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1;->onBind$lambda$3$lambda$2(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/DeviceFragment2;Landroid/widget/EditText;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 286
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$3$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 300
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$3$lambda$2(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/DeviceFragment2;Landroid/widget/EditText;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
  .line 304
    iget-object p4, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    if-nez p4, :L0
  .line 305
    move-object p0, p1
    check-cast p0, Landroidx/fragment/app/Fragment;
    sget p2, Lcom/ltwoo/estep/R$string;->select_the_device_to_rename:I
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string p2, "getString(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    return-void
  :L0
  .line 308
    invoke-virtual { p2 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p2
    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast p0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    if-eqz p0, :L1
    iget p0, p0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->id:I
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    goto :L2
  :L1
    const/4 p0, 0
  :L2
    invoke-static { p0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, p2, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->customEquipmentName(Ljava/lang/String;Ljava/lang/String;)V
  .line 309
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 288
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 289
    new-instance v1, Lkotlin/jvm/internal/Ref$ObjectRef;
    invoke-direct { v1 }, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V
  .line 290
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getEquipmentAdapter()Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;->getItems()Ljava/util/List;
    move-result-object v2
    check-cast v2, Ljava/lang/Iterable;
  .line 1072
    invoke-interface { v2 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 291
    iget-object v4, v3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->isCheck:Ljava/lang/Boolean;
    invoke-virtual { v4 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v4
    if-eqz v4, :L0
  .line 292
    iput-object v3, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    goto :L0
  :L1
  .line 296
    sget v2, Lcom/ltwoo/estep/R$id;->et_content:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/EditText;
  .line 297
    iget-object v3, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast v3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    if-eqz v3, :L2
    iget-object v3, v3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->remarks:Ljava/lang/String;
    goto :L3
  :L2
    const/4 v3, 0
  :L3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v2, v3 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 298
    sget v3, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
  .line 299
    new-instance v4, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1$$ExternalSyntheticLambda0;
    invoke-direct { v4, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 302
    sget v3, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 303
    new-instance v3, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1$$ExternalSyntheticLambda1;
    invoke-direct { v3, v1, v0, v2, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/device/DeviceFragment2;Landroid/widget/EditText;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v3 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 286
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
