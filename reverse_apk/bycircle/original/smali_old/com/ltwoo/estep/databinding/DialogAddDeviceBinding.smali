.class public final Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogAddDeviceBinding.java"

.field public final check1:Landroid/widget/ImageView;

.field public final check2:Landroid/widget/ImageView;

.field public final check3:Landroid/widget/ImageView;

.field public final clAddExistBike:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final linearLayout18:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final linearLayout20:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final textView32:Landroid/widget/TextView;

.field public final textView33:Landroid/widget/TextView;

.field public final textView34:Landroid/widget/TextView;

.field public final tvCancel:Landroid/widget/TextView;

.field public final tvOk:Landroid/widget/TextView;

.field public final wpBike:Lcom/aigestudio/wheelpicker/WheelPicker;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/aigestudio/wheelpicker/WheelPicker;)V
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
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "check1",
      "check2",
      "check3",
      "clAddExistBike",
      "linearLayout18",
      "linearLayout20",
      "textView32",
      "textView33",
      "textView34",
      "tvCancel",
      "tvOk",
      "wpBike"
    }
  .end annotation
  .registers 14
  .line 66
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 67
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 68
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->check1:Landroid/widget/ImageView;
  .line 69
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->check2:Landroid/widget/ImageView;
  .line 70
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->check3:Landroid/widget/ImageView;
  .line 71
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->clAddExistBike:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 72
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->linearLayout18:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 73
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->linearLayout20:Landroid/widget/LinearLayout;
  .line 74
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->textView32:Landroid/widget/TextView;
  .line 75
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->textView33:Landroid/widget/TextView;
  .line 76
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->textView34:Landroid/widget/TextView;
  .line 77
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->tvCancel:Landroid/widget/TextView;
  .line 78
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->tvOk:Landroid/widget/TextView;
  .line 79
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->wpBike:Lcom/aigestudio/wheelpicker/WheelPicker;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 18
    move-object/from16 v0, p0
  .line 109
    sget v1, Lcom/ltwoo/estep/R$id;->check_1:I
  .line 110
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroid/widget/ImageView;
    if-eqz v5, :L0
  .line 115
    sget v1, Lcom/ltwoo/estep/R$id;->check_2:I
  .line 116
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 121
    sget v1, Lcom/ltwoo/estep/R$id;->check_3:I
  .line 122
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 127
    sget v1, Lcom/ltwoo/estep/R$id;->cl_add_exist_bike:I
  .line 128
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v8, :L0
  .line 133
    sget v1, Lcom/ltwoo/estep/R$id;->linearLayout18:I
  .line 134
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v9, :L0
  .line 139
    sget v1, Lcom/ltwoo/estep/R$id;->linearLayout20:I
  .line 140
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Landroid/widget/LinearLayout;
    if-eqz v10, :L0
  .line 145
    sget v1, Lcom/ltwoo/estep/R$id;->textView32:I
  .line 146
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 151
    sget v1, Lcom/ltwoo/estep/R$id;->textView33:I
  .line 152
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Landroid/widget/TextView;
    if-eqz v12, :L0
  .line 157
    sget v1, Lcom/ltwoo/estep/R$id;->textView34:I
  .line 158
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/TextView;
    if-eqz v13, :L0
  .line 163
    sget v1, Lcom/ltwoo/estep/R$id;->tv_cancel:I
  .line 164
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Landroid/widget/TextView;
    if-eqz v14, :L0
  .line 169
    sget v1, Lcom/ltwoo/estep/R$id;->tv_ok:I
  .line 170
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/TextView;
    if-eqz v15, :L0
  .line 175
    sget v1, Lcom/ltwoo/estep/R$id;->wp_bike:I
  .line 176
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Lcom/aigestudio/wheelpicker/WheelPicker;
    if-eqz v16, :L0
  .line 181
    new-instance v1, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;
    move-object v4, v0
    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v3, v1
    invoke-direct/range { v3 .. v16 }, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/aigestudio/wheelpicker/WheelPicker;)V
    return-object v1
  :L0
  .line 185
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 186
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Missing required view with ID: "
    invoke-virtual { v2, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;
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
  .line 90
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;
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
  .line 96
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_add_device:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 98
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 100
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 85
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogAddDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
