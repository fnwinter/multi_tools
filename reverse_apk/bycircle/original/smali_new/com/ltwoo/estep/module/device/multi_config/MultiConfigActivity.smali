.class public final Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "MultiConfigActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$MyPagerAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nMultiConfigActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MultiConfigActivity.kt\ncom/ltwoo/estep/module/device/multi_config/MultiConfigActivity\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,182:1\n1924#2,3:183\n*S KotlinDebug\n*F\n+ 1 MultiConfigActivity.kt\ncom/ltwoo/estep/module/device/multi_config/MultiConfigActivity\n*L\n61#1:183,3\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u001cB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016J\u0008\u0010\u0012\u001a\u00020\u0011H\u0016J\u0008\u0010\u0013\u001a\u00020\u0011H\u0016J\u0016\u0010\u0014\u001a\u00020\u00112\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0018J\u0018\u0010\u0019\u001a\u00020\u00112\u0006\u0010\u001a\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0018H\u0002J\u0006\u0010\u001b\u001a\u00020\u0011R\u001e\u0010\u0005\u001a\u0012\u0012\u0004\u0012\u00020\u00070\u0006j\u0008\u0012\u0004\u0012\u00020\u0007`\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001d"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;",
    "<init>",
    "()V",
    "mFragments",
    "Ljava/util/ArrayList;",
    "Landroidx/fragment/app/Fragment;",
    "Lkotlin/collections/ArrayList;",
    "list",
    "",
    "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
    "getList",
    "()Ljava/util/List;",
    "setList",
    "(Ljava/util/List;)V",
    "initData",
    "",
    "initView",
    "initListener",
    "showAlterNameDialog",
    "text",
    "",
    "index",
    "",
    "saveDeviceConfig",
    "title",
    "getCloudConfig",
    "MyPagerAdapter",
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

.field private list:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
      ">;"
    }
  .end annotation
.end field

.field private final mFragments:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/fragment/app/Fragment;",
      ">;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$50FMf_M8CygotjrfXgmP3hxGudc(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Cv_gCBQvhFtIWytKXVNw7EsH9gM(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$LTedU0SVa7l1rN17a3LypRvwmqQ(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Lcom/kongzue/dialogx/dialogs/BottomMenu;Ljava/lang/CharSequence;I)Z
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->initListener$lambda$2$1(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Lcom/kongzue/dialogx/dialogs/BottomMenu;Ljava/lang/CharSequence;I)Z
    move-result p0
    return p0
.end method

.method public static synthetic $r8$lambda$s6q9bVZXO6RL4SMDV1GLGzT5_wE(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;IIZZ)Lkotlin/Unit;
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;IIZZ)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public constructor <init>()V
  .registers 2
  .line 37
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 39
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->mFragments:Ljava/util/ArrayList;
  .line 41
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->list:Ljava/util/List;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
  .registers 1
  .line 37
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    return-object p0
.end method

.method public final static synthetic access$getMFragments$p(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Ljava/util/ArrayList;
  .registers 1
  .line 37
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->mFragments:Ljava/util/ArrayList;
    return-object p0
.end method

.method public final static synthetic access$saveDeviceConfig(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Ljava/lang/String;I)V
  .registers 3
  .line 37
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->saveDeviceConfig(Ljava/lang/String;I)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/view/View;)V
  .registers 2
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;IIZZ)Lkotlin/Unit;
  .registers 5
    const/4 p3, -1
    if-eq p1, p3, :L0
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->vpConfig:Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { p0, p2 }, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
  :L0
  .line 56
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroid/view/View;)V
  .registers 6
    const/4 p1, 3
  .line 60
    new-array v0, p1, [Ljava/lang/String;
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, p1, :L1
    const-string v3, ""
    aput-object v3, v0, v2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 61
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->list:Ljava/util/List;
    check-cast p1, Ljava/lang/Iterable;
  .line 184
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    add-int/lit8 v3, v1, 1
    if-gez v1, :L3
    invoke-static { }, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
  :L3
    check-cast v2, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
  .line 62
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    aput-object v2, v0, v1
    move v1, v3
    goto :L2
  :L4
  .line 64
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
  .line 65
    sget v0, Lcom/ltwoo/estep/R$string;->change_configuration_name:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
  .line 66
    new-instance v0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$$ExternalSyntheticLambda3;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)V
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    return-void
.end method

.method private final static initListener$lambda$2$1(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Lcom/kongzue/dialogx/dialogs/BottomMenu;Ljava/lang/CharSequence;I)Z
  .registers 4
  .line 67
    invoke-virtual { p2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1, p3 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->showAlterNameDialog(Ljava/lang/String;I)V
    const/4 p0, 0
    return p0
.end method

.method private final saveDeviceConfig(Ljava/lang/String;I)V
  .registers 7
  .line 102
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 103
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->list:Ljava/util/List;
    invoke-interface { v2, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getId()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "id"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 104
    const-string v2, "name"
    invoke-interface { v1, v2, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 105
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v2 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "snNumber"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 106
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->list:Ljava/util/List;
    invoke-interface { v2, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-string v3, "jsonValue"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 107
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->saveOrUpdateEquipmentSetting(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 108
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 109
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 110
    new-instance v1, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;
    invoke-direct { v1, p0, p2, p1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;-><init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;ILjava/lang/String;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final getCloudConfig()V
  .registers 5
  .line 131
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
    new-array v1, v1, [Lkotlin/Pair;
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v2 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "snNumber"
    invoke-static { v3, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->listEquipmentSetting(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 132
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 133
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 134
    new-instance v1, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$getCloudConfig$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$getCloudConfig$1;-><init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final getList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->list:Ljava/util/List;
    return-object v0
.end method

.method public initData()V
  .registers 1
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getCloudConfig()V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    const-string v1, "dslTabLayout"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v1, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)V
    const/4 v2, 1
    const/4 v3, 0
    invoke-static { v0, v3, v1, v2, v3 }, Lcom/angcyo/tablayout/DslTabLayout;->observeIndexChange$default(Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->ivEdit:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
    return-void
.end method

.method public final setList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 41
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->list:Ljava/util/List;
    return-void
.end method

.method public final showAlterNameDialog(Ljava/lang/String;I)V
  .registers 6
    const-string v0, "text"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 75
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 76
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 77
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_input:I
    new-instance v2, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;
    invoke-direct { v2, p0, p1, p2, v1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$showAlterNameDialog$1;-><init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Ljava/lang/String;II)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 98
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method
