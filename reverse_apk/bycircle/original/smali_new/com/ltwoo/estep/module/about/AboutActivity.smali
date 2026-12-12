.class public final Lcom/ltwoo/estep/module/about/AboutActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "AboutActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActAboutBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016J\u0008\u0010\t\u001a\u00020\u0006H\u0002\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/about/AboutActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActAboutBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "initView",
    "initListener",
    "getAppVersionInfo",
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

.method public static synthetic $r8$lambda$495FWIPGaWARE7VHDFlvyENfTII(Lcom/ltwoo/estep/module/about/AboutActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/about/AboutActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/about/AboutActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ZzpQ2syfi6htuakRfpOGUkXbgq0(Lcom/ltwoo/estep/module/about/AboutActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/about/AboutActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/about/AboutActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$j_95UNgmZ3gQVSZq6kqSd63xRzY(Lcom/ltwoo/estep/module/about/AboutActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/about/AboutActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/about/AboutActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method private final getAppVersionInfo()V
  .registers 3
  .line 54
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getAppVersionInfo(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 55
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 56
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 57
    new-instance v1, Lcom/ltwoo/estep/module/about/AboutActivity$getAppVersionInfo$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/about/AboutActivity$getAppVersionInfo$1;-><init>(Lcom/ltwoo/estep/module/about/AboutActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/about/AboutActivity;Landroid/view/View;)V
  .registers 2
  .line 42
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getAppVersionInfo()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/about/AboutActivity;Landroid/view/View;)V
  .registers 2
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/about/AboutActivity;Landroid/view/View;)V
  .registers 4
  .line 47
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 48
    sget v0, Lcom/ltwoo/estep/R$string;->privacy_policy_title:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 49
    const-string/jumbo v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getTerm_2_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 46
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/about/AboutActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public initData()V
  .registers 5
  .line 27
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->include7:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->menu_about:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 28
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->tvVersion:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->app_name:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { }, Lcom/blankj/utilcode/util/AppUtils;->getAppVersionName()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, " v"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 29
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 30
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 31
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActAboutBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAboutBinding;->imageView6:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 41
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->llVersion:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/about/AboutActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/about/AboutActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/about/AboutActivity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->include7:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/about/AboutActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/about/AboutActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/about/AboutActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 45
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->llPolicy:Landroid/widget/LinearLayout;
    new-instance v1, Lcom/ltwoo/estep/module/about/AboutActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/about/AboutActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/about/AboutActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 35
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getEnvironment()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->GOOGLE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    if-ne v0, v1, :L0
  .line 36
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->llVersion:Landroid/widget/LinearLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  :L0
    return-void
.end method
