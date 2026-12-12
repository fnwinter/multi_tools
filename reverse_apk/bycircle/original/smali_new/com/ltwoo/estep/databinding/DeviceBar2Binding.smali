.class public final Lcom/ltwoo/estep/databinding/DeviceBar2Binding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DeviceBar2Binding.java"

.field public final llDel:Landroid/widget/LinearLayout;

.field public final llMove:Landroid/widget/LinearLayout;

.field public final llReName:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "llDel",
      "llMove",
      "llReName"
    }
  .end annotation
  .registers 5
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 32
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;->rootView:Landroid/widget/LinearLayout;
  .line 33
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;->llDel:Landroid/widget/LinearLayout;
  .line 34
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;->llMove:Landroid/widget/LinearLayout;
  .line 35
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;->llReName:Landroid/widget/LinearLayout;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DeviceBar2Binding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 5
  .line 65
    sget v0, Lcom/ltwoo/estep/R$id;->ll_del:I
  .line 66
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/LinearLayout;
    if-eqz v1, :L0
  .line 71
    sget v0, Lcom/ltwoo/estep/R$id;->ll_move:I
  .line 72
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/LinearLayout;
    if-eqz v2, :L0
  .line 77
    sget v0, Lcom/ltwoo/estep/R$id;->ll_reName:I
  .line 78
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/LinearLayout;
    if-eqz v3, :L0
  .line 83
    new-instance v0, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;
    check-cast p0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p0, v1, v2, v3 }, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    return-object v0
  :L0
  .line 85
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 86
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DeviceBar2Binding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inflater"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
    const/4 v1, 0
  .line 46
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DeviceBar2Binding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DeviceBar2Binding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "inflater",
      "parent",
      "attachToParent"
    }
  .end annotation
  .registers 5
  .line 52
    sget v0, Lcom/ltwoo/estep/R$layout;->device_bar_2:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 54
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 56
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DeviceBar2Binding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 17
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DeviceBar2Binding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
