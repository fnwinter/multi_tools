.class public Lcom/ltwoo/estep/view/CusWheelView;
.super Landroid/widget/ScrollView;
.source "CusWheelView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;
  }
.end annotation

.field public final static OFF_SET_DEFAULT:I = 1

.field private final static SCROLL_DIRECTION_DOWN:I = 1

.field private final static SCROLL_DIRECTION_UP:I = 0

.field public final static TAG:Ljava/lang/String; = "CusWheelView"

.field private context:Landroid/content/Context;

.field displayItemCount:I

.field initialY:I

.field itemHeight:I

.field items:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field newCheck:I

.field offset:I

.field private onWheelViewListener:Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;

.field paint:Landroid/graphics/Paint;

.field private scrollDirection:I

.field scrollerTask:Ljava/lang/Runnable;

.field selectedAreaBorder:[I

.field selectedIndex:I

.field viewWidth:I

.field private views:Landroid/widget/LinearLayout;

.method static bridge synthetic \u002d$$Nest$mobtainSelectedAreaBorder(Lcom/ltwoo/estep/view/CusWheelView;)[I
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/CusWheelView;->obtainSelectedAreaBorder()[I
    move-result-object p0
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$monSelectedCallBack(Lcom/ltwoo/estep/view/CusWheelView;)V
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/CusWheelView;->onSelectedCallBack()V
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$mrefreshItemView(Lcom/ltwoo/estep/view/CusWheelView;I)V
  .registers 2
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/CusWheelView;->refreshItemView(I)V
    return-void
.end method

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 45
    invoke-direct { p0, p1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    const/4 v0, 1
  .line 81
    iput v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
  .line 93
    iput v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
    const/16 v0, 50
  .line 152
    iput v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->newCheck:I
    const/4 v0, 0
  .line 171
    iput v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    const/4 v0, -1
  .line 250
    iput v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->scrollDirection:I
  .line 46
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/CusWheelView;->init(Landroid/content/Context;)V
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
  .line 50
    invoke-direct { p0, p1, p2 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p2, 1
  .line 81
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
  .line 93
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
    const/16 p2, 50
  .line 152
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->newCheck:I
    const/4 p2, 0
  .line 171
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    const/4 p2, -1
  .line 250
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->scrollDirection:I
  .line 51
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/CusWheelView;->init(Landroid/content/Context;)V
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
      "defStyle"
    }
  .end annotation
  .registers 4
  .line 55
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p2, 1
  .line 81
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
  .line 93
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
    const/16 p2, 50
  .line 152
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->newCheck:I
    const/4 p2, 0
  .line 171
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    const/4 p2, -1
  .line 250
    iput p2, p0, Lcom/ltwoo/estep/view/CusWheelView;->scrollDirection:I
  .line 56
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/CusWheelView;->init(Landroid/content/Context;)V
    return-void
.end method

.method private createView(Ljava/lang/String;)Landroid/widget/TextView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "item"
    }
  .end annotation
  .registers 9
  .line 174
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->context:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 175
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -1
    const/4 v3, -2
    invoke-direct { v1, v2, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v1, 1
  .line 176
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
    const/4 v2, 2
    const/high16 v4, 16800
  .line 177
    invoke-virtual { v0, v2, v4 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 178
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 p1, 17
  .line 179
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setGravity(I)V
    const/high16 v2, 16640
  .line 180
    invoke-direct { p0, v2 }, Lcom/ltwoo/estep/view/CusWheelView;->dip2px(F)I
    move-result v2
  .line 181
    invoke-virtual { v0, v2, v2, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 182
    iget v2, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    if-nez v2, :L0
  .line 183
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/view/CusWheelView;->getViewMeasuredHeight(Landroid/view/View;)I
    move-result v2
    iput v2, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
  .line 184
    sget-object v2, Lcom/ltwoo/estep/view/CusWheelView;->TAG:Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "itemHeight: "
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v5, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v2, v4 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 185
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelView;->views:Landroid/widget/LinearLayout;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    iget v5, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    iget v6, p0, Lcom/ltwoo/estep/view/CusWheelView;->displayItemCount:I
    mul-int/2addr v5, v6
    invoke-direct { v4, v3, v5, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v2, v4 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 186
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->views:Landroid/widget/LinearLayout;
    invoke-virtual { v1, p1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 187
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CusWheelView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;
  .line 188
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    iget p1, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I
    iget v2, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    iget v3, p0, Lcom/ltwoo/estep/view/CusWheelView;->displayItemCount:I
    mul-int/2addr v2, v3
    invoke-direct { v1, p1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/view/CusWheelView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L0
    return-object v0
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
  .line 373
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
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

.method private getItems()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    return-object v0
.end method

.method private getViewMeasuredHeight(Landroid/view/View;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  .line 378
    invoke-static { v0, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    const v1, 536870911
    const/high16 v2, -32768
  .line 379
    invoke-static { v1, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 381
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->measure(II)V
  .line 382
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p1
    return p1
.end method

.method private init(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 5
  .line 97
    iput-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->context:Landroid/content/Context;
  .line 98
    sget-object v0, Lcom/ltwoo/estep/view/CusWheelView;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "parent: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CusWheelView;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0
  .line 99
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/CusWheelView;->setVerticalScrollBarEnabled(Z)V
  .line 101
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->views:Landroid/widget/LinearLayout;
    const/4 p1, 1
  .line 102
    invoke-virtual { v0, p1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 103
    iget-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->views:Landroid/widget/LinearLayout;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/view/CusWheelView;->addView(Landroid/view/View;)V
  .line 105
    new-instance p1, Lcom/ltwoo/estep/view/CusWheelView$1;
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/view/CusWheelView$1;-><init>(Lcom/ltwoo/estep/view/CusWheelView;)V
    iput-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->scrollerTask:Ljava/lang/Runnable;
  .line 144
    iget-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->onWheelViewListener:Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;
    if-eqz p1, :L0
  .line 145
    iget v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;->onSelected(ILjava/lang/String;)V
  :L0
    return-void
.end method

.method private initData()V
  .registers 4
  .line 161
    iget v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
    mul-int/lit8 v0, v0, 2
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->displayItemCount:I
  .line 163
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->views:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 164
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 165
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelView;->views:Landroid/widget/LinearLayout;
    invoke-direct { p0, v1 }, Lcom/ltwoo/estep/view/CusWheelView;->createView(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual { v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L0
  :L1
    const/4 v0, 0
  .line 168
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/view/CusWheelView;->refreshItemView(I)V
    return-void
.end method

.method private obtainSelectedAreaBorder()[I
  .registers 6
  .line 241
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedAreaBorder:[I
    if-nez v0, :L0
    const/4 v0, 2
  .line 242
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedAreaBorder:[I
  .line 243
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    iget v2, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
    mul-int v3, v1, v2
    const/4 v4, 0
    aput v3, v0, v4
    const/4 v3, 1
    add-int/2addr v2, v3
    mul-int/2addr v1, v2
  .line 244
    aput v1, v0, v3
  :L0
  .line 246
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedAreaBorder:[I
    return-object v0
.end method

.method private onSelectedCallBack()V
  .registers 4
  .line 316
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->onWheelViewListener:Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;
    if-eqz v0, :L0
  .line 317
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;->onSelected(ILjava/lang/String;)V
  :L0
    return-void
.end method

.method private refreshItemView(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "y"
    }
  .end annotation
  .registers 7
  .line 209
    iget v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->itemHeight:I
    div-int v1, p1, v0
    iget v2, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
    add-int/2addr v1, v2
  .line 210
    rem-int v3, p1, v0
  .line 211
    div-int/2addr p1, v0
    if-nez v3, :L0
    add-int v1, p1, v2
    goto :L1
  :L0
  .line 216
    div-int/lit8 v0, v0, 2
    if-le v3, v0, :L1
    add-int/2addr p1, v2
    add-int/lit8 v1, p1, 1
  :L1
  .line 221
    iget-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->views:Landroid/widget/LinearLayout;
    invoke-virtual { p1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result p1
    const/4 v0, 0
  :L2
    if-ge v0, p1, :L6
  .line 223
    iget-object v2, p0, Lcom/ltwoo/estep/view/CusWheelView;->views:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
    if-nez v2, :L3
    goto :L6
  :L3
    if-ne v1, v0, :L4
  .line 228
    iget-object v3, p0, Lcom/ltwoo/estep/view/CusWheelView;->context:Landroid/content/Context;
    sget v4, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { v3, v4 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L5
  :L4
  .line 230
    iget-object v3, p0, Lcom/ltwoo/estep/view/CusWheelView;->context:Landroid/content/Context;
    sget v4, Lcom/ltwoo/estep/R$color;->colorTextWhite:I
    invoke-static { v3, v4 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  :L5
    add-int/lit8 v0, v0, 1
    goto :L2
  :L6
    return-void
.end method

.method public fling(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "velocityY"
    }
  .end annotation
  .registers 2
  .line 346
    div-int/lit8 p1, p1, 3
    invoke-super { p0, p1 }, Landroid/widget/ScrollView;->fling(I)V
    return-void
.end method

.method public getOffset()I
  .registers 2
  .line 84
    iget v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
    return v0
.end method

.method public getOnWheelViewListener()Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;
  .registers 2
  .line 363
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->onWheelViewListener:Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;
    return-object v0
.end method

.method public getSelectedIndex()I
  .registers 3
  .line 340
    iget v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
    sub-int/2addr v0, v1
    return v0
.end method

.method public getSelectedItem()Ljava/lang/String;
  .registers 3
  .line 336
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    return-object v0
.end method

.method protected onScrollChanged(IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "l",
      "t",
      "oldl",
      "oldt"
    }
  .end annotation
  .registers 5
  .line 196
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/ScrollView;->onScrollChanged(IIII)V
  .line 197
    invoke-direct { p0, p2 }, Lcom/ltwoo/estep/view/CusWheelView;->refreshItemView(I)V
    if-le p2, p4, :L0
    const/4 p1, 1
  .line 201
    iput p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->scrollDirection:I
    return-void
  :L0
    const/4 p1, 0
  .line 204
    iput p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->scrollDirection:I
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "w",
      "h",
      "oldw",
      "oldh"
    }
  .end annotation
  .registers 8
  .line 306
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/ScrollView;->onSizeChanged(IIII)V
  .line 307
    sget-object v0, Lcom/ltwoo/estep/view/CusWheelView;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string/jumbo v2, "w: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", h: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v1, ", oldw: "
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, ", oldh: "
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { v0, p2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 308
    iput p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->viewWidth:I
    const/4 p1, 0
  .line 309
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/view/CusWheelView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 2
    const/4 p1, 1
    return p1
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "background"
    }
  .end annotation
  .registers 4
  .line 260
    iget p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->viewWidth:I
    if-nez p1, :L0
  .line 262
    iget-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->views:Landroid/widget/LinearLayout;
    invoke-virtual { p1 }, Landroid/widget/LinearLayout;->getWidth()I
    move-result p1
    iput p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->viewWidth:I
  .line 263
    sget-object p1, Lcom/ltwoo/estep/view/CusWheelView;->TAG:Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v1, "viewWidth: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->viewWidth:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 266
    iget-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->paint:Landroid/graphics/Paint;
    if-nez p1, :L1
  .line 267
    new-instance p1, Landroid/graphics/Paint;
    invoke-direct { p1 }, Landroid/graphics/Paint;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->paint:Landroid/graphics/Paint;
  .line 268
    const-string v0, "#83cde6"
    invoke-static { v0 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 269
    iget-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->paint:Landroid/graphics/Paint;
    const/high16 v0, 16256
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/view/CusWheelView;->dip2px(F)I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  :L1
  .line 271
    new-instance p1, Landroid/graphics/RectF;
    invoke-direct { p1 }, Landroid/graphics/RectF;-><init>()V
  .line 273
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    const v1, -13618637
  .line 274
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 275
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 276
    new-instance v1, Lcom/ltwoo/estep/view/CusWheelView$2;
    invoke-direct { v1, p0, p1, v0 }, Lcom/ltwoo/estep/view/CusWheelView$2;-><init>(Lcom/ltwoo/estep/view/CusWheelView;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 300
    invoke-super { p0, v1 }, Landroid/widget/ScrollView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setItems(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "list"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 66
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    if-nez v0, :L0
  .line 67
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
  :L0
  .line 69
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 70
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    const/4 p1, 0
    move v0, p1
  :L1
  .line 73
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
    if-ge v0, v1, :L2
  .line 74
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    const-string v2, ""
    invoke-interface { v1, p1, v2 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 75
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 77
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/CusWheelView;->initData()V
    return-void
.end method

.method public setOffset(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "offset"
    }
  .end annotation
  .registers 2
  .line 88
    iput p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
    return-void
.end method

.method public setOnWheelViewListener(Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onWheelViewListener"
    }
  .end annotation
  .registers 4
  .line 367
    iput-object p1, p0, Lcom/ltwoo/estep/view/CusWheelView;->onWheelViewListener:Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;
  .line 369
    iget v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->items:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Lcom/ltwoo/estep/view/CusWheelView$OnWheelViewListener;->onSelected(ILjava/lang/String;)V
    return-void
.end method

.method public setSelection(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "position"
    }
  .end annotation
  .registers 3
  .line 324
    iget v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->offset:I
    add-int/2addr v0, p1
    iput v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->selectedIndex:I
  .line 325
    new-instance v0, Lcom/ltwoo/estep/view/CusWheelView$3;
    invoke-direct { v0, p0, p1 }, Lcom/ltwoo/estep/view/CusWheelView$3;-><init>(Lcom/ltwoo/estep/view/CusWheelView;I)V
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/CusWheelView;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public startScrollerTask()V
  .registers 4
  .line 156
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CusWheelView;->getScrollY()I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->initialY:I
  .line 157
    iget-object v0, p0, Lcom/ltwoo/estep/view/CusWheelView;->scrollerTask:Ljava/lang/Runnable;
    iget v1, p0, Lcom/ltwoo/estep/view/CusWheelView;->newCheck:I
    int-to-long v1, v1
    invoke-virtual { p0, v0, v1, v2 }, Lcom/ltwoo/estep/view/CusWheelView;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method
