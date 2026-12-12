.class public Lcom/kongzue/dialogx/impl/DialogFragmentImpl;
.super Landroidx/fragment/app/DialogFragment;
.source "DialogFragmentImpl.java"

.field activityWeakReference:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/app/Activity;",
      ">;"
    }
  .end annotation
.end field

.field private baseDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;

.field private dialogView:Landroid/view/View;

.method public constructor <init>(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseDialog",
      "dialogView"
    }
  .end annotation
  .registers 4
  .line 45
    invoke-direct { p0 }, Landroidx/fragment/app/DialogFragment;-><init>()V
    const/4 v0, 0
  .line 55
    iput-object v0, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->activityWeakReference:Ljava/lang/ref/WeakReference;
  .line 46
    iput-object p2, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->dialogView:Landroid/view/View;
  .line 47
    iput-object p1, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->baseDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/impl/DialogFragmentImpl;)Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 1
  .line 40
    iget-object p0, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->baseDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    return-object p0
.end method

.method public dismiss()V
  .registers 1
  .line 132
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->dismissAllowingStateLoss()V
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "inflater",
      "container",
      "savedInstanceState"
    }
  .end annotation
  .registers 4
  .line 52
    iget-object p1, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->dialogView:Landroid/view/View;
    return-object p1
.end method

.method public onStart()V
  .registers 7
  .line 59
    invoke-super { p0 }, Landroidx/fragment/app/DialogFragment;->onStart()V
  .line 60
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-eqz v0, :L0
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    instance-of v0, v0, Landroid/app/Activity;
    if-eqz v0, :L0
  .line 61
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->activityWeakReference:Ljava/lang/ref/WeakReference;
  :L0
  .line 63
    iget-object v0, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->activityWeakReference:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L7
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L1
    goto/16 :L7
  :L1
  .line 64
    iget-object v0, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->activityWeakReference:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
  .line 66
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->getDialog()Landroid/app/Dialog;
    move-result-object v1
    if-nez v1, :L2
    return-void
  :L2
  .line 67
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->getDialog()Landroid/app/Dialog;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-nez v1, :L3
    return-void
  :L3
    const/16 v2, 8
  .line 69
    invoke-virtual { v1, v2 }, Landroid/view/Window;->clearFlags(I)V
    const/16 v2, 16
  .line 71
    invoke-virtual { v1, v2 }, Landroid/view/Window;->setSoftInputMode(I)V
  .line 73
    invoke-virtual { v1 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    const/4 v3, -1
  .line 74
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I
  .line 75
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I
    const/4 v3, 0
  .line 76
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F
    const/4 v3, -2
  .line 77
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->format:I
  .line 78
    iget-object v3, p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->dialogView:Landroid/view/View;
    new-instance v4, Lcom/kongzue/dialogx/impl/DialogFragmentImpl$1;
    invoke-direct { v4, p0, v0 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl$1;-><init>(Lcom/kongzue/dialogx/impl/DialogFragmentImpl;Landroid/app/Activity;)V
    invoke-virtual { v3, v4 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 93
    invoke-virtual { v1, v2 }, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    const/high16 v3, 1024
  .line 94
    invoke-virtual { v1, v3 }, Landroid/view/Window;->addFlags(I)V
  .line 95
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v3
    const/4 v4, 0
    invoke-virtual { v3, v4, v4, v4, v4 }, Landroid/view/View;->setPadding(IIII)V
  .line 96
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v5, 28
    if-lt v3, v5, :L4
    const/4 v3, 1
  .line 97
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I
  :L4
  .line 99
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v2, v4 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v1, v2 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    if-eqz v0, :L5
  .line 104
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getSystemUiVisibility()I
    move-result v0
    const/16 v2, 8192
    and-int/2addr v0, v2
    if-ne v0, v2, :L5
    const/16 v0, 9472
    goto :L6
  :L5
    const/16 v0, 1280
  :L6
  .line 108
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
    const/high16 v0, -30720
  .line 109
    invoke-virtual { v1, v0 }, Landroid/view/Window;->addFlags(I)V
  .line 110
    invoke-virtual { v1, v4 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 111
    invoke-virtual { v1, v4 }, Landroid/view/Window;->setNavigationBarColor(I)V
  :L7
    return-void
.end method

.method public show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "manager",
      "tag"
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
  .line 120
    const-string p1, "DialogX.DialogFragment \u6a21\u5f0f\u65e0\u6cd5\u652f\u6301\u975e AppCompatActivity \u542f\u52a8\u3002"
    invoke-static { p1 }, Lcom/kongzue/dialogx/DialogX;->error(Ljava/lang/Object;)V
    return-void
  :L0
  .line 125
    invoke-virtual { p1 }, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;
    move-result-object p1
  .line 126
    invoke-virtual { p1, p0, p2 }, Landroidx/fragment/app/FragmentTransaction;->add(Landroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
  .line 127
    invoke-virtual { p1 }, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
    return-void
.end method
