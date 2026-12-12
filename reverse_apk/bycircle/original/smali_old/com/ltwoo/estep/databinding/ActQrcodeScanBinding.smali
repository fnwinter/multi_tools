.class public final Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActQrcodeScanBinding.java"

.field public final etInputNum:Landroid/widget/EditText;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final previewView:Landroidx/camera/view/PreviewView;

.field private final rootView:Landroid/widget/FrameLayout;

.field public final tvOk:Landroid/widget/TextView;

.field public final viewfinderView:Lcom/king/view/viewfinderview/ViewfinderView;

.method private constructor <init>(Landroid/widget/FrameLayout;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/camera/view/PreviewView;Landroid/widget/TextView;Lcom/king/view/viewfinderview/ViewfinderView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "etInputNum",
      "include",
      "previewView",
      "tvOk",
      "viewfinderView"
    }
  .end annotation
  .registers 7
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->rootView:Landroid/widget/FrameLayout;
  .line 44
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->etInputNum:Landroid/widget/EditText;
  .line 45
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 46
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->previewView:Landroidx/camera/view/PreviewView;
  .line 47
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->tvOk:Landroid/widget/TextView;
  .line 48
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->viewfinderView:Lcom/king/view/viewfinderview/ViewfinderView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 10
  .line 78
    sget v0, Lcom/ltwoo/estep/R$id;->et_input_num:I
  .line 79
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/EditText;
    if-eqz v4, :L0
  .line 84
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 85
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 89
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v5
  .line 91
    sget v0, Lcom/ltwoo/estep/R$id;->previewView:I
  .line 92
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroidx/camera/view/PreviewView;
    if-eqz v6, :L0
  .line 97
    sget v0, Lcom/ltwoo/estep/R$id;->tv_ok:I
  .line 98
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 103
    sget v0, Lcom/ltwoo/estep/R$id;->viewfinderView:I
  .line 104
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Lcom/king/view/viewfinderview/ViewfinderView;
    if-eqz v8, :L0
  .line 109
    new-instance v0, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/FrameLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v8 }, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;-><init>(Landroid/widget/FrameLayout;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/camera/view/PreviewView;Landroid/widget/TextView;Lcom/king/view/viewfinderview/ViewfinderView;)V
    return-object v0
  :L0
  .line 112
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 113
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;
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
  .line 59
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;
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
  .line 65
    sget v0, Lcom/ltwoo/estep/R$layout;->act_qrcode_scan:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 67
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 69
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->getRoot()Landroid/widget/FrameLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActQrcodeScanBinding;->rootView:Landroid/widget/FrameLayout;
    return-object v0
.end method
