.class public final Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "UpdateDeviceInfo2601Activity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0017B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0010\u0010\u0011\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0010\u0010\u0012\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0008\u0010\u0013\u001a\u00020\rH\u0002J\u0008\u0010\u0014\u001a\u00020\rH\u0002J\u0008\u0010\u0015\u001a\u00020\rH\u0016J\u0008\u0010\u0016\u001a\u00020\rH\u0016R\u0012\u0010\u0005\u001a\u00060\u0006R\u00020\u0000X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;",
    "<init>",
    "()V",
    "menuAdapter",
    "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;",
    "dbId",
    "",
    "dbcId",
    "dmId",
    "id",
    "initData",
    "",
    "getDerailleurBrandList",
    "tv",
    "Landroid/widget/TextView;",
    "getDerailleurBrandCateList",
    "getDerailleurModelList",
    "updateEquipment",
    "getEquipmentDetails",
    "initView",
    "initListener",
    "MenuAdapter",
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

.field private dbId:Ljava/lang/String;

.field private dbcId:Ljava/lang/String;

.field private dmId:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private menuAdapter:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;

.method public static synthetic $r8$lambda$nvvcdNSY1IGwRIgBkZb5vhIJN8U(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$xPwX2prJa7VhC89Cobdy41sp8Ps(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 35
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 37
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbId:Ljava/lang/String;
  .line 38
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbcId:Ljava/lang/String;
  .line 39
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dmId:Ljava/lang/String;
  .line 41
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->id:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$getDerailleurBrandCateList(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/widget/TextView;)V
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getDerailleurBrandCateList(Landroid/widget/TextView;)V
    return-void
.end method

.method public final static synthetic access$getDerailleurBrandList(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/widget/TextView;)V
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getDerailleurBrandList(Landroid/widget/TextView;)V
    return-void
.end method

.method public final static synthetic access$getDerailleurModelList(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/widget/TextView;)V
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getDerailleurModelList(Landroid/widget/TextView;)V
    return-void
.end method

.method public final static synthetic access$getMenuAdapter$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
  .registers 1
  .line 35
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->menuAdapter:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
    return-object p0
.end method

.method public final static synthetic access$setDbId$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Ljava/lang/String;)V
  .registers 2
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbId:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setDbcId$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Ljava/lang/String;)V
  .registers 2
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbcId:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setDmId$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Ljava/lang/String;)V
  .registers 2
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dmId:Ljava/lang/String;
    return-void
.end method

.method private final getDerailleurBrandCateList(Landroid/widget/TextView;)V
  .registers 6
  .line 157
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbId:Ljava/lang/String;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
  .line 158
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->choice_brand_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 161
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 3
  .line 163
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "page"
    const-string v3, "1"
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
  .line 164
    const-string v2, "pageSize"
    const-string v3, "50"
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 1
    aput-object v2, v1, v3
  .line 165
    const-string v2, "dbId"
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbId:Ljava/lang/String;
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 2
    aput-object v2, v1, v3
  .line 162
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
  .line 161
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getDerailleurBrandCateList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    const-wide/16 v1, 1300
  .line 168
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { v0, v1, v2, v3 }, Lio/reactivex/rxjava3/core/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 169
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 170
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 171
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1;
    invoke-direct { v1, p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/widget/TextView;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final getDerailleurBrandList(Landroid/widget/TextView;)V
  .registers 6
  .line 97
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 2
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "page"
    const-string v3, "1"
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
    const-string v2, "pageSize"
    const-string v3, "50"
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 1
    aput-object v2, v1, v3
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getDerailleurBrandList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 98
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 99
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 100
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandList$1;
    invoke-direct { v1, p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandList$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/widget/TextView;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final getDerailleurModelList(Landroid/widget/TextView;)V
  .registers 6
  .line 231
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbcId:Ljava/lang/String;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
  .line 232
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->choice_type_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 235
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 4
  .line 237
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "page"
    const-string v3, "1"
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
  .line 238
    const-string v2, "pageSize"
    const-string v3, "50"
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 1
    aput-object v2, v1, v3
  .line 239
    const-string v2, "dbId"
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbId:Ljava/lang/String;
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 2
    aput-object v2, v1, v3
  .line 240
    const-string v2, "dbcId"
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbcId:Ljava/lang/String;
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 3
    aput-object v2, v1, v3
  .line 236
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
  .line 235
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getDerailleurModelList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 243
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 244
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 245
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurModelList$1;
    invoke-direct { v1, p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurModelList$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/widget/TextView;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final getEquipmentDetails()V
  .registers 5
  .line 326
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "id"
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->id:Ljava/lang/String;
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getEquipmentDetails(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 327
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 328
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 329
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getEquipmentDetails$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getEquipmentDetails$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/view/View;)V
  .registers 2
  .line 359
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/view/View;)V
  .registers 4
  .line 361
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbId:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1 }, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
    move-result p1
    const-string v0, "getString(...)"
    if-eqz p1, :L0
  .line 362
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->choice_brand_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 365
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dbcId:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1 }, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L1
  .line 366
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->choice_type_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 370
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dmId:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1 }, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L2
  .line 371
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->choice_bike_model_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L2
  .line 374
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->updateEquipment()V
    return-void
.end method

.method private final updateEquipment()V
  .registers 5
  .line 302
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 2
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "id"
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->id:Ljava/lang/String;
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
    const-string v2, "dmId"
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->dmId:Ljava/lang/String;
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 1
    aput-object v2, v1, v3
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->updateEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 303
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 304
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 305
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$updateEquipment$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$updateEquipment$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public initData()V
  .registers 16
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->device_information:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 45
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "deviceId"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->id:Ljava/lang/String;
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;->rvMenu:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 47
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
    const/4 v1, 3
  .line 48
    new-array v1, v1, [Lcom/ltwoo/estep/module/mine/MenuBean;
    new-instance v8, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v4, Lcom/ltwoo/estep/R$drawable;->menu_device:I
    sget v2, Lcom/ltwoo/estep/R$string;->menu_brand:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const-string v6, ""
    sget v7, Lcom/ltwoo/estep/R$drawable;->ic_down:I
    const/4 v3, 1
    move-object v2, v8
    invoke-direct/range { v2 .. v7 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;Ljava/lang/String;I)V
    const/4 v2, 0
    aput-object v8, v1, v2
  .line 49
    new-instance v2, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v11, Lcom/ltwoo/estep/R$drawable;->menu_bike:I
    sget v3, Lcom/ltwoo/estep/R$string;->menu_type:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v12
    const-string v13, ""
    sget v14, Lcom/ltwoo/estep/R$drawable;->ic_down:I
    const/4 v10, 2
    move-object v9, v2
    invoke-direct/range { v9 .. v14 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;Ljava/lang/String;I)V
    const/4 v3, 1
    aput-object v2, v1, v3
  .line 50
    new-instance v2, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v6, Lcom/ltwoo/estep/R$drawable;->menu_gear:I
    sget v3, Lcom/ltwoo/estep/R$string;->menu_model:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v7
    const-string v8, ""
    sget v9, Lcom/ltwoo/estep/R$drawable;->ic_down:I
    const/4 v5, 3
    move-object v4, v2
    invoke-direct/range { v4 .. v9 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;Ljava/lang/String;I)V
    const/4 v3, 2
    aput-object v2, v1, v3
  .line 47
    invoke-static { v1 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    invoke-direct { v0, p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Ljava/util/List;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->menuAdapter:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;->rvMenu:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->menuAdapter:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
    if-nez v1, :L0
    const-string v1, "menuAdapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 359
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 360
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;->tvSave:Landroid/widget/TextView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
  .line 355
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getEquipmentDetails()V
    return-void
.end method
