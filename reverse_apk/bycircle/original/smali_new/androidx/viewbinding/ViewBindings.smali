.class public Landroidx/viewbinding/ViewBindings;
.super Ljava/lang/Object;
.source "ViewBindings.java"

.method private constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static findChildViewById(Landroid/view/View;I)Landroid/view/View;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Landroid/view/View;",
      ">(",
      "Landroid/view/View;",
      "I)TT;"
    }
  .end annotation
  .registers 6
  .line 40
    instance-of v0, p0, Landroid/view/ViewGroup;
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 43
    check-cast p0, Landroid/view/ViewGroup;
  .line 44
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L3
  .line 46
    invoke-virtual { p0, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :L2
    return-object v3
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
    return-object v1
.end method
