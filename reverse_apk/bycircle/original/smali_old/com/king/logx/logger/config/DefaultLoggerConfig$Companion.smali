.class public final Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;
.super Ljava/lang/Object;
.source "DefaultLoggerConfig.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/logx/logger/config/DefaultLoggerConfig;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J'\u0010\u0003\u001a\u00020\u00042\u0019\u0008\u0002\u0010\u0005\u001a\u0013\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00080\u0006\u00a2\u0006\u0002\u0008\tH\u0086\u0008\u00f8\u0001\u0000\u0082\u0002\u0007\n\u0005\u0008\u009920\u0001\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;",
    "",
    "()V",
    "build",
    "Lcom/king/logx/logger/config/DefaultLoggerConfig;",
    "block",
    "Lkotlin/Function1;",
    "Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;",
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
  .line 106
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;-><init>()V
    return-void
.end method

.method public static synthetic build$default(Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/king/logx/logger/config/DefaultLoggerConfig;
  .registers 4
    and-int/lit8 p0, p2, 1
    if-eqz p0, :L0
  .line 116
    sget-object p0, Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1;->INSTANCE:Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1;
    move-object p1, p0
    check-cast p1, Lkotlin/jvm/functions/Function1;
  :L0
    const-string p0, "block"
    invoke-static { p1, p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 117
    new-instance p0, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;
    invoke-direct { p0 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;-><init>()V
    invoke-interface { p1, p0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { p0 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;->build()Lcom/king/logx/logger/config/DefaultLoggerConfig;
    move-result-object p0
    return-object p0
.end method

.method public final synthetic build(Lkotlin/jvm/functions/Function1;)Lcom/king/logx/logger/config/DefaultLoggerConfig;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;",
      "Lkotlin/Unit;",
      ">;)",
      "Lcom/king/logx/logger/config/DefaultLoggerConfig;"
    }
  .end annotation
  .registers 3
    const-string v0, "block"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 117
    new-instance v0, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;
    invoke-direct { v0 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;-><init>()V
    invoke-interface { p1, v0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { v0 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;->build()Lcom/king/logx/logger/config/DefaultLoggerConfig;
    move-result-object p1
    return-object p1
.end method
