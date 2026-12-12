.class public Lcom/king/logx/logger/config/LoggerConfig$Builder;
.super Ljava/lang/Object;
.source "LoggerConfig.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/logx/logger/config/LoggerConfig;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Builder"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016J\u0010\u0010\u0008\u001a\u00020\u00002\u0006\u0010\u0005\u001a\u00020\u0004H\u0016J\u0010\u0010\u000e\u001a\u00020\u00002\u0006\u0010\u000b\u001a\u00020\nH\u0016R$\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u0004@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR$\u0010\u000b\u001a\u00020\n2\u0006\u0010\u0003\u001a\u00020\n@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0012"
  }
  d2 = {
    "Lcom/king/logx/logger/config/LoggerConfig$Builder;",
    "",
    "()V",
    "<set-?>",
    "Lcom/king/logx/logger/LogFormat;",
    "logFormat",
    "getLogFormat",
    "()Lcom/king/logx/logger/LogFormat;",
    "setLogFormat",
    "(Lcom/king/logx/logger/LogFormat;)V",
    "",
    "methodOffset",
    "getMethodOffset",
    "()I",
    "setMethodOffset",
    "(I)V",
    "build",
    "Lcom/king/logx/logger/config/LoggerConfig;",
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

.field private logFormat:Lcom/king/logx/logger/LogFormat;

.field private methodOffset:I

.method public constructor <init>()V
  .registers 2
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    sget-object v0, Lcom/king/logx/logger/LogFormat;->PRETTY:Lcom/king/logx/logger/LogFormat;
    iput-object v0, p0, Lcom/king/logx/logger/config/LoggerConfig$Builder;->logFormat:Lcom/king/logx/logger/LogFormat;
    return-void
.end method

.method public build()Lcom/king/logx/logger/config/LoggerConfig;
  .registers 4
  .line 74
    new-instance v0, Lcom/king/logx/logger/config/LoggerConfig;
    iget-object v1, p0, Lcom/king/logx/logger/config/LoggerConfig$Builder;->logFormat:Lcom/king/logx/logger/LogFormat;
    iget v2, p0, Lcom/king/logx/logger/config/LoggerConfig$Builder;->methodOffset:I
    invoke-direct { v0, v1, v2 }, Lcom/king/logx/logger/config/LoggerConfig;-><init>(Lcom/king/logx/logger/LogFormat;I)V
    return-object v0
.end method

.method public final getLogFormat()Lcom/king/logx/logger/LogFormat;
  .registers 2
  .line 36
    iget-object v0, p0, Lcom/king/logx/logger/config/LoggerConfig$Builder;->logFormat:Lcom/king/logx/logger/LogFormat;
    return-object v0
.end method

.method public final getMethodOffset()I
  .registers 2
  .line 44
    iget v0, p0, Lcom/king/logx/logger/config/LoggerConfig$Builder;->methodOffset:I
    return v0
.end method

.method public setLogFormat(Lcom/king/logx/logger/LogFormat;)Lcom/king/logx/logger/config/LoggerConfig$Builder;
  .registers 3
    const-string v0, "logFormat"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 54
    iput-object p1, p0, Lcom/king/logx/logger/config/LoggerConfig$Builder;->logFormat:Lcom/king/logx/logger/LogFormat;
    return-object p0
.end method

.method public final synthetic setLogFormat(Lcom/king/logx/logger/LogFormat;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 36
    iput-object p1, p0, Lcom/king/logx/logger/config/LoggerConfig$Builder;->logFormat:Lcom/king/logx/logger/LogFormat;
    return-void
.end method

.method public setMethodOffset(I)Lcom/king/logx/logger/config/LoggerConfig$Builder;
  .registers 2
  .line 66
    iput p1, p0, Lcom/king/logx/logger/config/LoggerConfig$Builder;->methodOffset:I
    return-object p0
.end method

.method public final synthetic setMethodOffset(I)V
  .registers 2
  .line 44
    iput p1, p0, Lcom/king/logx/logger/config/LoggerConfig$Builder;->methodOffset:I
    return-void
.end method
