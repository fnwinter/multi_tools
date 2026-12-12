.class public final Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Act6300DeviceManageBinding.java"

.field public final clDeviceUpdate:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final deviceInstructions:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final include2:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final linearLayout8:Landroid/widget/LinearLayout;

.field public final linearLayout9:Landroid/widget/LinearLayout;

.field public final menuIcon4:Landroid/widget/ImageView;

.field public final menuIcon5:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final tvNew:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "clDeviceUpdate",
      "deviceInstructions",
      "include2",
      "linearLayout8",
      "linearLayout9",
      "menuIcon4",
      "menuIcon5",
      "tvNew"
    }
  .end annotation
  .registers 10
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 53
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 54
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->clDeviceUpdate:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 55
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->deviceInstructions:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 56
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->include2:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 57
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->linearLayout8:Landroid/widget/LinearLayout;
  .line 58
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->linearLayout9:Landroid/widget/LinearLayout;
  .line 59
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->menuIcon4:Landroid/widget/ImageView;
  .line 60
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->menuIcon5:Landroid/widget/ImageView;
  .line 61
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->tvNew:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 13
  .line 91
    sget v0, Lcom/ltwoo/estep/R$id;->cl_device_update:I
  .line 92
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v4, :L0
  .line 97
    sget v0, Lcom/ltwoo/estep/R$id;->device_instructions:I
  .line 98
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v5, :L0
  .line 103
    sget v0, Lcom/ltwoo/estep/R$id;->include2:I
  .line 104
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 108
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v6
  .line 110
    sget v0, Lcom/ltwoo/estep/R$id;->linearLayout8:I
  .line 111
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/LinearLayout;
    if-eqz v7, :L0
  .line 116
    sget v0, Lcom/ltwoo/estep/R$id;->linearLayout9:I
  .line 117
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/LinearLayout;
    if-eqz v8, :L0
  .line 122
    sget v0, Lcom/ltwoo/estep/R$id;->menu_icon_4:I
  .line 123
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 128
    sget v0, Lcom/ltwoo/estep/R$id;->menu_icon_5:I
  .line 129
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/ImageView;
    if-eqz v10, :L0
  .line 134
    sget v0, Lcom/ltwoo/estep/R$id;->tv_new:I
  .line 135
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 140
    new-instance v0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v11 }, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 144
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 145
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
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
  .line 72
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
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
  .line 78
    sget v0, Lcom/ltwoo/estep/R$layout;->act_6300_device_manage:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 80
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 82
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
