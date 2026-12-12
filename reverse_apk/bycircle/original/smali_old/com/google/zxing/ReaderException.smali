.class public abstract Lcom/google/zxing/ReaderException;
.super Ljava/lang/Exception;
.source "ReaderException.java"

.field protected final static NO_TRACE:[Ljava/lang/StackTraceElement;

.field protected static isStackTrace:Z

.method static constructor <clinit>()V
  .registers 2
  .line 29
    const-string v0, "surefire.test.class.path"
  .line 30
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    move v0, v1
  :L1
    sput-boolean v0, Lcom/google/zxing/ReaderException;->isStackTrace:Z
  .line 31
    new-array v0, v1, [Ljava/lang/StackTraceElement;
    sput-object v0, Lcom/google/zxing/ReaderException;->NO_TRACE:[Ljava/lang/StackTraceElement;
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .line 33
    invoke-direct { p0 }, Ljava/lang/Exception;-><init>()V
    return-void
.end method

.method constructor <init>(Ljava/lang/Throwable;)V
  .registers 2
  .line 38
    invoke-direct { p0, p1 }, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V
    return-void
.end method

.method public static setStackTrace(Z)V
  .registers 1
  .line 55
    sput-boolean p0, Lcom/google/zxing/ReaderException;->isStackTrace:Z
    return-void
.end method

.method public final declared-synchronized fillInStackTrace()Ljava/lang/Throwable;
  .registers 2
    monitor-enter p0
  .line 44
    monitor-exit p0
    const/4 v0, 0
    return-object v0
.end method
