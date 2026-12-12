.class public final Lcom/blankj/utilcode/util/ProcessUtils;
.super Ljava/lang/Object;
.source "ProcessUtils.java"

.method private constructor <init>()V
  .registers 3
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 44
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static getAllBackgroundProcesses()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 131
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-string v1, "activity"
    invoke-virtual { v0, v1 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager;
  .line 132
    invoke-virtual { v0 }, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;
    move-result-object v0
  .line 133
    new-instance v1, Ljava/util/HashSet;
    invoke-direct { v1 }, Ljava/util/HashSet;-><init>()V
    if-eqz v0, :L1
  .line 135
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;
  .line 136
    iget-object v2, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;
    invoke-static { v1, v2 }, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z
    goto :L0
  :L1
    return-object v1
.end method

.method public static getCurrentProcessName()Ljava/lang/String;
  .registers 2
  .line 213
    invoke-static { }, Lcom/blankj/utilcode/util/ProcessUtils;->getCurrentProcessNameByFile()Ljava/lang/String;
    move-result-object v0
  .line 214
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
    return-object v0
  :L0
  .line 215
    invoke-static { }, Lcom/blankj/utilcode/util/ProcessUtils;->getCurrentProcessNameByAms()Ljava/lang/String;
    move-result-object v0
  .line 216
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
    return-object v0
  :L1
  .line 217
    invoke-static { }, Lcom/blankj/utilcode/util/ProcessUtils;->getCurrentProcessNameByReflect()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static getCurrentProcessNameByAms()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L4
  .registers 5
  .line 236
    const-string v0, ""
  :L0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    const-string v2, "activity"
    invoke-virtual { v1, v2 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/ActivityManager;
    if-nez v1, :L1
    return-object v0
  :L1
  .line 238
    invoke-virtual { v1 }, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;
    move-result-object v1
    if-eqz v1, :L4
  .line 239
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v2
    if-nez v2, :L2
    goto :L4
  :L2
  .line 240
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v2
  .line 241
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;
  .line 242
    iget v4, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I
    if-ne v4, v2, :L3
  .line 243
    iget-object v4, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;
    if-eqz v4, :L3
  .line 244
    iget-object v0, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;
  :L4
    return-object v0
.end method

.method private static getCurrentProcessNameByFile()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  .line 223
    const-string v0, "/proc/"
  :L0
    new-instance v1, Ljava/io/File;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "/cmdline"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 224
    new-instance v0, Ljava/io/BufferedReader;
    new-instance v2, Ljava/io/FileReader;
    invoke-direct { v2, v1 }, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    invoke-direct { v0, v2 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  .line 225
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
  .line 226
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->close()V
  :L1
    return-object v1
  :L2
    move-exception v0
  .line 229
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  .line 230
    const-string v0, ""
    return-object v0
.end method

.method private static getCurrentProcessNameByReflect()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 257
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
  .line 258
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const-string v2, "mLoadedApk"
    invoke-virtual { v1, v2 }, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v1
    const/4 v2, 1
  .line 259
    invoke-virtual { v1, v2 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 260
    invoke-virtual { v1, v0 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
  .line 262
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const-string v3, "mActivityThread"
    invoke-virtual { v1, v3 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v1
  .line 263
    invoke-virtual { v1, v2 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 264
    invoke-virtual { v1, v0 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
  .line 266
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const-string v2, "getProcessName"
    const/4 v3, 0
    new-array v4, v3, [Ljava/lang/Class;
    invoke-virtual { v1, v2, v4 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 267
    new-array v2, v3, [Ljava/lang/Object;
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 269
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  .line 271
    const-string v0, ""
    return-object v0
.end method

.method public static getForegroundProcessName()Ljava/lang/String;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L2 .. :L12 } :L14
  .registers 11
  .line 56
    const-string v0, "android:get_usage_stats"
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    const-string v2, "activity"
    invoke-virtual { v1, v2 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/ActivityManager;
  .line 58
    invoke-virtual { v1 }, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;
    move-result-object v1
    if-eqz v1, :L1
  .line 59
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v2
    if-lez v2, :L1
  .line 60
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;
  .line 61
    iget v3, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I
    const/16 v4, 100
    if-ne v3, v4, :L0
  .line 63
    iget-object v0, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;
    return-object v0
  :L1
  .line 68
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
  .line 69
    new-instance v2, Landroid/content/Intent;
    const-string v3, "android.settings.USAGE_ACCESS_SETTINGS"
    invoke-direct { v2, v3 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/high16 v3, 1
  .line 71
    invoke-virtual { v1, v2, v3 }, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v3
  .line 72
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v4
    const-string v5, "ProcessUtils"
    invoke-static { v5, v4 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 73
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    const-string v4, ""
    if-gtz v3, :L2
  .line 74
    const-string v0, "getForegroundProcessName: noun of access to usage information."
    invoke-static { v5, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-object v4
  :L2
  .line 80
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 0
    invoke-virtual { v1, v3, v6 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object v1
  .line 82
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v3
    const-string v6, "appops"
    invoke-virtual { v3, v6 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/app/AppOpsManager;
  .line 83
    iget v6, v1, Landroid/content/pm/ApplicationInfo;->uid:I
    iget-object v7, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;
    invoke-virtual { v3, v0, v6, v7 }, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I
    move-result v6
    if-eqz v6, :L3
    const/high16 v6, 4096
  .line 86
    invoke-virtual { v2, v6 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 87
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v6
    invoke-virtual { v6, v2 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
  :L3
  .line 89
    iget v2, v1, Landroid/content/pm/ApplicationInfo;->uid:I
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;
    invoke-virtual { v3, v0, v2, v1 }, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I
    move-result v0
    if-eqz v0, :L4
  .line 92
    const-string v0, "getForegroundProcessName: refuse to device usage stats."
    invoke-static { v5, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-object v4
  :L4
  .line 96
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-string/jumbo v1, "usagestats"
  .line 97
    invoke-virtual { v0, v1 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    move-object v5, v0
    check-cast v5, Landroid/app/usage/UsageStatsManager;
    const/4 v0, 0
    if-eqz v5, :L5
  .line 100
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v9
    const-wide/32 v1, 604800000
    sub-long v7, v9, v1
    const/4 v6, 4
  .line 103
    invoke-virtual/range { v5 .. v10 }, Landroid/app/usage/UsageStatsManager;->queryUsageStats(IJJ)Ljava/util/List;
    move-result-object v1
    goto :L6
  :L5
    move-object v1, v0
  :L6
    if-eqz v1, :L13
  .line 106
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L7
    goto :L13
  :L7
  .line 108
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    move-object v2, v0
  :L8
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L10
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/app/usage/UsageStats;
    if-eqz v2, :L9
  .line 110
    invoke-virtual { v3 }, Landroid/app/usage/UsageStats;->getLastTimeUsed()J
    move-result-wide v5
    invoke-virtual { v2 }, Landroid/app/usage/UsageStats;->getLastTimeUsed()J
    move-result-wide v7
    cmp-long v5, v5, v7
    if-lez v5, :L8
  :L9
    move-object v2, v3
    goto :L8
  :L10
    if-nez v2, :L11
    return-object v0
  :L11
  .line 114
    invoke-virtual { v2 }, Landroid/app/usage/UsageStats;->getPackageName()Ljava/lang/String;
    move-result-object v0
  :L12
    return-object v0
  :L13
    return-object v4
  :L14
    move-exception v0
  .line 116
    invoke-virtual { v0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return-object v4
.end method

.method public static isMainProcess()Z
  .registers 2
  .line 204
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/ProcessUtils;->getCurrentProcessName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static killAllBackgroundProcesses()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 7
  .line 151
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-string v1, "activity"
    invoke-virtual { v0, v1 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager;
  .line 152
    invoke-virtual { v0 }, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;
    move-result-object v1
  .line 153
    new-instance v2, Ljava/util/HashSet;
    invoke-direct { v2 }, Ljava/util/HashSet;-><init>()V
    if-nez v1, :L0
    goto :L6
  :L0
  .line 155
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    const/4 v4, 0
    if-eqz v3, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;
  .line 156
    iget-object v3, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;
    array-length v5, v3
  :L2
    if-ge v4, v5, :L1
    aget-object v6, v3, v4
  .line 157
    invoke-virtual { v0, v6 }, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
  .line 158
    invoke-interface { v2, v6 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    add-int/lit8 v4, v4, 1
    goto :L2
  :L3
  .line 161
    invoke-virtual { v0 }, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;
    move-result-object v0
  .line 162
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L6
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;
  .line 163
    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;
    array-length v3, v1
    move v5, v4
  :L5
    if-ge v5, v3, :L4
    aget-object v6, v1, v5
  .line 164
    invoke-interface { v2, v6 }, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    add-int/lit8 v5, v5, 1
    goto :L5
  :L6
    return-object v2
.end method

.method public static killBackgroundProcesses(Ljava/lang/String;)Z
  .registers 5
  .line 180
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-string v1, "activity"
    invoke-virtual { v0, v1 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager;
  .line 181
    invoke-virtual { v0 }, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;
    move-result-object v1
    const/4 v2, 1
    if-eqz v1, :L5
  .line 182
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v3
    if-nez v3, :L0
    goto :L5
  :L0
  .line 183
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;
  .line 184
    iget-object v3, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;
    invoke-static { v3 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v3
    invoke-interface { v3, p0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L1
  .line 185
    invoke-virtual { v0, p0 }, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    goto :L1
  :L2
  .line 188
    invoke-virtual { v0 }, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L5
  .line 189
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    if-nez v1, :L3
    goto :L5
  :L3
  .line 190
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;
  .line 191
    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;
    invoke-static { v1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v1
    invoke-interface { v1, p0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
    const/4 p0, 0
    return p0
  :L5
    return v2
.end method
