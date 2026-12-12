.class public final Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "Detail2504Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;->showUploadDialog(Ljava/util/List;)V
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
  value = "SMAP\nDetail2504Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Detail2504Activity.kt\ncom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,826:1\n1915#2,2:827\n*S KotlinDebug\n*F\n+ 1 Detail2504Activity.kt\ncom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1\n*L\n549#1:827,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1",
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

.field final synthetic $list:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;

.method public static synthetic $r8$lambda$P3P2F2szdEve3awS0KNJuW\u002diRac(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1;->onBind$lambda$0$2(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$UoJzeEnRL7MzwheRDly\u002dvjCOMis(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;Ljava/util/List;Lcom/aigestudio/wheelpicker/WheelPicker;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1;->onBind$lambda$0$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;Ljava/util/List;Lcom/aigestudio/wheelpicker/WheelPicker;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Ljava/util/List;Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
      ">;",
      "Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;",
      "I)V"
    }
  .end annotation
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1;->$list:Ljava/util/List;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;
  .line 544
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$0$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;Ljava/util/List;Lcom/aigestudio/wheelpicker/WheelPicker;Landroid/view/View;)V
  .registers 5
  .line 555
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 556
    invoke-virtual { p3 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result p0
    invoke-interface { p2, p0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getId()I
    move-result p0
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p3 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result p3
    invoke-interface { p2, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getName()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { p1, p0, p2 }, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;->access$saveDeviceConfig(Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private final static onBind$lambda$0$2(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 560
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 9
  .line 546
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1;->$list:Ljava/util/List;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;
  .line 547
    sget v2, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 548
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 549
    move-object v4, v0
    check-cast v4, Ljava/lang/Iterable;
  .line 827
    invoke-interface { v4 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L1
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
  .line 550
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getName()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v3, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 552
    check-cast v3, Ljava/util/List;
    invoke-virtual { v2, v3 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 553
    sget v3, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/ImageView;
  .line 554
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v4, p1, v1, v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;Ljava/util/List;Lcom/aigestudio/wheelpicker/WheelPicker;)V
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 558
    sget v0, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 559
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1$$ExternalSyntheticLambda1;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 544
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity$showUploadDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
