.class public Lcom/king/logx/logger/config/DefaultLoggerConfig;
.super Lcom/king/logx/logger/config/LoggerConfig;
.source "DefaultLoggerConfig.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;,
    Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\u0008\u0016\u0018\u0000 \u000f2\u00020\u0001:\u0002\u000e\u000fB'\u0008\u0004\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\tR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0010"
  }
  d2 = {
    "Lcom/king/logx/logger/config/DefaultLoggerConfig;",
    "Lcom/king/logx/logger/config/LoggerConfig;",
    "logFormat",
    "Lcom/king/logx/logger/LogFormat;",
    "showThreadInfo",
    "",
    "methodCount",
    "",
    "methodOffset",
    "(Lcom/king/logx/logger/LogFormat;ZII)V",
    "getMethodCount",
    "()I",
    "getShowThreadInfo",
    "()Z",
    "Builder",
    "Companion",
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

.field public final static Companion:Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;

.field private final methodCount:I

.field private final showThreadInfo:Z

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/king/logx/logger/config/DefaultLoggerConfig;->Companion:Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;
    return-void
.end method

.method protected constructor <init>(Lcom/king/logx/logger/LogFormat;ZII)V
  .registers 6
    const-string v0, "logFormat"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 25
    invoke-direct { p0, p1, p4 }, Lcom/king/logx/logger/config/LoggerConfig;-><init>(Lcom/king/logx/logger/LogFormat;I)V
  .line 22
    iput-boolean p2, p0, Lcom/king/logx/logger/config/DefaultLoggerConfig;->showThreadInfo:Z
  .line 23
    iput p3, p0, Lcom/king/logx/logger/config/DefaultLoggerConfig;->methodCount:I
    return-void
.end method

.method public final getMethodCount()I
  .registers 2
  .line 23
    iget v0, p0, Lcom/king/logx/logger/config/DefaultLoggerConfig;->methodCount:I
    return v0
.end method

.method public final getShowThreadInfo()Z
  .registers 2
  .line 22
    iget-boolean v0, p0, Lcom/king/logx/logger/config/DefaultLoggerConfig;->showThreadInfo:Z
    return v0
.end method
