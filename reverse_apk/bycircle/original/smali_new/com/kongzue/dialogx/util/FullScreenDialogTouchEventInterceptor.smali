.class public Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
.super Ljava/lang/Object;
.source "FullScreenDialogTouchEventInterceptor.java"

.field private bkgOldY:F

.field private bkgTouchDownY:F

.field private isBkgTouched:Z

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "me",
      "impl"
    }
  .end annotation
  .registers 4
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 28
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->isBkgTouched:Z
  .line 33
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->refresh(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)F
  .registers 1
  .line 19
    iget p0, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->bkgTouchDownY:F
    return p0
.end method

.method static synthetic access$002(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;F)F
  .registers 2
  .line 19
    iput p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->bkgTouchDownY:F
    return p1
.end method

.method static synthetic access$100(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)Z
  .registers 1
  .line 19
    iget-boolean p0, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->isBkgTouched:Z
    return p0
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;Z)Z
  .registers 2
  .line 19
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->isBkgTouched:Z
    return p1
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)F
  .registers 1
  .line 19
    iget p0, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->bkgOldY:F
    return p0
.end method

.method static synthetic access$202(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;F)F
  .registers 2
  .line 19
    iput p1, p0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;->bkgOldY:F
    return p1
.end method

.method private dip2px(F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dpValue"
    }
  .end annotation
  .registers 3
  .line 127
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    return p1
.end method

.method public refresh(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16
    }
    names = {
      "me",
      "impl"
    }
  .end annotation
  .registers 4
    if-eqz p1, :L5
    if-eqz p2, :L5
  .line 37
    iget-object v0, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    if-nez v0, :L0
    goto :L5
  :L0
  .line 40
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->isAllowInterceptTouch()Z
    move-result p1
    if-eqz p1, :L2
  .line 41
    iget-object p1, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
  .line 42
    iget-object v0, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz v0, :L1
  .line 43
    iget-object p1, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  :L1
  .line 45
    new-instance v0, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor$1;-><init>(Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    return-void
  :L2
  .line 115
    iget-object p1, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
  .line 116
    iget-object v0, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz v0, :L3
  .line 117
    iget-object p1, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  :L3
  .line 119
    iget-object v0, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    instance-of v0, v0, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz v0, :L4
  .line 120
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    const/4 v0, 0
    invoke-interface { p2, v0 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->lockScroll(Z)V
  :L4
    const/4 p2, 0
  .line 122
    invoke-virtual { p1, p2 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  :L5
    return-void
.end method
