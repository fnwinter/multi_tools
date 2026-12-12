.class public final Lcom/king/logx/logger/FileLogger$fileNameFormat$1;
.super Ljava/lang/ThreadLocal;
.source "FileLogger.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/king/logx/logger/FileLogger;-><init>(Landroid/content/Context;Lcom/king/logx/logger/config/FileLoggerConfig;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/ThreadLocal<",
    "Ljava/text/SimpleDateFormat;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0008\u0010\u0003\u001a\u00020\u0002H\u0014\u00a8\u0006\u0004"
  }
  d2 = {
    "com/king/logx/logger/FileLogger$fileNameFormat$1",
    "Ljava/lang/ThreadLocal;",
    "Ljava/text/SimpleDateFormat;",
    "initialValue",
    "logx_release"
  }
  k = 1
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/king/logx/logger/FileLogger;

.method constructor <init>(Lcom/king/logx/logger/FileLogger;)V
  .registers 2
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger$fileNameFormat$1;->this$0:Lcom/king/logx/logger/FileLogger;
  .line 49
    invoke-direct { p0 }, Ljava/lang/ThreadLocal;-><init>()V
    return-void
.end method

.method public bridge synthetic initialValue()Ljava/lang/Object;
  .registers 2
  .line 49
    invoke-virtual { p0 }, Lcom/king/logx/logger/FileLogger$fileNameFormat$1;->initialValue()Ljava/text/SimpleDateFormat;
    move-result-object v0
    return-object v0
.end method

.method protected initialValue()Ljava/text/SimpleDateFormat;
  .registers 4
  .line 51
    new-instance v0, Ljava/text/SimpleDateFormat;
    iget-object v1, p0, Lcom/king/logx/logger/FileLogger$fileNameFormat$1;->this$0:Lcom/king/logx/logger/FileLogger;
    invoke-static { v1 }, Lcom/king/logx/logger/FileLogger;->access$getConfig$p(Lcom/king/logx/logger/FileLogger;)Lcom/king/logx/logger/config/FileLoggerConfig;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getFileNameFormatPattern()Ljava/lang/String;
    move-result-object v1
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    return-object v0
.end method
