.class public Lcom/kongzue/dialogx/dialogs/WaitDialog;
.super Lcom/kongzue/dialogx/interfaces/BaseDialog;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;,
    Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
  }
.end annotation

.field protected static me:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
.end field

.field public static overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.field public static overrideEnterAnimRes:I = 0

.field public static overrideEnterDuration:I = -1

.field public static overrideExitAnimRes:I = 0

.field public static overrideExitDuration:I = -1

.field protected backgroundRadius:F

.field protected bkgInterceptTouch:Z

.field protected customEnterAnimResId:I

.field protected customExitAnimResId:I

.field protected dialogImpl:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;",
      ">;"
    }
  .end annotation
.end field

.field protected dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
.end field

.field private dialogView:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field protected dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected maskColor:I

.field protected message:Ljava/lang/CharSequence;

.field protected messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.field protected readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;

.field protected showType:I

.field protected tipShowDuration:J

.field protected waitProgress:F

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected constructor <init>()V
  .registers 4
  .line 93
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 59
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->bkgInterceptTouch:Z
    const/high16 v0, -16512
  .line 63
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundRadius:F
    const-wide/16 v1, 1500
  .line 82
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->tipShowDuration:J
  .line 83
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->waitProgress:F
    const/4 v0, -1
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showType:I
  .line 86
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->maskColor:I
  .line 94
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelableTipDialog:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->cancelable:Z
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$100(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1100(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1202(Lcom/kongzue/dialogx/dialogs/WaitDialog;I)I
  .registers 2
  .line 52
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
    return p1
.end method

.method static synthetic access$1300(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1400(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1500(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1602(Lcom/kongzue/dialogx/dialogs/WaitDialog;Z)Z
  .registers 2
  .line 52
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$1702(Lcom/kongzue/dialogx/dialogs/WaitDialog;Z)Z
  .registers 2
  .line 52
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->preShow:Z
    return p1
.end method

.method static synthetic access$1800(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$1900(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
  .registers 1
  .line 52
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onDialogShow()V
    return-void
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$2000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$2102(Lcom/kongzue/dialogx/dialogs/WaitDialog;Z)Z
  .registers 2
  .line 52
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$2200(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Ljava/lang/ref/WeakReference;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogView:Ljava/lang/ref/WeakReference;
    return-object p0
.end method

.method static synthetic access$2202(Lcom/kongzue/dialogx/dialogs/WaitDialog;Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
  .registers 2
  .line 52
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogView:Ljava/lang/ref/WeakReference;
    return-object p1
.end method

.method static synthetic access$2300(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$2400(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
  .registers 1
  .line 52
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onDialogInit()V
    return-void
.end method

.method static synthetic access$2500(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$2600(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$2700(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2800(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2900(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$300(Landroid/view/View;)V
  .registers 1
  .line 52
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$3000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$3100(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$3200(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$3300(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$3400(Lcom/kongzue/dialogx/dialogs/WaitDialog;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$3500(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 52
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$3600(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
  .registers 1
  .line 52
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onDialogRefreshUI()V
    return-void
.end method

.method static synthetic access$3700(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Z
  .registers 1
  .line 52
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismissAnimFlag:Z
    return p0
.end method

.method static synthetic access$3802(Lcom/kongzue/dialogx/dialogs/WaitDialog;Z)Z
  .registers 2
  .line 52
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismissAnimFlag:Z
    return p1
.end method

.method static synthetic access$3900(Landroid/view/View;)V
  .registers 1
  .line 52
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$400(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)J
  .registers 3
  .line 52
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$4100(Lcom/kongzue/dialogx/dialogs/WaitDialog;)J
  .registers 3
  .line 52
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$4200(Lcom/kongzue/dialogx/dialogs/WaitDialog;)J
  .registers 3
  .line 52
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$4300(Lcom/kongzue/dialogx/dialogs/WaitDialog;)J
  .registers 3
  .line 52
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$4400(Ljava/lang/Runnable;J)V
  .registers 3
  .line 52
    invoke-static { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->runOnMainDelay(Ljava/lang/Runnable;J)V
    return-void
.end method

.method static synthetic access$4500(Ljava/lang/Runnable;)V
  .registers 1
  .line 52
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method static synthetic access$500(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$600(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$700(Landroid/app/Activity;Landroid/view/View;)V
  .registers 2
  .line 52
    invoke-static { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Landroid/app/Activity;Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$800(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$900(Lcom/kongzue/dialogx/dialogs/WaitDialog;Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
  .registers 2
  .line 52
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setDialogImpl(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
    return-void
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .registers 1
  .line 103
    new-instance v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;-><init>()V
    return-object v0
.end method

.method public static dismiss()V
  .registers 1
  .line 709
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->doDismiss()V
    return-void
.end method

.method public static dismiss(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 1
  .line 713
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstance(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    if-eqz p0, :L0
  .line 714
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->doDismiss()V
  :L0
    return-void
.end method

.method public static getInstance()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .registers 1
  .line 927
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    return-object v0
.end method

.method public static getInstance(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 4
  .line 988
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getRunningDialogList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 989
    instance-of v2, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    if-eqz v2, :L0
  .line 990
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow()Z
    move-result v2
    if-eqz v2, :L0
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v2
    if-ne v2, p0, :L0
  .line 991
    check-cast v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-object v1
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method public static getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 4
  .line 977
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getRunningDialogList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 978
    instance-of v2, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    if-eqz v2, :L0
  .line 979
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow()Z
    move-result v2
    if-eqz v2, :L0
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v2
    if-ne v2, p0, :L0
  .line 980
    check-cast v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-object v1
  :L1
  .line 984
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static getMessage()Ljava/lang/CharSequence;
  .registers 1
  .line 794
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public static getType()I
  .registers 1
  .line 943
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showType:I
    return v0
.end method

.method protected static instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .registers 2
  .line 98
    new-instance v0, Ljava/lang/ref/WeakReference;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;-><init>()V
    invoke-direct { v0, v1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me:Ljava/lang/ref/WeakReference;
  .line 99
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-object v0
.end method

.method protected static me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .registers 4
  .line 718
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getRunningDialogList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 719
    instance-of v2, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    if-eqz v2, :L0
  .line 720
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow()Z
    move-result v2
    if-eqz v2, :L0
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v2
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v3
    if-ne v2, v3, :L0
  .line 721
    check-cast v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-object v1
  :L1
  .line 725
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L3
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L2
    goto :L3
  :L2
  .line 728
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-object v0
  :L3
  .line 726
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    return-object v0
.end method

.method protected static noInstance()Z
  .registers 3
  .line 963
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    instance-of v0, v0, Landroid/app/Activity;
    if-eqz v0, :L0
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstance(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    if-eqz v0, :L0
    return v1
  :L0
  .line 966
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L1
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v0
    if-eqz v0, :L1
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v2
    if-eq v0, v2, :L2
  :L1
    const/4 v1, 1
  :L2
    return v1
.end method

.method protected static noInstance(Landroid/app/Activity;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 3
  .line 970
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstance(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    if-eqz v0, :L0
    return v1
  :L0
  .line 973
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L1
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v0
    if-eqz v0, :L1
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v0
    if-eq v0, p0, :L2
  :L1
    const/4 v1, 1
  :L2
    return v1
.end method

.method private setDialogImpl(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "d"
    }
  .end annotation
  .registers 3
  .line 670
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogImpl:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eq v0, p1, :L0
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogImpl:Ljava/lang/ref/WeakReference;
  :L0
    return-void
.end method

.method public static setMessage(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 804
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->preMessage(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 805
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
  .line 806
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 798
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->preMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 799
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
  .line 800
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "progress"
    }
  .end annotation
  .registers 4
  .line 189
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 190
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 191
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 192
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    invoke-virtual { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setProgress(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 193
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Z)V
  .line 194
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 4
  .line 124
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 125
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 126
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p0, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 127
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Z)V
  .line 128
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(IF)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "messageResId",
      "progress"
    }
  .end annotation
  .registers 5
  .line 160
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 161
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 162
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p0, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 163
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setProgress(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 164
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Z)V
  .line 165
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/app/Activity;F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "activity",
      "progress"
    }
  .end annotation
  .registers 5
  .line 179
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 180
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 181
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 182
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 183
    invoke-virtual { v1, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setProgress(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    if-eqz v0, :L1
  .line 184
    invoke-static { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Landroid/app/Activity;I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "activity",
      "messageResId"
    }
  .end annotation
  .registers 5
  .line 132
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 133
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 134
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 135
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    if-eqz v0, :L1
  .line 136
    invoke-static { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Landroid/app/Activity;IF)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "activity",
      "messageResId",
      "progress"
    }
  .end annotation
  .registers 6
  .line 169
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 170
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 171
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 172
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 173
    invoke-virtual { v1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setProgress(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    if-eqz v0, :L1
  .line 174
    invoke-static { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "activity",
      "message"
    }
  .end annotation
  .registers 5
  .line 115
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 116
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 117
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 118
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    if-eqz v0, :L1
  .line 119
    invoke-static { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/CharSequence;F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "activity",
      "message",
      "progress"
    }
  .end annotation
  .registers 6
  .line 150
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 151
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 152
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 153
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 154
    invoke-virtual { v1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setProgress(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    if-eqz v0, :L1
  .line 155
    invoke-static { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 4
  .line 107
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 108
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 109
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p0, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 110
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Z)V
  .line 111
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Ljava/lang/CharSequence;F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "message",
      "progress"
    }
  .end annotation
  .registers 5
  .line 141
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 142
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 143
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->NONE:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p0, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 144
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setProgress(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 145
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showWithInstance(Z)V
  .line 146
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method protected static showWithInstance(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "instance",
      "activity"
    }
  .end annotation
  .registers 2
    if-nez p1, :L0
  .line 1008
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    goto :L1
  :L0
  .line 1010
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L1
    return-void
.end method

.method protected static showWithInstance(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "noInstance"
    }
  .end annotation
  .registers 1
    if-eqz p0, :L0
  .line 1000
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    goto :L1
  :L0
  .line 1002
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
  :L1
    return-void
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 675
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

.method public doDismiss()V
  .registers 2
  .line 698
    new-instance v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$4;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getBackgroundColor()I
  .registers 2
  .line 886
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
    return v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 865
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 866
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
  .registers 2
  .line 854
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogImpl:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 855
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    return-object v0
.end method

.method public getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 843
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    if-nez v0, :L0
    new-instance v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$5;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$5;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
  :L0
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1100
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getExitAnimDuration()J
  .registers 3
  .line 913
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method public getMessageContent()Ljava/lang/CharSequence;
  .registers 2
  .line 1081
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getMessageTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1059
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getOnBackPressedListener()Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 876
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object v0
.end method

.method public getOnBackgroundMaskClickListener()Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1040
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object v0
.end method

.method public getProgress()F
  .registers 2
  .line 198
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->waitProgress:F
    return v0
.end method

.method public getRadius()F
  .registers 2
  .line 1096
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundRadius:F
    return v0
.end method

.method protected getWaitDialogView()Landroid/view/View;
  .registers 2
  .line 210
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogView:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 211
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    return-object v0
.end method

.method public isBkgInterceptTouch()Z
  .registers 2
  .line 1031
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->bkgInterceptTouch:Z
    return v0
.end method

.method public isCancelable()Z
  .registers 5
  .line 810
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 811
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
  .line 813
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-eqz v0, :L5
  .line 814
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
  :L5
  .line 816
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelableTipDialog:Z
    return v0
.end method

.method public isLightTheme()Z
  .registers 3
  .line 680
    sget-object v0, Lcom/kongzue/dialogx/DialogX;->tipTheme:Lcom/kongzue/dialogx/DialogX$THEME;
    if-nez v0, :L0
  .line 681
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isLightTheme()Z
    move-result v0
    return v0
  :L0
  .line 683
    sget-object v0, Lcom/kongzue/dialogx/DialogX;->tipTheme:Lcom/kongzue/dialogx/DialogX$THEME;
    sget-object v1, Lcom/kongzue/dialogx/DialogX$THEME;->LIGHT:Lcom/kongzue/dialogx/DialogX$THEME;
    if-ne v0, v1, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method protected preMessage(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 838
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
    return-object p0
.end method

.method protected preMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 833
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
    return-object p0
.end method

.method public refreshUI()V
  .registers 2
  .line 688
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 689
    new-instance v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$3;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .registers 2
  .line 870
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 871
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public restartDialog()V
  .registers 1
  .line 923
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-void
.end method

.method public setAnimResId(II)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "enterResId",
      "exitResId"
    }
  .end annotation
  .registers 3
  .line 947
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->customEnterAnimResId:I
  .line 948
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->customExitAnimResId:I
    return-object p0
.end method

.method public setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 890
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
  .line 891
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColorResId"
    }
  .end annotation
  .registers 2
  .line 896
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getColor(I)I
    move-result p1
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundColor:I
  .line 897
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 1035
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->bkgInterceptTouch:Z
    return-object p0
.end method

.method public setCancelable(Z)Lcom/kongzue/dialogx/dialogs/WaitDialog;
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
  .line 820
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 821
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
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
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;"
    }
  .end annotation
  .registers 2
  .line 859
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 860
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 1026
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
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
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;"
    }
  .end annotation
  .registers 3
  .line 848
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 849
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isShow:Z
    if-eqz v0, :L0
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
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
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;"
    }
  .end annotation
  .registers 2
  .line 1104
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 908
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->enterAnimDuration:J
    return-object p0
.end method

.method public setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterResId"
    }
  .end annotation
  .registers 2
  .line 953
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->customEnterAnimResId:I
    return-object p0
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 917
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->exitAnimDuration:J
    return-object p0
.end method

.method public setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitResId"
    }
  .end annotation
  .registers 2
  .line 958
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->customExitAnimResId:I
    return-object p0
.end method

.method public setMaskColor(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 902
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->maskColor:I
  .line 903
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 1020
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->maxWidth:I
  .line 1021
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessageContent(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 1075
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
  .line 1076
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessageContent(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 1069
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
  .line 1070
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageTextInfo"
    }
  .end annotation
  .registers 2
  .line 1063
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 1064
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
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
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;"
    }
  .end annotation
  .registers 2
  .line 880
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .line 881
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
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
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;"
    }
  .end annotation
  .registers 2
  .line 1044
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public setProgress(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "waitProgress"
    }
  .end annotation
  .registers 2
  .line 202
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->waitProgress:F
  .line 203
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 1090
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->backgroundRadius:F
  .line 1091
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-object p0
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 1049
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 1054
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method protected setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "messageResId",
      "type"
    }
  .end annotation
  .registers 3
  .line 783
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
  .line 784
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 785
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-void
.end method

.method protected setTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "type"
    }
  .end annotation
  .registers 2
  .line 773
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    return-void
.end method

.method protected setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "message",
      "type"
    }
  .end annotation
  .registers 3
  .line 777
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
  .line 778
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 779
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
    return-void
.end method

.method protected setTipShowDuration(J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipShowDuration"
    }
  .end annotation
  .registers 3
  .line 789
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->tipShowDuration:J
  .line 790
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    return-void
.end method

.method public setTipType(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "type"
    }
  .end annotation
  .registers 2
  .line 1085
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    return-object p0
.end method

.method protected setWaitDialogView(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 3
  .line 215
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogView:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public show()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .registers 2
  .line 219
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 220
    new-instance v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-object p0
.end method

.method public show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 3
  .line 241
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 242
    new-instance v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/app/Activity;)V
    invoke-virtual { p1, v0 }, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 52
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    return-object v0
.end method

.method protected showTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "messageResId",
      "type"
    }
  .end annotation
  .registers 4
  .line 748
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ordinal()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showType:I
  .line 749
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
  .line 750
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
  .line 751
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-void
.end method

.method protected showTip(Landroid/app/Activity;ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "activity",
      "messageResId",
      "type"
    }
  .end annotation
  .registers 5
  .line 755
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ordinal()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showType:I
  .line 756
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getString(I)Ljava/lang/String;
    move-result-object p2
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
  .line 757
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
  .line 758
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-void
.end method

.method protected showTip(Landroid/app/Activity;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "activity",
      "message",
      "type"
    }
  .end annotation
  .registers 5
  .line 741
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ordinal()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showType:I
  .line 742
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
  .line 743
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
  .line 744
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-void
.end method

.method protected showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "type"
    }
  .end annotation
  .registers 3
  .line 762
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 765
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ordinal()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showType:I
  .line 766
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
  .line 767
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L1
  .line 768
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  :L1
    return-void
.end method

.method protected showTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "message",
      "type"
    }
  .end annotation
  .registers 4
  .line 734
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ordinal()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showType:I
  .line 735
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->message:Ljava/lang/CharSequence;
  .line 736
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
  .line 737
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-void
.end method

.method protected shutdown()V
  .registers 1
  .line 1016
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    return-void
.end method
