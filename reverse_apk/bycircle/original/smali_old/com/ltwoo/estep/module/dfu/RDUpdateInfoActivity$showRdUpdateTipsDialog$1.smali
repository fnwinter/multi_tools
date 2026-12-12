.class public final Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "RDUpdateInfoActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->showRdUpdateTipsDialog()V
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
    "com/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;

.method public static synthetic $r8$lambda$QaMFkP110iq05gMO_2KAgLrtXz0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$oortG9\u002d4CqbTNy\u002dYrnrZYVN3Aac(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1;->onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1;->this$0:Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
  .line 165
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;Landroid/view/View;)V
  .registers 3
  .line 170
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 172
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->access$gotoUpdateRD(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 176
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
  .line 167
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1;->this$0:Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
  .line 168
    sget v1, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 169
    new-instance v2, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, p1, v0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;)V
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 174
    sget v0, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 175
    new-instance v0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1$$ExternalSyntheticLambda1;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 165
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
