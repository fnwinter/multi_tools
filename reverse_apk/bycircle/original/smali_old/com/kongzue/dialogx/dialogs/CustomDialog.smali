.class public Lcom/kongzue/dialogx/dialogs/CustomDialog;
.super Lcom/kongzue/dialogx/interfaces/BaseDialog;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;,
    Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
  }
.end annotation

.field public static overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.field public static overrideEnterAnimRes:I = 0

.field public static overrideEnterDuration:I = -1

.field public static overrideExitAnimRes:I = 0

.field public static overrideExitDuration:I = -1

.field protected align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;

.field protected alignViewGravity:I

.field protected autoUnsafePlacePadding:Z

.field protected baseView:Landroid/view/View;

.field protected baseViewLoc:[I

.field protected bkgInterceptTouch:Z

.field protected dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;

.field protected dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
.end field

.field private dialogView:Landroid/view/View;

.field protected dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected enterAnimResId:I

.field protected exitAnimResId:I

.field protected height:I

.field protected hideWithExitAnim:Z

.field private isHide:Z

.field protected marginRelativeBaseView:[I

.field protected maskColor:I

.field protected me:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.field protected onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.field protected width:I

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected constructor <init>()V
  .registers 3
  .line 91
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 50
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .line 52
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
  .line 53
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
  .line 54
    sget-object v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;->CENTER:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    const/4 v0, 1
  .line 55
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->autoUnsafePlacePadding:Z
    const/4 v1, 0
  .line 57
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->maskColor:I
  .line 59
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->bkgInterceptTouch:Z
    const/4 v0, -1
  .line 64
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->alignViewGravity:I
  .line 65
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->width:I
  .line 66
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->height:I
    const/4 v0, 4
  .line 68
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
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
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 102
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 50
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .line 52
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
  .line 53
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
  .line 54
    sget-object v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;->CENTER:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    const/4 v0, 1
  .line 55
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->autoUnsafePlacePadding:Z
    const/4 v1, 0
  .line 57
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->maskColor:I
  .line 59
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->bkgInterceptTouch:Z
    const/4 v0, -1
  .line 64
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->alignViewGravity:I
  .line 65
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->width:I
  .line 66
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->height:I
    const/4 v0, 4
  .line 68
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
  .line 103
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method static synthetic access$002(Lcom/kongzue/dialogx/dialogs/CustomDialog;Z)Z
  .registers 2
  .line 40
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$1002(Lcom/kongzue/dialogx/dialogs/CustomDialog;Z)Z
  .registers 2
  .line 40
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismissAnimFlag:Z
    return p1
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/dialogs/CustomDialog;Z)Z
  .registers 2
  .line 40
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->preShow:Z
    return p1
.end method

.method static synthetic access$1100(Lcom/kongzue/dialogx/dialogs/CustomDialog;)Landroid/view/View;
  .registers 1
  .line 40
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    return-object p0
.end method

.method static synthetic access$1200(Landroid/view/View;)V
  .registers 1
  .line 40
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$1300(Lcom/kongzue/dialogx/dialogs/CustomDialog;)J
  .registers 3
  .line 40
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$1400(Lcom/kongzue/dialogx/dialogs/CustomDialog;)J
  .registers 3
  .line 40
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$1500(Lcom/kongzue/dialogx/dialogs/CustomDialog;)J
  .registers 3
  .line 40
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$1600(Lcom/kongzue/dialogx/dialogs/CustomDialog;)J
  .registers 3
  .line 40
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/dialogs/CustomDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 40
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$300(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 1
  .line 40
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onDialogShow()V
    return-void
.end method

.method static synthetic access$402(Lcom/kongzue/dialogx/dialogs/CustomDialog;Z)Z
  .registers 2
  .line 40
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$500(Lcom/kongzue/dialogx/dialogs/CustomDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 40
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$600(Lcom/kongzue/dialogx/dialogs/CustomDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 40
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$700(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 1
  .line 40
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onDialogInit()V
    return-void
.end method

.method static synthetic access$800(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 1
  .line 40
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onDialogRefreshUI()V
    return-void
.end method

.method static synthetic access$900(Lcom/kongzue/dialogx/dialogs/CustomDialog;)Z
  .registers 1
  .line 40
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismissAnimFlag:Z
    return p0
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .registers 1
  .line 95
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;-><init>()V
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;"
    }
  .end annotation
  .registers 2
  .line 99
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;"
    }
  .end annotation
  .registers 2
  .line 107
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 108
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-object v0
.end method

.method public static show(Lcom/kongzue/dialogx/interfaces/OnBindView;Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onBindView",
      "align"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;",
      ")",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;"
    }
  .end annotation
  .registers 3
  .line 113
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 114
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
  .line 115
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-object v0
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 549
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
  .line 563
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$3;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getAlign()Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
  .registers 2
  .line 665
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    return-object v0
.end method

.method public getAlignBaseViewGravity()I
  .registers 2
  .line 789
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->alignViewGravity:I
    return v0
.end method

.method public getBaseView()Landroid/view/View;
  .registers 2
  .line 894
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    return-object v0
.end method

.method public getBaseViewMargin()[I
  .registers 2
  .line 837
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    return-object v0
.end method

.method public getBaseViewMarginBottom(I)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginLeft"
    }
  .end annotation
  .registers 3
  .line 890
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    const/4 v0, 3
    aget p1, p1, v0
    return p1
.end method

.method public getBaseViewMarginLeft(I)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginLeft"
    }
  .end annotation
  .registers 3
  .line 878
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    const/4 v0, 0
    aget p1, p1, v0
    return p1
.end method

.method public getBaseViewMarginRight(I)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginLeft"
    }
  .end annotation
  .registers 3
  .line 886
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    const/4 v0, 2
    aget p1, p1, v0
    return p1
.end method

.method public getBaseViewMarginTop(I)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginLeft"
    }
  .end annotation
  .registers 3
  .line 882
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    const/4 v0, 1
    aget p1, p1, v0
    return p1
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 630
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 631
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
  .registers 2
  .line 620
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    return-object v0
.end method

.method public getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 573
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    if-nez v0, :L0
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$4;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  :L0
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 939
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getEnterAnimDuration()J
  .registers 3
  .line 701
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method public getEnterAnimResId()I
  .registers 2
  .line 641
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
    return v0
.end method

.method public getExitAnimDuration()J
  .registers 3
  .line 710
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method public getExitAnimResId()I
  .registers 2
  .line 650
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
    return v0
.end method

.method public getHeight()I
  .registers 2
  .line 914
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->height:I
    return v0
.end method

.method public getMaskColor()I
  .registers 2
  .line 697
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->maskColor:I
    return v0
.end method

.method public getOnBackPressedListener()Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 584
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object v0
.end method

.method public getOnBackgroundMaskClickListener()Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 930
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object v0
.end method

.method public getWidth()I
  .registers 2
  .line 898
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->width:I
    return v0
.end method

.method public hide()V
  .registers 3
    const/4 v0, 1
  .line 738
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isHide:Z
    const/4 v0, 0
  .line 739
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->hideWithExitAnim:Z
  .line 740
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 741
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
    return-void
.end method

.method public hideWithExitAnim()V
  .registers 3
    const/4 v0, 1
  .line 748
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->hideWithExitAnim:Z
  .line 749
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isHide:Z
  .line 750
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 751
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    new-instance v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$5;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$5;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v0, p0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  :L0
    return-void
.end method

.method public isAlignBaseViewGravity(I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "gravity"
    }
  .end annotation
  .registers 3
  .line 799
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->alignViewGravity:I
    and-int/2addr v0, p1
    if-ne v0, p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public isAutoUnsafePlacePadding()Z
  .registers 2
  .line 675
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->autoUnsafePlacePadding:Z
    return v0
.end method

.method public isBkgInterceptTouch()Z
  .registers 2
  .line 779
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->bkgInterceptTouch:Z
    return v0
.end method

.method public isCancelable()Z
  .registers 5
  .line 604
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 605
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
  .line 607
    sget-object v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-eqz v0, :L5
  .line 608
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
  :L5
  .line 610
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->cancelable:Z
    return v0
.end method

.method protected onGetBaseViewLoc([I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "baseViewLoc"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public refreshUI()V
  .registers 2
  .line 553
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 554
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$2;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$2;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .registers 2
  .line 635
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 636
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public restartDialog()V
  .registers 3
  .line 720
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L0
  .line 721
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss(Landroid/view/View;)V
    const/4 v0, 0
  .line 722
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isShow:Z
  :L0
  .line 724
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    if-eqz v0, :L1
  .line 725
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->removeAllViews()V
  :L1
    const-wide/16 v0, 0
  .line 728
    iput-wide v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimDuration:J
  .line 729
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_custom:I
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
  .line 730
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
  .line 731
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L2
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L2
  .line 732
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show(Landroid/view/View;)V
    return-void
.end method

.method public setAlign(Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "align"
    }
  .end annotation
  .registers 2
  .line 669
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
  .line 670
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setAlignBaseView(Landroid/view/View;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "baseView"
    }
  .end annotation
  .registers 3
  .line 812
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    const/4 v0, 4
  .line 813
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
  .line 814
    invoke-virtual { p1, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 p1, 1
  .line 815
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-object p0
.end method

.method public setAlignBaseViewGravity(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "alignGravity"
    }
  .end annotation
  .registers 3
  .line 820
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->alignViewGravity:I
  .line 821
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    if-eqz p1, :L0
    const/4 v0, 4
  .line 822
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
  .line 823
    invoke-virtual { p1, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
  :L0
    const/4 p1, 1
  .line 825
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-object p0
.end method

.method public setAlignBaseViewGravity(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "alignGravity"
    }
  .end annotation
  .registers 3
  .line 803
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
  .line 804
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->alignViewGravity:I
    const/4 p2, 4
  .line 805
    new-array p2, p2, [I
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
  .line 806
    invoke-virtual { p1, p2 }, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 p1, 1
  .line 807
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-object p0
.end method

.method public setAlignBaseViewGravity(Landroid/view/View;IIIII)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "alignGravity",
      "marginLeft",
      "marginTop",
      "marginRight",
      "marginBottom"
    }
  .end annotation
  .registers 7
  .line 831
    filled-new-array { p3, p4, p5, p6 }, [I
    move-result-object p3
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
  .line 832
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
  .line 833
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setAlignBaseViewGravity(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
    return-object p1
.end method

.method public setAnimResId(II)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "enterAnimResId",
      "exitAnimResId"
    }
  .end annotation
  .registers 3
  .line 659
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
  .line 660
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
    return-object p0
.end method

.method public setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "autoUnsafePlacePadding"
    }
  .end annotation
  .registers 2
  .line 679
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->autoUnsafePlacePadding:Z
  .line 680
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBaseViewMargin(IIII)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "marginLeft",
      "marginTop",
      "marginRight",
      "marginBottom"
    }
  .end annotation
  .registers 5
  .line 848
    filled-new-array { p1, p2, p3, p4 }, [I
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
  .line 849
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBaseViewMargin([I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginRelativeBaseView"
    }
  .end annotation
  .registers 2
  .line 841
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
  .line 842
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBaseViewMarginBottom(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginBottom"
    }
  .end annotation
  .registers 4
  .line 872
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    const/4 v1, 3
    aput p1, v0, v1
  .line 873
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBaseViewMarginLeft(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginLeft"
    }
  .end annotation
  .registers 4
  .line 854
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    const/4 v1, 0
    aput p1, v0, v1
  .line 855
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBaseViewMarginRight(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginRight"
    }
  .end annotation
  .registers 4
  .line 866
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    const/4 v1, 2
    aput p1, v0, v1
  .line 867
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBaseViewMarginTop(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginTop"
    }
  .end annotation
  .registers 4
  .line 860
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->marginRelativeBaseView:[I
    const/4 v1, 1
    aput p1, v0, v1
  .line 861
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 783
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->bkgInterceptTouch:Z
  .line 784
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelable(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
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
  .line 614
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 615
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;"
    }
  .end annotation
  .registers 2
  .line 624
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 625
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 774
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;"
    }
  .end annotation
  .registers 3
  .line 578
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 579
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isShow:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;"
    }
  .end annotation
  .registers 2
  .line 943
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 705
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimDuration:J
    return-object p0
.end method

.method public setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimResId"
    }
  .end annotation
  .registers 2
  .line 645
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
    return-object p0
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 714
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimDuration:J
    return-object p0
.end method

.method public setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimResId"
    }
  .end annotation
  .registers 2
  .line 654
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
    return-object p0
.end method

.method public setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fullscreen"
    }
  .end annotation
  .registers 2
  .line 685
    iget-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->autoUnsafePlacePadding:Z
    xor-int/lit8 p1, p1, 1
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->autoUnsafePlacePadding:Z
  .line 686
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setHeight(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "height"
    }
  .end annotation
  .registers 2
  .line 924
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->height:I
  .line 925
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 691
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->maskColor:I
  .line 692
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;"
    }
  .end annotation
  .registers 2
  .line 588
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .line 589
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;"
    }
  .end annotation
  .registers 2
  .line 934
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 594
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 599
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method public setWidth(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "width"
    }
  .end annotation
  .registers 2
  .line 908
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->width:I
  .line 909
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
    return-object p0
.end method

.method public show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .registers 4
  .line 120
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isHide:Z
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isShow:Z
    if-eqz v0, :L2
  .line 121
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->hideWithExitAnim:Z
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 122
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 123
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    new-instance v2, Lcom/kongzue/dialogx/dialogs/CustomDialog$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v0, p0, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .line 130
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setVisibility(I)V
    goto :L1
  :L0
  .line 132
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L1
    return-object p0
  :L2
  .line 136
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 137
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L3
  .line 138
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_custom:I
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
  .line 139
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
  .line 140
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L3
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L3
  .line 142
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show(Landroid/view/View;)V
    return-object p0
.end method

.method public show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 4
  .line 147
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 148
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
  .line 149
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_custom:I
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
  .line 150
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
  .line 151
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L0
  .line 153
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogView:Landroid/view/View;
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show(Landroid/app/Activity;Landroid/view/View;)V
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 40
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
    return-object v0
.end method

.method protected shutdown()V
  .registers 1
  .line 770
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method
