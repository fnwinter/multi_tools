.class public Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/DialogConvertViewInterface;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DialogImpl"
.end annotation

.field public blurView:Lcom/kongzue/dialogx/util/views/BlurView;

.field private boxBody:Landroid/view/ViewGroup;

.field private boxCustom:Landroid/widget/RelativeLayout;

.field private boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;

.field private imgDialogxPopIcon:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;

.field private txtDialogxButton:Landroid/widget/TextView;

.field private txtDialogxPopMessage:Landroid/widget/TextView;

.field private txtDialogxPopTitle:Landroid/widget/TextView;

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/view/View;)V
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
  .line 501
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    if-nez p2, :L0
    return-void
  :L0
  .line 503
    sget v0, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 504
    sget v0, Lcom/kongzue/dialogx/R$id;->box_body:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
  .line 505
    sget v0, Lcom/kongzue/dialogx/R$id;->img_dialogx_pop_icon:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
  .line 506
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialogx_pop_title:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxPopTitle:Landroid/widget/TextView;
  .line 507
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialogx_pop_message:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxPopMessage:Landroid/widget/TextView;
  .line 508
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialogx_button:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxButton:Landroid/widget/TextView;
  .line 509
    sget v0, Lcom/kongzue/dialogx/R$id;->box_custom:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/RelativeLayout;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
  .line 511
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->init()V
  .line 512
    iput-object p0, p1, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
  .line 513
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->refreshView()V
    return-void
.end method

.method static synthetic access$3600(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/widget/RelativeLayout;
  .registers 1
  .line 489
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    return-object p0
.end method

.method static synthetic access$500(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .registers 1
  .line 489
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    return-object p0
.end method

.method static synthetic access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
  .registers 1
  .line 489
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    return-object p0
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
  .line 744
    invoke-virtual { p1, v0 }, Landroid/view/View;->setEnabled(Z)V
  :L0
  .line 746
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$2100(Lcom/kongzue/dialogx/dialogs/PopNotification;)Z
    move-result p1
    if-nez p1, :L1
  .line 747
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$2202(Lcom/kongzue/dialogx/dialogs/PopNotification;Z)Z
  .line 748
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$8;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$8;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->post(Ljava/lang/Runnable;)Z
  :L1
    return-void
.end method

.method protected getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 765
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    if-nez v0, :L0
  .line 766
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  :L0
  .line 807
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public init()V
  .registers 8
  .line 518
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L0
  .line 519
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L1
  .line 520
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L2
  .line 521
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$000(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L3
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    sget v1, Lcom/kongzue/dialogx/DialogX;->backgroundColor:I
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$102(Lcom/kongzue/dialogx/dialogs/PopNotification;I)I
  :L3
  .line 523
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismissTimer:Ljava/util/Timer;
    if-nez v0, :L4
  .line 524
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->showShort()Lcom/kongzue/dialogx/dialogs/PopNotification;
  :L4
  .line 527
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setClickable(Z)V
  .line 528
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setFocusable(Z)V
  .line 529
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setParentDialog(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 530
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 531
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnLifecycleCallBack(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 558
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
  .line 559
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    if-nez v1, :L5
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    sget-object v2, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;->TOP:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    iput-object v2, v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
  :L5
  .line 560
    sget-object v1, Lcom/kongzue/dialogx/dialogs/PopNotification$6;->$SwitchMap$com$kongzue$dialogx$interfaces$DialogXStyle$PopNotificationSettings$ALIGN:[I
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;->ordinal()I
    move-result v2
    aget v1, v1, v2
    const/16 v2, 10
    const/4 v3, 1
    const/16 v4, 13
    if-eq v1, v3, :L8
    const/4 v5, 2
    const/16 v6, 12
    if-eq v1, v5, :L7
    const/4 v3, 3
    if-eq v1, v3, :L6
    goto :L9
  :L6
  .line 571
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 572
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 573
    invoke-virtual { v0, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L9
  :L7
  .line 566
    invoke-virtual { v0, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 567
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 568
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v1, v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    goto :L9
  :L8
  .line 562
    invoke-virtual { v0, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 563
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  :L9
  .line 576
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    invoke-virtual { v1, v0 }, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 578
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$2;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnSafeInsetsChangeListener(Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 589
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$3;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$3;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnBackPressedListener(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 596
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->post(Ljava/lang/Runnable;)Z
  .line 633
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxButton:Landroid/widget/TextView;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$5;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$5;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 645
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1400(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
    return-void
.end method

.method public refreshView()V
  .registers 8
  .line 650
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L18
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    goto/16 :L18
  :L0
  .line 653
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1500(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L1
  .line 654
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1600(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->tintColor(Landroid/view/View;I)V
  :L1
  .line 657
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    const/16 v2, 8
    const/4 v3, 0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
  .line 658
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0, v4, v5 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 659
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v3 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
    goto :L3
  :L2
  .line 661
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
  :L3
  .line 664
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
    const/high16 v4, -16512
    cmpl-float v0, v0, v4
    const/4 v4, 1
    if-lez v0, :L5
  .line 665
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/GradientDrawable;
    if-eqz v0, :L4
  .line 666
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v5, v5, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
    invoke-virtual { v0, v5 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  :L4
  .line 668
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    new-instance v5, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$6;
    invoke-direct { v5, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$6;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
    invoke-virtual { v0, v5 }, Landroid/view/ViewGroup;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 674
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    invoke-virtual { v0, v4 }, Landroid/view/ViewGroup;->setClipToOutline(Z)V
  :L5
  .line 678
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxPopTitle:Landroid/widget/TextView;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
    invoke-static { v0, v5, v6 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1700(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 679
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxPopMessage:Landroid/widget/TextView;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
    invoke-static { v0, v5, v6 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1800(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 680
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxButton:Landroid/widget/TextView;
    iget-object v6, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
    invoke-static { v0, v5, v6 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1900(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 682
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxPopTitle:Landroid/widget/TextView;
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopNotification;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v5 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 683
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxPopMessage:Landroid/widget/TextView;
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopNotification;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v5 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 684
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxButton:Landroid/widget/TextView;
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v5 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 686
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconBitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L6
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v0
    if-nez v0, :L6
  .line 687
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 688
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    goto :L9
  :L6
  .line 690
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L7
  .line 691
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 692
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L9
  :L7
  .line 694
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
    if-eqz v0, :L8
  .line 695
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 696
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L9
  :L8
  .line 698
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L9
  .line 702
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->tintIcon:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    sget-object v2, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    const/4 v5, 0
    if-ne v0, v2, :L11
  .line 703
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-boolean v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    if-eqz v0, :L10
  .line 704
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->txtDialogxPopTitle:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    goto :L12
  :L10
  .line 706
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    goto :L12
  :L11
  .line 710
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
  :L12
  .line 713
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconSize:I
    if-lez v0, :L13
  .line 714
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 715
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconSize:I
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 716
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconSize:I
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 717
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->imgDialogxPopIcon:Landroid/widget/ImageView;
    invoke-virtual { v2, v0 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L13
  .line 720
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$7;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$7;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 733
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
  .line 734
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    aget v2, v2, v3
    if-eq v2, v1, :L14
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    aget v2, v2, v3
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  :L14
  .line 735
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    aget v2, v2, v4
    if-eq v2, v1, :L15
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    aget v2, v2, v4
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  :L15
  .line 736
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v3, 2
    aget v2, v2, v3
    if-eq v2, v1, :L16
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    aget v2, v2, v3
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  :L16
  .line 737
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v3, 3
    aget v2, v2, v3
    if-eq v2, v1, :L17
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    aget v1, v1, v3
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  :L17
  .line 738
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    invoke-virtual { v1, v0 }, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 739
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$2000(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
  :L18
    return-void
.end method
