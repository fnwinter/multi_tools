.class public final Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "TroubleshootingActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u000cB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0010\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\tH\u0002J\u0008\u0010\n\u001a\u00020\u0006H\u0016J\u0008\u0010\u000b\u001a\u00020\u0006H\u0016\u00a8\u0006\r"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "getList",
    "keyword",
    "",
    "initView",
    "initListener",
    "FaqAdapter",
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

.method public static synthetic $r8$lambda$GxGG7gxXXh4fwEBADFJR1avW6Ng(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Uv5tQx_\u002dv7pjbVeH2MCLjdsbgAs(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;)Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
  .registers 1
  .line 25
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
    return-object p0
.end method

.method private final getList(Ljava/lang/String;)V
  .registers 5
  .line 33
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "keyword"
    invoke-static { v2, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 0
    aput-object p1, v1, v2
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/api/ApiService;->faqSearch(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 34
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 35
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 36
    new-instance v0, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$getList$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$getList$1;-><init>(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;Landroid/view/View;)V
  .registers 2
  .line 89
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->etContent:Landroid/widget/EditText;
    invoke-virtual { p1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->getList(Ljava/lang/String;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;Landroid/view/View;)V
  .registers 2
  .line 92
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 4
  .line 28
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string/jumbo v2, "title"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 29
    const-string v0, ""
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->getList(Ljava/lang/String;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 88
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->tvSearch:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 91
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
    return-void
.end method
