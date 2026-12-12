.class public final Lcom/king/logx/logger/DefaultLogger$logContent$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function1;
.source "DefaultLogger.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/king/logx/logger/DefaultLogger;->logContent$default(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function1<",
    "Ljava/lang/String;",
    "Ljava/lang/String;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDefaultLogger.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DefaultLogger.kt\ncom/king/logx/logger/DefaultLogger$logContent$1\n*L\n1#1,179:1\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
  }
  d2 = {
    "<anonymous>",
    "",
    "it",
    "invoke"
  }
  k = 3
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/king/logx/logger/DefaultLogger$logContent$1;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/king/logx/logger/DefaultLogger$logContent$1;
    invoke-direct { v0 }, Lcom/king/logx/logger/DefaultLogger$logContent$1;-><init>()V
    sput-object v0, Lcom/king/logx/logger/DefaultLogger$logContent$1;->INSTANCE:Lcom/king/logx/logger/DefaultLogger$logContent$1;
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
  .line 109
    check-cast p1, Ljava/lang/String;
    invoke-virtual { p0, p1 }, Lcom/king/logx/logger/DefaultLogger$logContent$1;->invoke(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public final invoke(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method
