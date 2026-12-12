.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->show2501SpeedDialog()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDeviceManage2501Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceManage2501Activity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1131:1\n1924#2,3:1132\n*S KotlinDebug\n*F\n+ 1 DeviceManage2501Activity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2\n*L\n677#1:1132,3\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0016\u00a8\u0006\u0006"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2",
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onShow",
    "",
    "dialog",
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

.field final synthetic $list:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$0Vpo1yNUFPK6kj9NUeCHE7lqvRM(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/jvm/internal/Ref$IntRef;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2;->onShow$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/jvm/internal/Ref$IntRef;)V
    return-void
.end method

.method constructor <init>(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2;->$list:Ljava/util/ArrayList;
  .line 673
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method

.method private final static onShow$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/jvm/internal/Ref$IntRef;)V
  .registers 3
  .line 684
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getCustomView()Landroid/view/View;
    move-result-object p0
    sget v0, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p0
    check-cast p0, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 685
    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  .line 684
    invoke-virtual { p0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
    return-void
.end method

.method public onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 9
  .line 675
    move-object v0, p1
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-super { p0, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 676
    new-instance v0, Lkotlin/jvm/internal/Ref$IntRef;
    invoke-direct { v0 }, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V
  .line 677
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2;->$list:Ljava/util/ArrayList;
    check-cast v1, Ljava/lang/Iterable;
  .line 1133
    invoke-interface { v1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v1
    const/4 v2, 0
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    add-int/lit8 v4, v2, 1
    if-gez v2, :L1
    invoke-static { }, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
  :L1
    check-cast v3, Ljava/lang/String;
  .line 678
    sget-object v5, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result v5
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "S"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
  .line 679
    iput v2, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  :L2
    move v2, v4
    goto :L0
  :L3
  .line 682
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/jvm/internal/Ref$IntRef;)V
    const-wide/16 v2, 100
    invoke-static { v1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method

.method public bridge synthetic onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .registers 2
  .line 673
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2501SpeedDialog$2;->onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    return-void
.end method
