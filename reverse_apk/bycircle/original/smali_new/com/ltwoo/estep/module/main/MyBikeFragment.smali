.class public final Lcom/ltwoo/estep/module/main/MyBikeFragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "MyBikeFragment.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragMyBikeBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010!\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0015\u001a\u00020\u0016H\u0016J\u0008\u0010\u0017\u001a\u00020\u0016H\u0016J\u0008\u0010\u0018\u001a\u00020\u0016H\u0002J\u0008\u0010\u0019\u001a\u00020\u0016H\u0016J\u0008\u0010\u001a\u001a\u00020\u0016H\u0016J\u0008\u0010\u001b\u001a\u00020\u0016H\u0002J\u0008\u0010\r\u001a\u00020\u0016H\u0002J\u001a\u0010\u001c\u001a\u00020\u00022\u0006\u0010\u001d\u001a\u00020\u001e2\u0008\u0010\u001f\u001a\u0004\u0018\u00010 H\u0014J\u0008\u0010!\u001a\u00020\u0016H\u0002R\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR \u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001c\u0010\u0011\u001a\u0010\u0012\u000c\u0012\n \u0014*\u0004\u0018\u00010\u00130\u00130\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
  }
  d2 = {
    "Lcom/ltwoo/estep/module/main/MyBikeFragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragMyBikeBinding;",
    "<init>",
    "()V",
    "currentBike",
    "Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;",
    "getCurrentBike",
    "()Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;",
    "setCurrentBike",
    "(Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;)V",
    "bikeList",
    "",
    "getBikeList",
    "()Ljava/util/List;",
    "setBikeList",
    "(Ljava/util/List;)V",
    "pickMedia",
    "Landroidx/activity/result/ActivityResultLauncher;",
    "Landroidx/activity/result/PickVisualMediaRequest;",
    "kotlin.jvm.PlatformType",
    "initView",
    "",
    "initListener",
    "updateBike",
    "lazyLoad",
    "onStart",
    "delBike",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
    "openAlbum",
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

.field private bikeList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;",
      ">;"
    }
  .end annotation
.end field

.field private currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;

.field private final pickMedia:Landroidx/activity/result/ActivityResultLauncher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/activity/result/ActivityResultLauncher<",
      "Landroidx/activity/result/PickVisualMediaRequest;",
      ">;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$1bWr\u002d3SL5Vsbb8nGCis\u002dYywgDXg(Ljava/lang/Throwable;)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->pickMedia$lambda$0$1(Ljava/lang/Throwable;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$2M3liI3qkIU4TgCgln4u7MgMc3Q(Lcom/ltwoo/estep/module/main/MyBikeFragment;IIZZ)Lkotlin/Unit;
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->initListener$lambda$0(Lcom/ltwoo/estep/module/main/MyBikeFragment;IIZZ)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$5fZHXzNU5alFst5V7rBKY82hdr8(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->initListener$lambda$2(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$6\u002daWjOLcceI7ySlOsYCu2LOSkq0(Lcom/ltwoo/estep/module/main/MyBikeFragment;Lcom/ltwoo/estep/base/UploadBean;)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->pickMedia$lambda$0$0$0(Lcom/ltwoo/estep/module/main/MyBikeFragment;Lcom/ltwoo/estep/base/UploadBean;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$7WIlC3hicik9uRQjanC9J21\u002d3YI(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/main/MyBikeFragment;Ljava/io/File;)Lkotlin/Unit;
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->pickMedia$lambda$0$0(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/main/MyBikeFragment;Ljava/io/File;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$BOayws\u002dSemwByvcsj9I5eZjwLNE(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->initListener$lambda$4(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$hLMPN_oM8Z\u002dvUiBAI2Rwqr01U34(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->initListener$lambda$3(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$haFbL3Ak66nqJpsjEM6m65sPOL8(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/net/Uri;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->pickMedia$lambda$0(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/net/Uri;)V
    return-void
.end method

.method public static synthetic $r8$lambda$tseYSRbgcd2WToaPKpwGlr\u002d_eaQ(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->initListener$lambda$1(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 3
  .line 41
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
  .line 44
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
    iput-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->bikeList:Ljava/util/List;
  .line 47
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
    invoke-virtual { p0, v0, v1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    const-string v1, "registerForActivityResult(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->pickMedia:Landroidx/activity/result/ActivityResultLauncher;
    return-void
.end method

.method public final static synthetic access$delBike(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
  .registers 1
  .line 41
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->delBike()V
    return-void
.end method

.method public final static synthetic access$getBikeList(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
  .registers 1
  .line 41
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBikeList()V
    return-void
.end method

.method public final static synthetic access$updateBike(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
  .registers 1
  .line 41
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->updateBike()V
    return-void
.end method

.method private final delBike()V
  .registers 5
  .line 222
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 223
    new-array v1, v1, [Lkotlin/Pair;
    iget-object v2, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget v2, v2, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->id:I
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "id"
    invoke-static { v3, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
  .line 222
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->deleteBicycleTag(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 225
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 226
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 227
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/main/MyBikeFragment$delBike$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$delBike$1;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/content/Context;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final getBikeList()V
  .registers 4
  .line 250
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->listBicycleTag(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 251
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 252
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 253
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/content/Context;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/main/MyBikeFragment;IIZZ)Lkotlin/Unit;
  .registers 5
    const/4 p3, -1
    if-eq p1, p3, :L0
  .line 78
    iget-object p1, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->bikeList:Ljava/util/List;
    invoke-interface { p1, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
  .line 79
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->tvBikeName:Landroid/widget/TextView;
    iget-object p2, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object p2, p2, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->name:Ljava/lang/String;
    check-cast p2, Ljava/lang/CharSequence;
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 80
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 81
    iget-object p2, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object p2, p2, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->bicycleImg:Ljava/lang/String;
    const-string p3, "bicycleImg"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 85
    new-instance p2, Lcom/bumptech/glide/load/resource/bitmap/RoundedCorners;
    const/high16 p3, 16800
    invoke-static { p3 }, Lcom/blankj/utilcode/util/ConvertUtils;->dp2px(F)I
    move-result p3
    invoke-direct { p2, p3 }, Lcom/bumptech/glide/load/resource/bitmap/RoundedCorners;-><init>(I)V
    check-cast p2, Lcom/bumptech/glide/load/Transformation;
  .line 84
    invoke-static { p2 }, Lcom/bumptech/glide/request/RequestOptions;->bitmapTransform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/RequestOptions;
    move-result-object p2
    check-cast p2, Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 82
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 88
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivBike:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  :L0
  .line 90
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
  .registers 4
  .line 93
    new-instance p1, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 94
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, v0, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->name:Ljava/lang/String;
    const-string/jumbo v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 95
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget v0, v0, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->id:I
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "bicycleId"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 92
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
  .registers 4
  .line 101
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 102
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 103
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$3$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$3$1;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 121
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
  .registers 4
  .line 127
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 128
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 129
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_input:I
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 151
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/view/View;)V
  .registers 2
  .line 155
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->openAlbum()V
    return-void
.end method

.method private final openAlbum()V
  .registers 3
  .line 308
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->pickMedia:Landroidx/activity/result/ActivityResultLauncher;
    sget-object v1, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$ImageOnly;->INSTANCE:Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$ImageOnly;
    check-cast v1, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;
    invoke-static { v1 }, Landroidx/activity/result/PickVisualMediaRequestKt;->PickVisualMediaRequest(Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;)Landroidx/activity/result/PickVisualMediaRequest;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    return-void
.end method

.method private final static pickMedia$lambda$0(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/net/Uri;)V
  .registers 6
    if-eqz p1, :L0
  .line 50
    new-instance v0, Lkotlin/jvm/internal/Ref$ObjectRef;
    invoke-direct { v0 }, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V
    sget-object v1, Lcom/ltwoo/estep/utils/UriToFileConverter;->INSTANCE:Lcom/ltwoo/estep/utils/UriToFileConverter;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->requireContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "requireContext(...)"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, v2, p1 }, Lcom/ltwoo/estep/utils/UriToFileConverter;->uriToFile(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/File;
    move-result-object p1
    iput-object p1, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
  .line 51
    iget-object p1, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast p1, Ljava/io/File;
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda6;
    invoke-direct { v1, v0, p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda6;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
    new-instance p0, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda7;
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda7;-><init>()V
    invoke-static { p1, v1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->compressImage(Ljava/io/File;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    return-void
  :L0
  .line 68
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->cancel:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    return-void
.end method

.method private final static pickMedia$lambda$0$0(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/ltwoo/estep/module/main/MyBikeFragment;Ljava/io/File;)Lkotlin/Unit;
  .registers 5
    const-string v0, "compressFile"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 52
    iput-object p2, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
  .line 53
    sget-object p2, Lcom/ltwoo/estep/utils/UploadUtils;->INSTANCE:Lcom/ltwoo/estep/utils/UploadUtils;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "requireContext(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast p0, Ljava/io/File;
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda8;
    invoke-direct { v1, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda8;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
    const-string p1, "7"
    invoke-virtual { p2, v0, p0, p1, v1 }, Lcom/ltwoo/estep/utils/UploadUtils;->uploadFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
  .line 62
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static pickMedia$lambda$0$0$0(Lcom/ltwoo/estep/module/main/MyBikeFragment;Lcom/ltwoo/estep/base/UploadBean;)Lkotlin/Unit;
  .registers 5
    const-string v0, "result"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 54
    iget v0, p1, Lcom/ltwoo/estep/base/UploadBean;->code:I
    const/16 v1, 200
    const-string v2, "getString(...)"
    if-ne v0, v1, :L0
  .line 55
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/Fragment;
    sget v1, Lcom/ltwoo/estep/R$string;->save_success:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  .line 56
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object p1, p1, Lcom/ltwoo/estep/base/UploadBean;->data:Lcom/ltwoo/estep/base/UploadBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/base/UploadBean$DataBean;->picUrl:Ljava/lang/String;
    iput-object p1, v0, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->bicycleImg:Ljava/lang/String;
  .line 57
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->updateBike()V
    goto :L1
  :L0
  .line 59
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->fail:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getString(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  :L1
  .line 61
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static pickMedia$lambda$0$1(Ljava/lang/Throwable;)Lkotlin/Unit;
  .registers 3
    const-string v0, "e"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 63
    invoke-virtual { p0 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object p0
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v1, "\u56fe\u7247\u538b\u7f29\u5931\u8d25\uff1a"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string v0, "MyInfoActivity"
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 64
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final updateBike()V
  .registers 5
  .line 187
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 3
  .line 188
    new-array v1, v1, [Lkotlin/Pair;
    iget-object v2, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget v2, v2, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->id:I
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "id"
    invoke-static { v3, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
  .line 189
    iget-object v2, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->name:Ljava/lang/String;
    const-string v3, "name"
    invoke-static { v3, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 1
    aput-object v2, v1, v3
  .line 190
    iget-object v2, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->bicycleImg:Ljava/lang/String;
    const-string v3, "bicycleImg"
    invoke-static { v3, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 2
    aput-object v2, v1, v3
  .line 187
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->updateBicycleTag(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 192
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 193
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 194
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/main/MyBikeFragment$updateBike$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$updateBike$1;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/content/Context;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final getBikeList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 44
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->bikeList:Ljava/util/List;
    return-object v0
.end method

.method public final getCurrentBike()Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
  .registers 2
  .line 43
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    return-object v0
.end method

.method public initListener()V
  .registers 5
  .line 76
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    const-string v1, "tabLayout"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
    const/4 v2, 1
    const/4 v3, 0
    invoke-static { v0, v3, v1, v2, v3 }, Lcom/angcyo/tablayout/DslTabLayout;->observeIndexChange$default(Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V
  .line 91
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivBike:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 99
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivDel:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 124
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivEdit:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 154
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivMore:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
    return-void
.end method

.method public lazyLoad()V
  .registers 1
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 41
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 303
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public onStart()V
  .registers 1
  .line 217
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->onStart()V
  .line 218
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBikeList()V
    return-void
.end method

.method public final setBikeList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 44
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->bikeList:Ljava/util/List;
    return-void
.end method

.method public final setCurrentBike(Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;)V
  .registers 2
  .line 43
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment;->currentBike:Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    return-void
.end method
