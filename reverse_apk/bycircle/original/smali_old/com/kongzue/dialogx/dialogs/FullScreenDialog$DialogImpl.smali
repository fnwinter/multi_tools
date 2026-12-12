.class public Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/DialogConvertViewInterface;
.source "FullScreenDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DialogImpl"
.end annotation

.field public bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;

.field public bkgEnterAimY:F

.field public boxBkg:Landroid/widget/RelativeLayout;

.field public boxCustom:Landroid/widget/RelativeLayout;

.field public boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;

.field private enterAnimDurationTemp:J

.field private fullScreenDialogTouchEventInterceptor:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;

.field public imgZoomActivity:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;

.field public scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Landroid/view/View;)V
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
  .registers 5
  .line 139
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/high16 v0, -16512
  .line 159
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkgEnterAimY:F
    const-wide/16 v0, 300
  .line 160
    iput-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->enterAnimDurationTemp:J
    if-nez p2, :L0
    return-void
  :L0
  .line 141
    sget v0, Lcom/kongzue/dialogx/R$id;->img_zoom_activity:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->imgZoomActivity:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
  .line 142
    sget v0, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 143
    sget v0, Lcom/kongzue/dialogx/R$id;->box_bkg:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
  .line 144
    sget v0, Lcom/kongzue/dialogx/R$id;->bkg:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 145
    sget v0, Lcom/kongzue/dialogx/R$id;->box_custom:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/RelativeLayout;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
  .line 147
    iget-boolean p2, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->hideZoomBackground:Z
    if-eqz p2, :L1
  .line 148
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$000(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroid/view/View;
    move-result-object p2
    sget v0, Lcom/kongzue/dialogx/R$color;->black20:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->setBackgroundResource(I)V
  .line 149
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->imgZoomActivity:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    const/16 v0, 8
    invoke-virtual { p2, v0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->setVisibility(I)V
    goto :L2
  :L1
  .line 151
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$000(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroid/view/View;
    move-result-object p2
    sget v0, Lcom/kongzue/dialogx/R$color;->black:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->setBackgroundResource(I)V
  .line 152
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->imgZoomActivity:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    const/4 v0, 0
    invoke-virtual { p2, v0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->setVisibility(I)V
  :L2
  .line 154
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->init()V
  .line 155
    iput-object p0, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
  .line 156
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->refreshView()V
    return-void
.end method

.method static synthetic access$1100(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)J
  .registers 3
  .line 123
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->enterAnimDurationTemp:J
    return-wide v0
.end method

.method static synthetic access$2100(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;I)V
  .registers 2
  .line 123
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->showEnterAnim(I)V
    return-void
.end method

.method static synthetic access$602(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
  .registers 2
  .line 123
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->fullScreenDialogTouchEventInterceptor:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    return-object p1
.end method

.method private showEnterAnim(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "customViewHeight"
    }
  .end annotation
  .registers 7
  .line 254
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getSafeHeight()F
    move-result v0
    int-to-float p1, p1
    sub-float/2addr v0, p1
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkgEnterAimY:F
    const/4 p1, 0
    cmpg-float v0, v0, p1
    if-gez v0, :L0
  .line 255
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkgEnterAimY:F
  :L0
  .line 257
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result v0
    int-to-float v0, v0
    iget v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkgEnterAimY:F
    const/4 v2, 2
    new-array v3, v2, [F
    const/4 v4, 0
    aput v0, v3, v4
    const/4 v0, 1
    aput v1, v3, v0
    const-string/jumbo v0, "y"
    invoke-static { p1, v0, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 258
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->enterAnimDurationTemp:J
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 259
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual { p1, v0 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 260
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
  .line 261
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { p1, v4 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setVisibility(I)V
  .line 263
    new-array p1, v2, [F
    fill-array-data p1, :L1
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 264
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->enterAnimDurationTemp:J
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 265
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$6;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$6;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 272
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L1
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method public doDismiss(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 4
    if-eqz p1, :L0
    const/4 v0, 0
  .line 341
    invoke-virtual { p1, v0 }, Landroid/view/View;->setEnabled(Z)V
  :L0
  .line 342
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    if-nez p1, :L1
    return-void
  :L1
  .line 344
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$1600(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Z
    move-result p1
    if-nez p1, :L2
  .line 345
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$1702(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Z)Z
  .line 346
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object p1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$9;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$9;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { p1, v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  :L2
    return-void
.end method

.method protected getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 382
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    if-nez v0, :L0
  .line 383
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  :L0
  .line 432
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public init()V
  .registers 5
  .line 164
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setParentDialog(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 165
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnLifecycleCallBack(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 189
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$2;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnBackPressedListener(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 205
    new-instance v0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    invoke-direct { v0, v1, v2 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->fullScreenDialogTouchEventInterceptor:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    const-wide/16 v0, 300
  .line 207
    iput-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->enterAnimDurationTemp:J
  .line 208
    sget v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->overrideEnterDuration:I
    if-ltz v0, :L0
  .line 209
    sget v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->overrideEnterDuration:I
    int-to-long v0, v0
    iput-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->enterAnimDurationTemp:J
  :L0
  .line 211
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$800(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-ltz v0, :L1
  .line 212
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$900(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
    move-result-wide v0
    iput-wide v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->enterAnimDurationTemp:J
  :L1
  .line 214
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 216
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
  .line 217
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$3;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$3;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->post(Ljava/lang/Runnable;)Z
  .line 225
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$4;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$4;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnSafeInsetsChangeListener(Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 236
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$5;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setOnYChanged(Lcom/kongzue/dialogx/util/views/MaxRelativeLayout$OnYChanged;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 250
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$1200(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
    return-void
.end method

.method public preDismiss()V
  .registers 8
  .line 364
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isCancelable()Z
    move-result v0
    if-eqz v0, :L0
  .line 365
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
    goto :L4
  :L0
  .line 368
    sget v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->overrideExitDuration:I
    if-ltz v0, :L1
  .line 369
    sget v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->overrideExitDuration:I
    int-to-long v0, v0
    goto :L2
  :L1
    const-wide/16 v0, 300
  :L2
  .line 371
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$1900(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-ltz v2, :L3
  .line 372
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$2000(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
    move-result-wide v0
  :L3
  .line 375
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result v3
    iget v4, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkgEnterAimY:F
    const/4 v5, 2
    new-array v5, v5, [F
    const/4 v6, 0
    aput v3, v5, v6
    const/4 v3, 1
    aput v4, v5, v3
    const-string/jumbo v3, "y"
    invoke-static { v2, v3, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
  .line 376
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 377
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->start()V
  :L4
    return-void
.end method

.method public refreshView()V
  .registers 10
  .line 277
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L10
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    goto/16 :L10
  :L0
  .line 280
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$1300(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L1
  .line 281
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$1400(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->tintColor(Landroid/view/View;I)V
  :L1
  .line 284
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getMaxWidth()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMaxWidth(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 286
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isCancelable()Z
    move-result v0
    if-eqz v0, :L2
  .line 287
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$7;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$7;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L3
  :L2
  .line 296
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L3
  .line 298
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundRadius:F
    const/high16 v1, -16512
    cmpl-float v0, v0, v1
    const/4 v1, 0
    const/16 v2, 8
    if-lez v0, :L5
  .line 299
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/GradientDrawable;
    const/4 v3, 1
    if-eqz v0, :L4
  .line 300
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget v4, v4, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundRadius:F
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget v5, v5, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundRadius:F
    iget-object v6, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget v6, v6, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundRadius:F
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget v7, v7, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->backgroundRadius:F
    new-array v8, v2, [F
    aput v4, v8, v1
    aput v5, v8, v3
    const/4 v4, 2
    aput v6, v8, v4
    const/4 v4, 3
    aput v7, v8, v4
    const/4 v4, 4
    const/4 v5, 0
    aput v5, v8, v4
    const/4 v4, 5
    aput v5, v8, v4
    const/4 v4, 6
    aput v5, v8, v4
    const/4 v4, 7
    aput v5, v8, v4
    invoke-virtual { v0, v8 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V
  :L4
  .line 304
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    new-instance v4, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$8;
    invoke-direct { v4, p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$8;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { v0, v4 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 310
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setClipToOutline(Z)V
  :L5
  .line 314
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-eqz v0, :L7
  .line 315
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0, v3, v4 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 316
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    instance-of v0, v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz v0, :L6
  .line 317
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    goto :L7
  :L6
  .line 319
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    const-string v3, "ScrollController"
    invoke-virtual { v0, v3 }, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
  .line 320
    instance-of v3, v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz v3, :L7
  .line 321
    check-cast v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
  :L7
  .line 326
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-boolean v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->hideZoomBackground:Z
    if-eqz v0, :L8
  .line 327
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$000(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroid/view/View;
    move-result-object v0
    sget v1, Lcom/kongzue/dialogx/R$color;->black20:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundResource(I)V
  .line 328
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->imgZoomActivity:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->setVisibility(I)V
    goto :L9
  :L8
  .line 330
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$000(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroid/view/View;
    move-result-object v0
    sget v2, Lcom/kongzue/dialogx/R$color;->black:I
    invoke-virtual { v0, v2 }, Landroid/view/View;->setBackgroundResource(I)V
  .line 331
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->imgZoomActivity:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->setVisibility(I)V
  :L9
  .line 334
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->fullScreenDialogTouchEventInterceptor:Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0, v1, p0 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->refresh(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
  .line 336
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$1500(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
  :L10
    return-void
.end method

.method public setScrollView(Lcom/kongzue/dialogx/interfaces/ScrollController;)Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "scrollView"
    }
  .end annotation
  .registers 2
  .line 135
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    return-object p0
.end method
