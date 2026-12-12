.class public final Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;
.super Lcom/king/zxing/BarcodeCameraScanActivity;
.source "QRCodeScanActivity.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0004\u001a\u00020\u00052\u000e\u0010\u0006\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00080\u0007H\u0016J\u0008\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u000b\u001a\u00020\u00052\u000e\u0010\u000c\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00080\rH\u0016J\u0012\u0010\u000e\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0008\u0018\u00010\u000fH\u0016J\u0012\u0010\u0010\u001a\u00020\u00052\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0014J\u0008\u0010\u0013\u001a\u00020\u0005H\u0002\u00a8\u0006\u0014"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;",
    "Lcom/king/zxing/BarcodeCameraScanActivity;",
    "<init>",
    "()V",
    "initCameraScan",
    "",
    "cameraScan",
    "Lcom/king/camera/scan/CameraScan;",
    "Lcom/google/zxing/Result;",
    "getLayoutId",
    "",
    "onScanResultCallback",
    "result",
    "Lcom/king/camera/scan/AnalyzeResult;",
    "createAnalyzer",
    "Lcom/king/camera/scan/analyze/Analyzer;",
    "onCreate",
    "savedInstanceState",
    "Landroid/os/Bundle;",
    "initView",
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

.method public static synthetic $r8$lambda$NJMqyOlPItNdwBU8K4DpC8F23r8(Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->initView$lambda$0(Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ZFTvhyY6M\u002dijPEAYoHQfWsDOrs4(Landroid/widget/EditText;Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->initView$lambda$1(Landroid/widget/EditText;Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Lcom/king/zxing/BarcodeCameraScanActivity;-><init>()V
    return-void
.end method

.method private final initView()V
  .registers 6
  .line 61
    sget v0, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 62
    sget v1, Lcom/ltwoo/estep/R$id;->et_input_num:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/EditText;
  .line 63
    sget v2, Lcom/ltwoo/estep/R$id;->tv_title:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
  .line 64
    sget v3, Lcom/ltwoo/estep/R$id;->iv_back:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/ImageView;
  .line 66
    const-string/jumbo v4, "\u626b\u63cf\u4e8c\u7ef4\u7801"
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v2, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 67
    new-instance v2, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity$$ExternalSyntheticLambda0;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;)V
    invoke-virtual { v3, v2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 70
    new-instance v2, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity$$ExternalSyntheticLambda1;
    invoke-direct { v2, v1, p0 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity$$ExternalSyntheticLambda1;-><init>(Landroid/widget/EditText;Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;)V
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method private final static initView$lambda$0(Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;Landroid/view/View;)V
  .registers 2
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->finish()V
    return-void
.end method

.method private final static initView$lambda$1(Landroid/widget/EditText;Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;Landroid/view/View;)V
  .registers 5
  .line 71
    invoke-virtual { p0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p2
    const-string v0, ""
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :L0
  .line 74
    new-instance p2, Landroid/content/Intent;
    move-object v0, p1
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;
    invoke-direct { p2, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 75
    invoke-virtual { p0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    const-string v0, "result"
    invoke-virtual { p2, v0, p0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p0
  .line 73
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->startActivity(Landroid/content/Intent;)V
  .line 76
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->finish()V
  :L0
    return-void
.end method

.method public createAnalyzer()Lcom/king/camera/scan/analyze/Analyzer;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/king/camera/scan/analyze/Analyzer<",
      "Lcom/google/zxing/Result;",
      ">;"
    }
  .end annotation
  .registers 5
  .line 45
    new-instance v0, Lcom/king/zxing/DecodeConfig;
    invoke-direct { v0 }, Lcom/king/zxing/DecodeConfig;-><init>()V
  .line 46
    sget-object v1, Lcom/king/zxing/DecodeFormatManager;->ALL_HINTS:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Lcom/king/zxing/DecodeConfig;->setHints(Ljava/util/Map;)Lcom/king/zxing/DecodeConfig;
    move-result-object v1
    const/4 v2, 0
  .line 47
    invoke-virtual { v1, v2 }, Lcom/king/zxing/DecodeConfig;->setFullAreaScan(Z)Lcom/king/zxing/DecodeConfig;
    move-result-object v1
    const v3, 1061997773
  .line 48
    invoke-virtual { v1, v3 }, Lcom/king/zxing/DecodeConfig;->setAreaRectRatio(F)Lcom/king/zxing/DecodeConfig;
    move-result-object v1
  .line 49
    invoke-virtual { v1, v2 }, Lcom/king/zxing/DecodeConfig;->setAreaRectVerticalOffset(I)Lcom/king/zxing/DecodeConfig;
    move-result-object v1
  .line 50
    invoke-virtual { v1, v2 }, Lcom/king/zxing/DecodeConfig;->setAreaRectHorizontalOffset(I)Lcom/king/zxing/DecodeConfig;
  .line 52
    new-instance v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;
    invoke-direct { v1, v0 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;-><init>(Lcom/king/zxing/DecodeConfig;)V
    check-cast v1, Lcom/king/camera/scan/analyze/Analyzer;
    return-object v1
.end method

.method public getLayoutId()I
  .registers 2
  .line 31
    sget v0, Lcom/ltwoo/estep/R$layout;->act_qrcode_scan:I
    return v0
.end method

.method public initCameraScan(Lcom/king/camera/scan/CameraScan;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/king/camera/scan/CameraScan<",
      "Lcom/google/zxing/Result;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "cameraScan"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 26
    invoke-super { p0, p1 }, Lcom/king/zxing/BarcodeCameraScanActivity;->initCameraScan(Lcom/king/camera/scan/CameraScan;)V
    const/4 v0, 1
  .line 27
    invoke-virtual { p1, v0 }, Lcom/king/camera/scan/CameraScan;->setPlayBeep(Z)Lcom/king/camera/scan/CameraScan;
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 2
  .line 56
    invoke-super { p0, p1 }, Lcom/king/zxing/BarcodeCameraScanActivity;->onCreate(Landroid/os/Bundle;)V
  .line 57
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->initView()V
    return-void
.end method

.method public onScanResultCallback(Lcom/king/camera/scan/AnalyzeResult;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/king/camera/scan/AnalyzeResult<",
      "Lcom/google/zxing/Result;",
      ">;)V"
    }
  .end annotation
  .registers 6
    const-string v0, "result"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 37
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->getCameraScan()Lcom/king/camera/scan/CameraScan;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Lcom/king/camera/scan/CameraScan;->setAnalyzeImage(Z)Lcom/king/camera/scan/CameraScan;
  .line 39
    new-instance v1, Landroid/content/Intent;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    const-class v3, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;
    invoke-direct { v1, v2, v3 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 40
    invoke-virtual { p1 }, Lcom/king/camera/scan/AnalyzeResult;->getResult()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/zxing/Result;
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, v0, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 39
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->startActivity(Landroid/content/Intent;)V
  .line 41
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;->finish()V
    return-void
.end method
