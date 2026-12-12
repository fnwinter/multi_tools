.class public Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/DialogConvertViewInterface;
.source "BottomDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/BottomDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DialogImpl"
.end annotation

.field public bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;

.field public bkgEnterAimY:F

.field public blurView:Lcom/kongzue/dialogx/util/views/BlurView;

.field private bottomDialogTouchEventInterceptor:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;

.field public boxBkg:Landroid/widget/RelativeLayout;

.field public boxBody:Landroid/view/ViewGroup;

.field public boxCancel:Landroid/view/ViewGroup;

.field public boxContent:Landroid/widget/LinearLayout;

.field public boxCustom:Landroid/widget/RelativeLayout;

.field public boxList:Landroid/widget/RelativeLayout;

.field public boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;

.field public btnCancel:Landroid/widget/TextView;

.field public btnSelectOther:Landroid/widget/TextView;

.field public btnSelectPositive:Landroid/widget/TextView;

.field public cancelBlurView:Lcom/kongzue/dialogx/util/views/BlurView;

.field exitAnimDurationTemp:J

.field public imgSplit:Landroid/view/View;

.field public imgTab:Landroid/widget/ImageView;

.field public scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;

.field public txtDialogTip:Landroid/widget/TextView;

.field public txtDialogTitle:Landroid/widget/TextView;

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/view/View;)V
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
  .registers 5
  .line 268
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/high16 v0, -16512
  .line 309
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkgEnterAimY:F
    const-wide/16 v0, 300
  .line 625
    iput-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->exitAnimDurationTemp:J
    if-nez p2, :L0
    return-void
  :L0
  .line 270
    sget v0, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 271
    sget v0, Lcom/kongzue/dialogx/R$id;->box_bkg:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
  .line 272
    sget v0, Lcom/kongzue/dialogx/R$id;->bkg:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 273
    const-string v0, "blurBody"
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBody:Landroid/view/ViewGroup;
  .line 274
    sget v0, Lcom/kongzue/dialogx/R$id;->img_tab:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgTab:Landroid/widget/ImageView;
  .line 275
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialog_title:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
  .line 276
    sget v0, Lcom/kongzue/dialogx/R$id;->scrollView:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
  .line 277
    sget v0, Lcom/kongzue/dialogx/R$id;->box_content:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxContent:Landroid/widget/LinearLayout;
  .line 278
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialog_tip:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTip:Landroid/widget/TextView;
  .line 279
    const-string v0, "split"
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgSplit:Landroid/view/View;
  .line 280
    sget v0, Lcom/kongzue/dialogx/R$id;->box_list:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxList:Landroid/widget/RelativeLayout;
  .line 281
    sget v0, Lcom/kongzue/dialogx/R$id;->box_custom:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
  .line 282
    sget v0, Lcom/kongzue/dialogx/R$id;->blurView:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/BlurView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
  .line 283
    const-string v0, "cancelBox"
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCancel:Landroid/view/ViewGroup;
  .line 284
    const-string v0, "cancel"
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnCancel:Landroid/widget/TextView;
  .line 286
    sget v0, Lcom/kongzue/dialogx/R$id;->btn_selectOther:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
  .line 287
    sget v0, Lcom/kongzue/dialogx/R$id;->btn_selectPositive:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
  .line 289
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->init()V
  .line 290
    iput-object p0, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
  .line 291
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->refreshView()V
    return-void
.end method

.method static synthetic access$1702(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
  .registers 2
  .line 244
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bottomDialogTouchEventInterceptor:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    return-object p1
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
  .line 596
    invoke-virtual { p1, v0 }, Landroid/view/View;->setEnabled(Z)V
  :L0
  .line 597
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    if-nez p1, :L1
    return-void
  :L1
  .line 599
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3500(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Z
    move-result p1
    if-nez p1, :L2
  .line 600
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3602(Lcom/kongzue/dialogx/dialogs/BottomDialog;Z)Z
  .line 602
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object p1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { p1, v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .line 617
    new-instance p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$11;
    invoke-direct { p1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$11;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->exitAnimDurationTemp:J
    invoke-static { p1, v0, v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3900(Ljava/lang/Runnable;J)V
  :L2
    return-void
.end method

.method protected getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 645
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    if-nez v0, :L0
  .line 646
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  :L0
  .line 719
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public init()V
  .registers 4
  .line 313
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L0
  .line 314
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L1
  .line 315
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->okButtonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L2
  .line 316
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L3
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L3
  .line 317
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L4
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L4
  .line 318
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L5
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L5
  .line 319
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$000(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L6
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    sget v1, Lcom/kongzue/dialogx/DialogX;->backgroundColor:I
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$102(Lcom/kongzue/dialogx/dialogs/BottomDialog;I)I
  :L6
  .line 320
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelText:Ljava/lang/CharSequence;
    if-nez v0, :L7
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->cancelButtonText:Ljava/lang/String;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelText:Ljava/lang/CharSequence;
  :L7
  .line 322
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setFakeBoldText(Z)V
  .line 323
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnCancel:Landroid/widget/TextView;
    if-eqz v0, :L8
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setFakeBoldText(Z)V
  :L8
  .line 324
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    if-eqz v0, :L9
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setFakeBoldText(Z)V
  :L9
  .line 325
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    if-eqz v0, :L10
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setFakeBoldText(Z)V
  :L10
  .line 327
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRootFrameLayout()Landroid/widget/FrameLayout;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/FrameLayout;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setY(F)V
  .line 328
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getMaxWidth()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMaxWidth(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 329
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setParentDialog(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 330
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnLifecycleCallBack(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 380
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnCancel:Landroid/widget/TextView;
    if-eqz v0, :L11
  .line 381
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$2;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L11
  .line 394
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    if-eqz v0, :L12
  .line 395
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$3;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$3;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L12
  .line 408
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    if-eqz v0, :L13
  .line 409
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$4;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$4;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L13
  .line 423
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgSplit:Landroid/view/View;
    if-eqz v0, :L15
  .line 424
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$1900(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMenuDividerDrawableRes(Z)I
    move-result v0
  .line 425
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2000(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMenuDividerHeight(Z)I
    move-result v1
    if-eqz v0, :L14
  .line 426
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgSplit:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setBackgroundResource(I)V
  :L14
    if-eqz v1, :L15
  .line 428
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgSplit:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 429
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 430
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgSplit:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L15
  .line 434
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$5;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$5;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnBackPressedListener(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 450
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->post(Ljava/lang/Runnable;)Z
  .line 465
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2100(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
    return-void
.end method

.method public preDismiss()V
  .registers 8
  .line 628
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isCancelable()Z
    move-result v0
    if-eqz v0, :L0
  .line 629
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
    goto :L4
  :L0
  .line 632
    sget v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->overrideExitDuration:I
    if-ltz v0, :L1
  .line 633
    sget v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->overrideExitDuration:I
    int-to-long v0, v0
    goto :L2
  :L1
    const-wide/16 v0, 300
  :L2
  .line 635
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$4000(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-ltz v2, :L3
  .line 636
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$4100(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
    move-result-wide v0
  :L3
  .line 638
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { v2 }, Landroid/widget/RelativeLayout;->getY()F
    move-result v3
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getUnsafePlace()Landroid/graphics/Rect;
    move-result-object v4
    iget v4, v4, Landroid/graphics/Rect;->top:I
    int-to-float v4, v4
    const/4 v5, 2
    new-array v5, v5, [F
    const/4 v6, 0
    aput v3, v5, v6
    const/4 v3, 1
    aput v4, v5, v3
    const-string/jumbo v3, "y"
    invoke-static { v2, v3, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
  .line 639
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 640
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->start()V
  :L4
    return-void
.end method

.method public reBuild()V
  .registers 2
  .line 295
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->init()V
  .line 296
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
  .line 297
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->refreshView()V
    return-void
.end method

.method public refreshView()V
  .registers 11
  .line 470
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L22
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    goto/16 :L22
  :L0
  .line 473
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2200(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L2
  .line 474
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2300(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->tintColor(Landroid/view/View;I)V
  .line 475
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    if-eqz v0, :L1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->cancelBlurView:Lcom/kongzue/dialogx/util/views/BlurView;
    if-eqz v2, :L1
  .line 476
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2400(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  .line 477
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->cancelBlurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2500(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  :L1
  .line 480
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2600(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->tintColor(Landroid/view/View;I)V
  .line 481
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnCancel:Landroid/widget/TextView;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2700(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->tintColor(Landroid/view/View;I)V
  .line 482
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2800(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->tintColor(Landroid/view/View;I)V
  :L2
  .line 485
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
    invoke-static { v0, v2, v3 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$2900(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 486
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTip:Landroid/widget/TextView;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->message:Ljava/lang/CharSequence;
    invoke-static { v0, v2, v3 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3000(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 488
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 489
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTip:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 490
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnCancel:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 491
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 492
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 494
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
    const/4 v2, 0
    const/4 v3, 0
    if-eqz v0, :L3
  .line 495
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getTextSize()F
    move-result v0
    float-to-int v0, v0
  .line 496
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v4, v3, v3, v0, v0 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 497
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    const/high16 v5, 16672
    invoke-virtual { v4, v5 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dip2px(F)I
    move-result v4
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 498
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, v4, v2, v2, v2 }, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  :L3
  .line 501
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-boolean v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    if-eqz v0, :L5
  .line 502
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isCancelable()Z
    move-result v0
    if-eqz v0, :L4
  .line 503
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$7;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$7;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L6
  :L4
  .line 512
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L6
  :L5
  .line 515
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setClickable(Z)V
  :L6
  .line 517
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$8;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$8;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 523
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
    const/high16 v2, -16512
    cmpl-float v0, v0, v2
    const/16 v2, 8
    if-lez v0, :L8
  .line 524
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/GradientDrawable;
    const/4 v4, 1
    if-eqz v0, :L7
  .line 525
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v5, v5, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v7, v7, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
    iget-object v8, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v8, v8, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
    new-array v9, v2, [F
    aput v5, v9, v3
    aput v6, v9, v4
    const/4 v5, 2
    aput v7, v9, v5
    const/4 v5, 3
    aput v8, v9, v5
    const/4 v5, 4
    const/4 v6, 0
    aput v6, v9, v5
    const/4 v5, 5
    aput v6, v9, v5
    const/4 v5, 6
    aput v6, v9, v5
    const/4 v5, 7
    aput v6, v9, v5
    invoke-virtual { v0, v9 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V
  :L7
  .line 529
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    new-instance v5, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$9;
    invoke-direct { v5, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$9;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { v0, v5 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 535
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0, v4 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setClipToOutline(Z)V
  :L8
  .line 539
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
    if-eq v0, v1, :L9
  .line 540
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v4, v4, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
    invoke-direct { v1, v4 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L9
  .line 543
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-eqz v0, :L13
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L13
  .line 544
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0, v1, v4 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 545
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    instance-of v0, v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz v0, :L11
  .line 546
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    instance-of v1, v0, Lcom/kongzue/dialogx/util/views/BottomDialogScrollView;
    if-eqz v1, :L10
  .line 547
    check-cast v0, Lcom/kongzue/dialogx/util/views/BottomDialogScrollView;
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/util/views/BottomDialogScrollView;->setVerticalScrollBarEnabled(Z)V
  :L10
  .line 549
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    goto :L13
  :L11
  .line 551
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    const-string v1, "ScrollController"
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
  .line 552
    instance-of v1, v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz v1, :L13
  .line 553
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    instance-of v4, v1, Lcom/kongzue/dialogx/util/views/BottomDialogScrollView;
    if-eqz v4, :L12
  .line 554
    check-cast v1, Lcom/kongzue/dialogx/util/views/BottomDialogScrollView;
    invoke-virtual { v1, v3 }, Lcom/kongzue/dialogx/util/views/BottomDialogScrollView;->setVerticalScrollBarEnabled(Z)V
  :L12
  .line 556
    check-cast v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
  :L13
  .line 561
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isAllowInterceptTouch()Z
    move-result v0
    if-eqz v0, :L14
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isCancelable()Z
    move-result v0
    if-eqz v0, :L14
  .line 562
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgTab:Landroid/widget/ImageView;
    if-eqz v0, :L15
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto :L15
  :L14
  .line 564
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgTab:Landroid/widget/ImageView;
    if-eqz v0, :L15
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L15
  .line 567
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bottomDialogTouchEventInterceptor:Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    if-eqz v0, :L16
  .line 568
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0, v1, p0 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->refresh(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
  :L16
  .line 571
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgSplit:Landroid/view/View;
    if-eqz v0, :L19
  .line 572
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTitle:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getVisibility()I
    move-result v0
    if-eqz v0, :L18
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->txtDialogTip:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getVisibility()I
    move-result v0
    if-nez v0, :L17
    goto :L18
  :L17
  .line 575
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgSplit:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
    goto :L19
  :L18
  .line 573
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->imgSplit:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setVisibility(I)V
  :L19
  .line 579
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCancel:Landroid/view/ViewGroup;
    if-eqz v0, :L21
  .line 580
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelText:Ljava/lang/CharSequence;
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isNull(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L20
  .line 581
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCancel:Landroid/view/ViewGroup;
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->setVisibility(I)V
    goto :L21
  :L20
  .line 583
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCancel:Landroid/view/ViewGroup;
    invoke-virtual { v0, v3 }, Landroid/view/ViewGroup;->setVisibility(I)V
  :L21
  .line 587
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectPositive:Landroid/widget/TextView;
    iget-object v2, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okText:Ljava/lang/CharSequence;
    invoke-static { v0, v1, v2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3100(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 588
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnCancel:Landroid/widget/TextView;
    iget-object v2, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelText:Ljava/lang/CharSequence;
    invoke-static { v0, v1, v2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3200(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 589
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->btnSelectOther:Landroid/widget/TextView;
    iget-object v2, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherText:Ljava/lang/CharSequence;
    invoke-static { v0, v1, v2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3300(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 591
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3400(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
  :L22
    return-void
.end method
