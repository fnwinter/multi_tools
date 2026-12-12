.class public final Lcom/king/logx/logger/config/FileLoggerConfig$Companion;
.super Ljava/lang/Object;
.source "FileLoggerConfig.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/logx/logger/config/FileLoggerConfig;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J'\u0010\u0006\u001a\u00020\u00072\u0019\u0008\u0002\u0010\u0008\u001a\u0013\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t\u00a2\u0006\u0002\u0008\u000cH\u0086\u0008\u00f8\u0001\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u0082\u0002\u0007\n\u0005\u0008\u009920\u0001\u00a8\u0006\r"
  }
  d2 = {
    "Lcom/king/logx/logger/config/FileLoggerConfig$Companion;",
    "",
    "()V",
    "LOG_DATE_FORMAT_PATTERN",
    "",
    "LOG_FILENAME_FORMAT_PATTERN",
    "build",
    "Lcom/king/logx/logger/config/FileLoggerConfig;",
    "block",
    "Lkotlin/Function1;",
    "Lcom/king/logx/logger/config/FileLoggerConfig$Builder;",
    "",
    "Lkotlin/ExtensionFunctionType;",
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

.method private constructor <init>()V
  .registers 1
  .line 299
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Lcom/king/logx/logger/config/FileLoggerConfig$Companion;-><init>()V
    return-void
.end method

.method public static synthetic build$default(Lcom/king/logx/logger/config/FileLoggerConfig$Companion;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/king/logx/logger/config/FileLoggerConfig;
  .registers 4
    and-int/lit8 p0, p2, 1
    if-eqz p0, :L0
  .line 311
    sget-object p0, Lcom/king/logx/logger/config/FileLoggerConfig$Companion$build$1;->INSTANCE:Lcom/king/logx/logger/config/FileLoggerConfig$Companion$build$1;
    move-object p1, p0
    check-cast p1, Lkotlin/jvm/functions/Function1;
  :L0
    const-string p0, "block"
    invoke-static { p1, p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 312
    new-instance p0, Lcom/king/logx/logger/config/FileLoggerConfig$Builder;
    invoke-direct { p0 }, Lcom/king/logx/logger/config/FileLoggerConfig$Builder;-><init>()V
    invoke-interface { p1, p0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { p0 }, Lcom/king/logx/logger/config/FileLoggerConfig$Builder;->build()Lcom/king/logx/logger/config/FileLoggerConfig;
    move-result-object p0
    return-object p0
.end method

.method public final synthetic build(Lkotlin/jvm/functions/Function1;)Lcom/king/logx/logger/config/FileLoggerConfig;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/king/logx/logger/config/FileLoggerConfig$Builder;",
      "Lkotlin/Unit;",
      ">;)",
      "Lcom/king/logx/logger/config/FileLoggerConfig;"
    }
  .end annotation
  .registers 3
    const-string v0, "block"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 312
    new-instance v0, Lcom/king/logx/logger/config/FileLoggerConfig$Builder;
    invoke-direct { v0 }, Lcom/king/logx/logger/config/FileLoggerConfig$Builder;-><init>()V
    invoke-interface { p1, v0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { v0 }, Lcom/king/logx/logger/config/FileLoggerConfig$Builder;->build()Lcom/king/logx/logger/config/FileLoggerConfig;
    move-result-object p1
    return-object p1
.end method
