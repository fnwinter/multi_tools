.class public Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/DialogConvertViewInterface;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DialogImpl"
.end annotation

.field public bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;

.field public blurView:Lcom/kongzue/dialogx/util/views/BlurView;

.field public boxCustomView:Landroid/widget/RelativeLayout;

.field public boxProgress:Landroid/widget/RelativeLayout;

.field public boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;

.field private layoutResId:I

.field private oldProgress:F

.field public progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;

.field public txtInfo:Landroid/widget/TextView;

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0
    }
    names = {
      "this$0",
      "layoutResId"
    }
  .end annotation
  .registers 3
  .line 275
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 276
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->layoutResId:I
    return-void
.end method

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/view/View;)V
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
  .registers 7
  .line 300
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    if-nez p2, :L0
    return-void
  :L0
  .line 302
    sget v0, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 303
    sget v0, Lcom/kongzue/dialogx/R$id;->bkg:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 304
    sget v0, Lcom/kongzue/dialogx/R$id;->blurView:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/BlurView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
  .line 305
    sget v0, Lcom/kongzue/dialogx/R$id;->box_progress:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxProgress:Landroid/widget/RelativeLayout;
  .line 306
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$1000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v0
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v2
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideWaitView(Landroid/content/Context;Z)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    if-nez v0, :L1
  .line 308
    new-instance v0, Lcom/kongzue/dialogx/util/views/ProgressView;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/kongzue/dialogx/util/views/ProgressView;-><init>(Landroid/content/Context;)V
  :L1
  .line 310
    move-object v1, v0
    check-cast v1, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
  .line 311
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxProgress:Landroid/widget/RelativeLayout;
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v3, -1
    invoke-direct { v2, v3, v3 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 312
    sget v0, Lcom/kongzue/dialogx/R$id;->box_customView:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxCustomView:Landroid/widget/RelativeLayout;
  .line 313
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_info:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->txtInfo:Landroid/widget/TextView;
  .line 314
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->init()V
  .line 315
    invoke-static { p1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$900(Lcom/kongzue/dialogx/dialogs/WaitDialog;Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
  .line 316
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->refreshView()V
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
  .registers 4
  .line 496
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-nez v0, :L0
    return-void
  :L0
  .line 497
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L1
    return-void
  :L1
  .line 499
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3700(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Z
    move-result v0
    if-nez v0, :L2
  .line 500
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3802(Lcom/kongzue/dialogx/dialogs/WaitDialog;Z)Z
  .line 501
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;
    invoke-direct { v1, p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;Landroid/view/View;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->post(Ljava/lang/Runnable;)Z
  :L2
    return-void
.end method

.method protected getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 525
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    if-nez v0, :L0
  .line 526
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  :L0
  .line 607
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public init()V
  .registers 5
  .line 320
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->tipTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L0
  .line 321
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$1100(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    sget v1, Lcom/kongzue/dialogx/DialogX;->tipBackgroundColor:I
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$1202(Lcom/kongzue/dialogx/dialogs/WaitDialog;I)I
  :L1
  .line 323
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$1300(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v0
    const/high16 v1, 16752
    if-nez v0, :L2
  .line 324
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dip2px(F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/BlurView;->setRadiusPx(F)V
    goto :L5
  :L2
  .line 326
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$1400(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideRadiusPx()I
    move-result v2
    if-gez v2, :L3
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dip2px(F)I
    move-result v1
    goto :L4
  :L3
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$1500(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideRadiusPx()I
    move-result v1
  :L4
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/BlurView;->setRadiusPx(F)V
  :L5
  .line 328
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setClickable(Z)V
  .line 330
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setParentDialog(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 331
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnLifecycleCallBack(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 374
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    if-eqz v0, :L6
  .line 375
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    invoke-interface { v0 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->noLoading()V
  .line 376
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$2;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
    const-wide/16 v2, 100
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
  :L6
  .line 384
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$3;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$3;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnBackPressedListener(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 399
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$2400(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
    return-void
.end method

.method public lazyCreate()V
  .registers 6
  .line 280
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->layoutResId:I
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 282
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setWaitDialogView(Landroid/view/View;)V
  .line 283
    sget v1, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 284
    sget v1, Lcom/kongzue/dialogx/R$id;->bkg:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 285
    sget v1, Lcom/kongzue/dialogx/R$id;->blurView:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/util/views/BlurView;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
  .line 286
    sget v1, Lcom/kongzue/dialogx/R$id;->box_progress:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/RelativeLayout;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxProgress:Landroid/widget/RelativeLayout;
  .line 287
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$800(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v1
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v3
    invoke-virtual { v1, v2, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideWaitView(Landroid/content/Context;Z)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    if-nez v1, :L1
  .line 289
    new-instance v1, Lcom/kongzue/dialogx/util/views/ProgressView;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/kongzue/dialogx/util/views/ProgressView;-><init>(Landroid/content/Context;)V
  :L1
  .line 291
    move-object v2, v1
    check-cast v2, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    iput-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
  .line 292
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxProgress:Landroid/widget/RelativeLayout;
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v4, -1
    invoke-direct { v3, v4, v4 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v1, v3 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 293
    sget v1, Lcom/kongzue/dialogx/R$id;->box_customView:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/RelativeLayout;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxCustomView:Landroid/widget/RelativeLayout;
  .line 294
    sget v1, Lcom/kongzue/dialogx/R$id;->txt_info:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->txtInfo:Landroid/widget/TextView;
  .line 295
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->init()V
  .line 296
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$900(Lcom/kongzue/dialogx/dialogs/WaitDialog;Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
  .line 297
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->refreshView()V
    return-void
.end method

.method public refreshView()V
  .registers 6
  .line 405
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L27
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    goto/16 :L27
  :L0
  .line 409
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getMaxWidth()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMaxWidth(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 411
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$2500(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v0
    const/4 v1, -1
    if-eqz v0, :L8
  .line 412
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$2600(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v0
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideBackgroundColorRes(Z)I
    move-result v0
    if-nez v0, :L2
  .line 414
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L1
    sget v0, Lcom/kongzue/dialogx/R$color;->dialogxWaitBkgDark:I
    goto :L2
  :L1
    sget v0, Lcom/kongzue/dialogx/R$color;->dialogxWaitBkgLight:I
  :L2
  .line 416
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    if-eqz v2, :L5
  .line 417
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$2700(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
    move-result v3
    if-ne v3, v1, :L3
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    goto :L4
  :L3
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$2800(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
    move-result v0
  :L4
    invoke-virtual { v2, v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  .line 418
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$2900(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->blurBackground()Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setUseBlur(Z)Lcom/kongzue/dialogx/util/views/BlurView;
  :L5
  .line 420
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v0
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideTextColorRes(Z)I
    move-result v0
    if-nez v0, :L7
  .line 422
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L6
    sget v0, Lcom/kongzue/dialogx/R$color;->white:I
    goto :L7
  :L6
    sget v0, Lcom/kongzue/dialogx/R$color;->black:I
  :L7
  .line 424
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->txtInfo:Landroid/widget/TextView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 425
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    invoke-interface { v2, v0 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->setColor(I)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    goto :L16
  :L8
  .line 427
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L12
  .line 428
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    if-eqz v0, :L11
  .line 429
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3100(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
    move-result v2
    if-ne v2, v1, :L9
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/kongzue/dialogx/R$color;->dialogxWaitBkgDark:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
    goto :L10
  :L9
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3200(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
    move-result v2
  :L10
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  :L11
  .line 430
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    invoke-interface { v0, v1 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->setColor(I)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
  .line 431
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->txtInfo:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L16
  :L12
  .line 433
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    if-eqz v0, :L15
  .line 434
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3300(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
    move-result v2
    if-ne v2, v1, :L13
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/kongzue/dialogx/R$color;->dialogxWaitBkgLight:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
    goto :L14
  :L13
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3400(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
    move-result v2
  :L14
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  :L15
  .line 435
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    const/high16 v2, -256
    invoke-interface { v0, v2 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->setColor(I)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
  .line 436
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->txtInfo:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  :L16
  .line 439
    sget v0, Lcom/kongzue/dialogx/DialogX;->tipProgressColor:I
    if-eq v0, v1, :L17
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    sget v2, Lcom/kongzue/dialogx/DialogX;->tipProgressColor:I
    invoke-interface { v0, v2 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->setColor(I)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
  :L17
  .line 441
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->waitProgress:F
    const/4 v2, 0
    cmpl-float v0, v0, v2
    if-ltz v0, :L18
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->waitProgress:F
    const/high16 v2, 16256
    cmpg-float v0, v0, v2
    if-gtz v0, :L18
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->oldProgress:F
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog;->waitProgress:F
    cmpl-float v0, v0, v2
    if-eqz v0, :L18
  .line 442
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog;->waitProgress:F
    invoke-interface { v0, v2 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->progress(F)V
  .line 443
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->waitProgress:F
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->oldProgress:F
  :L18
  .line 445
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundRadius:F
    const/high16 v2, -16512
    cmpl-float v0, v0, v2
    if-lez v0, :L20
  .line 446
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    if-eqz v0, :L19
  .line 447
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundRadius:F
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setRadiusPx(F)V
  :L19
  .line 450
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$4;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$4;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 456
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setClipToOutline(Z)V
  :L20
  .line 460
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->txtInfo:Landroid/widget/TextView;
    iget-object v3, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
    invoke-static { v0, v2, v3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3500(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 461
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->txtInfo:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .line 463
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->maskColor:I
    if-eq v0, v1, :L21
  .line 464
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->maskColor:I
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBackgroundColor(I)V
  :L21
  .line 467
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    const/16 v1, 8
    const/4 v2, 0
    if-eqz v0, :L22
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L22
  .line 468
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxCustomView:Landroid/widget/RelativeLayout;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0, v3, v4 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 469
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxCustomView:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
  .line 470
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxProgress:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
    goto :L23
  :L22
  .line 472
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxCustomView:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
  .line 473
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxProgress:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
  :L23
  .line 476
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-boolean v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->bkgInterceptTouch:Z
    if-eqz v0, :L25
  .line 477
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isCancelable()Z
    move-result v0
    if-eqz v0, :L24
  .line 478
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$5;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$5;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L26
  :L24
  .line 487
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L26
  :L25
  .line 490
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setClickable(Z)V
  :L26
  .line 492
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3600(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
  :L27
    return-void
.end method

.method public showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "tip"
    }
  .end annotation
  .registers 3
  .line 611
    new-instance v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$4500(Ljava/lang/Runnable;)V
    return-void
.end method
