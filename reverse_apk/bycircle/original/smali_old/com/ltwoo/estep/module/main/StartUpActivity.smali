.class public final Lcom/ltwoo/estep/module/main/StartUpActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "StartUpActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActStartUpBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0007\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016J\u0008\u0010\t\u001a\u00020\u0008H\u0002J\u0008\u0010\n\u001a\u00020\u0008H\u0002J\u0008\u0010\u000b\u001a\u00020\u0008H\u0016J\u0006\u0010\u000c\u001a\u00020\u0008J\u0006\u0010\r\u001a\u00020\u0008J\u0008\u0010\u000e\u001a\u00020\u0008H\u0016R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/main/StartUpActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActStartUpBinding;",
    "<init>",
    "()V",
    "timer",
    "Landroid/os/CountDownTimer;",
    "initData",
    "",
    "showTermDialog",
    "agreeTerm",
    "initView",
    "timerCancel",
    "timerStart",
    "initListener",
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

.field private timer:Landroid/os/CountDownTimer;

.method public constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$agreeTerm(Lcom/ltwoo/estep/module/main/StartUpActivity;)V
  .registers 1
  .line 21
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->agreeTerm()V
    return-void
.end method

.method private final agreeTerm()V
  .registers 4
  .line 107
    const-string v0, "term"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "read_term"
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 108
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->timerStart()V
    return-void
.end method

.method private final showTermDialog()V
  .registers 4
  .line 54
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 55
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_term_msg:I
    new-instance v2, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;-><init>(Lcom/ltwoo/estep/module/main/StartUpActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
    const/4 v1, 0
  .line 103
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCancelable(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 104
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public initData()V
  .registers 4
  .line 26
    new-instance v0, Lcom/ltwoo/estep/module/main/StartUpActivity$initData$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/main/StartUpActivity$initData$1;-><init>(Lcom/ltwoo/estep/module/main/StartUpActivity;)V
    check-cast v0, Landroid/os/CountDownTimer;
    iput-object v0, p0, Lcom/ltwoo/estep/module/main/StartUpActivity;->timer:Landroid/os/CountDownTimer;
  .line 46
    const-string v0, "term"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "read_term"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L0
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->timerStart()V
    goto :L1
  :L0
  .line 49
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->showTermDialog()V
  :L1
    return-void
.end method

.method public initListener()V
  .registers 1
    return-void
.end method

.method public initView()V
  .registers 3
  .line 112
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 113
    sget v1, Lcom/ltwoo/estep/R$drawable;->startup_bg:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
    const/4 v1, 1
  .line 114
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 115
    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 116
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActStartUpBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActStartUpBinding;->ivBg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public final timerCancel()V
  .registers 2
  .line 123
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/StartUpActivity;->timer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
  :L0
    return-void
.end method

.method public final timerStart()V
  .registers 2
  .line 131
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/StartUpActivity;->timer:Landroid/os/CountDownTimer;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;
    return-void
.end method
