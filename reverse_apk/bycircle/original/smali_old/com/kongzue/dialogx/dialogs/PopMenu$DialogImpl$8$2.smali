.class Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->doShowAnim(Lcom/kongzue/dialogx/dialogs/PopMenu;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 644
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .line 648
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
  .line 649
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
  .line 650
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackground()Z
    move-result v0
    if-eqz v0, :L2
  .line 652
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurForwardColorRes(Z)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
  .line 653
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    new-instance v2, Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object v3
    const/4 v4, 0
    invoke-direct { v2, v3, v4 }, Lcom/kongzue/dialogx/util/views/BlurView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    invoke-static { v1, v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2202(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;Lcom/kongzue/dialogx/util/views/BlurView;)Lcom/kongzue/dialogx/util/views/BlurView;
  .line 654
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v3
    invoke-direct { v1, v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 655
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2200(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
    move-result-object v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$2500(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
    move-result v3
    const/4 v4, -1
    if-ne v3, v4, :L0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$2600(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
    move-result v0
  :L1
    invoke-virtual { v2, v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  .line 656
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2200(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
    move-result-object v0
    const-string v2, "blurView"
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setTag(Ljava/lang/Object;)V
  .line 657
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2200(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
    move-result-object v0
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackgroundRoundRadiusPx()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setRadiusPx(F)V
  .line 658
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v0
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2200(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v0, v2, v3, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L2
    return-void
.end method
