.class public Lcom/ltwoo/estep/utils/DialogUtils;
.super Ljava/lang/Object;
.source "DialogUtils.java"

.field private mLoadingDialog:Landroid/app/Dialog;

.method public constructor <init>()V
  .registers 1
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static cancelDialogForLoading(Landroid/app/Dialog;Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "loadingDialog",
      "context"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L0
  .line 215
    invoke-virtual { p0 }, Landroid/app/Dialog;->cancel()V
  :L0
    return-void
.end method

.method public static showAlert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "title",
      "message",
      "confirmButton",
      "confirmButtonClickListener",
      "cancelButton",
      "cancelButtonClickListener"
    }
  .end annotation
  .registers 20
    const/4 v11, 0
    const/4 v12, 0
    const/4 v5, 0
    const/4 v6, 0
    const/4 v9, 0
    const/4 v10, 1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move-object/from16 v7, p5
    move-object/from16 v8, p6
  .line 107
    invoke-static/range { v0 .. v12 }, Lcom/ltwoo/estep/utils/DialogUtils;->showAlert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnShowListener;ZLandroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog;
    move-result-object v0
    return-object v0
.end method

.method public static showAlert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnShowListener;ZLandroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog;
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
      "context",
      "title",
      "message",
      "confirmButton",
      "confirmButtonClickListener",
      "centerButton",
      "centerButtonClickListener",
      "cancelButton",
      "cancelButtonClickListener",
      "onShowListener",
      "cancelable",
      "onCancelListener",
      "onDismissListener"
    }
  .end annotation
  .registers 14
  .line 57
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct { v0, p0 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    if-eqz p1, :L0
  .line 59
    invoke-virtual { v0, p1 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
  :L0
    if-eqz p2, :L1
  .line 62
    invoke-virtual { v0, p2 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
  :L1
    if-eqz p3, :L2
  .line 65
    invoke-virtual { v0, p3, p4 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  :L2
    if-eqz p5, :L3
  .line 69
    invoke-virtual { v0, p5, p6 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  :L3
    if-eqz p7, :L4
  .line 73
    invoke-virtual { v0, p7, p8 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  :L4
  .line 76
    invoke-virtual { v0, p10 }, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;
    if-eqz p11, :L5
  .line 78
    invoke-virtual { v0, p11 }, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;
  :L5
  .line 81
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object p1
  .line 82
    instance-of p0, p0, Landroid/app/Activity;
    if-nez p0, :L6
  .line 83
    invoke-virtual { p1 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object p0
    const/16 p2, 1003
  .line 84
    invoke-virtual { p0, p2 }, Landroid/view/Window;->setType(I)V
  :L6
  .line 86
    invoke-virtual { p1, p12 }, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
  .line 87
    invoke-virtual { p1, p9 }, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V
  .line 89
    invoke-virtual { p1 }, Landroid/app/AlertDialog;->show()V
    return-object p1
.end method

.method public static showDialogForContent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Dialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "title",
      "msg",
      "cancelable"
    }
  .end annotation
  .registers 8
  .line 176
    new-instance v0, Landroidx/cardview/widget/CardView;
    invoke-direct { v0, p0 }, Landroidx/cardview/widget/CardView;-><init>(Landroid/content/Context;)V
  .line 177
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const v2, 17170443
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V
  .line 178
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 1
  .line 179
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 180
    sget-object v2, Lcom/ltwoo/estep/utils/DisplayManager;->INSTANCE:Lcom/ltwoo/estep/utils/DisplayManager;
    sget v3, Lcom/ltwoo/estep/R$dimen;->dp_60:I
    int-to-float v3, v3
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/utils/DisplayManager;->dip2px(F)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setMinimumHeight(I)V
  .line 181
    sget-object v2, Lcom/ltwoo/estep/utils/DisplayManager;->INSTANCE:Lcom/ltwoo/estep/utils/DisplayManager;
    sget v3, Lcom/ltwoo/estep/R$dimen;->dp_200:I
    int-to-float v3, v3
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/utils/DisplayManager;->dip2px(F)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setMinimumWidth(I)V
  .line 182
    new-instance v2, Landroid/widget/TextView;
    invoke-direct { v2, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 183
    new-instance v3, Landroid/widget/TextView;
    invoke-direct { v3, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 184
    invoke-virtual { v2, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 185
    invoke-virtual { v3, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 186
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 187
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 188
    invoke-virtual { v0, v1 }, Landroidx/cardview/widget/CardView;->addView(Landroid/view/View;)V
  .line 189
    new-instance p1, Landroid/app/Dialog;
    sget p2, Lcom/ltwoo/estep/R$style;->CustomProgressDialog:I
    invoke-direct { p1, p0, p2 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V
  .line 190
    invoke-virtual { p1, p3 }, Landroid/app/Dialog;->setCancelable(Z)V
    const/4 p0, 0
  .line 191
    invoke-virtual { p1, p0 }, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V
  .line 192
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 p2, -1
    invoke-direct { p0, p2, p2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p1, v0, p0 }, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 193
    invoke-virtual { p1 }, Landroid/app/Dialog;->show()V
    return-object p1
.end method

.method public static showDialogForLoading(Landroid/app/Activity;)Landroid/app/Dialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 4
  .line 198
    invoke-static { p0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$layout;->base_dialog_loading:I
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
  .line 199
    sget v1, Lcom/ltwoo/estep/R$id;->id_tv_loading_dialog_text:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 200
    sget v2, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(I)V
  .line 202
    new-instance v1, Landroid/app/Dialog;
    sget v2, Lcom/ltwoo/estep/R$style;->CustomProgressDialog:I
    invoke-direct { v1, p0, v2 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V
    const/4 p0, 1
  .line 203
    invoke-virtual { v1, p0 }, Landroid/app/Dialog;->setCancelable(Z)V
    const/4 p0, 0
  .line 204
    invoke-virtual { v1, p0 }, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V
  .line 205
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    invoke-direct { p0, v2, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, p0 }, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 206
    invoke-virtual { v1 }, Landroid/app/Dialog;->show()V
    return-object v1
.end method

.method public static showDialogForLoading(Landroid/content/Context;Ljava/lang/String;Z)Landroid/app/Dialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "msg",
      "cancelable"
    }
  .end annotation
  .registers 6
  .line 163
    invoke-static { p0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$layout;->base_dialog_loading:I
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
  .line 164
    sget v1, Lcom/ltwoo/estep/R$id;->id_tv_loading_dialog_text:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 165
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 167
    new-instance p1, Landroid/app/Dialog;
    sget v1, Lcom/ltwoo/estep/R$style;->CustomProgressDialog:I
    invoke-direct { p1, p0, v1 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V
  .line 168
    invoke-virtual { p1, p2 }, Landroid/app/Dialog;->setCancelable(Z)V
    const/4 p0, 0
  .line 169
    invoke-virtual { p1, p0 }, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V
  .line 170
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 p2, -1
    invoke-direct { p0, p2, p2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p1, v0, p0 }, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 171
    invoke-virtual { p1 }, Landroid/app/Dialog;->show()V
    return-object p1
.end method

.method public static showPrompt(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "message"
    }
  .end annotation
  .registers 15
    const/4 v11, 0
    const/4 v12, 0
    const/4 v1, 0
  .line 149
    const-string v3, "OK"
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    const/4 v10, 1
    move-object v0, p0
    move-object v2, p1
    invoke-static/range { v0 .. v12 }, Lcom/ltwoo/estep/utils/DialogUtils;->showAlert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnShowListener;ZLandroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog;
    move-result-object p0
    return-object p0
.end method

.method public static showPrompt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AlertDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "message",
      "confirmButton"
    }
  .end annotation
  .registers 16
    const/4 v11, 0
    const/4 v12, 0
    const/4 v1, 0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    const/4 v10, 1
    move-object v0, p0
    move-object v2, p1
    move-object v3, p2
  .line 121
    invoke-static/range { v0 .. v12 }, Lcom/ltwoo/estep/utils/DialogUtils;->showAlert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnShowListener;ZLandroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog;
    move-result-object p0
    return-object p0
.end method

.method public static showPrompt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "message",
      "confirmButton",
      "confirmButtonClickListener"
    }
  .end annotation
  .registers 17
    const/4 v11, 0
    const/4 v12, 0
    const/4 v1, 0
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    const/4 v10, 1
    move-object v0, p0
    move-object v2, p1
    move-object v3, p2
    move-object/from16 v4, p3
  .line 132
    invoke-static/range { v0 .. v12 }, Lcom/ltwoo/estep/utils/DialogUtils;->showAlert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnShowListener;ZLandroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog;
    move-result-object v0
    return-object v0
.end method

.method public static showPrompt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Z)Landroid/app/AlertDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "message",
      "confirmButton",
      "confirmButtonClickListener",
      "iscancel"
    }
  .end annotation
  .registers 18
    const/4 v11, 0
    const/4 v12, 0
    const/4 v1, 0
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    move-object v0, p0
    move-object v2, p1
    move-object v3, p2
    move-object/from16 v4, p3
    move/from16 v10, p4
  .line 137
    invoke-static/range { v0 .. v12 }, Lcom/ltwoo/estep/utils/DialogUtils;->showAlert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnShowListener;ZLandroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog;
    move-result-object v0
    return-object v0
.end method
