.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$2;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->show2504CSpeedDialog()V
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
  value = "SMAP\nDeviceManage2501Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceManage2501Activity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1131:1\n1924#2,2:1132\n1924#2,3:1134\n1926#2:1137\n*S KotlinDebug\n*F\n+ 1 DeviceManage2501Activity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$2\n*L\n599#1:1132,2\n603#1:1134,3\n599#1:1137\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0016\u00a8\u0006\u0006"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$2",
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

.field final synthetic $flywheelList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
.end field

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;",
      "Ljava/util/ArrayList<",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$2;->$flywheelList:Ljava/util/ArrayList;
  .line 593
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method

.method public onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 16
  .line 595
    move-object v0, p1
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-super { p0, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 596
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getCustomView()Landroid/view/View;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$id;->wp_1:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 597
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getCustomView()Landroid/view/View;
    move-result-object p1
    sget v1, Lcom/ltwoo/estep/R$id;->wp_2:I
    invoke-virtual { p1, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 599
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Ljava/lang/Iterable;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$2;->$flywheelList:Ljava/util/ArrayList;
  .line 1133
    invoke-interface { v1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v1
    const/4 v4, 0
    move v5, v4
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    add-int/lit8 v7, v5, 1
    if-gez v5, :L1
    invoke-static { }, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
  :L1
  .line 600
    invoke-static { v6 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v8
    const/4 v12, 4
    const/4 v13, 0
    const-string v9, "S"
    const-string v10, ""
    const/4 v11, 0
    invoke-static/range { v8 .. v13 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object v6
    invoke-static { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->access$getSpeed$p(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)I
    move-result v8
    invoke-static { v8 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v8
    invoke-static { v6, v8 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L5
  .line 601
    invoke-virtual { v0, v5 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
  .line 602
    invoke-virtual { v3, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/util/List;
    invoke-virtual { p1, v5 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 603
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v5
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v5, Ljava/lang/Iterable;
  .line 1135
    invoke-interface { v5 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v5
    move v6, v4
  :L2
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v8
    if-eqz v8, :L5
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v8
    add-int/lit8 v9, v6, 1
    if-gez v6, :L3
    invoke-static { }, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
  :L3
  .line 604
    invoke-static { v8 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v8
    invoke-static { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->access$getFlywheelSpeed$p(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)I
    move-result v10
    invoke-static { v10 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v10
    invoke-static { v8, v10 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L4
  .line 605
    invoke-virtual { p1, v6 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
  :L4
    move v6, v9
    goto :L2
  :L5
    move v5, v7
    goto :L0
  :L6
    return-void
.end method

.method public bridge synthetic onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .registers 2
  .line 593
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$2;->onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    return-void
.end method
