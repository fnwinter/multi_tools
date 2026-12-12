.class public Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
.super Ljava/lang/Object;
.source "BottomDialogTouchEventInterceptor.java"

.field private bkgOldY:F

.field private bkgTouchDownY:F

.field private isBkgTouched:Z

.field private oldMode:I

.field private scrolledY:F

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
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
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 28
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->isBkgTouched:Z
  .line 40
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->refresh(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)F
  .registers 1
  .line 19
    iget p0, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->bkgTouchDownY:F
    return p0
.end method

.method static synthetic access$002(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;F)F
  .registers 2
  .line 19
    iput p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->bkgTouchDownY:F
    return p1
.end method

.method static synthetic access$100(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)Z
  .registers 1
  .line 19
    iget-boolean p0, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->isBkgTouched:Z
    return p0
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;Z)Z
  .registers 2
  .line 19
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->isBkgTouched:Z
    return p1
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)F
  .registers 1
  .line 19
    iget p0, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->bkgOldY:F
    return p0
.end method

.method static synthetic access$202(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;F)F
  .registers 2
  .line 19
    iput p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->bkgOldY:F
    return p1
.end method

.method static synthetic access$302(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;F)F
  .registers 2
  .line 19
    iput p1, p0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;->scrolledY:F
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
  .line 136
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

.method public refresh(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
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
    if-eqz p1, :L3
    if-eqz p2, :L3
  .line 44
    iget-object v0, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    if-eqz v0, :L3
    iget-object v0, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-nez v0, :L0
    goto :L3
  :L0
  .line 60
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isAllowInterceptTouch()Z
    move-result p1
    if-eqz p1, :L1
  .line 61
    iget-object p1, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    new-instance v0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor$1;-><init>(Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    return-void
  :L1
  .line 128
    iget-object p1, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    instance-of p1, p1, Lcom/kongzue/dialogx/interfaces/ScrollController;
    if-eqz p1, :L2
  .line 129
    iget-object p1, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    const/4 v0, 0
    invoke-interface { p1, v0 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->lockScroll(Z)V
  :L2
  .line 131
    iget-object p1, p2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  :L3
    return-void
.end method
