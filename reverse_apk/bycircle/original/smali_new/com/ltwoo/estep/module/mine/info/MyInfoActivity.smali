.class public final Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "MyInfoActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActMyInfoBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001!B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0011\u001a\u00020\u0012H\u0016J\u0010\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016H\u0016J\u0008\u0010\u0017\u001a\u00020\u0012H\u0016J\u0006\u0010\u0018\u001a\u00020\u0012J\u0006\u0010\u0019\u001a\u00020\u0012J\u0008\u0010\u001a\u001a\u00020\u0012H\u0016J\u0008\u0010\u001b\u001a\u00020\u0012H\u0002J\u001e\u0010\u001c\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u001e2\u000c\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\u00080 H\u0016R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\t\u001a\u00060\nR\u00020\u0000X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082.\u00a2\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0010\u0012\u000c\u0012\n \u0010*\u0004\u0018\u00010\u000f0\u000f0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActMyInfoBinding;",
    "<init>",
    "()V",
    "avatarFile",
    "Ljava/io/File;",
    "headImg",
    "",
    "mAdapter",
    "Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;",
    "mManager",
    "Landroid/view/inputmethod/InputMethodManager;",
    "pickMedia",
    "Landroidx/activity/result/ActivityResultLauncher;",
    "Landroidx/activity/result/PickVisualMediaRequest;",
    "kotlin.jvm.PlatformType",
    "initData",
    "",
    "onTouchEvent",
    "",
    "event",
    "Landroid/view/MotionEvent;",
    "initView",
    "getInfo",
    "saveInfo",
    "initListener",
    "openAlbum",
    "onPermissionsGranted",
    "requestCode",
    "",
    "perms",
    "",
    "ProfileAdapter",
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

.field private avatarFile:Ljava/io/File;

.field private headImg:Ljava/lang/String;

.field private mAdapter:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;

.field private mManager:Landroid/view/inputmethod/InputMethodManager;

.field private final pickMedia:Landroidx/activity/result/ActivityResultLauncher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/activity/result/ActivityResultLauncher<",
      "Landroidx/activity/result/PickVisualMediaRequest;",
      ">;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$84vJgv34qE5haYFt2PFiYGM1HfQ(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Lcom/ltwoo/estep/base/UploadBean;)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->pickMedia$lambda$0$0$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Lcom/ltwoo/estep/base/UploadBean;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$LiY\u002dIG89a1YSfeTXdTcjsrgV3MU(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/io/File;)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->pickMedia$lambda$0$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/io/File;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$T9Lis\u002dLgNTROwaL81EJ0\u002dpalivI(Ljava/lang/Throwable;)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->pickMedia$lambda$0$1(Ljava/lang/Throwable;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$Zc8A9WmNRK5e6bvIcENH_LfTKVw(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$fYIIjvU6tgSV_Y8Lpiik8rLFpi4(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$hIgZAgLg0A8CvUtrj3sYMzqH4CQ(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$hdwYwAUrsjRZRMPjBPTm0E7Dynw(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/net/Uri;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->pickMedia$lambda$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/net/Uri;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 3
  .line 43
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 47
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->headImg:Ljava/lang/String;
  .line 64
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda6;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda6;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    invoke-virtual { p0, v0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    const-string v1, "registerForActivityResult(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->pickMedia:Landroidx/activity/result/ActivityResultLauncher;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
  .registers 1
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    return-object p0
.end method

.method public final static synthetic access$getHeadImg$p(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Ljava/lang/String;
  .registers 1
  .line 43
    iget-object p0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->headImg:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getMAdapter$p(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
  .registers 1
  .line 43
    iget-object p0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->mAdapter:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
    return-object p0
.end method

.method public final static synthetic access$setHeadImg$p(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 43
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->headImg:Ljava/lang/String;
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/view/View;)V
  .registers 2
  .line 260
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/view/View;)V
  .registers 2
  .line 263
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->saveInfo()V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/view/View;)V
  .registers 2
  .line 267
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->openAlbum()V
    return-void
.end method

.method private final openAlbum()V
  .registers 3
  .line 344
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->pickMedia:Landroidx/activity/result/ActivityResultLauncher;
    sget-object v1, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$ImageOnly;->INSTANCE:Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$ImageOnly;
    check-cast v1, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;
    invoke-static { v1 }, Landroidx/activity/result/PickVisualMediaRequestKt;->PickVisualMediaRequest(Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;)Landroidx/activity/result/PickVisualMediaRequest;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    return-void
.end method

.method private final static pickMedia$lambda$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Landroid/net/Uri;)V
  .registers 4
    if-eqz p1, :L0
  .line 67
    sget-object v0, Lcom/ltwoo/estep/utils/UriToFileConverter;->INSTANCE:Lcom/ltwoo/estep/utils/UriToFileConverter;
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    invoke-virtual { v0, v1, p1 }, Lcom/ltwoo/estep/utils/UriToFileConverter;->uriToFile(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/File;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->avatarFile:Ljava/io/File;
  .line 68
    new-instance v0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda4;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    new-instance p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda5;
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda5;-><init>()V
    invoke-static { p1, v0, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->compressImage(Ljava/io/File;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    return-void
  :L0
  .line 87
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->cancel:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method private final static pickMedia$lambda$0$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/io/File;)Lkotlin/Unit;
  .registers 5
    const-string v0, "compressFile"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 69
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->avatarFile:Ljava/io/File;
  .line 70
    sget-object p1, Lcom/ltwoo/estep/utils/UploadUtils;->INSTANCE:Lcom/ltwoo/estep/utils/UploadUtils;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->avatarFile:Ljava/io/File;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    new-instance v2, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda0;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    const-string p0, "1"
    invoke-virtual { p1, v0, v1, p0, v2 }, Lcom/ltwoo/estep/utils/UploadUtils;->uploadFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
  .line 81
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static pickMedia$lambda$0$0$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Lcom/ltwoo/estep/base/UploadBean;)Lkotlin/Unit;
  .registers 5
    const-string v0, "result"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 71
    iget v0, p1, Lcom/ltwoo/estep/base/UploadBean;->code:I
    const/16 v1, 200
    const-string v2, "getString(...)"
    if-ne v0, v1, :L0
  .line 72
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->bike_head_img_upload_success:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 73
    iget-object p1, p1, Lcom/ltwoo/estep/base/UploadBean;->data:Lcom/ltwoo/estep/base/UploadBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/base/UploadBean$DataBean;->picUrl:Ljava/lang/String;
    const-string v0, "picUrl"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->headImg:Ljava/lang/String;
  .line 74
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 75
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->headImg:Ljava/lang/String;
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 76
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->ivHead:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto :L1
  :L0
  .line 78
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->fail:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L1
  .line 80
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static pickMedia$lambda$0$1(Ljava/lang/Throwable;)Lkotlin/Unit;
  .registers 3
    const-string v0, "e"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 82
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
  .line 83
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method public final getInfo()V
  .registers 3
  .line 184
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getUserInfo(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 185
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 186
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 187
    new-instance v1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$getInfo$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$getInfo$1;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public initData()V
  .registers 6
  .line 92
    const-string v0, "input_method"
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->mManager:Landroid/view/inputmethod/InputMethodManager;
  .line 94
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->menu_my_info:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 96
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->rvProfile:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 97
    new-instance v0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
    const/4 v1, 1
  .line 99
    new-array v2, v1, [Lcom/ltwoo/estep/module/mine/MenuBean;
    new-instance v3, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v4, Lcom/ltwoo/estep/R$string;->sex:I
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    invoke-direct { v3, v4, v1 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(Ljava/lang/String;I)V
    const/4 v1, 0
    aput-object v3, v2, v1
  .line 98
    invoke-static { v2 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object v1
    check-cast v1, Ljava/util/List;
  .line 97
    invoke-direct { v0, p0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/util/List;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->mAdapter:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
  .line 102
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->rvProfile:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->mAdapter:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
    if-nez v1, :L0
    const-string v1, "mAdapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 259
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 262
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->tvSave:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 266
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->ivHead:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
  .line 180
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getInfo()V
    return-void
.end method

.method public onPermissionsGranted(ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string p1, "perms"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 347
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->openAlbum()V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 5
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 105
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-nez v0, :L1
  .line 106
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getCurrentFocus()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getCurrentFocus()Landroid/view/View;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v0
    if-eqz v0, :L1
  .line 107
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->mManager:Landroid/view/inputmethod/InputMethodManager;
    if-nez v0, :L0
    const-string v0, "mManager"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
  .line 108
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getCurrentFocus()Landroid/view/View;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v1 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v1
    const/4 v2, 2
  .line 107
    invoke-virtual { v0, v1, v2 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
  :L1
  .line 113
    invoke-super { p0, p1 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public final saveInfo()V
  .registers 7
  .line 220
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 221
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->etNickname:Lcom/ltwoo/estep/utils/ContainsEmojiEditText;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
  .line 222
    const-string v2, ""
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  .line 223
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->nickname_not_null:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 226
    move-object v2, v0
    check-cast v2, Ljava/util/Map;
    const-string v3, "nickName"
    invoke-interface { v2, v3, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 227
    const-string/jumbo v3, "userImg"
    iget-object v4, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->headImg:Ljava/lang/String;
    invoke-interface { v2, v3, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 228
    iget-object v3, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->mAdapter:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
    if-nez v3, :L1
    const-string v3, "mAdapter"
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v3, 0
  :L1
    invoke-virtual { v3 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->getItems()Ljava/util/List;
    move-result-object v3
    const/4 v4, 0
    invoke-interface { v3, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/module/mine/MenuBean;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getValue()Ljava/lang/String;
    move-result-object v3
  .line 229
    sget v4, Lcom/ltwoo/estep/R$string;->man:I
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    const-string v5, "sex"
    if-eqz v4, :L2
    const-string v3, "1"
    invoke-interface { v2, v5, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L4
  :L2
  .line 230
    sget v4, Lcom/ltwoo/estep/R$string;->woman:I
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L3
    const-string v3, "2"
    invoke-interface { v2, v5, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L4
  :L3
  .line 231
    sget v4, Lcom/ltwoo/estep/R$string;->secrecy:I
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L4
    const-string v3, "3"
    invoke-interface { v2, v5, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
  .line 233
    sget-object v2, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v2
    invoke-interface { v2, v0 }, Lcom/ltwoo/estep/api/ApiService;->updateUserInfo(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 234
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 235
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 236
    new-instance v2, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$saveInfo$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$saveInfo$1;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/lang/String;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method
