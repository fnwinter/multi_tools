.class public Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
.super Lcom/kongzue/dialogx/interfaces/BaseDialog;
.source "FullScreenDialog.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
  }
.end annotation

.field public static overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.field public static overrideEnterDuration:I = -1

.field public static overrideExitDuration:I = -1

.field protected allowInterceptTouch:Z

.field protected backgroundRadius:F

.field protected dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;

.field protected dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
.end field

.field private dialogView:Landroid/view/View;

.field protected dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected hideWithExitAnim:Z

.field protected hideZoomBackground:Z

.field private isHide:Z

.field protected me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;

.field protected onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected constructor <init>()V
  .registers 2
  .line 68
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/high16 v0, -16512
  .line 58
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundRadius:F
    const/4 v0, 1
  .line 59
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->allowInterceptTouch:Z
  .line 65
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    return-void
.end method

.method public constructor <init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 81
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/high16 v0, -16512
  .line 58
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundRadius:F
    const/4 v0, 1
  .line 59
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->allowInterceptTouch:Z
  .line 65
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .line 82
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroid/view/View;
  .registers 1
  .line 48
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    return-object p0
.end method

.method static synthetic access$1000(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 48
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Z)Z
  .registers 2
  .line 48
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$1200(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
  .registers 1
  .line 48
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onDialogInit()V
    return-void
.end method

.method static synthetic access$1300(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)I
  .registers 1
  .line 48
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1400(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)I
  .registers 1
  .line 48
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1500(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
  .registers 1
  .line 48
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onDialogRefreshUI()V
    return-void
.end method

.method static synthetic access$1600(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Z
  .registers 1
  .line 48
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dismissAnimFlag:Z
    return p0
.end method

.method static synthetic access$1702(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Z)Z
  .registers 2
  .line 48
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dismissAnimFlag:Z
    return p1
.end method

.method static synthetic access$1800(Landroid/view/View;)V
  .registers 1
  .line 48
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dismiss(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$1900(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
  .registers 3
  .line 48
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2000(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
  .registers 3
  .line 48
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$202(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Z)Z
  .registers 2
  .line 48
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->preShow:Z
    return p1
.end method

.method static synthetic access$2200(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
  .registers 3
  .line 48
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2300(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
  .registers 3
  .line 48
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$300(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 48
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$400(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
  .registers 1
  .line 48
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onDialogShow()V
    return-void
.end method

.method static synthetic access$502(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Z)Z
  .registers 2
  .line 48
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$700(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 48
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$800(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
  .registers 3
  .line 48
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$900(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
  .registers 3
  .line 48
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .registers 1
  .line 74
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;-><init>()V
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;"
    }
  .end annotation
  .registers 2
  .line 78
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
    return-object v0
.end method

.method public static show(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;"
    }
  .end annotation
  .registers 2
  .line 86
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 87
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->show()Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    return-object v0
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 438
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public dismiss()V
  .registers 2
  .line 452
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$2;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$2;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getBackgroundColor()I
  .registers 2
  .line 530
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundColor:I
    return v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 519
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 520
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
  .registers 2
  .line 509
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    return-object v0
.end method

.method public getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 462
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    if-nez v0, :L0
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$3;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
  :L0
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 663
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getEnterAnimDuration()J
  .registers 3
  .line 546
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method public getExitAnimDuration()J
  .registers 3
  .line 555
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method public getOnBackPressedListener()Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 473
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object v0
.end method

.method public getOnBackgroundMaskClickListener()Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 634
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object v0
.end method

.method public getRadius()F
  .registers 2
  .line 649
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundRadius:F
    return v0
.end method

.method public hide()V
  .registers 3
    const/4 v0, 1
  .line 592
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isHide:Z
    const/4 v0, 0
  .line 593
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->hideWithExitAnim:Z
  .line 594
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 595
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
    return-void
.end method

.method public hideWithExitAnim()V
  .registers 4
    const/4 v0, 1
  .line 602
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->hideWithExitAnim:Z
  .line 603
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isHide:Z
  .line 604
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 605
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$4;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$4;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  :L0
    return-void
.end method

.method public isAllowInterceptTouch()Z
  .registers 2
  .line 653
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->allowInterceptTouch:Z
    return v0
.end method

.method public isCancelable()Z
  .registers 5
  .line 493
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 494
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
  .line 496
    sget-object v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-eqz v0, :L5
  .line 497
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
  :L5
  .line 499
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->cancelable:Z
    return v0
.end method

.method public isHideZoomBackground()Z
  .registers 2
  .line 564
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->hideZoomBackground:Z
    return v0
.end method

.method public refreshUI()V
  .registers 2
  .line 442
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 443
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$1;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$1;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .registers 2
  .line 524
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 525
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public restartDialog()V
  .registers 3
  .line 575
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L0
  .line 576
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dismiss(Landroid/view/View;)V
    const/4 v0, 0
  .line 577
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isShow:Z
  :L0
  .line 579
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    if-eqz v0, :L1
  .line 580
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->removeAllViews()V
  :L1
    const-wide/16 v0, 0
  .line 582
    iput-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->enterAnimDuration:J
  .line 583
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L2
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_fullscreen:I
    goto :L3
  :L2
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_fullscreen_dark:I
  :L3
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
  .line 584
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
  .line 585
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L4
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L4
  .line 586
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->show(Landroid/view/View;)V
    return-void
.end method

.method public setAllowInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "allowInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 657
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->allowInterceptTouch:Z
  .line 658
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 534
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundColor:I
  .line 535
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColorRes"
    }
  .end annotation
  .registers 2
  .line 540
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getColor(I)I
    move-result p1
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundColor:I
  .line 541
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelable(Z)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelable"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 503
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 504
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;"
    }
  .end annotation
  .registers 2
  .line 513
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 514
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 629
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogLifecycleCallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;"
    }
  .end annotation
  .registers 3
  .line 467
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 468
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isShow:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogXAnimImpl"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;"
    }
  .end annotation
  .registers 2
  .line 667
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 550
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->enterAnimDuration:J
    return-object p0
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 559
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->exitAnimDuration:J
    return-object p0
.end method

.method public setHideZoomBackground(Z)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "hideZoomBackground"
    }
  .end annotation
  .registers 2
  .line 568
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->hideZoomBackground:Z
  .line 569
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 623
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->maxWidth:I
  .line 624
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;"
    }
  .end annotation
  .registers 2
  .line 477
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .line 478
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackgroundMaskClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;"
    }
  .end annotation
  .registers 2
  .line 638
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 643
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundRadius:F
  .line 644
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
    return-object p0
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 483
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 488
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method public show()Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
  .registers 4
  .line 92
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isHide:Z
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isShow:Z
    if-eqz v0, :L2
  .line 93
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->hideWithExitAnim:Z
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 94
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 95
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    goto :L1
  :L0
  .line 97
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L1
    return-object p0
  :L2
  .line 101
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 102
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L5
  .line 103
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_fullscreen:I
    goto :L4
  :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_fullscreen_dark:I
  :L4
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
  .line 104
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
  .line 105
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L5
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L5
  .line 107
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->show(Landroid/view/View;)V
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 48
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->show()Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    move-result-object v0
    return-object v0
.end method

.method public show(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 4
  .line 112
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 113
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L2
  .line 114
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L0
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_fullscreen:I
    goto :L1
  :L0
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_fullscreen_dark:I
  :L1
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
  .line 115
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
  .line 116
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L2
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L2
  .line 118
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogView:Landroid/view/View;
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->show(Landroid/app/Activity;Landroid/view/View;)V
    return-void
.end method

.method protected shutdown()V
  .registers 1
  .line 619
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dismiss()V
    return-void
.end method
