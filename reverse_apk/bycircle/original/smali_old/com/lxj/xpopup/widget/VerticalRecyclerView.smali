.class public Lcom/lxj/xpopup/widget/VerticalRecyclerView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "VerticalRecyclerView.java"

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
    const/4 v0, 0
  .line 19
    invoke-direct { p0, p1, v0 }, Lcom/lxj/xpopup/widget/VerticalRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
  .registers 4
    const/4 v0, 0
  .line 23
    invoke-direct { p0, p1, p2, v0 }, Lcom/lxj/xpopup/widget/VerticalRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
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
  .line 27
    invoke-direct { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 28
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-direct { p1, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    invoke-virtual { p0, p1 }, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
    return-void
.end method

.method public setupDivider(Ljava/lang/Boolean;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "isDark"
    }
  .end annotation
  .registers 5
  .line 32
    new-instance v0, Lcom/lxj/xpopup/widget/SmartDivider;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->getContext()Landroid/content/Context;
    move-result-object v1
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/lxj/xpopup/widget/SmartDivider;-><init>(Landroid/content/Context;I)V
  .line 33
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v1 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v2, 0
  .line 34
    invoke-virtual { v1, v2 }, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
  .line 35
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L0
    sget p1, Lcom/lxj/xpopup/R$color;->_xpopup_list_dark_divider:I
    goto :L1
  :L0
    sget p1, Lcom/lxj/xpopup/R$color;->_xpopup_list_divider:I
  :L1
    invoke-virtual { v2, p1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result p1
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 36
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->getContext()Landroid/content/Context;
    move-result-object p1
    const/high16 v2, 16128
    invoke-static { p1, v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result p1
    const/16 v2, 10
    invoke-virtual { v1, v2, p1 }, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V
  .line 37
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/SmartDivider;->setDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 38
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
    return-void
.end method
