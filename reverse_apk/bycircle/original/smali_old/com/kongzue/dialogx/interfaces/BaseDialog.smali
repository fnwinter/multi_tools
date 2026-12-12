.class public abstract Lcom/kongzue/dialogx/interfaces/BaseDialog;
.super Ljava/lang/Object;
.implements Landroidx/lifecycle/LifecycleOwner;
.source "BaseDialog.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  }
.end annotation

.field private static activityWeakReference:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/app/Activity;",
      ">;"
    }
  .end annotation
.end field

.field static mMainHandler:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/os/Handler;",
      ">;"
    }
  .end annotation
.end field

.field private static rootFrameLayout:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/widget/FrameLayout;",
      ">;"
    }
  .end annotation
.end field

.field private static runningDialogList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/kongzue/dialogx/interfaces/BaseDialog;",
      ">;"
    }
  .end annotation
.end field

.field private static uiThread:Ljava/lang/Thread;

.field private static waitRunDialogX:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/kongzue/dialogx/util/ActivityRunnable;",
      ">;"
    }
  .end annotation
.end field

.field protected static windowInsets:Landroid/view/WindowInsets;

.field protected autoShowInputKeyboard:Z

.field protected backgroundColor:I

.field protected cancelable:Z

.field protected dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;

.field private dialogListBuilder:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/kongzue/dialogx/util/DialogListBuilder;",
      ">;"
    }
  .end annotation
.end field

.field private dialogView:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field protected dismissAnimFlag:Z

.field protected enterAnimDuration:J

.field protected exitAnimDuration:J

.field protected floatingWindowActivity:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;",
      ">;"
    }
  .end annotation
.end field

.field protected isShow:Z

.field protected lifecycle:Landroidx/lifecycle/LifecycleRegistry;

.field protected maxWidth:I

.field protected ownActivity:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/app/Activity;",
      ">;"
    }
  .end annotation
.end field

.field protected ownDialogFragmentImpl:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/kongzue/dialogx/impl/DialogFragmentImpl;",
      ">;"
    }
  .end annotation
.end field

.field protected preShow:Z

.field protected style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;

.field protected theme:Lcom/kongzue/dialogx/DialogX$THEME;

.method public constructor <init>()V
  .registers 3
  .line 467
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 71
    sget-object v0, Lcom/kongzue/dialogx/DialogX;->implIMPLMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
  .line 74
    new-instance v0, Landroidx/lifecycle/LifecycleRegistry;
    invoke-direct { v0, p0 }, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    const/4 v0, 1
  .line 457
    iput-boolean v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->cancelable:Z
    const/4 v0, -1
  .line 462
    iput v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->backgroundColor:I
    const-wide/16 v0, -1
  .line 463
    iput-wide v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->enterAnimDuration:J
  .line 464
    iput-wide v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->exitAnimDuration:J
  .line 468
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->cancelable:Z
  .line 469
    sget-object v0, Lcom/kongzue/dialogx/DialogX;->globalStyle:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .line 470
    sget-object v0, Lcom/kongzue/dialogx/DialogX;->globalTheme:Lcom/kongzue/dialogx/DialogX$THEME;
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
  .line 471
    sget-wide v0, Lcom/kongzue/dialogx/DialogX;->enterAnimDuration:J
    iput-wide v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->enterAnimDuration:J
  .line 472
    sget-wide v0, Lcom/kongzue/dialogx/DialogX;->exitAnimDuration:J
    iput-wide v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->exitAnimDuration:J
  .line 473
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->autoShowInputKeyboard:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->autoShowInputKeyboard:Z
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)V
  .registers 1
  .line 62
    invoke-static { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->initActivityContext(Landroid/app/Activity;)V
    return-void
.end method

.method static synthetic access$100()Ljava/lang/ref/WeakReference;
  .registers 1
  .line 62
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->rootFrameLayout:Ljava/lang/ref/WeakReference;
    return-object v0
.end method

.method static synthetic access$200()V
  .registers 0
  .line 62
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->requestDialogFocus()V
    return-void
.end method

.method private static addDialogToRunningList(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "baseDialog"
    }
  .end annotation
  .registers 2
  .line 402
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    if-nez v0, :L0
  .line 403
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-direct { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V
    sput-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
  :L0
  .line 405
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public static cleanAll()V
  .registers 3
  .line 706
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    if-eqz v0, :L2
  .line 707
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V
  .line 708
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 709
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow()Z
    move-result v2
    if-eqz v2, :L1
  .line 710
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->shutdown()V
  :L1
  .line 712
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->cleanActivityContext()V
  .line 713
    sget-object v2, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    goto :L0
  :L2
    return-void
.end method

.method public static cleanContext()V
  .registers 1
  .line 448
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->activityWeakReference:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
  .line 449
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->clear()V
  :L0
    const/4 v0, 0
  .line 451
    sput-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->activityWeakReference:Ljava/lang/ref/WeakReference;
  .line 452
    invoke-static { }, Ljava/lang/System;->gc()V
    return-void
.end method

.method protected static dismiss(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "dialogView"
    }
  .end annotation
  .registers 5
    if-nez p0, :L0
    return-void
  :L0
  .line 353
    invoke-virtual { p0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 354
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ".dismiss"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->log(Ljava/lang/Object;)V
  .line 355
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->removeDialogToRunningList(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 356
    iget-object v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogView:Ljava/lang/ref/WeakReference;
    if-eqz v1, :L1
  .line 357
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->clear()V
  :L1
  .line 360
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog$8;->$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE:[I
    iget-object v2, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->ordinal()I
    move-result v2
    aget v1, v1, v2
    const/4 v2, 1
    if-eq v1, v2, :L5
    const/4 v3, 2
    if-eq v1, v3, :L4
    const/4 v3, 3
    if-eq v1, v3, :L2
  .line 380
    new-instance v1, Lcom/kongzue/dialogx/interfaces/BaseDialog$6;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog$6;-><init>(Landroid/view/View;)V
    invoke-static { v1, v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runOnMain(Ljava/lang/Runnable;Z)V
    goto :L6
  :L2
  .line 370
    iget-object v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->floatingWindowActivity:Ljava/lang/ref/WeakReference;
    if-eqz v1, :L6
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :L6
  .line 371
    iget-object v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->floatingWindowActivity:Ljava/lang/ref/WeakReference;
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/FrameLayout;
    if-eqz v1, :L3
  .line 373
    invoke-virtual { v1, p0 }, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
  :L3
  .line 375
    iget-object p0, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->floatingWindowActivity:Ljava/lang/ref/WeakReference;
    invoke-virtual { p0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->finish(Ljava/lang/String;)V
  .line 376
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->requestDialogFocus()V
    goto :L6
  :L4
  .line 365
    iget-object p0, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownDialogFragmentImpl:Ljava/lang/ref/WeakReference;
    if-eqz p0, :L6
    invoke-virtual { p0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p0
    if-eqz p0, :L6
  .line 366
    iget-object p0, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownDialogFragmentImpl:Ljava/lang/ref/WeakReference;
    invoke-virtual { p0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->dismiss()V
    goto :L6
  :L5
  .line 362
    invoke-static { p0 }, Lcom/kongzue/dialogx/util/WindowUtil;->dismiss(Landroid/view/View;)V
  :L6
  .line 396
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogListBuilder()Lcom/kongzue/dialogx/util/DialogListBuilder;
    move-result-object p0
    if-eqz p0, :L7
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogListBuilder()Lcom/kongzue/dialogx/util/DialogListBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogListBuilder;->isEmpty()Z
    move-result p0
    if-nez p0, :L7
  .line 397
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogListBuilder()Lcom/kongzue/dialogx/util/DialogListBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogListBuilder;->showNext()V
  :L7
    return-void
.end method

.method protected static error(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "o"
    }
  .end annotation
  .registers 2
  .line 112
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->DEBUGMODE:Z
    if-eqz v0, :L0
  .line 113
    const-string v0, ">>>"
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static getActivityRunnable(Ljava/lang/String;)Lcom/kongzue/dialogx/util/ActivityRunnable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogXKey"
    }
  .end annotation
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 249
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->waitRunDialogX:Ljava/util/Map;
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/kongzue/dialogx/util/ActivityRunnable;
    return-object p0
.end method

.method public static getApplicationContext()Landroid/content/Context;
  .registers 1
  .line 439
    invoke-static { }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->getApplicationContext()Landroid/app/Application;
    move-result-object v0
    return-object v0
.end method

.method public static getContext()Landroid/content/Context;
  .registers 1
  .line 426
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
  .line 428
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :L0
  .line 430
    const-string v0, "DialogX \u672a\u521d\u59cb\u5316\u3002\n\u8bf7\u68c0\u67e5\u662f\u5426\u5728\u542f\u52a8\u5bf9\u8bdd\u6846\u524d\u8fdb\u884c\u521d\u59cb\u5316\u64cd\u4f5c\uff0c\u4f7f\u7528\u4ee5\u4e0b\u4ee3\u7801\u8fdb\u884c\u521d\u59cb\u5316\uff1a\nDialogX.init(context);\n\n\u53e6\u5916\u5efa\u8bae\u60a8\u524d\u5f80\u67e5\u770b DialogX \u7684\u6587\u6863\u8fdb\u884c\u4f7f\u7528\uff1ahttps://github.com/kongzue/DialogX"
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    const/4 v0, 0
  :L0
    return-object v0
.end method

.method private static getMainHandler()Landroid/os/Handler;
  .registers 3
  .line 822
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->mMainHandler:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
  .line 823
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->mMainHandler:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Handler;
    return-object v0
  :L0
  .line 825
    new-instance v0, Ljava/lang/ref/WeakReference;
    new-instance v1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-direct { v0, v1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->mMainHandler:Ljava/lang/ref/WeakReference;
  .line 826
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Handler;
    return-object v0
.end method

.method public static getRootFrameLayout()Landroid/widget/FrameLayout;
  .registers 1
  .line 579
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->rootFrameLayout:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
  .line 580
    const-string v0, "DialogX \u672a\u521d\u59cb\u5316\u3002\n\u8bf7\u68c0\u67e5\u662f\u5426\u5728\u542f\u52a8\u5bf9\u8bdd\u6846\u524d\u8fdb\u884c\u521d\u59cb\u5316\u64cd\u4f5c\uff0c\u4f7f\u7528\u4ee5\u4e0b\u4ee3\u7801\u8fdb\u884c\u521d\u59cb\u5316\uff1a\nDialogX.init(context);\n\n\u53e6\u5916\u5efa\u8bae\u60a8\u524d\u5f80\u67e5\u770b DialogX \u7684\u6587\u6863\u8fdb\u884c\u4f7f\u7528\uff1ahttps://github.com/kongzue/DialogX"
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    const/4 v0, 0
    return-object v0
  :L0
  .line 583
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout;
    return-object v0
.end method

.method public static getRunningDialogList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/kongzue/dialogx/interfaces/BaseDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 761
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    if-nez v0, :L0
  .line 762
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    return-object v0
  :L0
  .line 764
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V
    return-object v0
.end method

.method private static getSupportFragmentManager(Landroid/app/Activity;)Landroidx/fragment/app/FragmentManager;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 2
  .line 240
    instance-of v0, p0, Landroidx/appcompat/app/AppCompatActivity;
    if-eqz v0, :L0
    check-cast p0, Landroidx/appcompat/app/AppCompatActivity;
    invoke-virtual { p0 }, Landroidx/appcompat/app/AppCompatActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return-object p0
.end method

.method public static getTopActivity()Landroid/app/Activity;
  .registers 1
  .line 415
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->activityWeakReference:Ljava/lang/ref/WeakReference;
    if-nez v0, :L1
    const/4 v0, 0
  .line 416
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->init(Landroid/content/Context;)V
  .line 417
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->activityWeakReference:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
  .line 418
    invoke-static { }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    return-object v0
  :L0
  .line 420
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
    return-object v0
  :L1
  .line 422
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
    return-object v0
.end method

.method protected static getUiThread()Ljava/lang/Thread;
  .registers 1
  .line 667
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->uiThread:Ljava/lang/Thread;
    if-nez v0, :L0
  .line 668
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Looper;->getThread()Ljava/lang/Thread;
    move-result-object v0
    sput-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->uiThread:Ljava/lang/Thread;
  :L0
  .line 670
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->uiThread:Ljava/lang/Thread;
    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
    if-nez p0, :L0
  .line 78
    invoke-static { }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->getTopActivity()Landroid/app/Activity;
    move-result-object p0
  :L0
  .line 80
    instance-of v0, p0, Landroid/app/Activity;
    if-eqz v0, :L1
  .line 81
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->initActivityContext(Landroid/app/Activity;)V
  :L1
  .line 83
    new-instance v0, Lcom/kongzue/dialogx/interfaces/BaseDialog$1;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog$1;-><init>()V
    invoke-static { p0, v0 }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->init(Landroid/content/Context;Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;)V
    return-void
.end method

.method private static initActivityContext(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 93
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Looper;->getThread()Ljava/lang/Thread;
    move-result-object v0
    sput-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->uiThread:Ljava/lang/Thread;
  .line 94
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->activityWeakReference:Ljava/lang/ref/WeakReference;
  .line 95
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    check-cast p0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->rootFrameLayout:Ljava/lang/ref/WeakReference;
  .line 97
    sget-object p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->rootFrameLayout:Ljava/lang/ref/WeakReference;
    invoke-virtual { p0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/widget/FrameLayout;
    invoke-virtual { p0 }, Landroid/widget/FrameLayout;->getRootWindowInsets()Landroid/view/WindowInsets;
    move-result-object p0
    invoke-static { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->publicWindowInsets(Landroid/view/WindowInsets;)V
  :L1
    goto :L3
  :L2
    move-exception p0
  .line 100
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  .line 101
    const-string p0, "DialogX.init: \u521d\u59cb\u5316\u5f02\u5e38\uff0c\u627e\u4e0d\u5230Activity\u7684\u6839\u5e03\u5c40"
    invoke-static { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
  :L3
    return-void
.end method

.method public static isNull(Ljava/lang/CharSequence;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "c"
    }
  .end annotation
  .registers 2
  .line 549
    invoke-static { p0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    if-eqz p0, :L1
  .line 550
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->isEmpty()Z
    move-result p0
    if-nez p0, :L1
    const-string p0, "null"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L1
    const-string p0, "(null)"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    return p0
  :L1
    const/4 p0, 1
    return p0
.end method

.method public static isNull(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "s"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L1
  .line 542
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "null"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "(null)"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    return p0
  :L1
    const/4 p0, 1
    return p0
.end method

.method protected static log(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "o"
    }
  .end annotation
  .registers 2
  .line 106
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->DEBUGMODE:Z
    if-eqz v0, :L0
  .line 107
    const-string v0, ">>>"
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static onActivityResume(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 5
  .line 118
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    if-eqz v0, :L2
  .line 119
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V
  .line 120
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
  :L0
    if-ltz v1, :L2
  .line 121
    invoke-virtual { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 122
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v3
    if-ne v3, p0, :L1
    iget-boolean v3, v2, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow:Z
    if-eqz v3, :L1
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object v3
    if-eqz v3, :L1
  .line 123
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object v2
    sget v3, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { v2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
  .line 124
    instance-of v3, v2, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v3, :L1
  .line 125
    move-object v3, v2
    check-cast v3, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isBaseFocusable()Z
    move-result v3
    if-eqz v3, :L1
  .line 126
    invoke-virtual { v2 }, Landroid/view/View;->requestFocus()Z
    return-void
  :L1
    add-int/lit8 v1, v1, -1
    goto :L0
  :L2
    return-void
.end method

.method public static publicWindowInsets()Landroid/view/WindowInsets;
  .registers 1
  .line 793
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->windowInsets:Landroid/view/WindowInsets;
    return-object v0
.end method

.method public static publicWindowInsets(Landroid/view/WindowInsets;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "windowInsets"
    }
  .end annotation
  .registers 5
    if-eqz p0, :L0
  .line 798
    sput-object p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->windowInsets:Landroid/view/WindowInsets;
  :L0
  .line 800
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    if-eqz v0, :L3
  .line 801
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V
  .line 802
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
  :L1
    if-ltz v1, :L3
  .line 803
    invoke-virtual { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 804
    iget-boolean v3, v2, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow:Z
    if-eqz v3, :L2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object v3
    if-eqz v3, :L2
  .line 805
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object v2
    sget v3, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { v2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
  .line 806
    instance-of v3, v2, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v3, :L2
  .line 807
    const-string v3, "publicWindowInsets"
    invoke-static { v3 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->log(Ljava/lang/Object;)V
  .line 808
    check-cast v2, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v2, p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->paddingView(Landroid/view/WindowInsets;)V
  :L2
    add-int/lit8 v1, v1, -1
    goto :L1
  :L3
    return-void
.end method

.method public static recycleDialog(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 4
  .line 719
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog$8;->$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE:[I
    sget-object v1, Lcom/kongzue/dialogx/DialogX;->implIMPLMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L1
    const/4 v1, 3
    if-eq v0, v1, :L5
  .line 744
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    if-eqz v0, :L5
  .line 745
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V
  .line 746
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 747
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v2
    if-ne v2, p0, :L0
  .line 748
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->cleanActivityContext()V
  .line 749
    sget-object v2, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 731
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    if-eqz v0, :L5
  .line 732
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V
  .line 733
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 734
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v2
    if-ne v2, p0, :L2
    iget-object v2, v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownDialogFragmentImpl:Ljava/lang/ref/WeakReference;
    if-eqz v2, :L2
    invoke-virtual { v2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v2
    if-eqz v2, :L2
  .line 735
    iget-object v1, v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownDialogFragmentImpl:Ljava/lang/ref/WeakReference;
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->dismiss()V
    goto :L2
  :L3
  .line 721
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    if-eqz v0, :L5
  .line 722
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V
  .line 723
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 724
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getOwnActivity()Landroid/app/Activity;
    move-result-object v2
    if-ne v2, p0, :L4
    iget-object v1, v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogView:Ljava/lang/ref/WeakReference;
    if-eqz v1, :L4
  .line 725
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    invoke-static { v1 }, Lcom/kongzue/dialogx/util/WindowUtil;->dismiss(Landroid/view/View;)V
    goto :L4
  :L5
  .line 755
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-ne p0, v0, :L6
  .line 756
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->cleanContext()V
  :L6
    return-void
.end method

.method private static removeDialogToRunningList(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "baseDialog"
    }
  .end annotation
  .registers 2
  .line 409
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runningDialogList:Ljava/util/List;
    if-eqz v0, :L0
  .line 410
    invoke-interface { v0, p0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method private static requestDialogFocus()V
  .registers 1
  .line 136
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    instance-of v0, v0, Landroid/app/Activity;
    if-eqz v0, :L0
  .line 137
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->onActivityResume(Landroid/app/Activity;)V
  :L0
    return-void
.end method

.method protected static runOnMain(Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "runnable"
    }
  .end annotation
  .registers 3
  .line 659
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->autoRunOnUIThread:Z
    if-eqz v0, :L1
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getUiThread()Ljava/lang/Thread;
    move-result-object v0
    if-eqz v0, :L0
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getUiThread()Ljava/lang/Thread;
    move-result-object v1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v0, 1
  .line 663
    invoke-static { p0, v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runOnMain(Ljava/lang/Runnable;Z)V
    return-void
  :L1
  .line 660
    invoke-interface { p0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method

.method protected static runOnMain(Ljava/lang/Runnable;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "runnable",
      "needWaitMainLooper"
    }
  .end annotation
  .registers 2
  .line 674
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getMainHandler()Landroid/os/Handler;
    move-result-object p1
    invoke-virtual { p1, p0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method protected static runOnMainDelay(Ljava/lang/Runnable;J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "runnable",
      "delay"
    }
  .end annotation
  .registers 5
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-gez v0, :L0
    return-void
  :L0
  .line 681
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->autoRunOnUIThread:Z
    if-nez v0, :L1
  .line 682
    invoke-interface { p0 }, Ljava/lang/Runnable;->run()V
  :L1
  .line 684
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getMainHandler()Landroid/os/Handler;
    move-result-object v0
    invoke-virtual { v0, p0, p1, p2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method protected static show(Landroid/app/Activity;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16
    }
    names = {
      "activity",
      "view"
    }
  .end annotation
  .registers 7
    if-eqz p0, :L10
    if-nez p1, :L0
    goto/16 :L10
  :L0
  .line 256
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    if-eqz v0, :L10
  .line 258
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object v1
    const/4 v2, 0
    if-eqz v1, :L1
  .line 259
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1, v2 }, Landroid/view/View;->setVisibility(I)V
  :L1
  .line 261
    iget-boolean v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow:Z
    if-eqz v1, :L2
  .line 262
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string/jumbo p1, "\u5df2\u5904\u4e8e\u663e\u793a\u72b6\u6001\uff0c\u8bf7\u52ff\u91cd\u590d\u6267\u884c show() \u6307\u4ee4\u3002"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    return-void
  :L2
  .line 265
    invoke-virtual { p0 }, Landroid/app/Activity;->isDestroyed()Z
    move-result v1
    if-eqz v1, :L3
  .line 266
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, ".show ERROR: activity is Destroyed."
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    return-void
  :L3
  .line 269
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct { v1, p0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownActivity:Ljava/lang/ref/WeakReference;
  .line 270
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct { v1, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogView:Ljava/lang/ref/WeakReference;
  .line 272
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, ".show"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->log(Ljava/lang/Object;)V
  .line 273
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->addDialogToRunningList(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 275
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog$8;->$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE:[I
    iget-object v3, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->ordinal()I
    move-result v3
    aget v1, v1, v3
    const/4 v3, 1
    if-eq v1, v3, :L9
    const/4 v3, 2
    if-eq v1, v3, :L8
    const/4 v3, 3
    if-eq v1, v3, :L5
  .line 327
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    check-cast p0, Landroid/widget/FrameLayout;
    if-nez p0, :L4
    return-void
  :L4
  .line 331
    new-instance v0, Lcom/kongzue/dialogx/interfaces/BaseDialog$5;
    invoke-direct { v0, p1, p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog$5;-><init>(Landroid/view/View;Landroid/widget/FrameLayout;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runOnMain(Ljava/lang/Runnable;)V
    goto/16 :L10
  :L5
  .line 285
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->waitRunDialogX:Ljava/util/Map;
    if-nez v1, :L6
  .line 286
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    sput-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->waitRunDialogX:Ljava/util/Map;
  :L6
  .line 288
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->waitRunDialogX:Ljava/util/Map;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Lcom/kongzue/dialogx/interfaces/BaseDialog$4;
    invoke-direct { v4, v0, p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog$4;-><init>(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)V
    invoke-interface { v1, v3, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 311
    invoke-static { }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->getDialogXFloatingWindowActivity()Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    move-result-object p1
    if-eqz p1, :L7
  .line 312
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->isSameFrom(I)Z
    move-result v1
    if-eqz v1, :L7
  .line 313
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, p0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->showDialogX(Ljava/lang/String;)V
    return-void
  :L7
  .line 316
    new-instance p1, Landroid/content/Intent;
    const-class v1, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    invoke-direct { p1, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 317
    const-string v1, "dialogXKey"
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
  .line 318
    const-string v0, "from"
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
  .line 319
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getSystemUiVisibility()I
    move-result v0
    const-string v1, "fromActivityUiStatus"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
  .line 320
    invoke-virtual { p0, p1 }, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
  .line 321
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    const/4 v0, 5
    if-le p1, v0, :L10
  .line 323
    invoke-virtual { p0, v2, v2 }, Landroid/app/Activity;->overridePendingTransition(II)V
    goto :L10
  :L8
  .line 280
    new-instance v1, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;
    invoke-direct { v1, v0, p1 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;-><init>(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)V
  .line 281
    invoke-static { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getSupportFragmentManager(Landroid/app/Activity;)Landroidx/fragment/app/FragmentManager;
    move-result-object p0
    const-string p1, "DialogX"
    invoke-virtual { v1, p0, p1 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
  .line 282
    new-instance p0, Ljava/lang/ref/WeakReference;
    invoke-direct { p0, v1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object p0, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownDialogFragmentImpl:Ljava/lang/ref/WeakReference;
    goto :L10
  :L9
  .line 277
    instance-of v0, v0, Lcom/kongzue/dialogx/interfaces/NoTouchInterface;
    xor-int/2addr v0, v3
    invoke-static { p0, p1, v0 }, Lcom/kongzue/dialogx/util/WindowUtil;->show(Landroid/app/Activity;Landroid/view/View;Z)V
  :L10
    return-void
.end method

.method protected static show(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "view"
    }
  .end annotation
  .registers 6
    if-nez p0, :L0
    return-void
  :L0
  .line 147
    invoke-virtual { p0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    if-eqz v0, :L13
  .line 149
    iget-boolean v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow:Z
    const/4 v2, 0
    if-eqz v1, :L2
  .line 150
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L1
  .line 151
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogView()Landroid/view/View;
    move-result-object p0
    invoke-virtual { p0, v2 }, Landroid/view/View;->setVisibility(I)V
    return-void
  :L1
  .line 154
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string/jumbo v0, "\u5df2\u5904\u4e8e\u663e\u793a\u72b6\u6001\uff0c\u8bf7\u52ff\u91cd\u590d\u6267\u884c show() \u6307\u4ee4\u3002"
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    return-void
  :L2
  .line 157
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v3
    invoke-direct { v1, v3 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownActivity:Ljava/lang/ref/WeakReference;
  .line 158
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct { v1, p0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogView:Ljava/lang/ref/WeakReference;
  .line 160
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, ".show"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->log(Ljava/lang/Object;)V
  .line 162
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->addDialogToRunningList(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 163
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog$8;->$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE:[I
    iget-object v3, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->ordinal()I
    move-result v3
    aget v1, v1, v3
    const/4 v3, 1
    if-eq v1, v3, :L12
    const/4 v3, 2
    if-eq v1, v3, :L11
    const/4 v3, 3
    if-eq v1, v3, :L5
  .line 218
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->rootFrameLayout:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L4
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L3
    goto :L4
  :L3
  .line 221
    new-instance v0, Lcom/kongzue/dialogx/interfaces/BaseDialog$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog$3;-><init>(Landroid/view/View;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runOnMain(Ljava/lang/Runnable;)V
    goto/16 :L13
  :L4
    return-void
  :L5
  .line 173
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->waitRunDialogX:Ljava/util/Map;
    if-nez v1, :L6
  .line 174
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    sput-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->waitRunDialogX:Ljava/util/Map;
  :L6
  .line 176
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;->waitRunDialogX:Ljava/util/Map;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Lcom/kongzue/dialogx/interfaces/BaseDialog$2;
    invoke-direct { v4, v0, p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog$2;-><init>(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)V
    invoke-interface { v1, v3, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 199
    invoke-static { }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->getDialogXFloatingWindowActivity()Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    move-result-object p0
    if-eqz p0, :L7
  .line 200
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->isSameFrom(I)Z
    move-result v1
    if-eqz v1, :L7
  .line 201
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->showDialogX(Ljava/lang/String;)V
    return-void
  :L7
  .line 204
    new-instance p0, Landroid/content/Intent;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getContext()Landroid/content/Context;
    move-result-object v1
    const-class v3, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    invoke-direct { p0, v1, v3 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 205
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    if-nez v1, :L8
    const/high16 v1, 4096
  .line 206
    invoke-virtual { p0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  :L8
  .line 208
    const-string v1, "dialogXKey"
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
  .line 209
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L9
    move v0, v2
    goto :L10
  :L9
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getSystemUiVisibility()I
    move-result v0
  :L10
    const-string v1, "fromActivityUiStatus"
    invoke-virtual { p0, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
  .line 210
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    const-string v1, "from"
    invoke-virtual { p0, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
  .line 211
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
  .line 212
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Integer;->intValue()I
    move-result p0
    const/4 v0, 5
    if-le p0, v0, :L13
  .line 213
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p0
    if-eqz p0, :L13
  .line 214
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p0
    invoke-virtual { p0, v2, v2 }, Landroid/app/Activity;->overridePendingTransition(II)V
    goto :L13
  :L11
  .line 168
    new-instance v1, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;
    invoke-direct { v1, v0, p0 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;-><init>(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)V
  .line 169
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p0
    invoke-static { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getSupportFragmentManager(Landroid/app/Activity;)Landroidx/fragment/app/FragmentManager;
    move-result-object p0
    const-string v2, "DialogX"
    invoke-virtual { v1, p0, v2 }, Lcom/kongzue/dialogx/impl/DialogFragmentImpl;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
  .line 170
    new-instance p0, Ljava/lang/ref/WeakReference;
    invoke-direct { p0, v1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object p0, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownDialogFragmentImpl:Ljava/lang/ref/WeakReference;
    goto :L13
  :L12
  .line 165
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    instance-of v0, v0, Lcom/kongzue/dialogx/interfaces/NoTouchInterface;
    xor-int/2addr v0, v3
    invoke-static { v1, p0, v0 }, Lcom/kongzue/dialogx/util/WindowUtil;->show(Landroid/app/Activity;Landroid/view/View;Z)V
  :L13
    return-void
.end method

.method public static useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "textView",
      "textInfo"
    }
  .end annotation
  .registers 4
    if-nez p1, :L0
    return-void
  :L0
    if-nez p0, :L1
    return-void
  :L1
  .line 505
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->getFontSize()I
    move-result v0
    if-lez v0, :L2
  .line 506
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->getFontSizeComplexUnit()I
    move-result v0
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->getFontSize()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p0, v0, v1 }, Landroid/widget/TextView;->setTextSize(IF)V
  :L2
  .line 508
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->getFontColor()I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L3
  .line 509
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->getFontColor()I
    move-result v0
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  :L3
  .line 511
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->getGravity()I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L4
  .line 512
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->getGravity()I
    move-result v0
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setGravity(I)V
  :L4
  .line 514
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->isShowEllipsis()Z
    move-result v0
    if-eqz v0, :L5
  .line 515
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    goto :L6
  :L5
    const/4 v0, 0
  .line 517
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  :L6
  .line 519
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->getMaxLines()I
    move-result v0
    if-eq v0, v1, :L7
  .line 520
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->getMaxLines()I
    move-result v0
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setMaxLines(I)V
    goto :L8
  :L7
    const v0, 2147483647
  .line 522
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setMaxLines(I)V
  :L8
  .line 525
    invoke-virtual { p0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object p0
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/TextInfo;->isBold()Z
    move-result p1
    invoke-virtual { p0, p1 }, Landroid/text/TextPaint;->setFakeBoldText(Z)V
    return-void
.end method

.method protected beforeShow()V
  .registers 4
    const/4 v0, 1
  .line 602
    iput-boolean v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->preShow:Z
    const/4 v0, 0
  .line 603
    iput-boolean v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dismissAnimFlag:Z
  .line 604
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
  .line 606
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->init(Landroid/content/Context;)V
  .line 607
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
  .line 608
    const-string v0, "DialogX \u672a\u521d\u59cb\u5316\u3002\n\u8bf7\u68c0\u67e5\u662f\u5426\u5728\u542f\u52a8\u5bf9\u8bdd\u6846\u524d\u8fdb\u884c\u521d\u59cb\u5316\u64cd\u4f5c\uff0c\u4f7f\u7528\u4ee5\u4e0b\u4ee3\u7801\u8fdb\u884c\u521d\u59cb\u5316\uff1a\nDialogX.init(context);\n\n\u53e6\u5916\u5efa\u8bae\u60a8\u524d\u5f80\u67e5\u770b DialogX \u7684\u6587\u6863\u8fdb\u884c\u4f7f\u7528\uff1ahttps://github.com/kongzue/DialogX"
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    return-void
  :L0
  .line 616
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    sget-object v1, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->VIEW:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    if-eq v0, v1, :L1
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    instance-of v0, v0, Landroidx/lifecycle/LifecycleOwner;
    if-eqz v0, :L1
  .line 617
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    check-cast v0, Landroidx/lifecycle/LifecycleOwner;
    invoke-interface { v0 }, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;
    move-result-object v0
  .line 618
    new-instance v1, Lcom/kongzue/dialogx/interfaces/BaseDialog$7;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog$7;-><init>(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V
  :L1
  .line 629
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
  .line 631
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    const-string v2, "input_method"
    invoke-virtual { v1, v2 }, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/inputmethod/InputMethodManager;
  .line 632
    invoke-virtual { v0 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v0
    const/4 v2, 2
    invoke-virtual { v1, v0, v2 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
  :L2
    return-void
.end method

.method protected bindFloatingActivity(Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 3
  .line 816
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->floatingWindowActivity:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method protected cleanActivityContext()V
  .registers 2
  .line 699
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownActivity:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
  .line 700
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->clear()V
  :L0
    const/4 v0, 0
  .line 702
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownActivity:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public cleanDialogList()V
  .registers 2
    const/4 v0, 0
  .line 841
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogListBuilder:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public createView(I)Landroid/view/View;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "layoutId"
    }
  .end annotation
  .registers 4
  .line 479
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L0
  .line 480
    const-string p1, "DialogX \u672a\u521d\u59cb\u5316\u3002\n\u8bf7\u68c0\u67e5\u662f\u5426\u5728\u542f\u52a8\u5bf9\u8bdd\u6846\u524d\u8fdb\u884c\u521d\u59cb\u5316\u64cd\u4f5c\uff0c\u4f7f\u7528\u4ee5\u4e0b\u4ee3\u7801\u8fdb\u884c\u521d\u59cb\u5316\uff1a\nDialogX.init(context);\n\n\u53e6\u5916\u5efa\u8bae\u60a8\u524d\u5f80\u67e5\u770b DialogX \u7684\u6587\u6863\u8fdb\u884c\u4f7f\u7528\uff1ahttps://github.com/kongzue/DialogX"
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    return-object v1
  :L0
  .line 483
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    invoke-virtual { v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method public abstract dialogKey()Ljava/lang/String;
.end method

.method public dip2px(F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dpValue"
    }
  .end annotation
  .registers 3
  .line 564
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    return p1
.end method

.method protected getColor(I)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundRes"
    }
  .end annotation
  .registers 3
  .line 645
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :L0
  .line 646
    const-string p1, "DialogX \u672a\u521d\u59cb\u5316\u3002\n\u8bf7\u68c0\u67e5\u662f\u5426\u5728\u542f\u52a8\u5bf9\u8bdd\u6846\u524d\u8fdb\u884c\u521d\u59cb\u5316\u64cd\u4f5c\uff0c\u4f7f\u7528\u4ee5\u4e0b\u4ee3\u7801\u8fdb\u884c\u521d\u59cb\u5316\uff1a\nDialogX.init(context);\n\n\u53e6\u5916\u5efa\u8bae\u60a8\u524d\u5f80\u67e5\u770b DialogX \u7684\u6587\u6863\u8fdb\u884c\u4f7f\u7528\uff1ahttps://github.com/kongzue/DialogX"
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    const/high16 p1, -256
    return p1
  :L0
  .line 649
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result p1
    return p1
.end method

.method public getDialogImplMode()Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
  .registers 2
  .line 787
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object v0
.end method

.method public getDialogListBuilder()Lcom/kongzue/dialogx/util/DialogListBuilder;
  .registers 2
  .line 830
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogListBuilder:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 833
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/DialogListBuilder;
    return-object v0
.end method

.method public getDialogView()Landroid/view/View;
  .registers 2
  .line 688
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogView:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 691
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    return-object v0
.end method

.method public getLifecycle()Landroidx/lifecycle/Lifecycle;
  .registers 2
  .line 862
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object v0
.end method

.method public getMaxWidth()I
  .registers 2
  .line 780
    iget v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->maxWidth:I
    if-nez v0, :L0
  .line 781
    sget v0, Lcom/kongzue/dialogx/DialogX;->dialogMaxWidth:I
  :L0
    return v0
.end method

.method public getOwnActivity()Landroid/app/Activity;
  .registers 2
  .line 695
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->ownActivity:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
  :L1
    return-object v0
.end method

.method public getResources()Landroid/content/res/Resources;
  .registers 2
  .line 557
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :L0
  .line 558
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    return-object v0
  :L0
  .line 560
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    return-object v0
.end method

.method protected getString(I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleResId"
    }
  .end annotation
  .registers 3
  .line 637
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :L0
  .line 638
    const-string p1, "DialogX \u672a\u521d\u59cb\u5316\u3002\n\u8bf7\u68c0\u67e5\u662f\u5426\u5728\u542f\u52a8\u5bf9\u8bdd\u6846\u524d\u8fdb\u884c\u521d\u59cb\u5316\u64cd\u4f5c\uff0c\u4f7f\u7528\u4ee5\u4e0b\u4ee3\u7801\u8fdb\u884c\u521d\u59cb\u5316\uff1a\nDialogX.init(context);\n\n\u53e6\u5916\u5efa\u8bae\u60a8\u524d\u5f80\u67e5\u770b DialogX \u7684\u6587\u6863\u8fdb\u884c\u4f7f\u7528\uff1ahttps://github.com/kongzue/DialogX"
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    const/4 p1, 0
    return-object p1
  :L0
  .line 641
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 2
  .line 491
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object v0
.end method

.method public getTheme()Lcom/kongzue/dialogx/DialogX$THEME;
  .registers 2
  .line 495
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object v0
.end method

.method protected imeShow(Landroid/widget/EditText;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "editText",
      "show"
    }
  .end annotation
  .registers 5
  .line 768
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 771
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    const-string v1, "input_method"
    invoke-virtual { v0, v1 }, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
    const/4 v1, 0
    if-eqz p2, :L1
  .line 773
    invoke-virtual { v0, p1, v1 }, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    goto :L2
  :L1
  .line 775
    invoke-virtual { p1 }, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;
    move-result-object p1
    invoke-virtual { v0, p1, v1 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
  :L2
    return-void
.end method

.method public abstract isCancelable()Z
.end method

.method public isLightTheme()Z
  .registers 5
  .line 569
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    sget-object v1, Lcom/kongzue/dialogx/DialogX$THEME;->AUTO:Lcom/kongzue/dialogx/DialogX$THEME;
    const/4 v2, 1
    const/4 v3, 0
    if-ne v0, v1, :L5
  .line 570
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :L2
  .line 571
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    sget-object v1, Lcom/kongzue/dialogx/DialogX$THEME;->LIGHT:Lcom/kongzue/dialogx/DialogX$THEME;
    if-ne v0, v1, :L0
    goto :L1
  :L0
    move v2, v3
  :L1
    return v2
  :L2
  .line 573
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I
    and-int/lit8 v0, v0, 48
    const/16 v1, 16
    if-ne v0, v1, :L3
    goto :L4
  :L3
    move v2, v3
  :L4
    return v2
  :L5
  .line 575
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    sget-object v1, Lcom/kongzue/dialogx/DialogX$THEME;->LIGHT:Lcom/kongzue/dialogx/DialogX$THEME;
    if-ne v0, v1, :L6
    goto :L7
  :L6
    move v2, v3
  :L7
    return v2
.end method

.method public isPreShow()Z
  .registers 2
  .line 845
    iget-boolean v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->preShow:Z
    return v0
.end method

.method public isShow()Z
  .registers 2
  .line 487
    iget-boolean v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow:Z
    return v0
.end method

.method protected onDialogInit()V
  .registers 1
    return-void
.end method

.method protected onDialogRefreshUI()V
  .registers 1
    return-void
.end method

.method protected onDialogShow()V
  .registers 1
    return-void
.end method

.method public abstract restartDialog()V
.end method

.method public setDialogListBuilder(Lcom/kongzue/dialogx/util/DialogListBuilder;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogListBuilder"
    }
  .end annotation
  .registers 3
  .line 837
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogListBuilder:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public abstract show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<D:",
      "Lcom/kongzue/dialogx/interfaces/BaseDialog;",
      ">()TD;"
    }
  .end annotation
.end method

.method protected showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "textView",
      "text"
    }
  .end annotation
  .registers 4
    if-nez p1, :L0
    return-void
  :L0
  .line 532
    invoke-static { p2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isNull(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
    const/16 p2, 8
  .line 533
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 534
    const-string p2, ""
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L2
  :L1
    const/4 v0, 0
  .line 536
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 537
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L2
    return-void
.end method

.method protected abstract shutdown()V
.end method

.method public tintColor(Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "view",
      "color"
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
    return-void
  :L0
  .line 591
    invoke-static { p2 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method
