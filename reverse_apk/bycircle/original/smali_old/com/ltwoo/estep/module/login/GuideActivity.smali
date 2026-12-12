.class public final Lcom/ltwoo/estep/module/login/GuideActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "GuideActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActGuideBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016J\u0008\u0010\t\u001a\u00020\u0006H\u0014\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/login/GuideActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActGuideBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "initView",
    "initListener",
    "onDestroy",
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

.method public static synthetic $r8$lambda$mU5P9Uxh0\u002dc3l08TgdN_9ra7bSU(Lcom/ltwoo/estep/module/login/GuideActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/GuideActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/login/GuideActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$oNxZ64tiYgKGrlwGvIAclodj4vc(Lcom/ltwoo/estep/module/login/GuideActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/GuideActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/login/GuideActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 20
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/login/GuideActivity;Landroid/view/View;)V
  .registers 2
  .line 34
    check-cast p0, Landroid/content/Context;
    const-class p1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/login/GuideActivity;Landroid/view/View;)V
  .registers 4
  .line 38
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 39
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/GuideActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 40
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_menu:I
    new-instance v1, Lcom/ltwoo/estep/module/login/GuideActivity$initListener$2$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/login/GuideActivity$initListener$2$1;-><init>(Lcom/ltwoo/estep/module/login/GuideActivity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 64
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 33
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/GuideActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActGuideBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->tvGoLogin:Landroid/widget/TextView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/login/GuideActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/GuideActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/login/GuideActivity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 36
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/GuideActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActGuideBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->tvLang:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/GuideActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/GuideActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/login/GuideActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 6
    const/4 v0, 1
  .line 27
    invoke-static { v0 }, Lcn/jzvd/Jzvd;->setVideoImageDisplayType(I)V
  .line 28
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/GuideActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActGuideBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->videoView:Lcom/ltwoo/estep/view/JzvdStdAssert;
    const/4 v1, 0
    const-class v2, Lcom/ltwoo/estep/utils/JZMediaSystemAssertFolder;
    const-string v3, "2.mp4"
    const-string v4, ""
    invoke-virtual { v0, v3, v4, v1, v2 }, Lcom/ltwoo/estep/view/JzvdStdAssert;->setUp(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Class;)V
  .line 29
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/GuideActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActGuideBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->videoView:Lcom/ltwoo/estep/view/JzvdStdAssert;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/JzvdStdAssert;->startVideo()V
    return-void
.end method

.method protected onDestroy()V
  .registers 1
  .line 69
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 70
    invoke-static { }, Lcn/jzvd/JzvdStd;->releaseAllVideos()V
    return-void
.end method
