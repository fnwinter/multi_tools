.class public Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/DialogConvertViewInterface;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DialogImpl"
.end annotation

.field public bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;

.field blurView:Lcom/kongzue/dialogx/util/views/BlurView;

.field public boxButton:Landroid/widget/LinearLayout;

.field public boxCustom:Landroid/widget/RelativeLayout;

.field public boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;

.field public btnSelectNegative:Landroid/widget/TextView;

.field public btnSelectOther:Landroid/widget/TextView;

.field public btnSelectPositive:Landroid/widget/TextView;

.field public spaceOtherButton:Landroid/view/View;

.field public splitHorizontal:Landroid/view/View;

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;

.field public txtDialogTip:Landroid/widget/TextView;

.field public txtDialogTitle:Landroid/widget/TextView;

.field public txtInput:Landroid/widget/EditText;

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0
    }
    names = {
      "this$0",
      "convertView"
    }
  .end annotation
  .registers 4
  .line 290
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    if-nez p2, :L0
    return-void
  :L0
  .line 292
    sget v0, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 293
    sget v0, Lcom/kongzue/dialogx/R$id;->bkg:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 294
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialog_title:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
  .line 295
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialog_tip:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTip:Landroid/widget/TextView;
  .line 296
    sget v0, Lcom/kongzue/dialogx/R$id;->box_custom:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
  .line 297
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_input:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
  .line 298
    sget v0, Lcom/kongzue/dialogx/R$id;->box_button:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
  .line 299
    sget v0, Lcom/kongzue/dialogx/R$id;->btn_selectOther:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
  .line 300
    sget v0, Lcom/kongzue/dialogx/R$id;->space_other_button:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->spaceOtherButton:Landroid/view/View;
  .line 301
    const-string v0, "split"
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->splitHorizontal:Landroid/view/View;
  .line 302
    sget v0, Lcom/kongzue/dialogx/R$id;->btn_selectNegative:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
  .line 303
    sget v0, Lcom/kongzue/dialogx/R$id;->btn_selectPositive:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
  .line 304
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->init()V
  .line 306
    iput-object p0, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
  .line 307
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->refreshView()V
    return-void
.end method

.method public doDismiss(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 4
    if-eqz p1, :L0
    const/4 v0, 0
  .line 723
    invoke-virtual { p1, v0 }, Landroid/view/View;->setEnabled(Z)V
  :L0
  .line 724
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    if-nez p1, :L1
    return-void
  :L1
  .line 726
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Z
    move-result p1
    if-nez p1, :L2
  .line 727
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5902(Lcom/kongzue/dialogx/dialogs/MessageDialog;Z)Z
  .line 729
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object p1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
    invoke-virtual { p1, v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  :L2
    return-void
.end method

.method protected getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 747
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    if-nez v0, :L0
  .line 748
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  :L0
  .line 814
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public init()V
  .registers 3
  .line 311
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L0
  .line 312
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L1
  .line 313
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->okButtonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L2
  .line 314
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L3
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L3
  .line 315
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L4
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L4
  .line 316
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L5
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L5
  .line 317
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    if-nez v0, :L6
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
  :L6
  .line 318
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L7
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    sget v1, Lcom/kongzue/dialogx/DialogX;->backgroundColor:I
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$102(Lcom/kongzue/dialogx/dialogs/MessageDialog;I)I
  :L7
  .line 320
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setFakeBoldText(Z)V
  .line 321
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setFakeBoldText(Z)V
  .line 322
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setFakeBoldText(Z)V
  .line 323
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setFakeBoldText(Z)V
  .line 325
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTip:Landroid/widget/TextView;
    invoke-static { }, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V
  .line 327
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 328
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setParentDialog(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 329
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnLifecycleCallBack(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 400
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$2;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnBackPressedListener(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 415
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$3;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$3;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 437
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 459
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$5;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$5;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 482
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
    return-void
.end method

.method public refreshView()V
  .registers 17
    move-object/from16 v0, p0
  .line 486
    const-string v1, "#refreshView"
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2100(Ljava/lang/Object;)V
  .line 487
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v1, :L41
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    if-nez v1, :L0
    goto/16 :L41
  :L0
  .line 490
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
    move-result v1
    const/4 v2, -1
    if-eq v1, v2, :L1
  .line 491
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
    move-result v4
    invoke-virtual { v1, v3, v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->tintColor(Landroid/view/View;I)V
  .line 492
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2400(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    instance-of v1, v1, Lcom/kongzue/dialogx/style/MaterialStyle;
    if-eqz v1, :L1
  .line 493
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
    move-result v4
    invoke-virtual { v1, v3, v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->tintColor(Landroid/view/View;I)V
  .line 494
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
    move-result v4
    invoke-virtual { v1, v3, v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->tintColor(Landroid/view/View;I)V
  .line 495
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
    move-result v4
    invoke-virtual { v1, v3, v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->tintColor(Landroid/view/View;I)V
  :L1
  .line 499
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getMaxWidth()I
    move-result v3
    invoke-virtual { v1, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMaxWidth(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 500
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const-string v3, "dialogx_editbox"
    invoke-virtual { v1, v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v1
  .line 501
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    instance-of v3, v3, Lcom/kongzue/dialogx/dialogs/InputDialog;
    const/16 v4, 8
    const/4 v5, 0
    if-eqz v3, :L3
    if-eqz v1, :L2
  .line 503
    invoke-virtual { v1, v5 }, Landroid/view/View;->setVisibility(I)V
  :L2
  .line 505
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v1, v5 }, Landroid/widget/EditText;->setVisibility(I)V
  .line 506
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v1, v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->bindFocusView(Landroid/view/View;)V
    goto :L5
  :L3
    if-eqz v1, :L4
  .line 509
    invoke-virtual { v1, v4 }, Landroid/view/View;->setVisibility(I)V
  :L4
  .line 511
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v1, v4 }, Landroid/widget/EditText;->setVisibility(I)V
  :L5
  .line 513
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v3, 1
    invoke-virtual { v1, v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setClickable(Z)V
  .line 514
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    if-eq v1, v2, :L6
  .line 515
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget v6, v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    invoke-virtual { v1, v6 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBackgroundColor(I)V
  :L6
  .line 517
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
    const/high16 v6, -16512
    cmpl-float v1, v1, v6
    if-lez v1, :L8
  .line 518
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    check-cast v1, Landroid/graphics/drawable/GradientDrawable;
    if-eqz v1, :L7
  .line 519
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget v6, v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
    invoke-virtual { v1, v6 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  :L7
  .line 521
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    new-instance v6, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$6;
    invoke-direct { v6, v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$6;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
    invoke-virtual { v1, v6 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 527
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v1, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setClipToOutline(Z)V
  :L8
  .line 531
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    iget-object v7, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
    invoke-static { v1, v6, v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2800(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 532
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTip:Landroid/widget/TextView;
    iget-object v7, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
    invoke-static { v1, v6, v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$2900(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 533
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    iget-object v7, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
    invoke-static { v1, v6, v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3000(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 534
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
    iget-object v7, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
    invoke-static { v1, v6, v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3100(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 535
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    iget-object v7, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
    invoke-static { v1, v6, v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3200(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 537
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputText:Ljava/lang/String;
    invoke-virtual { v1, v6 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 538
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputHintText:Ljava/lang/String;
    invoke-virtual { v1, v6 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 539
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->spaceOtherButton:Landroid/view/View;
    if-eqz v1, :L10
  .line 540
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
    if-nez v1, :L9
  .line 541
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->spaceOtherButton:Landroid/view/View;
    invoke-virtual { v1, v4 }, Landroid/view/View;->setVisibility(I)V
    goto :L10
  :L9
  .line 543
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->spaceOtherButton:Landroid/view/View;
    invoke-virtual { v1, v5 }, Landroid/view/View;->setVisibility(I)V
  :L10
  .line 547
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v1, v6 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 548
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTip:Landroid/widget/TextView;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v1, v6 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 549
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v1, v6 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 550
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v1, v6 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 551
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v1, v6 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 553
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
    const/4 v6, 0
    if-eqz v1, :L11
  .line 554
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    invoke-virtual { v1 }, Landroid/widget/TextView;->getTextSize()F
    move-result v1
    float-to-int v1, v1
  .line 555
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v7, v5, v5, v1, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 556
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/high16 v8, 16672
    invoke-virtual { v7, v8 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dip2px(F)I
    move-result v7
    invoke-virtual { v1, v7 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 557
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, v7, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  :L11
  .line 560
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    if-eqz v1, :L14
  .line 561
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/InputInfo;->getMAX_LENGTH()I
    move-result v1
    if-eq v1, v2, :L12
  .line 562
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    new-array v7, v3, [Landroid/text/InputFilter;
    new-instance v8, Landroid/text/InputFilter$LengthFilter;
    iget-object v9, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v9, v9, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    invoke-virtual { v9 }, Lcom/kongzue/dialogx/util/InputInfo;->getMAX_LENGTH()I
    move-result v9
    invoke-direct { v8, v9 }, Landroid/text/InputFilter$LengthFilter;-><init>(I)V
    aput-object v8, v7, v5
    invoke-virtual { v1, v7 }, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V
  :L12
  .line 563
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/InputInfo;->getInputType()I
    move-result v1
    or-int/lit8 v7, v1, 1
  .line 564
    iget-object v8, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    invoke-virtual { v8 }, Lcom/kongzue/dialogx/util/InputInfo;->isMultipleLines()Z
    move-result v8
    if-eqz v8, :L13
    const v7, 131073
    or-int/2addr v7, v1
  :L13
  .line 567
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v1, v7 }, Landroid/widget/EditText;->setInputType(I)V
  .line 568
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/InputInfo;->getTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    if-eqz v1, :L14
  .line 569
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/util/InputInfo;->getTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v7
    invoke-static { v1, v7 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  :L14
  .line 574
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
    invoke-static { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isNull(Ljava/lang/CharSequence;)Z
    move-result v1
    xor-int/2addr v1, v3
  .line 577
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
    invoke-static { v7 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isNull(Ljava/lang/CharSequence;)Z
    move-result v7
    if-nez v7, :L15
    add-int/lit8 v1, v1, 1
  :L15
  .line 580
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
    invoke-static { v7 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isNull(Ljava/lang/CharSequence;)Z
    move-result v7
    if-nez v7, :L16
    add-int/lit8 v1, v1, 1
  :L16
  .line 584
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->splitHorizontal:Landroid/view/View;
    if-eqz v7, :L17
  .line 585
    iget-object v8, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v8 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v9
    iget-object v10, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v10 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v10
    invoke-virtual { v9, v10 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->splitColorRes(Z)I
    move-result v9
    invoke-static { v8, v9 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3400(Lcom/kongzue/dialogx/dialogs/MessageDialog;I)I
    move-result v8
    invoke-virtual { v7, v8 }, Landroid/view/View;->setBackgroundColor(I)V
  :L17
  .line 588
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    iget-object v8, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget v8, v8, Lcom/kongzue/dialogx/dialogs/MessageDialog;->buttonOrientation:I
    invoke-virtual { v7, v8 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 589
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget v7, v7, Lcom/kongzue/dialogx/dialogs/MessageDialog;->buttonOrientation:I
    const/high16 v8, 16256
    const/4 v9, 5
    const/4 v10, 4
    const/4 v11, 3
    const/4 v12, 2
    if-ne v7, v3, :L25
  .line 591
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->verticalButtonOrder()[I
    move-result-object v7
    if-eqz v7, :L35
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->verticalButtonOrder()[I
    move-result-object v7
    array-length v7, v7
    if-eqz v7, :L35
  .line 592
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v7 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 593
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->verticalButtonOrder()[I
    move-result-object v7
    array-length v13, v7
    move v14, v5
  :L18
    if-ge v14, v13, :L35
    aget v15, v7, v14
    if-eq v15, v3, :L23
    if-eq v15, v12, :L22
    if-eq v15, v11, :L21
    if-eq v15, v10, :L20
    if-eq v15, v9, :L19
    goto/16 :L24
  :L19
  .line 626
    new-instance v15, Landroid/view/View;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v5
    invoke-direct { v15, v5 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 627
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v6 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4400(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v6
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v4
    invoke-virtual { v6, v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->splitColorRes(Z)I
    move-result v4
    invoke-virtual { v5, v4 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v4
    invoke-virtual { v15, v4 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 628
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v5 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v5
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->splitWidthPx()I
    move-result v5
    invoke-direct { v4, v2, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 629
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v5, v15, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L24
  :L20
  .line 620
    new-instance v4, Landroid/widget/Space;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v5
    invoke-direct { v4, v5 }, Landroid/widget/Space;-><init>(Landroid/content/Context;)V
  .line 621
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v5, v2, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 622
    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 623
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v6, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L24
  :L21
  .line 604
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 605
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideVerticalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
    move-result-object v4
    if-eqz v4, :L24
  .line 606
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .line 607
    invoke-static { v5 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4100(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v5
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideVerticalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
    move-result-object v5
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v6
    invoke-virtual { v5, v1, v6 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;->overrideVerticalOtherButtonBackgroundRes(IZ)I
    move-result v5
  .line 606
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    goto :L24
  :L22
  .line 612
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 613
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideVerticalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
    move-result-object v4
    if-eqz v4, :L24
  .line 614
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .line 615
    invoke-static { v5 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v5
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideVerticalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
    move-result-object v5
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v6
    invoke-virtual { v5, v1, v6 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;->overrideVerticalCancelButtonBackgroundRes(IZ)I
    move-result v5
  .line 614
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    goto :L24
  :L23
  .line 596
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 597
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideVerticalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
    move-result-object v4
    if-eqz v4, :L24
  .line 598
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .line 599
    invoke-static { v5 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$3900(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v5
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideVerticalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
    move-result-object v5
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v6
    invoke-virtual { v5, v1, v6 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;->overrideVerticalOkButtonBackgroundRes(IZ)I
    move-result v5
  .line 598
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  :L24
    add-int/lit8 v14, v14, 1
    const/16 v4, 8
    const/4 v5, 0
    const/4 v6, 0
    goto/16 :L18
  :L25
  .line 636
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->horizontalButtonOrder()[I
    move-result-object v4
    if-eqz v4, :L35
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->horizontalButtonOrder()[I
    move-result-object v4
    array-length v4, v4
    if-eqz v4, :L35
  .line 637
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v4 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 638
    iget-object v4, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->horizontalButtonOrder()[I
    move-result-object v4
    array-length v5, v4
    const/4 v6, 0
  :L26
    if-ge v6, v5, :L35
    aget v7, v4, v6
    if-eq v7, v3, :L33
    if-eq v7, v12, :L32
    if-eq v7, v11, :L31
    if-eq v7, v10, :L29
    if-eq v7, v9, :L27
    goto/16 :L34
  :L27
  .line 678
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v7 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v7
    if-lt v7, v3, :L34
  .line 679
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v7 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v13
    sub-int/2addr v13, v3
    invoke-virtual { v7, v13 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v7
    invoke-virtual { v7 }, Landroid/view/View;->getVisibility()I
    move-result v7
    const/16 v13, 8
    if-ne v7, v13, :L28
    goto/16 :L34
  :L28
  .line 685
    new-instance v7, Landroid/view/View;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v13
    invoke-direct { v7, v13 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 686
    iget-object v13, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v13 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v13
    iget-object v14, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v14 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v14
    iget-object v15, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v15 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v15
    invoke-virtual { v14, v15 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->splitColorRes(Z)I
    move-result v14
    invoke-virtual { v13, v14 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v13
    invoke-virtual { v7, v13 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 687
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v14, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v14 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v14
    invoke-virtual { v14 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->splitWidthPx()I
    move-result v14
    invoke-direct { v13, v14, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 688
    iget-object v14, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v14, v7, v13 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L34
  :L29
  .line 665
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v7 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v7
    if-lt v7, v3, :L34
  .line 666
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v7 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v13
    sub-int/2addr v13, v3
    invoke-virtual { v7, v13 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v7
    invoke-virtual { v7 }, Landroid/view/View;->getVisibility()I
    move-result v7
    const/16 v13, 8
    if-ne v7, v13, :L30
    goto/16 :L34
  :L30
  .line 672
    new-instance v7, Landroid/widget/Space;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v13
    invoke-direct { v7, v13 }, Landroid/widget/Space;-><init>(Landroid/content/Context;)V
  .line 673
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v14, -2
    invoke-direct { v13, v2, v14 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 674
    iput v8, v13, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 675
    iget-object v14, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    invoke-virtual { v14, v7, v13 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L34
  :L31
  .line 649
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    iget-object v13, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    invoke-virtual { v7, v13 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 650
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5100(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideHorizontalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
    move-result-object v7
    if-eqz v7, :L34
  .line 651
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    iget-object v13, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .line 652
    invoke-static { v13 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v13
    invoke-virtual { v13 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideHorizontalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
    move-result-object v13
    iget-object v14, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v14 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v14
    invoke-virtual { v13, v1, v14 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;->overrideHorizontalOtherButtonBackgroundRes(IZ)I
    move-result v13
  .line 651
    invoke-virtual { v7, v13 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    goto :L34
  :L32
  .line 657
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    iget-object v13, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
    invoke-virtual { v7, v13 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 658
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideHorizontalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
    move-result-object v7
    if-eqz v7, :L34
  .line 659
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectNegative:Landroid/widget/TextView;
    iget-object v13, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .line 660
    invoke-static { v13 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5400(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v13
    invoke-virtual { v13 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideHorizontalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
    move-result-object v13
    iget-object v14, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v14 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v14
    invoke-virtual { v13, v1, v14 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;->overrideHorizontalCancelButtonBackgroundRes(IZ)I
    move-result v13
  .line 659
    invoke-virtual { v7, v13 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    goto :L34
  :L33
  .line 641
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxButton:Landroid/widget/LinearLayout;
    iget-object v13, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    invoke-virtual { v7, v13 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 642
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v7 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$4900(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideHorizontalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
    move-result-object v7
    if-eqz v7, :L34
  .line 643
    iget-object v7, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    iget-object v13, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .line 644
    invoke-static { v13 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v13
    invoke-virtual { v13 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideHorizontalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
    move-result-object v13
    iget-object v14, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v14 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v14
    invoke-virtual { v13, v1, v14 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;->overrideHorizontalOkButtonBackgroundRes(IZ)I
    move-result v13
  .line 643
    invoke-virtual { v7, v13 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  :L34
    add-int/lit8 v6, v6, 1
    goto/16 :L26
  :L35
  .line 696
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-boolean v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
    if-eqz v1, :L37
  .line 697
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isCancelable()Z
    move-result v1
    if-eqz v1, :L36
  .line 698
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$7;
    invoke-direct { v2, v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$7;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L38
  :L36
  .line 707
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L38
  :L37
  .line 710
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setClickable(Z)V
  :L38
  .line 713
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-eqz v1, :L39
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L39
  .line 714
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v2, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v1, v2, v3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 715
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
    goto :L40
  :L39
  .line 717
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
  :L40
  .line 719
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$5700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
  :L41
    return-void
.end method
