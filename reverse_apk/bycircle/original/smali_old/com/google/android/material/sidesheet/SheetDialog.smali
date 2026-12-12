.class abstract Lcom/google/android/material/sidesheet/SheetDialog;
.super Landroidx/appcompat/app/AppCompatDialog;
.source "SheetDialog.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<C::",
    "Lcom/google/android/material/sidesheet/SheetCallback;",
    ">",
    "Landroidx/appcompat/app/AppCompatDialog;"
  }
.end annotation

.field private final static COORDINATOR_LAYOUT_ID:I

.field private final static TOUCH_OUTSIDE_ID:I

.field private backOrchestrator:Lcom/google/android/material/motion/MaterialBackOrchestrator;

.field private behavior:Lcom/google/android/material/sidesheet/Sheet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/android/material/sidesheet/Sheet<",
      "TC;>;"
    }
  .end annotation
.end field

.field cancelable:Z

.field private canceledOnTouchOutside:Z

.field private canceledOnTouchOutsideSet:Z

.field private container:Landroid/widget/FrameLayout;

.field dismissWithAnimation:Z

.field private sheet:Landroid/widget/FrameLayout;

.method static constructor <clinit>()V
  .registers 1
  .line 54
    sget v0, Lcom/google/android/material/R$id;->coordinator:I
    sput v0, Lcom/google/android/material/sidesheet/SheetDialog;->COORDINATOR_LAYOUT_ID:I
  .line 55
    sget v0, Lcom/google/android/material/R$id;->touch_outside:I
    sput v0, Lcom/google/android/material/sidesheet/SheetDialog;->TOUCH_OUTSIDE_ID:I
    return-void
.end method

.method constructor <init>(Landroid/content/Context;III)V
  .registers 5
  .line 74
    invoke-static { p1, p2, p3, p4 }, Lcom/google/android/material/sidesheet/SheetDialog;->getThemeResId(Landroid/content/Context;III)I
    move-result p2
    invoke-direct { p0, p1, p2 }, Landroidx/appcompat/app/AppCompatDialog;-><init>(Landroid/content/Context;I)V
    const/4 p1, 1
  .line 63
    iput-boolean p1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->cancelable:Z
  .line 64
    iput-boolean p1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->canceledOnTouchOutside:Z
  .line 77
    invoke-virtual { p0, p1 }, Lcom/google/android/material/sidesheet/SheetDialog;->supportRequestWindowFeature(I)Z
    return-void
.end method

.method private ensureContainerAndBehavior()V
  .registers 4
  .line 211
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->container:Landroid/widget/FrameLayout;
    if-nez v0, :L0
  .line 212
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getLayoutResId()I
    move-result v1
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout;
    iput-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->container:Landroid/widget/FrameLayout;
  .line 213
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getDialogId()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout;
    iput-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->sheet:Landroid/widget/FrameLayout;
  .line 214
    invoke-virtual { p0, v0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getBehaviorFromSheet(Landroid/widget/FrameLayout;)Lcom/google/android/material/sidesheet/Sheet;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->behavior:Lcom/google/android/material/sidesheet/Sheet;
  .line 215
    invoke-virtual { p0, v0 }, Lcom/google/android/material/sidesheet/SheetDialog;->addSheetCancelOnHideCallback(Lcom/google/android/material/sidesheet/Sheet;)V
  .line 216
    new-instance v0, Lcom/google/android/material/motion/MaterialBackOrchestrator;
    iget-object v1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->behavior:Lcom/google/android/material/sidesheet/Sheet;
    iget-object v2, p0, Lcom/google/android/material/sidesheet/SheetDialog;->sheet:Landroid/widget/FrameLayout;
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;-><init>(Lcom/google/android/material/motion/MaterialBackHandler;Landroid/view/View;)V
    iput-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->backOrchestrator:Lcom/google/android/material/motion/MaterialBackOrchestrator;
  :L0
    return-void
.end method

.method private getContainer()Landroid/widget/FrameLayout;
  .registers 2
  .line 224
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->container:Landroid/widget/FrameLayout;
    if-nez v0, :L0
  .line 225
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->ensureContainerAndBehavior()V
  :L0
  .line 227
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->container:Landroid/widget/FrameLayout;
    return-object v0
.end method

.method private getSheet()Landroid/widget/FrameLayout;
  .registers 2
  .line 232
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->sheet:Landroid/widget/FrameLayout;
    if-nez v0, :L0
  .line 233
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->ensureContainerAndBehavior()V
  :L0
  .line 235
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->sheet:Landroid/widget/FrameLayout;
    return-object v0
.end method

.method private static getThemeResId(Landroid/content/Context;III)I
  .registers 5
    if-nez p1, :L1
  .line 361
    new-instance p1, Landroid/util/TypedValue;
    invoke-direct { p1 }, Landroid/util/TypedValue;-><init>()V
  .line 362
    invoke-virtual { p0 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object p0
    const/4 v0, 1
    invoke-virtual { p0, p2, p1, v0 }, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result p0
    if-eqz p0, :L0
  .line 363
    iget p1, p1, Landroid/util/TypedValue;->resourceId:I
    goto :L1
  :L0
    move p1, p3
  :L1
    return p1
.end method

.method private maybeUpdateWindowAnimationsBasedOnLayoutDirection()V
  .registers 4
  .line 328
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :L2
  .line 329
    iget-object v1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->sheet:Landroid/widget/FrameLayout;
    if-eqz v1, :L2
  .line 331
    invoke-virtual { v1 }, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    instance-of v1, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v1, :L2
  .line 332
    iget-object v1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->sheet:Landroid/widget/FrameLayout;
  .line 333
    invoke-virtual { v1 }, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 334
    iget v1, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->gravity:I
    iget-object v2, p0, Lcom/google/android/material/sidesheet/SheetDialog;->sheet:Landroid/widget/FrameLayout;
  .line 335
    invoke-virtual { v2 }, Landroid/widget/FrameLayout;->getLayoutDirection()I
    move-result v2
    invoke-static { v1, v2 }, Landroid/view/Gravity;->getAbsoluteGravity(II)I
    move-result v1
    const/4 v2, 3
    if-ne v1, v2, :L0
  .line 338
    sget v1, Lcom/google/android/material/R$style;->Animation_Material3_SideSheetDialog_Left:I
    goto :L1
  :L0
  .line 339
    sget v1, Lcom/google/android/material/R$style;->Animation_Material3_SideSheetDialog_Right:I
  :L1
  .line 336
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setWindowAnimations(I)V
  :L2
    return-void
.end method

.method private shouldWindowCloseOnTouchOutside()Z
  .registers 4
  .line 344
    iget-boolean v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->canceledOnTouchOutsideSet:Z
    if-nez v0, :L0
  .line 346
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 16843611
    filled-new-array { v1 }, [I
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 1
  .line 347
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->canceledOnTouchOutside:Z
  .line 348
    invoke-virtual { v0 }, Landroid/content/res/TypedArray;->recycle()V
  .line 349
    iput-boolean v2, p0, Lcom/google/android/material/sidesheet/SheetDialog;->canceledOnTouchOutsideSet:Z
  :L0
  .line 351
    iget-boolean v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->canceledOnTouchOutside:Z
    return v0
.end method

.method private updateListeningForBackCallbacks()V
  .registers 3
  .line 126
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->backOrchestrator:Lcom/google/android/material/motion/MaterialBackOrchestrator;
    if-nez v0, :L0
    return-void
  :L0
  .line 129
    iget-boolean v1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->cancelable:Z
    if-eqz v1, :L1
  .line 130
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;->startListeningForBackCallbacks()V
    goto :L2
  :L1
  .line 132
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;->stopListeningForBackCallbacks()V
  :L2
    return-void
.end method

.method private wrapInSheet(ILandroid/view/View;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/View;
  .registers 6
  .line 249
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->ensureContainerAndBehavior()V
  .line 250
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getContainer()Landroid/widget/FrameLayout;
    move-result-object v0
    sget v1, Lcom/google/android/material/sidesheet/SheetDialog;->COORDINATOR_LAYOUT_ID:I
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    if-eqz p1, :L0
    if-nez p2, :L0
  .line 253
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object p2
    const/4 v1, 0
    invoke-virtual { p2, p1, v0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p2
  :L0
  .line 256
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getSheet()Landroid/widget/FrameLayout;
    move-result-object p1
  .line 257
    invoke-virtual { p1 }, Landroid/widget/FrameLayout;->removeAllViews()V
    if-nez p3, :L1
  .line 259
    invoke-virtual { p1, p2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    goto :L2
  :L1
  .line 261
    invoke-virtual { p1, p2, p3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 264
    sget p1, Lcom/google/android/material/sidesheet/SheetDialog;->TOUCH_OUTSIDE_ID:I
  .line 265
    invoke-virtual { v0, p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->findViewById(I)Landroid/view/View;
    move-result-object p1
    new-instance p2, Lcom/google/android/material/sidesheet/SheetDialog$$ExternalSyntheticLambda0;
    invoke-direct { p2, p0 }, Lcom/google/android/material/sidesheet/SheetDialog$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/sidesheet/SheetDialog;)V
  .line 266
    invoke-virtual { p1, p2 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 275
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getSheet()Landroid/widget/FrameLayout;
    move-result-object p1
    new-instance p2, Lcom/google/android/material/sidesheet/SheetDialog$1;
    invoke-direct { p2, p0 }, Lcom/google/android/material/sidesheet/SheetDialog$1;-><init>(Lcom/google/android/material/sidesheet/SheetDialog;)V
  .line 274
    invoke-static { p1, p2 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  .line 298
    iget-object p1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->container:Landroid/widget/FrameLayout;
    return-object p1
.end method

.method abstract addSheetCancelOnHideCallback(Lcom/google/android/material/sidesheet/Sheet;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/sidesheet/Sheet<",
      "TC;>;)V"
    }
  .end annotation
.end method

.method public cancel()V
  .registers 4
  .line 172
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getBehavior()Lcom/google/android/material/sidesheet/Sheet;
    move-result-object v0
  .line 174
    iget-boolean v1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->dismissWithAnimation:Z
    if-eqz v1, :L1
    invoke-interface { v0 }, Lcom/google/android/material/sidesheet/Sheet;->getState()I
    move-result v1
    const/4 v2, 5
    if-ne v1, v2, :L0
    goto :L1
  :L0
  .line 177
    invoke-interface { v0, v2 }, Lcom/google/android/material/sidesheet/Sheet;->setState(I)V
    goto :L2
  :L1
  .line 175
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialog;->cancel()V
  :L2
    return-void
.end method

.method getBehavior()Lcom/google/android/material/sidesheet/Sheet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/android/material/sidesheet/Sheet<",
      "TC;>;"
    }
  .end annotation
  .registers 2
  .line 240
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->behavior:Lcom/google/android/material/sidesheet/Sheet;
    if-nez v0, :L0
  .line 242
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->ensureContainerAndBehavior()V
  :L0
  .line 244
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->behavior:Lcom/google/android/material/sidesheet/Sheet;
    return-object v0
.end method

.method abstract getBehaviorFromSheet(Landroid/widget/FrameLayout;)Lcom/google/android/material/sidesheet/Sheet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/FrameLayout;",
      ")",
      "Lcom/google/android/material/sidesheet/Sheet<",
      "TC;>;"
    }
  .end annotation
.end method

.method abstract getDialogId()I
.end method

.method abstract getLayoutResId()I
.end method

.method abstract getStateOnStart()I
.end method

.method public isDismissWithSheetAnimationEnabled()Z
  .registers 2
  .line 206
    iget-boolean v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->dismissWithAnimation:Z
    return v0
.end method

.method synthetic lambda$wrapInSheet$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dsidesheet\u002dSheetDialog(Landroid/view/View;)V
  .registers 2
  .line 268
    iget-boolean p1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->cancelable:Z
    if-eqz p1, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->isShowing()Z
    move-result p1
    if-eqz p1, :L0
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->shouldWindowCloseOnTouchOutside()Z
    move-result p1
    if-eqz p1, :L0
  .line 269
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->cancel()V
  :L0
    return-void
.end method

.method public onAttachedToWindow()V
  .registers 1
  .line 146
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialog;->onAttachedToWindow()V
  .line 147
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->maybeUpdateWindowAnimationsBasedOnLayoutDirection()V
  .line 148
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->updateListeningForBackCallbacks()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 3
  .line 97
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->onCreate(Landroid/os/Bundle;)V
  .line 98
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    if-eqz p1, :L0
    const/4 v0, 0
  .line 101
    invoke-virtual { p1, v0 }, Landroid/view/Window;->setStatusBarColor(I)V
    const/high16 v0, -32768
  .line 103
    invoke-virtual { p1, v0 }, Landroid/view/Window;->addFlags(I)V
    const/4 v0, -1
  .line 110
    invoke-virtual { p1, v0, v0 }, Landroid/view/Window;->setLayout(II)V
  :L0
    return-void
.end method

.method public onDetachedFromWindow()V
  .registers 2
  .line 153
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialog;->onDetachedFromWindow()V
  .line 154
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->backOrchestrator:Lcom/google/android/material/motion/MaterialBackOrchestrator;
    if-eqz v0, :L0
  .line 155
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;->stopListeningForBackCallbacks()V
  :L0
    return-void
.end method

.method protected onStart()V
  .registers 3
  .line 138
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialog;->onStart()V
  .line 139
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->behavior:Lcom/google/android/material/sidesheet/Sheet;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lcom/google/android/material/sidesheet/Sheet;->getState()I
    move-result v0
    const/4 v1, 5
    if-ne v0, v1, :L0
  .line 140
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->behavior:Lcom/google/android/material/sidesheet/Sheet;
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getStateOnStart()I
    move-result v1
    invoke-interface { v0, v1 }, Lcom/google/android/material/sidesheet/Sheet;->setState(I)V
  :L0
    return-void
.end method

.method public setCancelable(Z)V
  .registers 3
  .line 116
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setCancelable(Z)V
  .line 117
    iget-boolean v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->cancelable:Z
    if-eq v0, p1, :L0
  .line 118
    iput-boolean p1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->cancelable:Z
  :L0
  .line 120
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    if-eqz p1, :L1
  .line 121
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->updateListeningForBackCallbacks()V
  :L1
    return-void
.end method

.method public setCanceledOnTouchOutside(Z)V
  .registers 4
  .line 183
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setCanceledOnTouchOutside(Z)V
    const/4 v0, 1
    if-eqz p1, :L0
  .line 184
    iget-boolean v1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->cancelable:Z
    if-nez v1, :L0
  .line 185
    iput-boolean v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->cancelable:Z
  :L0
  .line 187
    iput-boolean p1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->canceledOnTouchOutside:Z
  .line 188
    iput-boolean v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->canceledOnTouchOutsideSet:Z
    return-void
.end method

.method public setContentView(I)V
  .registers 3
    const/4 v0, 0
  .line 82
    invoke-direct { p0, p1, v0, v0 }, Lcom/google/android/material/sidesheet/SheetDialog;->wrapInSheet(ILandroid/view/View;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setContentView(Landroid/view/View;)V
    return-void
.end method

.method public setContentView(Landroid/view/View;)V
  .registers 4
    const/4 v0, 0
    const/4 v1, 0
  .line 87
    invoke-direct { p0, v0, p1, v1 }, Lcom/google/android/material/sidesheet/SheetDialog;->wrapInSheet(ILandroid/view/View;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setContentView(Landroid/view/View;)V
    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .registers 4
    const/4 v0, 0
  .line 92
    invoke-direct { p0, v0, p1, p2 }, Lcom/google/android/material/sidesheet/SheetDialog;->wrapInSheet(ILandroid/view/View;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setContentView(Landroid/view/View;)V
    return-void
.end method

.method public setDismissWithSheetAnimationEnabled(Z)V
  .registers 2
  .line 198
    iput-boolean p1, p0, Lcom/google/android/material/sidesheet/SheetDialog;->dismissWithAnimation:Z
    return-void
.end method

.method public setSheetEdge(I)V
  .registers 4
  .line 311
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->sheet:Landroid/widget/FrameLayout;
    if-eqz v0, :L2
  .line 315
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->isLaidOut()Z
    move-result v0
    if-nez v0, :L1
  .line 320
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SheetDialog;->sheet:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 321
    instance-of v1, v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v1, :L0
  .line 322
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    iput p1, v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->gravity:I
  .line 323
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->maybeUpdateWindowAnimationsBasedOnLayoutDirection()V
  :L0
    return-void
  :L1
  .line 316
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "Sheet view has been laid out; sheet edge cannot be changed once the sheet has been laid out."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 312
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "Sheet view reference is null; sheet edge cannot be changed if the sheet view is null."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
