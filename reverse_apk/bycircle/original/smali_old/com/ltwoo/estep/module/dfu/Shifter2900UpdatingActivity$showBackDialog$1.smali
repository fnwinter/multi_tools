.class public final Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "Shifter2900UpdatingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;->showBackDialog()V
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
    "com/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;

.method public static synthetic $r8$lambda$rQRG0JepORaGuyd1vOLlZKDs7Tw(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1;->onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$uO6nxsrDUlYrZv_N_nOThas4Ljc(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
  .line 284
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 292
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;Landroid/view/View;)V
  .registers 3
  .line 296
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 297
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;->finish()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
  .line 286
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
  .line 287
    sget v1, Lcom/ltwoo/estep/R$id;->dialog_tip:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 288
    sget v2, Lcom/ltwoo/estep/R$string;->upgrade_in_progress_tip:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v2, 17
  .line 289
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 290
    sget v1, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
  .line 291
    new-instance v2, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, p1 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 294
    sget v1, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 295
    new-instance v1, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda1;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)V
    invoke-virtual { p2, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 284
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$showBackDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
