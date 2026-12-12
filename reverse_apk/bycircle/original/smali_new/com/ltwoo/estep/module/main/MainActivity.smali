.class public final Lcom/ltwoo/estep/module/main/MainActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "MainActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActMainBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/ltwoo/estep/module/main/MainActivity\n+ 2 View.kt\nandroidx/core/view/ViewKt\n*L\n1#1,288:1\n327#2,4:289\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/ltwoo/estep/module/main/MainActivity\n*L\n136#1:289,4\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0010\u0010\u0011\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u0008\u0010\u0014\u001a\u00020\rH\u0016J\u0010\u0010\u001a\u001a\u00020\r2\u0006\u0010\u001b\u001a\u00020\u001cH\u0007J\u0008\u0010\u001d\u001a\u00020\rH\u0014J\u0008\u0010\u001e\u001a\u00020\rH\u0002J\u0008\u0010\u001f\u001a\u00020\rH\u0002J\u0008\u0010 \u001a\u00020\rH\u0016J\u0006\u0010!\u001a\u00020\rR\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u00020\u0016X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019\u00a8\u0006\""
  }
  d2 = {
    "Lcom/ltwoo/estep/module/main/MainActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActMainBinding;",
    "<init>",
    "()V",
    "dialog",
    "Landroid/app/Dialog;",
    "mTab0",
    "Landroidx/fragment/app/Fragment;",
    "mTab1",
    "mTab2",
    "mTab3",
    "initData",
    "",
    "setSelect",
    "i",
    "",
    "hideFragment",
    "transaction",
    "Landroidx/fragment/app/FragmentTransaction;",
    "initView",
    "isBusyTime",
    "",
    "()J",
    "setBusyTime",
    "(J)V",
    "onMessageEvent",
    "event",
    "Lcom/ltwoo/estep/module/main/AppUpdateEvent;",
    "onDestroy",
    "getAppVersionInfo",
    "getGearDataList",
    "initListener",
    "resetBg",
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

.field private dialog:Landroid/app/Dialog;

.field private isBusyTime:J

.field private mTab0:Landroidx/fragment/app/Fragment;

.field private mTab1:Landroidx/fragment/app/Fragment;

.field private mTab2:Landroidx/fragment/app/Fragment;

.field private mTab3:Landroidx/fragment/app/Fragment;

.method public static synthetic $r8$lambda$FlsDiCdDBP2f1qUVAyCWu5Ot3hE(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/main/MainActivity;->initView$lambda$0(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$WvqbYVN56fez9PeK4sqiGpNbAYo(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->initListener$lambda$3(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Wwfzr043AivkX1NXAkLhg_wcI\u002dw(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$cmC82Djyh7zZ\u002dHpcAMVAzQ3IANc(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$w\u002dIsc3blMxWwsLUVr1oqzpuA0b8(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->initListener$lambda$4(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ymmhvZZNQ5kDp6wGv3ogKG_mADU(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 40
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getMAppDatabase(Lcom/ltwoo/estep/module/main/MainActivity;)Lcom/ltwoo/estep/db/AppDatabase;
  .registers 1
  .line 40
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getMAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
    move-result-object p0
    return-object p0
.end method

.method private final getAppVersionInfo()V
  .registers 3
  .line 179
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getAppVersionInfo(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 180
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 181
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 182
    new-instance v1, Lcom/ltwoo/estep/module/main/MainActivity$getAppVersionInfo$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MainActivity$getAppVersionInfo$1;-><init>(Lcom/ltwoo/estep/module/main/MainActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final getGearDataList()V
  .registers 3
  .line 216
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getGearDataList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 217
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 218
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 219
    new-instance v1, Lcom/ltwoo/estep/module/main/MainActivity$getGearDataList$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MainActivity$getGearDataList$1;-><init>(Lcom/ltwoo/estep/module/main/MainActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final hideFragment(Landroidx/fragment/app/FragmentTransaction;)V
  .registers 3
  .line 116
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab0:Landroidx/fragment/app/Fragment;
    if-eqz v0, :L0
  .line 117
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, v0 }, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L0
  .line 119
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab1:Landroidx/fragment/app/Fragment;
    if-eqz v0, :L1
  .line 120
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, v0 }, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L1
  .line 122
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab2:Landroidx/fragment/app/Fragment;
    if-eqz v0, :L2
  .line 123
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, v0 }, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L2
  .line 125
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab3:Landroidx/fragment/app/Fragment;
    if-eqz v0, :L3
  .line 126
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, v0 }, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L3
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 2
    const/4 p1, 0
  .line 257
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->setSelect(I)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 2
    const/4 p1, 1
  .line 260
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->setSelect(I)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 2
    const/4 p1, 2
  .line 263
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->setSelect(I)V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 2
    const/4 p1, 3
  .line 266
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->setSelect(I)V
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;)V
  .registers 4
  .line 270
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/main/MainActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initView$lambda$0(Lcom/ltwoo/estep/module/main/MainActivity;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
  .registers 6
    const-string/jumbo v0, "view"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "insets"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 133
    invoke-static { }, Landroidx/core/view/WindowInsetsCompat$Type;->navigationBars()I
    move-result v0
    invoke-virtual { p2, v0 }, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;
    move-result-object v0
    const-string v1, "getInsets(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 134
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    sget v1, Lcom/ltwoo/estep/R$dimen;->dp_8:I
    invoke-virtual { p0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p0
  .line 289
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    if-eqz v1, :L0
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    check-cast v1, Landroid/view/ViewGroup$LayoutParams;
  .line 290
    move-object v2, v1
    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 137
    iget v0, v0, Landroidx/core/graphics/Insets;->bottom:I
    add-int/2addr p0, v0
    iput p0, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  .line 291
    invoke-virtual { p1, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-object p2
  :L0
  .line 289
    new-instance p0, Ljava/lang/NullPointerException;
    const-string p1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"
    invoke-direct { p0, p1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private final setSelect(I)V
  .registers 5
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->resetBg()V
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;
    move-result-object v0
    const-string v1, "beginTransaction(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 58
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/main/MainActivity;->hideFragment(Landroidx/fragment/app/FragmentTransaction;)V
    if-eqz p1, :L9
    const/4 v1, 1
    if-eq p1, v1, :L6
    const/4 v1, 2
    if-eq p1, v1, :L3
    const/4 v1, 3
    if-eq p1, v1, :L0
    goto/16 :L12
  :L0
  .line 100
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object p1
    const-class v1, Lcom/ltwoo/estep/module/mine/MineFragment;
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab3:Landroidx/fragment/app/Fragment;
    if-nez p1, :L1
  .line 102
    new-instance p1, Lcom/ltwoo/estep/module/mine/MineFragment;
    invoke-direct { p1 }, Lcom/ltwoo/estep/module/mine/MineFragment;-><init>()V
    check-cast p1, Landroidx/fragment/app/Fragment;
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab3:Landroidx/fragment/app/Fragment;
  .line 103
    sget p1, Lcom/ltwoo/estep/R$id;->view_stub_main:I
    iget-object v1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab3:Landroidx/fragment/app/Fragment;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-class v2, Lcom/ltwoo/estep/module/mine/MineFragment;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    goto :L2
  :L1
  .line 105
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0, p1 }, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L2
  .line 107
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 108
    sget v1, Lcom/ltwoo/estep/R$drawable;->tab_my_h:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 109
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab4:Landroid/widget/ImageView;
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto/16 :L12
  :L3
  .line 87
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object p1
    const-class v1, Lcom/ltwoo/estep/module/product/ProductFragment;
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab2:Landroidx/fragment/app/Fragment;
    if-nez p1, :L4
  .line 89
    new-instance p1, Lcom/ltwoo/estep/module/product/ProductFragment;
    invoke-direct { p1 }, Lcom/ltwoo/estep/module/product/ProductFragment;-><init>()V
    check-cast p1, Landroidx/fragment/app/Fragment;
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab2:Landroidx/fragment/app/Fragment;
  .line 90
    sget p1, Lcom/ltwoo/estep/R$id;->view_stub_main:I
    iget-object v1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab2:Landroidx/fragment/app/Fragment;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-class v2, Lcom/ltwoo/estep/module/product/ProductFragment;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    goto :L5
  :L4
  .line 92
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0, p1 }, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L5
  .line 94
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 95
    sget v1, Lcom/ltwoo/estep/R$drawable;->tab_website_h:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 96
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab3:Landroid/widget/ImageView;
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 97
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActMainBinding;->clRoot:Landroidx/constraintlayout/widget/ConstraintLayout;
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundResource(I)V
    goto/16 :L12
  :L6
  .line 74
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object p1
    const-class v1, Lcom/ltwoo/estep/module/community/CommunityFragment;
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab1:Landroidx/fragment/app/Fragment;
    if-nez p1, :L7
  .line 76
    new-instance p1, Lcom/ltwoo/estep/module/community/CommunityFragment;
    invoke-direct { p1 }, Lcom/ltwoo/estep/module/community/CommunityFragment;-><init>()V
    check-cast p1, Landroidx/fragment/app/Fragment;
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab1:Landroidx/fragment/app/Fragment;
  .line 77
    sget p1, Lcom/ltwoo/estep/R$id;->view_stub_main:I
    iget-object v1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab1:Landroidx/fragment/app/Fragment;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-class v2, Lcom/ltwoo/estep/module/community/CommunityFragment;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    goto :L8
  :L7
  .line 80
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0, p1 }, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L8
  .line 82
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 83
    sget v1, Lcom/ltwoo/estep/R$drawable;->tab_community_h:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 84
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab2:Landroid/widget/ImageView;
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto :L12
  :L9
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object p1
    const-class v1, Lcom/ltwoo/estep/module/main/MainFragment;
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab0:Landroidx/fragment/app/Fragment;
    if-nez p1, :L10
  .line 63
    new-instance p1, Lcom/ltwoo/estep/module/main/MainFragment;
    invoke-direct { p1 }, Lcom/ltwoo/estep/module/main/MainFragment;-><init>()V
    check-cast p1, Landroidx/fragment/app/Fragment;
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab0:Landroidx/fragment/app/Fragment;
  .line 64
    sget p1, Lcom/ltwoo/estep/R$id;->view_stub_main:I
    iget-object v1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->mTab0:Landroidx/fragment/app/Fragment;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-class v2, Lcom/ltwoo/estep/module/main/MainFragment;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    goto :L11
  :L10
  .line 66
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0, p1 }, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L11
  .line 68
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 69
    sget v1, Lcom/ltwoo/estep/R$drawable;->tab_home_h:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 70
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab1:Landroid/widget/ImageView;
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 71
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActMainBinding;->clRoot:Landroidx/constraintlayout/widget/ConstraintLayout;
    sget v1, Lcom/ltwoo/estep/R$drawable;->app_bg:I
    invoke-virtual { p1, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundResource(I)V
  :L12
  .line 112
    invoke-virtual { v0 }, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
    return-void
.end method

.method public initData()V
  .registers 3
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, -32768
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$color;->navigationBarColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/main/MainActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setNavigationBarColor(I)V
  .line 51
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication;->initialize()V
  .line 52
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->get(Landroid/content/Context;)Lcom/bumptech/glide/Glide;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/bumptech/glide/Glide;->clearMemory()V
    return-void
.end method

.method public initListener()V
  .registers 5
    const/4 v0, 4
  .line 253
    new-array v1, v0, [Landroid/widget/LinearLayout;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab1:Landroid/widget/LinearLayout;
    const/4 v3, 0
    aput-object v2, v1, v3
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab2:Landroid/widget/LinearLayout;
    const/4 v3, 1
    aput-object v2, v1, v3
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab3:Landroid/widget/LinearLayout;
    const/4 v3, 2
    aput-object v2, v1, v3
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab4:Landroid/widget/LinearLayout;
    const/4 v3, 3
    aput-object v2, v1, v3
    check-cast v1, [Landroid/view/View;
  .line 254
    new-array v0, v0, [F
    fill-array-data v0, :L0
  .line 253
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/ClickUtils;->applyPressedViewScale([Landroid/view/View;[F)V
  .line 256
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab1:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/main/MainActivity;)V
    const-wide/16 v2, 300
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 259
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab2:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/main/MainActivity;)V
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 262
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab3:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/main/MainActivity;)V
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 265
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab4:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/main/MainActivity;)V
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 269
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTabAdd:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/main/MainActivity;)V
    const-wide/16 v2, 200
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
  :L0
  .array-data 4
    -51t -52t 76t -66t
    -51t -52t 76t -66t
    -51t -52t 76t -66t
    -51t -52t 76t -66t
  .end array-data
.end method

.method public initView()V
  .registers 4
  .line 132
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMainBinding;->bottomNavigationBar:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/main/MainActivity;)V
    invoke-static { v0, v1 }, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
  .line 141
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 142
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isConnected()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L1
  .line 143
    invoke-direct { p0, v1 }, Lcom/ltwoo/estep/module/main/MainActivity;->setSelect(I)V
  .line 144
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getAppVersionInfo()V
  .line 145
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string/jumbo v1, "token"
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 146
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getGearDataList()V
  :L0
    return-void
  :L1
  .line 149
    invoke-direct { p0, v1 }, Lcom/ltwoo/estep/module/main/MainActivity;->setSelect(I)V
    return-void
.end method

.method public final isBusyTime()J
  .registers 3
  .line 154
    iget-wide v0, p0, Lcom/ltwoo/estep/module/main/MainActivity;->isBusyTime:J
    return-wide v0
.end method

.method protected onDestroy()V
  .registers 2
  .line 172
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 173
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
    return-void
.end method

.method public final onMessageEvent(Lcom/ltwoo/estep/module/main/AppUpdateEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 6
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 158
    sget-object p1, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/AppConfig;->getSysTime()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/ltwoo/estep/module/main/MainActivity;->isBusyTime:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 1000
    cmp-long p1, v0, v2
    if-gez p1, :L0
    goto :L2
  :L0
  .line 161
    sget-object p1, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/AppConfig;->getSysTime()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/ltwoo/estep/module/main/MainActivity;->isBusyTime:J
  .line 162
    iget-object p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->dialog:Landroid/app/Dialog;
    if-nez p1, :L1
  .line 163
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getAppVersionInfo()V
    return-void
  :L1
  .line 165
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Landroid/app/Dialog;->isShowing()Z
    move-result p1
    if-nez p1, :L2
  .line 166
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getAppVersionInfo()V
  :L2
    return-void
.end method

.method public final resetBg()V
  .registers 4
  .line 275
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 276
    sget v2, Lcom/ltwoo/estep/R$drawable;->tab_home:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 277
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab1:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 278
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 279
    sget v2, Lcom/ltwoo/estep/R$drawable;->tab_community:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 280
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab2:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 281
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 282
    sget v2, Lcom/ltwoo/estep/R$drawable;->tab_product:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 283
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab3:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 284
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 285
    sget v1, Lcom/ltwoo/estep/R$drawable;->tab_my:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 286
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MainActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActMainBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab4:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public final setBusyTime(J)V
  .registers 3
  .line 154
    iput-wide p1, p0, Lcom/ltwoo/estep/module/main/MainActivity;->isBusyTime:J
    return-void
.end method
