.class public final Lcom/blankj/utilcode/util/SnackbarUtils;
.super Ljava/lang/Object;
.source "SnackbarUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/SnackbarUtils$Duration;
  }
.end annotation

.field private final static COLOR_DEFAULT:I = -16777217

.field private final static COLOR_ERROR:I = -65536

.field private final static COLOR_MESSAGE:I = -1

.field private final static COLOR_SUCCESS:I = -13912576

.field private final static COLOR_WARNING:I = -16128

.field public final static LENGTH_INDEFINITE:I = -2

.field public final static LENGTH_LONG:I = 0

.field public final static LENGTH_SHORT:I = -1

.field private static sWeakSnackbar:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/google/android/material/snackbar/Snackbar;",
      ">;"
    }
  .end annotation
.end field

.field private actionListener:Landroid/view/View$OnClickListener;

.field private actionText:Ljava/lang/CharSequence;

.field private actionTextColor:I

.field private bgColor:I

.field private bgResource:I

.field private bottomMargin:I

.field private duration:I

.field private message:Ljava/lang/CharSequence;

.field private messageColor:I

.field private view:Landroid/view/View;

.method private constructor <init>(Landroid/view/View;)V
  .registers 2
  .line 65
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 66
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SnackbarUtils;->setDefault()V
  .line 67
    iput-object p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->view:Landroid/view/View;
    return-void
.end method

.method public static addView(ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 5
  .line 347
    invoke-static { }, Lcom/blankj/utilcode/util/SnackbarUtils;->getView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v1, 0
  .line 349
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/view/View;->setPadding(IIII)V
  .line 350
    move-object v1, v0
    check-cast v1, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
  .line 351
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const/4 v2, 0
    invoke-virtual { v0, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object p0
    const/4 v0, -1
  .line 352
    invoke-virtual { v1, p0, v0, p1 }, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L0
    return-void
.end method

.method public static addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .registers 4
  .line 365
    invoke-static { }, Lcom/blankj/utilcode/util/SnackbarUtils;->getView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v1, 0
  .line 367
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/view/View;->setPadding(IIII)V
  .line 368
    check-cast v0, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
  .line 369
    invoke-virtual { v0, p0, p1 }, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L0
    return-void
.end method

.method public static dismiss()V
  .registers 1
  .line 321
    sget-object v0, Lcom/blankj/utilcode/util/SnackbarUtils;->sWeakSnackbar:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
  .line 322
    sget-object v0, Lcom/blankj/utilcode/util/SnackbarUtils;->sWeakSnackbar:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/snackbar/Snackbar;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/Snackbar;->dismiss()V
    const/4 v0, 0
  .line 323
    sput-object v0, Lcom/blankj/utilcode/util/SnackbarUtils;->sWeakSnackbar:Ljava/lang/ref/WeakReference;
  :L0
    return-void
.end method

.method private static findSuitableParentCopyFromSnackbar(Landroid/view/View;)Landroid/view/ViewGroup;
  .registers 4
    const/4 v0, 0
    move-object v1, v0
  :L0
  .line 377
    instance-of v2, p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    if-eqz v2, :L1
  .line 378
    check-cast p0, Landroid/view/ViewGroup;
    return-object p0
  :L1
  .line 381
    instance-of v2, p0, Landroid/widget/FrameLayout;
    if-eqz v2, :L3
  .line 382
    invoke-virtual { p0 }, Landroid/view/View;->getId()I
    move-result v1
    const v2, 16908290
    if-ne v1, v2, :L2
  .line 383
    check-cast p0, Landroid/view/ViewGroup;
    return-object p0
  :L2
  .line 386
    move-object v1, p0
    check-cast v1, Landroid/view/ViewGroup;
  :L3
    if-eqz p0, :L5
  .line 390
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p0
  .line 391
    instance-of v2, p0, Landroid/view/View;
    if-eqz v2, :L4
    check-cast p0, Landroid/view/View;
    goto :L5
  :L4
    move-object p0, v0
  :L5
    if-nez p0, :L0
    return-object v1
.end method

.method public static getView()Landroid/view/View;
  .registers 1
  .line 333
    sget-object v0, Lcom/blankj/utilcode/util/SnackbarUtils;->sWeakSnackbar:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/snackbar/Snackbar;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 335
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/Snackbar;->getView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private setDefault()V
  .registers 4
  .line 71
    const-string v0, ""
    iput-object v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->message:Ljava/lang/CharSequence;
    const v1, -16777217
  .line 72
    iput v1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->messageColor:I
  .line 73
    iput v1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bgColor:I
    const/4 v2, -1
  .line 74
    iput v2, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bgResource:I
  .line 75
    iput v2, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->duration:I
  .line 76
    iput-object v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionText:Ljava/lang/CharSequence;
  .line 77
    iput v1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionTextColor:I
    const/4 v0, 0
  .line 78
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bottomMargin:I
    return-void
.end method

.method public static with(Landroid/view/View;)Lcom/blankj/utilcode/util/SnackbarUtils;
  .registers 2
  .line 88
    new-instance v0, Lcom/blankj/utilcode/util/SnackbarUtils;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/SnackbarUtils;-><init>(Landroid/view/View;)V
    return-object v0
.end method

.method public setAction(Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Lcom/blankj/utilcode/util/SnackbarUtils;
  .registers 4
  .line 175
    iput-object p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionText:Ljava/lang/CharSequence;
  .line 176
    iput p2, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionTextColor:I
  .line 177
    iput-object p3, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionListener:Landroid/view/View$OnClickListener;
    return-object p0
.end method

.method public setAction(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)Lcom/blankj/utilcode/util/SnackbarUtils;
  .registers 4
    const v0, -16777217
  .line 160
    invoke-virtual { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/SnackbarUtils;->setAction(Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Lcom/blankj/utilcode/util/SnackbarUtils;
    move-result-object p1
    return-object p1
.end method

.method public setBgColor(I)Lcom/blankj/utilcode/util/SnackbarUtils;
  .registers 2
  .line 120
    iput p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bgColor:I
    return-object p0
.end method

.method public setBgResource(I)Lcom/blankj/utilcode/util/SnackbarUtils;
  .registers 2
  .line 131
    iput p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bgResource:I
    return-object p0
.end method

.method public setBottomMargin(I)Lcom/blankj/utilcode/util/SnackbarUtils;
  .registers 2
  .line 187
    iput p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bottomMargin:I
    return-object p0
.end method

.method public setDuration(I)Lcom/blankj/utilcode/util/SnackbarUtils;
  .registers 2
  .line 147
    iput p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->duration:I
    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/blankj/utilcode/util/SnackbarUtils;
  .registers 2
  .line 98
    iput-object p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->message:Ljava/lang/CharSequence;
    return-object p0
.end method

.method public setMessageColor(I)Lcom/blankj/utilcode/util/SnackbarUtils;
  .registers 2
  .line 109
    iput p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->messageColor:I
    return-object p0
.end method

.method public show()Lcom/google/android/material/snackbar/Snackbar;
  .registers 2
    const/4 v0, 0
  .line 195
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/SnackbarUtils;->show(Z)Lcom/google/android/material/snackbar/Snackbar;
    move-result-object v0
    return-object v0
.end method

.method public show(Z)Lcom/google/android/material/snackbar/Snackbar;
  .registers 11
  .line 204
    iget-object v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->view:Landroid/view/View;
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
    const/high16 v1, 17204
    const/4 v2, -1
    if-eqz p1, :L2
  .line 207
    invoke-static { v0 }, Lcom/blankj/utilcode/util/SnackbarUtils;->findSuitableParentCopyFromSnackbar(Landroid/view/View;)Landroid/view/ViewGroup;
    move-result-object v3
  .line 208
    const-string/jumbo v4, "topSnackBarCoordinatorLayout"
    invoke-virtual { v3, v4 }, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v5
    if-nez v5, :L1
  .line 210
    new-instance v5, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { v5, v0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;-><init>(Landroid/content/Context;)V
  .line 211
    invoke-virtual { v5, v4 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setTag(Ljava/lang/Object;)V
  .line 212
    invoke-virtual { v5, v1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setRotation(F)V
    const/high16 v0, 17096
  .line 215
    invoke-virtual { v5, v0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setElevation(F)V
  .line 217
    invoke-virtual { v3, v5, v2, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V
  :L1
    move-object v0, v5
  :L2
  .line 222
    iget v3, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->messageColor:I
    const/4 v4, 0
    const v5, -16777217
    if-eq v3, v5, :L3
  .line 223
    new-instance v3, Landroid/text/SpannableString;
    iget-object v6, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->message:Ljava/lang/CharSequence;
    invoke-direct { v3, v6 }, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V
  .line 224
    new-instance v6, Landroid/text/style/ForegroundColorSpan;
    iget v7, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->messageColor:I
    invoke-direct { v6, v7 }, Landroid/text/style/ForegroundColorSpan;-><init>(I)V
  .line 226
    invoke-virtual { v3 }, Landroid/text/SpannableString;->length()I
    move-result v7
    const/16 v8, 33
  .line 225
    invoke-virtual { v3, v6, v4, v7, v8 }, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
  .line 228
    new-instance v6, Ljava/lang/ref/WeakReference;
    iget v7, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->duration:I
    invoke-static { v0, v3, v7 }, Lcom/google/android/material/snackbar/Snackbar;->make(Landroid/view/View;Ljava/lang/CharSequence;I)Lcom/google/android/material/snackbar/Snackbar;
    move-result-object v0
    invoke-direct { v6, v0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v6, Lcom/blankj/utilcode/util/SnackbarUtils;->sWeakSnackbar:Ljava/lang/ref/WeakReference;
    goto :L4
  :L3
  .line 230
    new-instance v3, Ljava/lang/ref/WeakReference;
    iget-object v6, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->message:Ljava/lang/CharSequence;
    iget v7, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->duration:I
    invoke-static { v0, v6, v7 }, Lcom/google/android/material/snackbar/Snackbar;->make(Landroid/view/View;Ljava/lang/CharSequence;I)Lcom/google/android/material/snackbar/Snackbar;
    move-result-object v0
    invoke-direct { v3, v0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v3, Lcom/blankj/utilcode/util/SnackbarUtils;->sWeakSnackbar:Ljava/lang/ref/WeakReference;
  :L4
  .line 232
    sget-object v0, Lcom/blankj/utilcode/util/SnackbarUtils;->sWeakSnackbar:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/snackbar/Snackbar;
  .line 233
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/Snackbar;->getView()Landroid/view/View;
    move-result-object v3
    check-cast v3, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
    if-eqz p1, :L6
  :L5
  .line 235
    invoke-virtual { v3 }, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;->getChildCount()I
    move-result p1
    if-ge v4, p1, :L6
  .line 236
    invoke-virtual { v3, v4 }, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object p1
  .line 237
    invoke-virtual { p1, v1 }, Landroid/view/View;->setRotation(F)V
    add-int/lit8 v4, v4, 1
    goto :L5
  :L6
  .line 240
    iget p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bgResource:I
    if-eq p1, v2, :L7
  .line 241
    invoke-virtual { v3, p1 }, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;->setBackgroundResource(I)V
    goto :L8
  :L7
  .line 242
    iget p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bgColor:I
    if-eq p1, v5, :L8
  .line 243
    invoke-virtual { v3, p1 }, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;->setBackgroundColor(I)V
  :L8
  .line 245
    iget p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bottomMargin:I
    if-eqz p1, :L9
  .line 247
    invoke-virtual { v3 }, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 248
    iget v1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bottomMargin:I
    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  :L9
  .line 250
    iget-object p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionText:Ljava/lang/CharSequence;
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result p1
    if-lez p1, :L11
    iget-object p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionListener:Landroid/view/View$OnClickListener;
    if-eqz p1, :L11
  .line 251
    iget p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionTextColor:I
    if-eq p1, v5, :L10
  .line 252
    invoke-virtual { v0, p1 }, Lcom/google/android/material/snackbar/Snackbar;->setActionTextColor(I)Lcom/google/android/material/snackbar/Snackbar;
  :L10
  .line 254
    iget-object p1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionText:Ljava/lang/CharSequence;
    iget-object v1, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionListener:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, p1, v1 }, Lcom/google/android/material/snackbar/Snackbar;->setAction(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)Lcom/google/android/material/snackbar/Snackbar;
  :L11
  .line 256
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/Snackbar;->show()V
    return-object v0
.end method

.method public showError()V
  .registers 2
    const/4 v0, 0
  .line 302
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/SnackbarUtils;->showError(Z)V
    return-void
.end method

.method public showError(Z)V
  .registers 3
    const/high16 v0, -1
  .line 311
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bgColor:I
    const/4 v0, -1
  .line 312
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->messageColor:I
  .line 313
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionTextColor:I
  .line 314
    invoke-virtual { p0, p1 }, Lcom/blankj/utilcode/util/SnackbarUtils;->show(Z)Lcom/google/android/material/snackbar/Snackbar;
    return-void
.end method

.method public showSuccess()V
  .registers 2
    const/4 v0, 0
  .line 264
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/SnackbarUtils;->showSuccess(Z)V
    return-void
.end method

.method public showSuccess(Z)V
  .registers 3
    const v0, -13912576
  .line 273
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bgColor:I
    const/4 v0, -1
  .line 274
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->messageColor:I
  .line 275
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionTextColor:I
  .line 276
    invoke-virtual { p0, p1 }, Lcom/blankj/utilcode/util/SnackbarUtils;->show(Z)Lcom/google/android/material/snackbar/Snackbar;
    return-void
.end method

.method public showWarning()V
  .registers 2
    const/4 v0, 0
  .line 283
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/SnackbarUtils;->showWarning(Z)V
    return-void
.end method

.method public showWarning(Z)V
  .registers 3
    const/16 v0, -16128
  .line 292
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->bgColor:I
    const/4 v0, -1
  .line 293
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->messageColor:I
  .line 294
    iput v0, p0, Lcom/blankj/utilcode/util/SnackbarUtils;->actionTextColor:I
  .line 295
    invoke-virtual { p0, p1 }, Lcom/blankj/utilcode/util/SnackbarUtils;->show(Z)Lcom/google/android/material/snackbar/Snackbar;
    return-void
.end method
