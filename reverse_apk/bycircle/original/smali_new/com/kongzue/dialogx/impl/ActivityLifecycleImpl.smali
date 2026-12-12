.class public Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;
.super Ljava/lang/Object;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.source "ActivityLifecycleImpl.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;
  }
.end annotation

.field private static activityLifecycle:Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;

.field private static application:Landroid/app/Application;

.field private onActivityResumeCallBack:Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;

.method public constructor <init>(Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onActivityResumeCallBack"
    }
  .end annotation
  .registers 2
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    iput-object p1, p0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->onActivityResumeCallBack:Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;
    return-void
.end method

.method public static getApplicationContext()Landroid/app/Application;
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .registers 5
  .line 78
    sget-object v0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->application:Landroid/app/Application;
    if-eqz v0, :L0
    return-object v0
  :L0
    const/4 v0, 0
    const/4 v1, 0
  :L1
  .line 82
    const-string v2, "android.app.ActivityThread"
    invoke-static { v2 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v2
    const-string v3, "currentApplication"
    new-array v4, v0, [Ljava/lang/Class;
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    move-object v3, v1
    check-cast v3, [Ljava/lang/Object;
    invoke-virtual { v2, v1, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/Application;
  :L2
    return-object v2
  :L3
  .line 87
    const-string v2, "android.app.AppGlobals"
    invoke-static { v2 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v2
    const-string v3, "getInitialApplication"
    new-array v0, v0, [Ljava/lang/Class;
    invoke-virtual { v2, v3, v0 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    move-object v2, v1
    check-cast v2, [Ljava/lang/Object;
    invoke-virtual { v0, v1, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Application;
  :L4
    return-object v0
  :L5
    return-object v1
.end method

.method public static getApplicationContext(Landroid/content/Context;)Landroid/app/Application;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .registers 5
    if-eqz p0, :L0
  .line 61
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
    check-cast p0, Landroid/app/Application;
    return-object p0
  :L0
    const/4 p0, 0
    const/4 v0, 0
  :L1
  .line 64
    const-string v1, "android.app.ActivityThread"
    invoke-static { v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
    const-string v2, "currentApplication"
    new-array v3, p0, [Ljava/lang/Class;
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    move-object v2, v0
    check-cast v2, [Ljava/lang/Object;
    invoke-virtual { v1, v0, v0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/Application;
  :L2
    return-object v1
  :L3
  .line 69
    const-string v1, "android.app.AppGlobals"
    invoke-static { v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
    const-string v2, "getInitialApplication"
    new-array p0, p0, [Ljava/lang/Class;
    invoke-virtual { v1, v2, p0 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object p0
    move-object v1, v0
    check-cast v1, [Ljava/lang/Object;
    invoke-virtual { p0, v0, v0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/app/Application;
  :L4
    return-object p0
  :L5
  .line 73
    const-string p0, "DialogX.init: \u521d\u59cb\u5316\u5f02\u5e38\uff0c\u8bf7\u786e\u4fddinit\u65b9\u6cd5\u5185\u4f20\u5165\u7684Context\u662f\u6709\u6548\u7684\u3002"
    invoke-static { p0 }, Lcom/kongzue/dialogx/DialogX;->error(Ljava/lang/Object;)V
    return-object v0
.end method

.method public static getTopActivity()Landroid/app/Activity;
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 6
    const/4 v0, 0
  :L0
  .line 96
    const-string v1, "android.app.ActivityThread"
    invoke-static { v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
  .line 97
    const-string v2, "currentActivityThread"
    const/4 v3, 0
    new-array v4, v3, [Ljava/lang/Class;
    invoke-virtual { v1, v2, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    new-array v3, v3, [Ljava/lang/Object;
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
  .line 98
    const-string v3, "mActivities"
    invoke-virtual { v1, v3 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v1
    const/4 v3, 1
  .line 99
    invoke-virtual { v1, v3 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 104
    invoke-virtual { v1, v2 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/util/ArrayMap;
  .line 106
    invoke-interface { v1 }, Ljava/util/Map;->size()I
    move-result v2
    if-ge v2, v3, :L1
    return-object v0
  :L1
  .line 109
    invoke-interface { v1 }, Ljava/util/Map;->values()Ljava/util/Collection;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
  .line 110
    invoke-virtual { v2 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v4
  .line 111
    const-string v5, "paused"
    invoke-virtual { v4, v5 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v5
  .line 112
    invoke-virtual { v5, v3 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 113
    invoke-virtual { v5, v2 }, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :L2
  .line 114
    const-string v1, "activity"
    invoke-virtual { v4, v1 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v1
  .line 115
    invoke-virtual { v1, v3 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 116
    invoke-virtual { v1, v2 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/Activity;
  :L3
    return-object v1
  :L4
    move-exception v1
  .line 121
    invoke-virtual { v1 }, Ljava/lang/Exception;->printStackTrace()V
  :L5
    return-object v0
.end method

.method public static init(Landroid/content/Context;Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "onActivityResumeCallBack"
    }
  .end annotation
  .registers 3
    if-eqz p0, :L2
  .line 41
    invoke-static { p0 }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->getApplicationContext(Landroid/content/Context;)Landroid/app/Application;
    move-result-object p0
    if-nez p0, :L0
  .line 43
    const-string p0, "DialogX \u672a\u521d\u59cb\u5316\u3002\n\u8bf7\u68c0\u67e5\u662f\u5426\u5728\u542f\u52a8\u5bf9\u8bdd\u6846\u524d\u8fdb\u884c\u521d\u59cb\u5316\u64cd\u4f5c\uff0c\u4f7f\u7528\u4ee5\u4e0b\u4ee3\u7801\u8fdb\u884c\u521d\u59cb\u5316\uff1a\nDialogX.init(context);\n\n\u53e6\u5916\u5efa\u8bae\u60a8\u524d\u5f80\u67e5\u770b DialogX \u7684\u6587\u6863\u8fdb\u884c\u4f7f\u7528\uff1ahttps://github.com/kongzue/DialogX"
    invoke-static { p0 }, Lcom/kongzue/dialogx/DialogX;->error(Ljava/lang/Object;)V
    return-void
  :L0
  .line 47
    sput-object p0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->application:Landroid/app/Application;
  .line 48
    sget-object v0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->activityLifecycle:Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;
    if-eqz v0, :L1
  .line 49
    invoke-virtual { p0, v0 }, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
  :L1
  .line 51
    new-instance v0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;
    invoke-direct { v0, p1 }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;-><init>(Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;)V
    sput-object v0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->activityLifecycle:Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;
    invoke-virtual { p0, v0 }, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    return-void
  :L2
  .line 53
    sget-object p0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->application:Landroid/app/Application;
    if-eqz p0, :L3
  .line 54
    invoke-static { p0, p1 }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->init(Landroid/content/Context;Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;)V
  :L3
    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "activity",
      "savedInstanceState"
    }
  .end annotation
  .registers 4
  .line 128
    iget-object p2, p0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->onActivityResumeCallBack:Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;
    if-eqz p2, :L1
  .line 129
    instance-of v0, p1, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 132
    invoke-interface { p2, p1 }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;->getActivity(Landroid/app/Activity;)V
  :L1
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 3
  .line 169
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-ne v0, p1, :L0
  .line 170
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->cleanContext()V
  :L0
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onActivityPreDestroyed(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 2
  .line 176
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->recycleDialog(Landroid/app/Activity;)V
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 3
  .line 145
    invoke-virtual { p1 }, Landroid/app/Activity;->isDestroyed()Z
    move-result v0
    if-nez v0, :L2
    invoke-virtual { p1 }, Landroid/app/Activity;->isFinishing()Z
    move-result v0
    if-nez v0, :L2
    instance-of v0, p1, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    if-eqz v0, :L0
    goto :L2
  :L0
  .line 148
    iget-object v0, p0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->onActivityResumeCallBack:Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;
    if-eqz v0, :L1
  .line 149
    invoke-interface { v0, p1 }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;->getActivity(Landroid/app/Activity;)V
  :L1
  .line 151
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->onActivityResume(Landroid/app/Activity;)V
  :L2
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "activity",
      "outState"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 3
  .line 138
    sget-object v0, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->application:Landroid/app/Application;
    if-nez v0, :L0
  .line 139
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->init(Landroid/content/Context;)V
  :L0
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 2
    return-void
.end method
