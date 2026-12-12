.class public final Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1;->_onNext(Lcom/ltwoo/estep/module/bicycle/BicycleListBean;)V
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
  value = "SMAP\nDeviceFragment2.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1071:1\n1863#2,2:1072\n*S KotlinDebug\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2\n*L\n1028#1:1072,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2",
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

.method public static synthetic $r8$lambda$JEXenhkKNDpCG72v7DifMdae0i0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2;->onBind$lambda$3$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$SppAI8XqEBt9htlXM3\u002dlomyhH\u002dI(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/aigestudio/wheelpicker/WheelPicker;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2;->onBind$lambda$3$lambda$2(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/aigestudio/wheelpicker/WheelPicker;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 1013
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$3$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 1020
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$3$lambda$2(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/aigestudio/wheelpicker/WheelPicker;Landroid/view/View;)V
  .registers 6
  .line 1026
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 1028
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getEquipmentAdapter()Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;->getItems()Ljava/util/List;
    move-result-object p0
    check-cast p0, Ljava/lang/Iterable;
  .line 1072
    invoke-interface { p0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p0
    const-string p3, ""
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 1029
    iget-object v1, v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->isCheck:Ljava/lang/Boolean;
    invoke-virtual { v1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    if-eqz v1, :L0
  .line 1030
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string v1, ","
    invoke-virtual { p3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    goto :L0
  :L1
  .line 1033
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getBikeList$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Ljava/util/List;
    move-result-object p0
    invoke-virtual { p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result p2
    invoke-interface { p0, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    iget p0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->id:I
    const/4 p2, 1
    invoke-virtual { p3, p2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p2
    const-string p3, "substring(...)"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, p0, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->batchMoveEquipment(ILjava/lang/String;)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 7
  .line 1015
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 1016
    sget v1, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 1017
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getBikeStrList$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Ljava/util/ArrayList;
    move-result-object v2
    check-cast v2, Ljava/util/List;
    invoke-virtual { v1, v2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 1018
    sget v2, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
  .line 1019
    new-instance v3, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2$$ExternalSyntheticLambda0;
    invoke-direct { v3, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 1022
    sget v2, Lcom/ltwoo/estep/R$id;->menu_title:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
  .line 1023
    sget v3, Lcom/ltwoo/estep/R$string;->my_bike:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 1024
    sget v2, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 1025
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2$$ExternalSyntheticLambda1;
    invoke-direct { v2, p1, v0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/aigestudio/wheelpicker/WheelPicker;)V
    invoke-virtual { p2, v2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 1013
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
