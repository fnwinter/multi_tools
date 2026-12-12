.class Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BottomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->onShow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 342
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 9
  .line 345
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$600(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->messageDialogBlurSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$700(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->messageDialogBlurSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackground()Z
    move-result v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCancel:Landroid/view/ViewGroup;
    if-eqz v0, :L4
  .line 346
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$800(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->messageDialogBlurSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurForwardColorRes(Z)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
  .line 347
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    new-instance v2, Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object v3
    const/4 v4, 0
    invoke-direct { v2, v3, v4 }, Lcom/kongzue/dialogx/util/views/BlurView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    iput-object v2, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
  .line 348
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v3
    invoke-direct { v1, v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 349
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$900(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v3
    const/4 v5, -1
    if-ne v3, v5, :L0
    move v3, v0
    goto :L1
  :L0
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$1000(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v3
  :L1
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  .line 350
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    const-string v3, "blurView"
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/util/views/BlurView;->setTag(Ljava/lang/Object;)V
  .line 351
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v6 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$1100(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v6
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->messageDialogBlurSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v6
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackgroundRoundRadiusPx()I
    move-result v6
    int-to-float v6, v6
    invoke-virtual { v2, v6 }, Lcom/kongzue/dialogx/util/views/BlurView;->setRadiusPx(F)V
  .line 352
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBody:Landroid/view/ViewGroup;
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    const/4 v7, 0
    invoke-virtual { v2, v6, v7, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 354
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    new-instance v2, Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v6, v6, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCancel:Landroid/view/ViewGroup;
    invoke-virtual { v6 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-direct { v2, v6, v4 }, Lcom/kongzue/dialogx/util/views/BlurView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    iput-object v2, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->cancelBlurView:Lcom/kongzue/dialogx/util/views/BlurView;
  .line 355
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCancel:Landroid/view/ViewGroup;
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getWidth()I
    move-result v2
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCancel:Landroid/view/ViewGroup;
    invoke-virtual { v4 }, Landroid/view/ViewGroup;->getHeight()I
    move-result v4
    invoke-direct { v1, v2, v4 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 356
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->cancelBlurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v4 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$1200(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v4
    if-ne v4, v5, :L2
    goto :L3
  :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$1300(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
    move-result v0
  :L3
    invoke-virtual { v2, v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  .line 357
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->cancelBlurView:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/util/views/BlurView;->setTag(Ljava/lang/Object;)V
  .line 358
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->cancelBlurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$1400(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->messageDialogBlurSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackgroundRoundRadiusPx()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setRadiusPx(F)V
  .line 359
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCancel:Landroid/view/ViewGroup;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->cancelBlurView:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v0, v2, v7, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L4
  .line 361
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$1500(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
    return-void
.end method
