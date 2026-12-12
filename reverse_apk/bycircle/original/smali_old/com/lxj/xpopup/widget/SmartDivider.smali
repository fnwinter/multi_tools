.class public Lcom/lxj/xpopup/widget/SmartDivider;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "SmartDivider.java"

.field private final static ATTRS:[I

.field public final static HORIZONTAL:I = 0

.field private final static TAG:Ljava/lang/String; = "DividerItem"

.field public final static VERTICAL:I = 1

.field private final mBounds:Landroid/graphics/Rect;

.field private mDivider:Landroid/graphics/drawable/Drawable;

.field private mOrientation:I

.method static constructor <clinit>()V
  .registers 1
    const v0, 16843284
  .line 22
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/lxj/xpopup/widget/SmartDivider;->ATTRS:[I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "orientation"
    }
  .end annotation
  .registers 5
  .line 40
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V
  .line 31
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mBounds:Landroid/graphics/Rect;
  .line 41
    sget-object v0, Lcom/lxj/xpopup/widget/SmartDivider;->ATTRS:[I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object p1
    const/4 v0, 0
  .line 42
    invoke-virtual { p1, v0 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
  .line 44
    const-string v0, "DividerItem"
    const-string v1, "@android:attr/listDivider was not set in the theme used for this DividerItemDecoration. Please set that attribute all call setDrawable()"
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 47
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 48
    invoke-virtual { p0, p2 }, Lcom/lxj/xpopup/widget/SmartDivider;->setOrientation(I)V
    return-void
.end method

.method private drawHorizontal(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "canvas",
      "parent"
    }
  .end annotation
  .registers 10
  .line 126
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 130
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getClipToPadding()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
  .line 131
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v0
  .line 132
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v2
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
  .line 133
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingStart()I
    move-result v3
  .line 134
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v4
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingEnd()I
    move-result v5
    sub-int/2addr v4, v5
  .line 133
    invoke-virtual { p1, v3, v0, v4, v2 }, Landroid/graphics/Canvas;->clipRect(IIII)Z
    goto :L1
  :L0
  .line 137
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v2
    move v0, v1
  :L1
  .line 140
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I
    move-result v3
  :L2
    if-ge v1, v3, :L4
    add-int/lit8 v4, v3, -1
    if-ne v1, v4, :L3
    goto :L4
  :L3
  .line 143
    invoke-virtual { p2, v1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 144
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v5
    iget-object v6, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mBounds:Landroid/graphics/Rect;
    invoke-virtual { v5, v4, v6 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedBoundsWithMargins(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 145
    iget-object v5, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mBounds:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->right:I
    invoke-virtual { v4 }, Landroid/view/View;->getTranslationX()F
    move-result v4
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
    add-int/2addr v5, v4
  .line 146
    iget-object v4, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v4 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v4
    sub-int v4, v5, v4
  .line 147
    iget-object v6, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v6, v4, v0, v5, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 148
    iget-object v4, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v4, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    add-int/lit8 v1, v1, 1
    goto :L2
  :L4
  .line 150
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    return-void
.end method

.method private drawVertical(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "canvas",
      "parent"
    }
  .end annotation
  .registers 10
  .line 98
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 102
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getClipToPadding()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
  .line 103
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingStart()I
    move-result v0
  .line 104
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v2
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingEnd()I
    move-result v3
    sub-int/2addr v2, v3
  .line 105
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v3
  .line 106
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v4
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result v5
    sub-int/2addr v4, v5
  .line 105
    invoke-virtual { p1, v0, v3, v2, v4 }, Landroid/graphics/Canvas;->clipRect(IIII)Z
    goto :L1
  :L0
  .line 109
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v2
    move v0, v1
  :L1
  .line 112
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I
    move-result v3
  :L2
    if-ge v1, v3, :L4
    add-int/lit8 v4, v3, -1
    if-ne v1, v4, :L3
    goto :L4
  :L3
  .line 115
    invoke-virtual { p2, v1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 116
    iget-object v5, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mBounds:Landroid/graphics/Rect;
    invoke-virtual { p2, v4, v5 }, Landroidx/recyclerview/widget/RecyclerView;->getDecoratedBoundsWithMargins(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 117
    iget-object v5, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mBounds:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { v4 }, Landroid/view/View;->getTranslationY()F
    move-result v4
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
    add-int/2addr v5, v4
  .line 118
    iget-object v4, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v4 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v4
    sub-int v4, v5, v4
  .line 119
    iget-object v6, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v6, v0, v4, v2, v5 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 120
    iget-object v4, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v4, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    add-int/lit8 v1, v1, 1
    goto :L2
  :L4
  .line 122
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    return-void
.end method

.method public getDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 82
    iget-object v0, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "outRect",
      "view",
      "parent",
      "state"
    }
  .end annotation
  .registers 6
  .line 156
    iget-object p2, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    const/4 p3, 0
    if-nez p2, :L0
  .line 157
    invoke-virtual { p1, p3, p3, p3, p3 }, Landroid/graphics/Rect;->set(IIII)V
    return-void
  :L0
  .line 160
    iget p4, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mOrientation:I
    const/4 v0, 1
    if-ne p4, v0, :L1
  .line 161
    invoke-virtual { p2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result p2
    invoke-virtual { p1, p3, p3, p3, p2 }, Landroid/graphics/Rect;->set(IIII)V
    goto :L2
  :L1
  .line 163
    invoke-virtual { p2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p2
    invoke-virtual { p1, p3, p3, p2, p3 }, Landroid/graphics/Rect;->set(IIII)V
  :L2
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "c",
      "parent",
      "state"
    }
  .end annotation
  .registers 5
  .line 87
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object p3
    if-eqz p3, :L2
    iget-object p3, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    if-nez p3, :L0
    goto :L2
  :L0
  .line 90
    iget p3, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mOrientation:I
    const/4 v0, 1
    if-ne p3, v0, :L1
  .line 91
    invoke-direct { p0, p1, p2 }, Lcom/lxj/xpopup/widget/SmartDivider;->drawVertical(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
    goto :L2
  :L1
  .line 93
    invoke-direct { p0, p1, p2 }, Lcom/lxj/xpopup/widget/SmartDivider;->drawHorizontal(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
  :L2
    return-void
.end method

.method public setDrawable(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "drawable"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
  .line 74
    iput-object p1, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mDivider:Landroid/graphics/drawable/Drawable;
    return-void
  :L0
  .line 72
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Drawable cannot be null."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setOrientation(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "orientation"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L1
    const/4 v0, 1
    if-ne p1, v0, :L0
    goto :L1
  :L0
  .line 59
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Invalid orientation. It should be either HORIZONTAL or VERTICAL"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 62
    iput p1, p0, Lcom/lxj/xpopup/widget/SmartDivider;->mOrientation:I
    return-void
.end method
