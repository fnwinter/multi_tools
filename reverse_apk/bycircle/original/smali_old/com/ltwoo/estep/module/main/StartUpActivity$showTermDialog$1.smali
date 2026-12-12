.class public final Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "StartUpActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/main/StartUpActivity;->showTermDialog()V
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
    "com/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1",
    "Lcom/kongzue/dialogx/interfaces/OnBindView;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onBind",
    "",
    "dialog",
    "v",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/main/StartUpActivity;

.method public static synthetic $r8$lambda$11YDgcQhkMnRKEXIQBg2VNfUM2c(Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;->onBind$lambda$4$lambda$2(Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$398kgZw2y77Zgx42YsC9\u002dxcT0R8(Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;->onBind$lambda$4$lambda$3(Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$cxT_SZ6GE6RmYsOXRpQPT0MffDM(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;->onBind$lambda$4$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$hsGNmxrZwElfrx3yNyUI1\u002dH3f7g(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;->onBind$lambda$4$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/main/StartUpActivity;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;->this$0:Lcom/ltwoo/estep/module/main/StartUpActivity;
  .line 55
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$4$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
  .registers 4
  .line 64
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 66
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 67
    sget p2, Lcom/ltwoo/estep/R$layout;->dialog_term_msg_2:I
    new-instance v0, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$onBind$1$1$1;
    invoke-direct { v0, p1, p2 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$onBind$1$1$1;-><init>(Lcom/ltwoo/estep/module/main/StartUpActivity;I)V
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
    const/4 p1, 0
  .line 83
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCancelable(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 84
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static onBind$lambda$4$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
  .registers 3
  .line 87
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 88
    invoke-static { p1 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->access$agreeTerm(Lcom/ltwoo/estep/module/main/StartUpActivity;)V
    return-void
.end method

.method private final static onBind$lambda$4$lambda$2(Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
  .registers 4
  .line 91
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 92
    sget v0, Lcom/ltwoo/estep/R$string;->user_agreement_title:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 93
    const-string v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getTerm_1_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 91
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static onBind$lambda$4$lambda$3(Lcom/ltwoo/estep/module/main/StartUpActivity;Landroid/view/View;)V
  .registers 4
  .line 96
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 97
    sget v0, Lcom/ltwoo/estep/R$string;->privacy_policy_title:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 98
    const-string v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getTerm_2_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 96
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 57
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;->this$0:Lcom/ltwoo/estep/module/main/StartUpActivity;
  .line 58
    sget v1, Lcom/ltwoo/estep/R$id;->tv_refuse:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 59
    sget v2, Lcom/ltwoo/estep/R$id;->tv_agree:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
  .line 60
    sget v3, Lcom/ltwoo/estep/R$id;->tv_term_1:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
  .line 61
    sget v4, Lcom/ltwoo/estep/R$id;->tv_term_2:I
    invoke-virtual { p2, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 63
    new-instance v4, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v4, p1, v0 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/main/StartUpActivity;)V
    invoke-virtual { v1, v4 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 86
    new-instance v1, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda1;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/main/StartUpActivity;)V
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 90
    new-instance p1, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda2;
    invoke-direct { p1, v0 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/main/StartUpActivity;)V
    invoke-virtual { v3, p1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 95
    new-instance p1, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda3;
    invoke-direct { p1, v0 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/main/StartUpActivity;)V
    invoke-virtual { p2, p1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 55
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
