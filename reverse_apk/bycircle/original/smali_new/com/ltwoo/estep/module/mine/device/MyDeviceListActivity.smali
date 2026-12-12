.class public final Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "MyDeviceListActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\rB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016J\u0008\u0010\t\u001a\u00020\u0006H\u0002J\u000e\u0010\n\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u000c\u00a8\u0006\u000e"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "initView",
    "initListener",
    "getMyEquipmentList",
    "relieveEquipment",
    "sn",
    "",
    "DeviceAdapter",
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

.method public static synthetic $r8$lambda$7DL1kdIghkJ8oMMVQ3LM7ck2DWM(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 35
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;)Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;
  .registers 1
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;
    return-object p0
.end method

.method public final static synthetic access$getMyEquipmentList(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;)V
  .registers 1
  .line 35
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;->getMyEquipmentList()V
    return-void
.end method

.method private final getMyEquipmentList()V
  .registers 3
  .line 52
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getMyEquipmentList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 53
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 54
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 55
    new-instance v1, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$getMyEquipmentList$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$getMyEquipmentList$1;-><init>(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;Landroid/view/View;)V
  .registers 2
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 4
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->devices_list:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;->rvDevice:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 44
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;->getMyEquipmentList()V
    return-void
.end method

.method public final relieveEquipment(Ljava/lang/String;)V
  .registers 5
    const-string v0, "sn"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 167
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 168
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    const-string v2, "snNumber"
    invoke-interface { v1, v2, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 169
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/api/ApiService;->relieveEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 170
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 171
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 172
    new-instance v0, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$relieveEquipment$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$relieveEquipment$1;-><init>(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method
