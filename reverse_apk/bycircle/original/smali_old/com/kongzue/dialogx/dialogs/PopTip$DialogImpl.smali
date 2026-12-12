.class public Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/DialogConvertViewInterface;
.source "PopTip.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/PopTip;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DialogImpl"
.end annotation

.field public boxBody:Landroid/widget/LinearLayout;

.field public boxCustom:Landroid/widget/RelativeLayout;

.field public boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;

.field public imgDialogxPopIcon:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopTip;

.field public txtDialogxButton:Landroid/widget/TextView;

.field public txtDialogxPopText:Landroid/widget/TextView;

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/PopTip;Landroid/view/View;)V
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
  .line 452
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    if-nez p2, :L0
    return-void
  :L0
  .line 454
    sget v0, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 455
    sget v0, Lcom/kongzue/dialogx/R$id;->box_body:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
  .line 456
    sget v0, Lcom/kongzue/dialogx/R$id;->img_dialogx_pop_icon:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
  .line 457
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialogx_pop_text:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->txtDialogxPopText:Landroid/widget/TextView;
  .line 458
    sget v0, Lcom/kongzue/dialogx/R$id;->box_custom:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
  .line 459
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialogx_button:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->txtDialogxButton:Landroid/widget/TextView;
  .line 461
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->init()V
  .line 462
    iput-object p0, p1, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
  .line 463
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->refreshView()V
    return-void
.end method

.method public doDismiss(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "v"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
    const/4 v0, 0
  .line 637
    invoke-virtual { p1, v0 }, Landroid/view/View;->setEnabled(Z)V
  :L0
  .line 639
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1500(Lcom/kongzue/dialogx/dialogs/PopTip;)Z
    move-result p1
    if-nez p1, :L1
  .line 640
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1602(Lcom/kongzue/dialogx/dialogs/PopTip;Z)Z
  .line 641
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$8;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$8;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->post(Ljava/lang/Runnable;)Z
  :L1
    return-void
.end method

.method protected getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 651
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    if-nez v0, :L0
  .line 652
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  :L0
  .line 693
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public init()V
  .registers 8
  .line 468
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->popTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L0
  .line 469
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L1
  .line 470
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$000(Lcom/kongzue/dialogx/dialogs/PopTip;)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    sget v1, Lcom/kongzue/dialogx/DialogX;->backgroundColor:I
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$102(Lcom/kongzue/dialogx/dialogs/PopTip;I)I
  :L2
  .line 472
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismissTimer:Ljava/util/Timer;
    if-nez v0, :L3
  .line 473
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->showShort()Lcom/kongzue/dialogx/dialogs/PopTip;
  :L3
  .line 476
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setParentDialog(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 477
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 478
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnLifecycleCallBack(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 501
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
  .line 502
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    if-nez v1, :L4
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    sget-object v2, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->BOTTOM:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    iput-object v2, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  :L4
  .line 503
    sget-object v1, Lcom/kongzue/dialogx/dialogs/PopTip$6;->$SwitchMap$com$kongzue$dialogx$interfaces$DialogXStyle$PopTipSettings$ALIGN:[I
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->ordinal()I
    move-result v2
    aget v1, v1, v2
    const/16 v2, 10
    const/4 v3, 1
    const/16 v4, 13
    if-eq v1, v3, :L7
    const/4 v5, 2
    const/16 v6, 12
    if-eq v1, v5, :L6
    const/4 v3, 3
    if-eq v1, v3, :L5
    goto :L8
  :L5
  .line 514
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 515
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 516
    invoke-virtual { v0, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L8
  :L6
  .line 509
    invoke-virtual { v0, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 510
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 511
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v1, v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    goto :L8
  :L7
  .line 505
    invoke-virtual { v0, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 506
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  :L8
  .line 519
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 521
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$2;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnSafeInsetsChangeListener(Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 532
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$3;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$3;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnBackPressedListener(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 539
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$4;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$4;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->post(Ljava/lang/Runnable;)Z
  .line 547
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->txtDialogxButton:Landroid/widget/TextView;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$5;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$5;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 559
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$900(Lcom/kongzue/dialogx/dialogs/PopTip;)V
    return-void
.end method

.method public refreshView()V
  .registers 7
  .line 564
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L15
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    goto/16 :L15
  :L0
  .line 567
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1000(Lcom/kongzue/dialogx/dialogs/PopTip;)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L1
  .line 568
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1100(Lcom/kongzue/dialogx/dialogs/PopTip;)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Lcom/kongzue/dialogx/dialogs/PopTip;->tintColor(Landroid/view/View;I)V
  :L1
  .line 571
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    const/16 v2, 8
    const/4 v3, 0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
  .line 572
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0, v4, v5 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 573
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v3 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
    goto :L3
  :L2
  .line 575
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
  :L3
  .line 578
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->txtDialogxPopText:Landroid/widget/TextView;
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
    invoke-static { v0, v4, v5 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1200(Lcom/kongzue/dialogx/dialogs/PopTip;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 579
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->txtDialogxButton:Landroid/widget/TextView;
    iget-object v5, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
    invoke-static { v0, v4, v5 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1300(Lcom/kongzue/dialogx/dialogs/PopTip;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 581
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->txtDialogxPopText:Landroid/widget/TextView;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/PopTip;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v4 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 582
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->txtDialogxButton:Landroid/widget/TextView;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v4 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 584
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
    const/4 v4, 0
    if-eqz v0, :L5
  .line 585
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 586
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 588
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isTintIcon()Z
    move-result v0
    if-eqz v0, :L4
  .line 589
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->txtDialogxPopText:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    goto :L6
  :L4
  .line 591
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    goto :L6
  :L5
  .line 595
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L6
  .line 598
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
    const/high16 v2, -16512
    cmpl-float v0, v0, v2
    const/4 v2, 1
    if-lez v0, :L8
  .line 599
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/GradientDrawable;
    if-eqz v0, :L7
  .line 600
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget v5, v5, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
    invoke-virtual { v0, v5 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  :L7
  .line 602
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    new-instance v5, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$6;
    invoke-direct { v5, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$6;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 608
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setClipToOutline(Z)V
  :L8
  .line 612
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->onPopTipClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    if-eqz v0, :L9
  .line 613
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    new-instance v4, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$7;
    invoke-direct { v4, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$7;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L10
  :L9
  .line 622
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 623
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->setClickable(Z)V
  :L10
  .line 626
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
  .line 627
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    aget v4, v4, v3
    if-eq v4, v1, :L11
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    aget v3, v4, v3
    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  :L11
  .line 628
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    aget v3, v3, v2
    if-eq v3, v1, :L12
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    aget v2, v3, v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  :L12
  .line 629
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v3, 2
    aget v2, v2, v3
    if-eq v2, v1, :L13
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    aget v2, v2, v3
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  :L13
  .line 630
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v3, 3
    aget v2, v2, v3
    if-eq v2, v1, :L14
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    aget v1, v1, v3
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  :L14
  .line 631
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 632
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1400(Lcom/kongzue/dialogx/dialogs/PopTip;)V
  :L15
    return-void
.end method
