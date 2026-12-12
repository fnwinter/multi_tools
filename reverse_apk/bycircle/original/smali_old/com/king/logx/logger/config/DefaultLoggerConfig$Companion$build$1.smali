.class public final Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function1;
.source "DefaultLoggerConfig.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;->build$default(Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/king/logx/logger/config/DefaultLoggerConfig;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function1<",
    "Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDefaultLoggerConfig.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DefaultLoggerConfig.kt\ncom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1\n*L\n1#1,121:1\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
  }
  d2 = {
    "<anonymous>",
    "",
    "Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;",
    "invoke"
  }
  k = 3
  mv = {
    1,
    8,
    0
  }
  xi = 176
.end annotation

.field public final static INSTANCE:Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1;
    invoke-direct { v0 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1;-><init>()V
    sput-object v0, Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1;->INSTANCE:Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 116
    check-cast p1, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;
    invoke-virtual { p0, p1 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1;->invoke(Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;)V
  .registers 3
    const-string v0, "$this$null"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
