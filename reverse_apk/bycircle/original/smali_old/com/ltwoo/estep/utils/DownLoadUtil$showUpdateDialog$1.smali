.class public final Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DownLoadUtil.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/utils/DownLoadUtil;->showUpdateDialog(Landroid/content/Context;Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/OnBindView<",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1",
    "Lcom/kongzue/dialogx/interfaces/OnBindView;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onBind",
    "",
    "dialog",
    "view",
    "Landroid/view/View;",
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

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $downUrl:Ljava/lang/String;

.field final synthetic $info:Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;

.field final synthetic $type:I

.method public static synthetic $r8$lambda$aXUMTO7t1LoZrrLcy4g_LXeFEBE(Ljava/lang/String;ILandroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->onBind$lambda$2$lambda$1(Ljava/lang/String;ILandroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$eY78TY01Kb6Tz0xfdWFCGsEF28o(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(ILandroid/content/Context;Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;Ljava/lang/String;I)V
  .registers 6
    iput p1, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->$type:I
    iput-object p2, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->$context:Landroid/content/Context;
    iput-object p3, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->$info:Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;
    iput-object p4, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->$downUrl:Ljava/lang/String;
  .line 37
    invoke-direct { p0, p5 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 50
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Ljava/lang/String;ILandroid/view/View;)V
  .registers 3
  .line 53
    sget-object p2, Lcom/ltwoo/estep/utils/DownLoadUtil;->INSTANCE:Lcom/ltwoo/estep/utils/DownLoadUtil;
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { p2, p0, p1 }, Lcom/ltwoo/estep/utils/DownLoadUtil;->access$showDownloadDialog(Lcom/ltwoo/estep/utils/DownLoadUtil;Ljava/lang/String;I)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 12
  .line 39
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget v0, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->$type:I
    iget-object v1, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->$context:Landroid/content/Context;
    iget-object v2, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->$info:Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;
    iget-object v3, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->$downUrl:Ljava/lang/String;
  .line 40
    sget v4, Lcom/ltwoo/estep/R$id;->dialog_title:I
    invoke-virtual { p2, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;
  .line 41
    sget v5, Lcom/ltwoo/estep/R$id;->tv_update_txt:I
    invoke-virtual { p2, v5 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v5
    check-cast v5, Landroid/widget/TextView;
  .line 42
    sget v6, Lcom/ltwoo/estep/R$id;->tv_update:I
    invoke-virtual { p2, v6 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v6
    check-cast v6, Landroid/widget/TextView;
  .line 43
    sget v7, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v7 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    const/4 v7, 1
    if-eq v0, v7, :L0
    const/16 v7, 8
  .line 45
    invoke-virtual { p2, v7 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
  .line 47
    sget v7, Lcom/ltwoo/estep/R$string;->dialog_update_title:I
    invoke-virtual { v1, v7 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    iget-object v7, v2, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->version:Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v8, " "
    invoke-virtual { v1, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v4, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 48
    iget-object v1, v2, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->content:Ljava/lang/String;
    const-string v2, "content"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->replaceBr(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v5, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 49
    new-instance v1, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1 }, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 52
    new-instance p1, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1$$ExternalSyntheticLambda1;
    invoke-direct { p1, v3, v0 }, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;I)V
    invoke-virtual { v6, p1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 36
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
