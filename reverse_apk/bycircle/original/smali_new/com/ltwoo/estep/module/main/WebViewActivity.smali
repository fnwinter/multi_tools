.class public final Lcom/ltwoo/estep/module/main/WebViewActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "WebViewActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActWebviewBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0017J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016\u00a8\u0006\t"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/main/WebViewActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActWebviewBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "initView",
    "initListener",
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

.method public static synthetic $r8$lambda$EE_kgwUgSeXG_K9XEwMLxx0jl4g(Lcom/ltwoo/estep/module/main/WebViewActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/main/WebViewActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/main/WebViewActivity;Landroid/view/View;)V
  .registers 2
  .line 62
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 4
  .line 15
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string/jumbo v2, "title"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 16
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 62
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/main/WebViewActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/main/WebViewActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 4
  .line 21
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    invoke-static { v0 }, Lcom/hjq/language/MultiLanguages;->updateAppLanguage(Landroid/content/Context;)V
  .line 22
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;->mWebview:Landroid/webkit/WebView;
    invoke-virtual { v0 }, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;
    move-result-object v0
    const-string v1, "getSettings(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v1, 1
  .line 23
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V
  .line 24
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V
  .line 25
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V
  .line 26
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V
  .line 27
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V
    const/4 v2, 2
  .line 28
    invoke-virtual { v0, v2 }, Landroid/webkit/WebSettings;->setCacheMode(I)V
  .line 31
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setSupportZoom(Z)V
  .line 33
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V
  .line 34
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V
  .line 36
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;->mWebview:Landroid/webkit/WebView;
    const/16 v1, 100
    invoke-virtual { v0, v1 }, Landroid/webkit/WebView;->setInitialScale(I)V
  .line 37
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;->mWebview:Landroid/webkit/WebView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string/jumbo v2, "url"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :L0
    const-string v1, ""
  :L0
    invoke-virtual { v0, v1 }, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
  .line 38
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActWebviewBinding;->mWebview:Landroid/webkit/WebView;
    new-instance v1, Landroid/webkit/WebChromeClient;
    invoke-direct { v1 }, Landroid/webkit/WebChromeClient;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V
  .line 39
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/DialogUtils;->showDialogForLoading(Landroid/app/Activity;)Landroid/app/Dialog;
    move-result-object v0
  .line 40
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActWebviewBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActWebviewBinding;->mWebview:Landroid/webkit/WebView;
    new-instance v2, Lcom/ltwoo/estep/module/main/WebViewActivity$initView$1;
    invoke-direct { v2, v0, p0 }, Lcom/ltwoo/estep/module/main/WebViewActivity$initView$1;-><init>(Landroid/app/Dialog;Lcom/ltwoo/estep/module/main/WebViewActivity;)V
    check-cast v2, Landroid/webkit/WebViewClient;
    invoke-virtual { v1, v2 }, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V
    return-void
.end method
