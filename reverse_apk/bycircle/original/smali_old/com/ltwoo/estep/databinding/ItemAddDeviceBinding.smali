.class public final Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemAddDeviceBinding.java"

.field public final addDevice:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final imageView7:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final textView17:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "addDevice",
      "imageView7",
      "textView17"
    }
  .end annotation
  .registers 5
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;->rootView:Landroid/widget/LinearLayout;
  .line 36
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;->addDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 37
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;->imageView7:Landroid/widget/ImageView;
  .line 38
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;->textView17:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 5
  .line 68
    sget v0, Lcom/ltwoo/estep/R$id;->add_device:I
  .line 69
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v1, :L0
  .line 74
    sget v0, Lcom/ltwoo/estep/R$id;->imageView7:I
  .line 75
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
    if-eqz v2, :L0
  .line 80
    sget v0, Lcom/ltwoo/estep/R$id;->textView17:I
  .line 81
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
    if-eqz v3, :L0
  .line 86
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;
    check-cast p0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p0, v1, v2, v3 }, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;-><init>(Landroid/widget/LinearLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 88
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 89
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;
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
  .line 49
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;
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
  .line 55
    sget v0, Lcom/ltwoo/estep/R$layout;->item_add_device:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 57
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 59
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 44
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemAddDeviceBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
