.class public final Lcom/ltwoo/estep/module/official_website/WebviewFragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "WebviewFragment.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragWebviewBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0017J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u001a\u0010\u0008\u001a\u00020\u00022\u0006\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0014J\u0008\u0010\r\u001a\u00020\u0006H\u0016\u00a8\u0006\u000e"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/official_website/WebviewFragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragWebviewBinding;",
    "<init>",
    "()V",
    "initView",
    "",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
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

.method public constructor <init>()V
  .registers 1
  .line 17
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    return-void
.end method

.method public initListener()V
  .registers 1
    return-void
.end method

.method public initView()V
  .registers 5
  .line 22
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/official_website/WebviewFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragWebviewBinding;->wvHome:Landroid/webkit/WebView;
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
    const/4 v1, -1
  .line 28
    invoke-virtual { v0, v1 }, Landroid/webkit/WebSettings;->setCacheMode(I)V
  .line 29
    const-string v0, "language"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v1
    const-string v2, "SP_LANGUAGE"
    invoke-virtual { v0, v2, v1 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "https://www.ltwoo.com/"
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v2
    const/16 v3, 3886
    if-eq v2, v3, :L0
    goto :L1
  :L0
    const-string/jumbo v2, "zh"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 31
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/official_website/WebviewFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragWebviewBinding;->wvHome:Landroid/webkit/WebView;
    invoke-virtual { v0, v1 }, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    goto :L2
  :L1
  .line 34
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/official_website/WebviewFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragWebviewBinding;->wvHome:Landroid/webkit/WebView;
    invoke-virtual { v0, v1 }, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
  :L2
  .line 37
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/official_website/WebviewFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragWebviewBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragWebviewBinding;->wvHome:Landroid/webkit/WebView;
    new-instance v1, Landroid/webkit/WebChromeClient;
    invoke-direct { v1 }, Landroid/webkit/WebChromeClient;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V
  .line 38
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/official_website/WebviewFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/DialogUtils;->showDialogForLoading(Landroid/app/Activity;)Landroid/app/Dialog;
    move-result-object v0
  .line 39
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/official_website/WebviewFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Lcom/ltwoo/estep/databinding/FragWebviewBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragWebviewBinding;->wvHome:Landroid/webkit/WebView;
    new-instance v2, Lcom/ltwoo/estep/module/official_website/WebviewFragment$initView$1;
    invoke-direct { v2, v0, p0 }, Lcom/ltwoo/estep/module/official_website/WebviewFragment$initView$1;-><init>(Landroid/app/Dialog;Lcom/ltwoo/estep/module/official_website/WebviewFragment;)V
    check-cast v2, Landroid/webkit/WebViewClient;
    invoke-virtual { v1, v2 }, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V
    return-void
.end method

.method public lazyLoad()V
  .registers 1
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 17
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/official_website/WebviewFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragWebviewBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragWebviewBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 71
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragWebviewBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragWebviewBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method
