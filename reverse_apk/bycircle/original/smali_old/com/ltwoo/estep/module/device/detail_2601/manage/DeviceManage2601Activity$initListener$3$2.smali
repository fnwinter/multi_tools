.class public final Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "DeviceManage2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->initListener()V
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
  value = "SMAP\nDeviceManage2601Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceManage2601Activity.kt\ncom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,413:1\n1872#2,3:414\n*S KotlinDebug\n*F\n+ 1 DeviceManage2601Activity.kt\ncom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2\n*L\n214#1:414,3\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0016\u00a8\u0006\u0006"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2",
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
    1,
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;

.method public static synthetic $r8$lambda$fDSspbTd81ZuE_LhHLS19XBo8BQ(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/jvm/internal/Ref$IntRef;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2;->onShow$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/jvm/internal/Ref$IntRef;)V
    return-void
.end method

.method constructor <init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;",
      "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;",
      ")V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2;->$list:Ljava/util/ArrayList;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
  .line 210
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method

.method private final static onShow$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/jvm/internal/Ref$IntRef;)V
  .registers 3
  .line 221
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getCustomView()Landroid/view/View;
    move-result-object p0
    sget v0, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p0
    check-cast p0, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 222
    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  .line 221
    invoke-virtual { p0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
    return-void
.end method

.method public onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 10
  .line 212
    move-object v0, p1
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-super { p0, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 213
    new-instance v0, Lkotlin/jvm/internal/Ref$IntRef;
    invoke-direct { v0 }, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V
  .line 214
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2;->$list:Ljava/util/ArrayList;
    check-cast v1, Ljava/lang/Iterable;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
  .line 415
    invoke-interface { v1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v1
    const/4 v3, 0
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    add-int/lit8 v5, v3, 1
    if-gez v3, :L1
    invoke-static { }, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
  :L1
    check-cast v4, Ljava/lang/String;
  .line 215
    invoke-static { v2 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)I
    move-result v6
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "S"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-static { v6, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L2
  .line 216
    iput v3, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  :L2
    move v3, v5
    goto :L0
  :L3
  .line 219
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/jvm/internal/Ref$IntRef;)V
    const-wide/16 v2, 100
    invoke-static { v1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method

.method public bridge synthetic onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .registers 2
  .line 210
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2;->onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    return-void
.end method
