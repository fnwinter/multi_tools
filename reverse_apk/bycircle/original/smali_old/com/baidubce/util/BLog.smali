.class public Lcom/baidubce/util/BLog;
.super Ljava/lang/Object;
.source "BLog.java"

.field private static LOG_TAG:Ljava/lang/String; = "BOS"

.field private static enableLog:Z

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static debug(Ljava/lang/String;)V
  .registers 2
  .line 84
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 85
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    invoke-static { v0, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static debug(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 4
  .line 90
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 91
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
  .registers 5
  .line 96
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 97
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static debug(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 5
  .line 108
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 109
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0, p2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L0
    return-void
.end method

.method public static debug(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 102
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 103
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    invoke-static { v0, p0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L0
    return-void
.end method

.method public static disableLog()V
  .registers 1
    const/4 v0, 0
  .line 16
    sput-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    return-void
.end method

.method public static enableLog()V
  .registers 1
    const/4 v0, 1
  .line 12
    sput-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    return-void
.end method

.method public static error(Ljava/lang/String;)V
  .registers 2
  .line 24
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 25
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    invoke-static { p0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static error(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 4
  .line 30
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 31
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static error(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
  .registers 5
  .line 36
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 37
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 5
  .line 48
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 49
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L0
    return-void
.end method

.method public static error(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 42
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 43
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    invoke-static { v0, p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L0
    return-void
.end method

.method public static info(Ljava/lang/String;)V
  .registers 2
  .line 114
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 115
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    invoke-static { v0, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static info(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 4
  .line 120
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 121
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static info(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
  .registers 5
  .line 126
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 127
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static info(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 5
  .line 138
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 139
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0, p2 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L0
    return-void
.end method

.method public static info(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 132
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 133
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    invoke-static { v0, p0, p1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L0
    return-void
.end method

.method public static isEnableLog()Z
  .registers 1
  .line 20
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    return v0
.end method

.method public static warn(Ljava/lang/String;)V
  .registers 2
  .line 54
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 55
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    invoke-static { p0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static warn(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 4
  .line 60
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 61
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static warn(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
  .registers 5
  .line 66
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 67
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 5
  .line 78
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 79
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0, p2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L0
    return-void
.end method

.method public static warn(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 72
    sget-boolean v0, Lcom/baidubce/util/BLog;->enableLog:Z
    if-eqz v0, :L0
  .line 73
    sget-object v0, Lcom/baidubce/util/BLog;->LOG_TAG:Ljava/lang/String;
    invoke-static { v0, p0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L0
    return-void
.end method
