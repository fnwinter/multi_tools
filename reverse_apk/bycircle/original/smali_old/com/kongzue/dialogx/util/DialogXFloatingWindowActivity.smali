.class public Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "DialogXFloatingWindowActivity.java"

.field static dialogXFloatingWindowActivity:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;",
      ">;"
    }
  .end annotation
.end field

.field fromActivityHashCode:I

.field isScreenshot:Z

.field shownDialogXList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 26
    invoke-direct { p0 }, Landroidx/appcompat/app/AppCompatActivity;-><init>()V
  .line 30
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->shownDialogXList:Ljava/util/List;
    return-void
.end method

.method public static getDialogXFloatingWindowActivity()Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
  .registers 1
  .line 90
    sget-object v0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->dialogXFloatingWindowActivity:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 91
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    return-object v0
.end method

.method public finish()V
  .registers 3
  .line 110
    sget-object v0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->dialogXFloatingWindowActivity:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
  .line 111
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->clear()V
  :L0
    const/4 v0, 0
  .line 113
    sput-object v0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->dialogXFloatingWindowActivity:Ljava/lang/ref/WeakReference;
  .line 114
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatActivity;->finish()V
  .line 115
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/4 v1, 5
    if-le v0, v1, :L1
    const/4 v0, 0
  .line 117
    invoke-virtual { p0, v0, v0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->overridePendingTransition(II)V
  :L1
    return-void
.end method

.method public finish(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogXKey"
    }
  .end annotation
  .registers 3
  .line 95
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->shownDialogXList:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 96
    iget-object p1, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->shownDialogXList:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :L1
  .line 97
    sget-object p1, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->dialogXFloatingWindowActivity:Ljava/lang/ref/WeakReference;
    if-eqz p1, :L0
  .line 98
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->clear()V
  :L0
    const/4 p1, 0
  .line 100
    sput-object p1, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->dialogXFloatingWindowActivity:Ljava/lang/ref/WeakReference;
  .line 101
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatActivity;->finish()V
  .line 102
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    const/4 v0, 5
    if-le p1, v0, :L1
    const/4 p1, 0
  .line 104
    invoke-virtual { p0, p1, p1 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->overridePendingTransition(II)V
  :L1
    return-void
.end method

.method public getFromActivityHashCode()I
  .registers 2
  .line 81
    iget v0, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->fromActivityHashCode:I
    return v0
.end method

.method public isSameFrom(I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fromActivityHashCode"
    }
  .end annotation
  .registers 3
  .line 69
    iget v0, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->fromActivityHashCode:I
    if-ne p1, v0, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public isScreenshot()Z
  .registers 2
  .line 124
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->isScreenshot:Z
    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "savedInstanceState"
    }
  .end annotation
  .registers 5
  .line 34
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->dialogXFloatingWindowActivity:Ljava/lang/ref/WeakReference;
  .line 35
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V
  .line 36
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_empty:I
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->setContentView(I)V
  .line 38
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->getIntent()Landroid/content/Intent;
    move-result-object p1
    const-string v0, "fromActivityUiStatus"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p1
    const/16 v0, 512
    if-nez p1, :L0
  .line 40
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->getWindow()Landroid/view/Window;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
    goto :L1
  :L0
  .line 42
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->getWindow()Landroid/view/Window;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v2
    or-int/2addr p1, v0
    invoke-virtual { v2, p1 }, Landroid/view/View;->setSystemUiVisibility(I)V
  :L1
  .line 45
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->getIntent()Landroid/content/Intent;
    move-result-object p1
    const-string v0, "from"
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->setFromActivityHashCode(I)Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
  .line 47
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->getIntent()Landroid/content/Intent;
    move-result-object p1
    const-string v0, "dialogXKey"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getActivityRunnable(Ljava/lang/String;)Lcom/kongzue/dialogx/util/ActivityRunnable;
    move-result-object v0
    if-nez v0, :L2
  .line 49
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->finish()V
    goto :L3
  :L2
  .line 51
    iget-object v1, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->shownDialogXList:Ljava/util/List;
    invoke-interface { v1, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 52
    invoke-interface { v0, p0 }, Lcom/kongzue/dialogx/util/ActivityRunnable;->run(Landroid/app/Activity;)V
  :L3
  .line 55
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->getWindow()Landroid/view/Window;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p1
    new-instance v0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity$1;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity$1;-><init>(Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    return-void
.end method

.method public setFromActivityHashCode(I)Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fromActivityHashCode"
    }
  .end annotation
  .registers 2
  .line 85
    iput p1, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->fromActivityHashCode:I
    return-object p0
.end method

.method public setScreenshot(Z)Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "screenshot"
    }
  .end annotation
  .registers 2
  .line 128
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->isScreenshot:Z
    return-object p0
.end method

.method public showDialogX(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogXKey"
    }
  .end annotation
  .registers 4
  .line 73
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getActivityRunnable(Ljava/lang/String;)Lcom/kongzue/dialogx/util/ActivityRunnable;
    move-result-object v0
    if-eqz v0, :L0
  .line 75
    iget-object v1, p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->shownDialogXList:Ljava/util/List;
    invoke-interface { v1, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 76
    invoke-interface { v0, p0 }, Lcom/kongzue/dialogx/util/ActivityRunnable;->run(Landroid/app/Activity;)V
  :L0
    return-void
.end method
