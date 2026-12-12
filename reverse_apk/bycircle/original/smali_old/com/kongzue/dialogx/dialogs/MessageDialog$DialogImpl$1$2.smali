.class Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->onShow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 348
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .line 351
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->messageDialogBlurSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurForwardColorRes(Z)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
  .line 352
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    new-instance v2, Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object v3
    const/4 v4, 0
    invoke-direct { v2, v3, v4 }, Lcom/kongzue/dialogx/util/views/BlurView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    iput-object v2, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
  .line 353
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v3
    invoke-direct { v1, v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    const/16 v2, 13
  .line 354
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 355
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$900(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
    move-result v3
    const/4 v4, -1
    if-ne v3, v4, :L0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$1000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
    move-result v0
  :L1
    invoke-virtual { v2, v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  .line 356
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    const-string v2, "blurView"
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setTag(Ljava/lang/Object;)V
  .line 357
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$1100(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->messageDialogBlurSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackgroundRoundRadiusPx()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setRadiusPx(F)V
  .line 358
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    const/4 v3, 0
    invoke-virtual { v0, v2, v3, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 360
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$2;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$1200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
    return-void
.end method
