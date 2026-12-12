.class public Lcom/kongzue/dialogx/util/views/BottomDialogListView;
.super Landroid/widget/ListView;
.source "BottomDialogListView.java"

.field private bottomMenuListViewTouchEvent:Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;

.field private dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;

.field private mPosition:I

.field private size:I

.field private touchDownY:F

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 27
    invoke-direct { p0, p1 }, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V
    const/4 p1, 1
  .line 109
    iput p1, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->size:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 3
  .line 31
    invoke-direct { p0, p1, p2 }, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 1
  .line 109
    iput p1, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->size:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr"
    }
  .end annotation
  .registers 4
  .line 35
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 1
  .line 109
    iput p1, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->size:I
    return-void
.end method

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dialog",
      "context"
    }
  .end annotation
  .registers 3
  .line 41
    invoke-direct { p0, p2 }, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V
    const/4 p2, 1
  .line 109
    iput p2, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->size:I
  .line 42
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    const/4 p1, 0
  .line 43
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setVerticalScrollBarEnabled(Z)V
    return-void
.end method

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;Landroid/content/Context;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "dialog",
      "context",
      "theme"
    }
  .end annotation
  .registers 5
  .line 47
    new-instance v0, Landroidx/appcompat/view/ContextThemeWrapper;
    invoke-direct { v0, p2, p3 }, Landroidx/appcompat/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    invoke-direct { p0, v0 }, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V
    const/4 p2, 1
  .line 109
    iput p2, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->size:I
  .line 48
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    const/4 p1, 0
  .line 49
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setVerticalScrollBarEnabled(Z)V
    return-void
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
  .line 59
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

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 7
  .line 68
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    and-int/lit16 v0, v0, 255
    if-nez v0, :L1
  .line 71
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->touchDownY:F
  .line 72
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->bottomMenuListViewTouchEvent:Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;
    if-eqz v0, :L0
  .line 73
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;->down(Landroid/view/MotionEvent;)V
  :L0
  .line 75
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->pointToPosition(II)I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->mPosition:I
  .line 76
    invoke-super { p0, p1 }, Landroid/widget/ListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L1
    const/4 v1, 2
    const/4 v2, 0
    const/4 v3, 3
    const/4 v4, 1
    if-ne v0, v1, :L4
  .line 80
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->bottomMenuListViewTouchEvent:Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;
    if-eqz v0, :L2
  .line 81
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;->move(Landroid/view/MotionEvent;)V
  :L2
  .line 83
    iget v0, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->touchDownY:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    const/high16 v1, 16544
    invoke-direct { p0, v1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->dip2px(F)I
    move-result v1
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-lez v0, :L3
  .line 84
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->setAction(I)V
  .line 85
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    return v2
  :L3
    return v4
  :L4
    if-eq v0, v4, :L5
    if-ne v0, v3, :L8
  :L5
  .line 91
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->bottomMenuListViewTouchEvent:Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;
    if-eqz v0, :L6
  .line 92
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;->up(Landroid/view/MotionEvent;)V
  :L6
  .line 94
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->pointToPosition(II)I
    move-result v0
    iget v1, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->mPosition:I
    if-ne v0, v1, :L7
  .line 95
    invoke-super { p0, p1 }, Landroid/widget/ListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    goto :L8
  :L7
  .line 97
    invoke-virtual { p0, v2 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setPressed(Z)V
  .line 98
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->invalidate()V
  :L8
  .line 102
    invoke-super { p0, p1 }, Landroid/widget/ListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public getBottomMenuListViewTouchEvent()Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;
  .registers 2
  .line 106
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->bottomMenuListViewTouchEvent:Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;
    return-object v0
.end method

.method protected onMeasure(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "widthMeasureSpec",
      "heightMeasureSpec"
    }
  .end annotation
  .registers 4
    const p2, 536870911
    const/high16 v0, -32768
  .line 54
    invoke-static { p2, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
  .line 55
    invoke-super { p0, p1, p2 }, Landroid/widget/ListView;->onMeasure(II)V
    return-void
.end method

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "adapter"
    }
  .end annotation
  .registers 2
  .line 22
    check-cast p1, Landroid/widget/ListAdapter;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setAdapter(Landroid/widget/ListAdapter;)V
    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "adapter"
    }
  .end annotation
  .registers 3
  .line 113
    invoke-interface { p1 }, Landroid/widget/ListAdapter;->getCount()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->size:I
  .line 114
    invoke-super { p0, p1 }, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    return-void
.end method

.method public setBottomMenuListViewTouchEvent(Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;)Lcom/kongzue/dialogx/util/views/BottomDialogListView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bottomMenuListViewTouchEvent"
    }
  .end annotation
  .registers 2
  .line 118
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->bottomMenuListViewTouchEvent:Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;
    return-object p0
.end method
