.class Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 596
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 8
  .line 599
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .line 606
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->onlyOnePopNotification:Z
    const/4 v1, 0
    if-nez v0, :L1
  .line 607
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    if-eqz v0, :L1
    move v0, v1
  :L0
  .line 608
    sget-object v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-ge v0, v2, :L1
  .line 609
    sget-object v2, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    invoke-interface { v2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 610
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/ViewGroup;->getHeight()I
    move-result v3
    invoke-static { v2, v3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1000(Lcom/kongzue/dialogx/dialogs/PopNotification;I)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 615
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 616
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 617
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackground()Z
    move-result v0
    if-eqz v0, :L4
  .line 619
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$500(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v0
    const-string v2, "blurBody"
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 620
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v3
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v4
    invoke-virtual { v3, v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurForwardColorRes(Z)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
  .line 621
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    new-instance v4, Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object v5
    const/4 v6, 0
    invoke-direct { v4, v5, v6 }, Lcom/kongzue/dialogx/util/views/BlurView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    iput-object v4, v3, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
  .line 622
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { v4 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/view/ViewGroup;->getWidth()I
    move-result v4
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { v5 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/view/ViewGroup;->getHeight()I
    move-result v5
    invoke-direct { v3, v4, v5 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 623
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v5 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1100(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
    move-result v5
    const/4 v6, -1
    if-ne v5, v6, :L2
    goto :L3
  :L2
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1200(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
    move-result v2
  :L3
    invoke-virtual { v4, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  .line 624
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    const-string v4, "blurView"
    invoke-virtual { v2, v4 }, Lcom/kongzue/dialogx/util/views/BlurView;->setTag(Ljava/lang/Object;)V
  .line 625
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackgroundRoundRadiusPx()I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { v2, v4 }, Lcom/kongzue/dialogx/util/views/BlurView;->setRadiusPx(F)V
  .line 626
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setContentView(Landroid/view/View;)V
  .line 627
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v0, v2, v1, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L4
  .line 629
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$1300(Lcom/kongzue/dialogx/dialogs/PopNotification;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
    return-void
.end method
