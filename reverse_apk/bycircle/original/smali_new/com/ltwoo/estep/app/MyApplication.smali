.class public Lcom/ltwoo/estep/app/MyApplication;
.super Landroid/app/Application;
.source "MyApplication.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/app/MyApplication$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0016\u0018\u0000 \u00182\u00020\u0001:\u0001\u0018B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u000e\u001a\u00020\u0005J\u0008\u0010\u000f\u001a\u00020\u0010H\u0016J\u0006\u0010\u0011\u001a\u00020\u0010J\u0006\u0010\u0012\u001a\u00020\u0010J\u0006\u0010\u0013\u001a\u00020\u0010J\u0006\u0010\u0014\u001a\u00020\u0010J\u0012\u0010\u0015\u001a\u00020\u00102\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u0014R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0008\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0019"
  }
  d2 = {
    "Lcom/ltwoo/estep/app/MyApplication;",
    "Landroid/app/Application;",
    "<init>",
    "()V",
    "mAppDatabase",
    "Lcom/ltwoo/estep/db/AppDatabase;",
    "timer",
    "Ljava/util/Timer;",
    "isdfuing",
    "",
    "getIsdfuing",
    "()Z",
    "setIsdfuing",
    "(Z)V",
    "getAppDatabase",
    "onCreate",
    "",
    "countTime",
    "cancelCountTime",
    "getSysTime",
    "initialize",
    "attachBaseContext",
    "base",
    "Landroid/content/Context;",
    "Companion",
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

.field public final static Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;

.field private final static TAG:Ljava/lang/String;

.field private final static context$delegate:Lkotlin/properties/ReadWriteProperty;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/properties/ReadWriteProperty<",
      "Ljava/lang/Object;",
      "Landroid/content/Context;",
      ">;"
    }
  .end annotation
.end field

.field private static isInited:Z

.field private static sDefault:Lcom/ltwoo/estep/app/MyApplication;

.field private isdfuing:Z

.field private mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;

.field private timer:Ljava/util/Timer;

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/ltwoo/estep/app/MyApplication$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
  .line 47
    const-string v0, "MyApplication"
    sput-object v0, Lcom/ltwoo/estep/app/MyApplication;->TAG:Ljava/lang/String;
  .line 48
    sget-object v0, Lkotlin/properties/Delegates;->INSTANCE:Lkotlin/properties/Delegates;
    invoke-virtual { v0 }, Lkotlin/properties/Delegates;->notNull()Lkotlin/properties/ReadWriteProperty;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/app/MyApplication;->context$delegate:Lkotlin/properties/ReadWriteProperty;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 42
    invoke-direct { p0 }, Landroid/app/Application;-><init>()V
    return-void
.end method

.method public final static synthetic access$getContext$delegate$cp()Lkotlin/properties/ReadWriteProperty;
  .registers 1
  .line 42
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->context$delegate:Lkotlin/properties/ReadWriteProperty;
    return-object v0
.end method

.method public final static synthetic access$getSDefault$cp()Lcom/ltwoo/estep/app/MyApplication;
  .registers 1
  .line 42
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->sDefault:Lcom/ltwoo/estep/app/MyApplication;
    return-object v0
.end method

.method public final static synthetic access$getTAG$cp()Ljava/lang/String;
  .registers 1
  .line 42
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->TAG:Ljava/lang/String;
    return-object v0
.end method

.method public final static synthetic access$isInited$cp()Z
  .registers 1
  .line 42
    sget-boolean v0, Lcom/ltwoo/estep/app/MyApplication;->isInited:Z
    return v0
.end method

.method public final static getDefault()Lcom/ltwoo/estep/app/MyApplication;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    return-object v0
.end method

.method public final static isInited()Z
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->isInited()Z
    move-result v0
    return v0
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
  .registers 2
  .line 173
    invoke-static { p1 }, Lcom/hjq/language/MultiLanguages;->attach(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p1
    invoke-super { p0, p1 }, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V
    return-void
.end method

.method public final cancelCountTime()V
  .registers 2
  .line 131
    iget-object v0, p0, Lcom/ltwoo/estep/app/MyApplication;->timer:Ljava/util/Timer;
    if-eqz v0, :L1
    if-eqz v0, :L0
  .line 132
    invoke-virtual { v0 }, Ljava/util/Timer;->cancel()V
  :L0
    const/4 v0, 0
  .line 133
    iput-object v0, p0, Lcom/ltwoo/estep/app/MyApplication;->timer:Ljava/util/Timer;
  :L1
    return-void
.end method

.method public final countTime()V
  .registers 7
  .line 123
    invoke-virtual { p0 }, Lcom/ltwoo/estep/app/MyApplication;->cancelCountTime()V
  .line 124
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/app/MyApplication;->timer:Ljava/util/Timer;
  .line 125
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    new-instance v1, Lcom/ltwoo/estep/app/MyApplication$countTime$$inlined$timerTask$1;
    invoke-direct { v1 }, Lcom/ltwoo/estep/app/MyApplication$countTime$$inlined$timerTask$1;-><init>()V
    check-cast v1, Ljava/util/TimerTask;
    const-wide/16 v2, 0
    const-wide/16 v4, 1000
    invoke-virtual/range { v0 .. v5 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V
    return-void
.end method

.method public final getAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/ltwoo/estep/app/MyApplication;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
    if-nez v0, :L0
    const-string v0, "mAppDatabase"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    return-object v0
.end method

.method public final getIsdfuing()Z
  .registers 2
  .line 45
    iget-boolean v0, p0, Lcom/ltwoo/estep/app/MyApplication;->isdfuing:Z
    return v0
.end method

.method public final getSysTime()V
  .registers 3
  .line 138
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getSysTime(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 139
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 140
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 141
    new-instance v1, Lcom/ltwoo/estep/app/MyApplication$getSysTime$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/app/MyApplication$getSysTime$1;-><init>(Lcom/ltwoo/estep/app/MyApplication;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final initialize()V
  .registers 2
  .line 166
    sget-boolean v0, Lcom/ltwoo/estep/app/MyApplication;->isInited:Z
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 1
  .line 167
    sput-boolean v0, Lcom/ltwoo/estep/app/MyApplication;->isInited:Z
    return-void
.end method

.method public onCreate()V
  .registers 7
  .line 65
    invoke-super { p0 }, Landroid/app/Application;->onCreate()V
  .line 67
    move-object v0, p0
    check-cast v0, Landroid/app/Application;
    invoke-static { v0 }, Lcom/hjq/language/MultiLanguages;->init(Landroid/app/Application;)V
  .line 68
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    invoke-static { v1 }, Lcom/kongzue/dialogx/DialogX;->init(Landroid/content/Context;)V
  .line 82
    const-string v2, "ltwoo"
    const/4 v3, 0
    invoke-static { v3, v2 }, Lcom/socks/library/KLog;->init(ZLjava/lang/String;)V
  .line 83
    sput-object p0, Lcom/ltwoo/estep/app/MyApplication;->sDefault:Lcom/ltwoo/estep/app/MyApplication;
  .line 84
    sget-object v2, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/app/MyApplication;->getApplicationContext()Landroid/content/Context;
    move-result-object v4
    const-string v5, "getApplicationContext(...)"
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v2, v4 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->access$setContext(Lcom/ltwoo/estep/app/MyApplication$Companion;Landroid/content/Context;)V
  .line 85
    sget-object v2, Lcom/ltwoo/estep/utils/DisplayManager;->INSTANCE:Lcom/ltwoo/estep/utils/DisplayManager;
    invoke-virtual { v2, v1 }, Lcom/ltwoo/estep/utils/DisplayManager;->init(Landroid/content/Context;)V
  .line 86
    invoke-static { }, Lcom/previewlibrary/ZoomMediaLoader;->getInstance()Lcom/previewlibrary/ZoomMediaLoader;
    move-result-object v2
    new-instance v4, Lcom/ltwoo/estep/utils/PreviewImageLoader;
    invoke-direct { v4 }, Lcom/ltwoo/estep/utils/PreviewImageLoader;-><init>()V
    check-cast v4, Lcom/previewlibrary/loader/IZoomMediaLoader;
    invoke-virtual { v2, v4 }, Lcom/previewlibrary/ZoomMediaLoader;->init(Lcom/previewlibrary/loader/IZoomMediaLoader;)V
  .line 87
    invoke-static { v1 }, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;)Ljava/lang/String;
  .line 88
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v1
    invoke-virtual { v1, v0 }, Lcom/clj/fastble/BleManager;->init(Landroid/app/Application;)V
  .line 89
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 90
    invoke-virtual { v0, v3 }, Lcom/clj/fastble/BleManager;->enableLog(Z)Lcom/clj/fastble/BleManager;
    move-result-object v0
    const/4 v1, 1
    const-wide/16 v2, 2500
  .line 91
    invoke-virtual { v0, v1, v2, v3 }, Lcom/clj/fastble/BleManager;->setReConnectCount(IJ)Lcom/clj/fastble/BleManager;
    move-result-object v0
    const-wide/16 v1, 20000
  .line 92
    invoke-virtual { v0, v1, v2 }, Lcom/clj/fastble/BleManager;->setConnectOverTime(J)Lcom/clj/fastble/BleManager;
    move-result-object v0
    const/16 v1, 5000
  .line 93
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->setOperateTimeout(I)Lcom/clj/fastble/BleManager;
  .line 95
    invoke-virtual { p0 }, Lcom/ltwoo/estep/app/MyApplication;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/db/AppDatabase;
    const-string v2, "ltwoo_room_gear.db"
    invoke-static { v0, v1, v2 }, Landroidx/room/Room;->databaseBuilder(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroidx/room/RoomDatabase$Builder;
    move-result-object v0
  .line 96
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase$Builder;->allowMainThreadQueries()Landroidx/room/RoomDatabase$Builder;
    move-result-object v0
  .line 97
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase$Builder;->fallbackToDestructiveMigration()Landroidx/room/RoomDatabase$Builder;
    move-result-object v0
  .line 98
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase$Builder;->build()Landroidx/room/RoomDatabase;
    move-result-object v0
    const-string v1, "build(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Lcom/ltwoo/estep/db/AppDatabase;
  .line 95
    iput-object v0, p0, Lcom/ltwoo/estep/app/MyApplication;->mAppDatabase:Lcom/ltwoo/estep/db/AppDatabase;
  .line 100
    sget-object v0, Landroidx/lifecycle/ProcessLifecycleOwner;->Companion:Landroidx/lifecycle/ProcessLifecycleOwner$Companion;
    invoke-virtual { v0 }, Landroidx/lifecycle/ProcessLifecycleOwner$Companion;->get()Landroidx/lifecycle/LifecycleOwner;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/app/MyApplication$onCreate$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/app/MyApplication$onCreate$1;-><init>(Lcom/ltwoo/estep/app/MyApplication;)V
    check-cast v1, Landroidx/lifecycle/LifecycleObserver;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V
  .line 116
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication$onCreate$2;->INSTANCE:Lcom/ltwoo/estep/app/MyApplication$onCreate$2;
    check-cast v0, Lio/reactivex/rxjava3/functions/Consumer;
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->setErrorHandler(Lio/reactivex/rxjava3/functions/Consumer;)V
    return-void
.end method

.method public final setIsdfuing(Z)V
  .registers 2
  .line 45
    iput-boolean p1, p0, Lcom/ltwoo/estep/app/MyApplication;->isdfuing:Z
    return-void
.end method
