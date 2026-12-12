.class public final Lcom/ltwoo/estep/module/main/WebViewActivity$initView$1;
.super Landroid/webkit/WebViewClient;
.source "WebViewActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/main/WebViewActivity;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016J&\u0010\u0008\u001a\u00020\t2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016J\u001c\u0010\u000e\u001a\u00020\t2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016\u00a8\u0006\u000f"
  }
  d2 = {
    "com/ltwoo/estep/module/main/WebViewActivity$initView$1",
    "Landroid/webkit/WebViewClient;",
    "shouldOverrideUrlLoading",
    "",
    "view",
    "Landroid/webkit/WebView;",
    "request",
    "Landroid/webkit/WebResourceRequest;",
    "onPageStarted",
    "",
    "url",
    "",
    "favicon",
    "Landroid/graphics/Bitmap;",
    "onPageFinished",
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

.field final synthetic $dialog:Landroid/app/Dialog;

.field final synthetic this$0:Lcom/ltwoo/estep/module/main/WebViewActivity;

.method constructor <init>(Landroid/app/Dialog;Lcom/ltwoo/estep/module/main/WebViewActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/WebViewActivity$initView$1;->$dialog:Landroid/app/Dialog;
    iput-object p2, p0, Lcom/ltwoo/estep/module/main/WebViewActivity$initView$1;->this$0:Lcom/ltwoo/estep/module/main/WebViewActivity;
  .line 40
    invoke-direct { p0 }, Landroid/webkit/WebViewClient;-><init>()V
    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
  .registers 3
  .line 55
    invoke-super { p0, p1, p2 }, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
  .line 56
    iget-object p1, p0, Lcom/ltwoo/estep/module/main/WebViewActivity$initView$1;->$dialog:Landroid/app/Dialog;
    iget-object p2, p0, Lcom/ltwoo/estep/module/main/WebViewActivity$initView$1;->this$0:Lcom/ltwoo/estep/module/main/WebViewActivity;
    check-cast p2, Landroid/content/Context;
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/utils/DialogUtils;->cancelDialogForLoading(Landroid/app/Dialog;Landroid/content/Context;)V
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
  .registers 4
  .line 50
    invoke-super { p0, p1, p2, p3 }, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
  .registers 3
    if-eqz p1, :L2
    if-eqz p2, :L0
  .line 45
    invoke-interface { p2 }, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;
    move-result-object p2
    goto :L1
  :L0
    const/4 p2, 0
  :L1
    invoke-static { p2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
  :L2
    const/4 p1, 1
    return p1
.end method
