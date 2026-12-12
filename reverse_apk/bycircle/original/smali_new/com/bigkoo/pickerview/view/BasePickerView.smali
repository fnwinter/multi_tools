.class public Lcom/bigkoo/pickerview/view/BasePickerView;
.super Ljava/lang/Object;
.source "BasePickerView.java"

.field protected animGravity:I

.field protected clickView:Landroid/view/View;

.field protected contentContainer:Landroid/view/ViewGroup;

.field private context:Landroid/content/Context;

.field private dialogView:Landroid/view/ViewGroup;

.field private dismissing:Z

.field private inAnim:Landroid/view/animation/Animation;

.field private isAnim:Z

.field private isShowing:Z

.field private mDialog:Landroid/app/Dialog;

.field protected mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;

.field private final onCancelableTouchListener:Landroid/view/View$OnTouchListener;

.field private onDismissListener:Lcom/bigkoo/pickerview/listener/OnDismissListener;

.field private onKeyBackListener:Landroid/view/View$OnKeyListener;

.field private outAnim:Landroid/view/animation/Animation;

.field private rootView:Landroid/view/ViewGroup;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 80
  .line 43
    iput v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->animGravity:I
    const/4 v0, 1
  .line 47
    iput-boolean v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->isAnim:Z
  .line 259
    new-instance v0, Lcom/bigkoo/pickerview/view/BasePickerView$4;
    invoke-direct { v0, p0 }, Lcom/bigkoo/pickerview/view/BasePickerView$4;-><init>(Lcom/bigkoo/pickerview/view/BasePickerView;)V
    iput-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->onKeyBackListener:Landroid/view/View$OnKeyListener;
  .line 298
    new-instance v0, Lcom/bigkoo/pickerview/view/BasePickerView$5;
    invoke-direct { v0, p0 }, Lcom/bigkoo/pickerview/view/BasePickerView$5;-><init>(Lcom/bigkoo/pickerview/view/BasePickerView;)V
    iput-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->onCancelableTouchListener:Landroid/view/View$OnTouchListener;
  .line 50
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->context:Landroid/content/Context;
    return-void
.end method

.method static synthetic access$000(Lcom/bigkoo/pickerview/view/BasePickerView;)Landroid/view/ViewGroup;
  .registers 1
  .line 28
    iget-object p0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->rootView:Landroid/view/ViewGroup;
    return-object p0
.end method

.method static synthetic access$102(Lcom/bigkoo/pickerview/view/BasePickerView;Z)Z
  .registers 2
  .line 28
    iput-boolean p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->isShowing:Z
    return p1
.end method

.method static synthetic access$202(Lcom/bigkoo/pickerview/view/BasePickerView;Z)Z
  .registers 2
  .line 28
    iput-boolean p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->dismissing:Z
    return p1
.end method

.method static synthetic access$300(Lcom/bigkoo/pickerview/view/BasePickerView;)Lcom/bigkoo/pickerview/listener/OnDismissListener;
  .registers 1
  .line 28
    iget-object p0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->onDismissListener:Lcom/bigkoo/pickerview/listener/OnDismissListener;
    return-object p0
.end method

.method private dismissDialog()V
  .registers 2
  .line 342
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mDialog:Landroid/app/Dialog;
    if-eqz v0, :L0
  .line 343
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
  :L0
    return-void
.end method

.method private getInAnimation()Landroid/view/animation/Animation;
  .registers 3
  .line 227
    iget v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->animGravity:I
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/bigkoo/pickerview/utils/PickerViewAnimateUtil;->getAnimationResource(IZ)I
    move-result v0
  .line 228
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->context:Landroid/content/Context;
    invoke-static { v1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method private getOutAnimation()Landroid/view/animation/Animation;
  .registers 3
  .line 232
    iget v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->animGravity:I
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/bigkoo/pickerview/utils/PickerViewAnimateUtil;->getAnimationResource(IZ)I
    move-result v0
  .line 233
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->context:Landroid/content/Context;
    invoke-static { v1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method private onAttached(Landroid/view/View;)V
  .registers 3
  .line 151
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;
    iget-object v0, v0, Lcom/bigkoo/pickerview/configure/PickerOptions;->decorView:Landroid/view/ViewGroup;
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  .line 152
    iget-boolean p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->isAnim:Z
    if-eqz p1, :L0
  .line 153
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->contentContainer:Landroid/view/ViewGroup;
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->inAnim:Landroid/view/animation/Animation;
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->startAnimation(Landroid/view/animation/Animation;)V
  :L0
    return-void
.end method

.method private showDialog()V
  .registers 2
  .line 336
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mDialog:Landroid/app/Dialog;
    if-eqz v0, :L0
  .line 337
    invoke-virtual { v0 }, Landroid/app/Dialog;->show()V
  :L0
    return-void
.end method

.method public createDialog()V
  .registers 4
  .line 313
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->dialogView:Landroid/view/ViewGroup;
    if-eqz v0, :L1
  .line 314
    new-instance v0, Landroid/app/Dialog;
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->context:Landroid/content/Context;
    sget v2, Lcom/bigkoo/pickerview/R$style;->custom_dialog2:I
    invoke-direct { v0, v1, v2 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V
    iput-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mDialog:Landroid/app/Dialog;
  .line 315
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;
    iget-boolean v1, v1, Lcom/bigkoo/pickerview/configure/PickerOptions;->cancelable:Z
    invoke-virtual { v0, v1 }, Landroid/app/Dialog;->setCancelable(Z)V
  .line 316
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mDialog:Landroid/app/Dialog;
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->dialogView:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
  .line 318
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mDialog:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :L0
  .line 320
    sget v1, Lcom/bigkoo/pickerview/R$style;->picker_view_scale_anim:I
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setWindowAnimations(I)V
    const/16 v1, 17
  .line 321
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setGravity(I)V
  :L0
  .line 324
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mDialog:Landroid/app/Dialog;
    new-instance v1, Lcom/bigkoo/pickerview/view/BasePickerView$6;
    invoke-direct { v1, p0 }, Lcom/bigkoo/pickerview/view/BasePickerView$6;-><init>(Lcom/bigkoo/pickerview/view/BasePickerView;)V
    invoke-virtual { v0, v1 }, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
  :L1
    return-void
.end method

.method public dismiss()V
  .registers 3
  .line 173
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->isDialog()Z
    move-result v0
    if-eqz v0, :L0
  .line 174
    invoke-direct { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->dismissDialog()V
    return-void
  :L0
  .line 176
    iget-boolean v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->dismissing:Z
    if-eqz v0, :L1
    return-void
  :L1
  .line 180
    iget-boolean v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->isAnim:Z
    if-eqz v0, :L2
  .line 182
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->outAnim:Landroid/view/animation/Animation;
    new-instance v1, Lcom/bigkoo/pickerview/view/BasePickerView$2;
    invoke-direct { v1, p0 }, Lcom/bigkoo/pickerview/view/BasePickerView$2;-><init>(Lcom/bigkoo/pickerview/view/BasePickerView;)V
    invoke-virtual { v0, v1 }, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V
  .line 198
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->contentContainer:Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->outAnim:Landroid/view/animation/Animation;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->startAnimation(Landroid/view/animation/Animation;)V
    goto :L3
  :L2
  .line 200
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->dismissImmediately()V
  :L3
    const/4 v0, 1
  .line 202
    iput-boolean v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->dismissing:Z
    return-void
.end method

.method public dismissImmediately()V
  .registers 3
  .line 210
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;
    iget-object v0, v0, Lcom/bigkoo/pickerview/configure/PickerOptions;->decorView:Landroid/view/ViewGroup;
    new-instance v1, Lcom/bigkoo/pickerview/view/BasePickerView$3;
    invoke-direct { v1, p0 }, Lcom/bigkoo/pickerview/view/BasePickerView$3;-><init>(Lcom/bigkoo/pickerview/view/BasePickerView;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public findViewById(I)Landroid/view/View;
  .registers 3
  .line 309
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->contentContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method public getDialog()Landroid/app/Dialog;
  .registers 2
  .line 353
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mDialog:Landroid/app/Dialog;
    return-object v0
.end method

.method public getDialogContainerLayout()Landroid/view/ViewGroup;
  .registers 2
  .line 348
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->contentContainer:Landroid/view/ViewGroup;
    return-object v0
.end method

.method protected initAnim()V
  .registers 2
  .line 100
    invoke-direct { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->getInAnimation()Landroid/view/animation/Animation;
    move-result-object v0
    iput-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->inAnim:Landroid/view/animation/Animation;
  .line 101
    invoke-direct { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->getOutAnimation()Landroid/view/animation/Animation;
    move-result-object v0
    iput-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->outAnim:Landroid/view/animation/Animation;
    return-void
.end method

.method protected initEvents()V
  .registers 1
    return-void
.end method

.method protected initViews()V
  .registers 7
  .line 56
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -2
    const/16 v2, 80
    const/4 v3, -1
    invoke-direct { v0, v3, v1, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 59
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->context:Landroid/content/Context;
    invoke-static { v1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v1
  .line 60
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->isDialog()Z
    move-result v2
    const/4 v4, 0
    if-eqz v2, :L0
  .line 62
    sget v2, Lcom/bigkoo/pickerview/R$layout;->layout_basepickerview:I
    const/4 v3, 0
    invoke-virtual { v1, v2, v3, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    iput-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->dialogView:Landroid/view/ViewGroup;
  .line 64
    invoke-virtual { v1, v4 }, Landroid/view/ViewGroup;->setBackgroundColor(I)V
  .line 66
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->dialogView:Landroid/view/ViewGroup;
    sget v2, Lcom/bigkoo/pickerview/R$id;->content_container:I
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    iput-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->contentContainer:Landroid/view/ViewGroup;
    const/16 v1, 30
  .line 68
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 69
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
  .line 70
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->contentContainer:Landroid/view/ViewGroup;
    invoke-virtual { v1, v0 }, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 72
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->createDialog()V
  .line 74
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->dialogView:Landroid/view/ViewGroup;
    new-instance v1, Lcom/bigkoo/pickerview/view/BasePickerView$1;
    invoke-direct { v1, p0 }, Lcom/bigkoo/pickerview/view/BasePickerView$1;-><init>(Lcom/bigkoo/pickerview/view/BasePickerView;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L3
  :L0
  .line 83
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;
    iget-object v2, v2, Lcom/bigkoo/pickerview/configure/PickerOptions;->decorView:Landroid/view/ViewGroup;
    if-nez v2, :L1
  .line 84
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;
    iget-object v5, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->context:Landroid/content/Context;
    check-cast v5, Landroid/app/Activity;
    invoke-virtual { v5 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v5
    check-cast v5, Landroid/view/ViewGroup;
    iput-object v5, v2, Lcom/bigkoo/pickerview/configure/PickerOptions;->decorView:Landroid/view/ViewGroup;
  :L1
  .line 87
    sget v2, Lcom/bigkoo/pickerview/R$layout;->layout_basepickerview:I
    iget-object v5, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;
    iget-object v5, v5, Lcom/bigkoo/pickerview/configure/PickerOptions;->decorView:Landroid/view/ViewGroup;
    invoke-virtual { v1, v2, v5, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    iput-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->rootView:Landroid/view/ViewGroup;
  .line 88
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v3, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 89
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;
    iget v1, v1, Lcom/bigkoo/pickerview/configure/PickerOptions;->outSideColor:I
    if-eq v1, v3, :L2
  .line 90
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->rootView:Landroid/view/ViewGroup;
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;
    iget v2, v2, Lcom/bigkoo/pickerview/configure/PickerOptions;->outSideColor:I
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->setBackgroundColor(I)V
  :L2
  .line 93
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->rootView:Landroid/view/ViewGroup;
    sget v2, Lcom/bigkoo/pickerview/R$id;->content_container:I
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    iput-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->contentContainer:Landroid/view/ViewGroup;
  .line 94
    invoke-virtual { v1, v0 }, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L3
    const/4 v0, 1
  .line 96
    invoke-virtual { p0, v0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->setKeyBackCancelable(Z)V
    return-void
.end method

.method public isDialog()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public isShowing()Z
  .registers 3
  .line 164
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->isDialog()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 167
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->rootView:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-nez v0, :L2
    iget-boolean v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->isShowing:Z
    if-eqz v0, :L1
    goto :L2
  :L1
    return v1
  :L2
    const/4 v0, 1
    return v0
.end method

.method public setDialogOutSideCancelable()V
  .registers 3
  .line 289
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mDialog:Landroid/app/Dialog;
    if-eqz v0, :L0
  .line 290
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->mPickerOptions:Lcom/bigkoo/pickerview/configure/PickerOptions;
    iget-boolean v1, v1, Lcom/bigkoo/pickerview/configure/PickerOptions;->cancelable:Z
    invoke-virtual { v0, v1 }, Landroid/app/Dialog;->setCancelable(Z)V
  :L0
    return-void
.end method

.method public setKeyBackCancelable(Z)V
  .registers 3
  .line 244
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->isDialog()Z
    move-result v0
    if-eqz v0, :L0
  .line 245
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->dialogView:Landroid/view/ViewGroup;
    goto :L1
  :L0
  .line 247
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->rootView:Landroid/view/ViewGroup;
  :L1
  .line 250
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->setFocusable(Z)V
  .line 251
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->setFocusableInTouchMode(Z)V
    if-eqz p1, :L2
  .line 253
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->onKeyBackListener:Landroid/view/View$OnKeyListener;
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V
    return-void
  :L2
    const/4 p1, 0
  .line 255
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V
    return-void
.end method

.method public setOnDismissListener(Lcom/bigkoo/pickerview/listener/OnDismissListener;)Lcom/bigkoo/pickerview/view/BasePickerView;
  .registers 2
  .line 237
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->onDismissListener:Lcom/bigkoo/pickerview/listener/OnDismissListener;
    return-object p0
.end method

.method protected setOutSideCancelable(Z)Lcom/bigkoo/pickerview/view/BasePickerView;
  .registers 4
  .line 272
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->rootView:Landroid/view/ViewGroup;
    if-eqz v0, :L1
  .line 273
    sget v1, Lcom/bigkoo/pickerview/R$id;->outmost_container:I
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz p1, :L0
  .line 276
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->onCancelableTouchListener:Landroid/view/View$OnTouchListener;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    return-object p0
  :L0
    const/4 p1, 0
  .line 278
    invoke-virtual { v0, p1 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  :L1
    return-object p0
.end method

.method public show()V
  .registers 2
  .line 132
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->isDialog()Z
    move-result v0
    if-eqz v0, :L0
  .line 133
    invoke-direct { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->showDialog()V
    return-void
  :L0
  .line 135
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->isShowing()Z
    move-result v0
    if-eqz v0, :L1
    return-void
  :L1
    const/4 v0, 1
  .line 138
    iput-boolean v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->isShowing:Z
  .line 139
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->rootView:Landroid/view/ViewGroup;
    invoke-direct { p0, v0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->onAttached(Landroid/view/View;)V
  .line 140
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->rootView:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->requestFocus()Z
    return-void
.end method

.method public show(Landroid/view/View;)V
  .registers 2
  .line 123
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->clickView:Landroid/view/View;
  .line 124
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->show()V
    return-void
.end method

.method public show(Landroid/view/View;Z)V
  .registers 3
  .line 113
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->clickView:Landroid/view/View;
  .line 114
    iput-boolean p2, p0, Lcom/bigkoo/pickerview/view/BasePickerView;->isAnim:Z
  .line 115
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/view/BasePickerView;->show()V
    return-void
.end method

.method public show(Z)V
  .registers 3
    const/4 v0, 0
  .line 119
    invoke-virtual { p0, v0, p1 }, Lcom/bigkoo/pickerview/view/BasePickerView;->show(Landroid/view/View;Z)V
    return-void
.end method
