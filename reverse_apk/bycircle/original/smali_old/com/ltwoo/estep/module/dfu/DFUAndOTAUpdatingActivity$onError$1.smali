.class public final Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DFUAndOTAUpdatingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->onError(Ljava/lang/String;IILjava/lang/String;)V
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
    "com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1",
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

.field final synthetic $error:I

.field final synthetic $errorType:I

.field final synthetic $message:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;

.method public static synthetic $r8$lambda$2QJMCxei1Iwi6I3Efs4neklH5cs(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->onBind$lambda$1$lambda$0(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(IILjava/lang/String;Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;I)V
  .registers 6
    iput p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->$error:I
    iput p2, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->$errorType:I
    iput-object p3, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->$message:Ljava/lang/String;
    iput-object p4, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
  .line 561
    invoke-direct { p0, p5 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$1$lambda$0(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
  .line 573
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$deleteUpdateFile(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .line 574
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 575
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->finish()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 10
  .line 563
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->$error:I
    iget v1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->$errorType:I
    iget-object v2, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->$message:Ljava/lang/String;
    iget-object v3, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
  .line 564
    sget v4, Lcom/ltwoo/estep/R$id;->dialog_title:I
    invoke-virtual { p2, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;
  .line 565
    const-string v5, "Error"
    check-cast v5, Ljava/lang/CharSequence;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 566
    sget v4, Lcom/ltwoo/estep/R$id;->dialog_tip:I
    invoke-virtual { p2, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;
  .line 567
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "Error Code:"
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, "\nError Type:"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\nError Content:"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v0, 8388611
  .line 568
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setGravity(I)V
  .line 570
    sget v0, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 571
    new-instance v0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1$$ExternalSyntheticLambda0;
    invoke-direct { v0, v3, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 561
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
