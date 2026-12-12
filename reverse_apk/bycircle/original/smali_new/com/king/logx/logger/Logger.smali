.class public abstract Lcom/king/logx/logger/Logger;
.super Ljava/lang/Object;
.implements Lcom/king/logx/logger/ILogger;
.source "Logger.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/logx/logger/Logger$Companion;
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nLogger.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Logger.kt\ncom/king/logx/logger/Logger\n+ 2 LoggerConfig.kt\ncom/king/logx/logger/config/LoggerConfig$Companion\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,267:1\n89#2:268\n1#3:269\n*S KotlinDebug\n*F\n+ 1 Logger.kt\ncom/king/logx/logger/Logger\n*L\n28#1:268\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\\\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0013\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\t\u0008&\u0018\u0000 >2\u00020\u0001:\u0001>B\u001b\u0008\u0017\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006B\r\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ/\u0010!\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010'J\u0012\u0010!\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J9\u0010!\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010*J/\u0010+\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010'J\u0012\u0010+\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J9\u0010+\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010*J\u0010\u0010\u000f\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0016J+\u0010,\u001a\u0004\u0018\u00010\u000e2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0010\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%H\u0014\u00a2\u0006\u0002\u0010-J\u001b\u0010.\u001a\u00020\u00052\u000c\u0010/\u001a\u0008\u0012\u0004\u0012\u0002000%H\u0004\u00a2\u0006\u0002\u00101J\u0013\u00102\u001a\u0008\u0012\u0004\u0012\u0002000%H\u0014\u00a2\u0006\u0002\u00103J/\u00104\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010'J\u0012\u00104\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J9\u00104\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010*J\u001a\u00105\u001a\u0002062\u0006\u00107\u001a\u00020\u00052\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u000eH\u0014J\u001a\u00108\u001a\u00020\"2\u0006\u00107\u001a\u00020\u00052\u0008\u0010#\u001a\u0004\u0018\u00010\u000eH\u0016J.\u00108\u001a\u00020\"2\u0006\u00107\u001a\u00020\u00052\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u000e2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0008\u0010(\u001a\u0004\u0018\u00010)H$J\u001a\u00108\u001a\u00020\"2\u0006\u00107\u001a\u00020\u00052\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J$\u00108\u001a\u00020\"2\u0006\u00107\u001a\u00020\u00052\u0008\u0010(\u001a\u0004\u0018\u00010)2\u0008\u0010#\u001a\u0004\u0018\u00010\u000eH\u0016J\u0010\u0010\u001c\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u0005H\u0016JA\u00109\u001a\u00020\"2\u0006\u00107\u001a\u00020\u00052\u0008\u0010(\u001a\u0004\u0018\u00010)2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0002\u00a2\u0006\u0002\u0010:J\u0010\u0010\u001e\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u000eH\u0016J/\u0010;\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010'J\u0012\u0010;\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J9\u0010;\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010*J/\u0010<\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010'J\u0012\u0010<\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J9\u0010<\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010*J/\u0010=\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010'J\u0012\u0010=\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)H\u0016J9\u0010=\u001a\u00020\"2\u0008\u0010(\u001a\u0004\u0018\u00010)2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0016\u0010$\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010&0%\"\u0004\u0018\u00010&H\u0016\u00a2\u0006\u0002\u0010*R\u0016\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000b8BX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u000b8BX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u000b8BX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\u00020\u00038BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011R$\u0010\u0013\u001a\u00020\u00032\u0006\u0010\u0012\u001a\u00020\u0003@@X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0011\"\u0004\u0008\u0015\u0010\u0016R$\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u0005@@X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\"\u0004\u0008\u001a\u0010\u001bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001c\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001d\u0010\u0019R\u0016\u0010\u001e\u001a\u0004\u0018\u00010\u000e8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001f\u0010 \u00a8\u0006?"
  }
  d2 = {
    "Lcom/king/logx/logger/Logger;",
    "Lcom/king/logx/logger/ILogger;",
    "logFormat",
    "Lcom/king/logx/logger/LogFormat;",
    "methodOffset",
    "",
    "(Lcom/king/logx/logger/LogFormat;I)V",
    "config",
    "Lcom/king/logx/logger/config/LoggerConfig;",
    "(Lcom/king/logx/logger/config/LoggerConfig;)V",
    "explicitLogFormat",
    "Ljava/lang/ThreadLocal;",
    "explicitOffset",
    "explicitTag",
    "",
    "format",
    "getFormat",
    "()Lcom/king/logx/logger/LogFormat;",
    "<set-?>",
    "lastLogFormat",
    "getLastLogFormat",
    "setLastLogFormat$logx_release",
    "(Lcom/king/logx/logger/LogFormat;)V",
    "lastOffset",
    "getLastOffset",
    "()I",
    "setLastOffset$logx_release",
    "(I)V",
    "offset",
    "getOffset",
    "tag",
    "getTag",
    "()Ljava/lang/String;",
    "d",
    "",
    "message",
    "args",
    "",
    "",
    "(Ljava/lang/String;[Ljava/lang/Object;)V",
    "t",
    "",
    "(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V",
    "e",
    "formatMessage",
    "(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;",
    "getStackOffset",
    "trace",
    "Ljava/lang/StackTraceElement;",
    "([Ljava/lang/StackTraceElement;)I",
    "getStackTrace",
    "()[Ljava/lang/StackTraceElement;",
    "i",
    "isLoggable",
    "",
    "priority",
    "log",
    "prepareLog",
    "(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V",
    "v",
    "w",
    "wtf",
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

.field public final static BOTTOM_BORDER:Ljava/lang/String; = "\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"

.field private final static BOTTOM_LEFT_CORNER:C = '\u2514'

.field public final static Companion:Lcom/king/logx/logger/Logger$Companion;

.field private final static DOUBLE_DIVIDER:Ljava/lang/String; = "\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"

.field public final static HORIZONTAL_LINE:C = '\u2502'

.field public final static INDENT:Ljava/lang/String; = "    "

.field public final static MAX_LOG_BYTES:I = 4000

.field public final static MIDDLE_BORDER:Ljava/lang/String; = "\u251c\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504"

.field private final static MIDDLE_CORNER:C = '\u251c'

.field public final static MIN_STACK_OFFSET:I = 5

.field public final static SIMPLE_LOG_MAX_CHARS:I = 1333

.field private final static SINGLE_DIVIDER:Ljava/lang/String; = "\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504"

.field public final static TOP_BORDER:Ljava/lang/String; = "\u250c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"

.field private final static TOP_LEFT_CORNER:C = '\u250c'

.field public final static TRACE_LINE_CAPACITY:I = 128

.field private final explicitLogFormat:Ljava/lang/ThreadLocal;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ThreadLocal<",
      "Lcom/king/logx/logger/LogFormat;",
      ">;"
    }
  .end annotation
.end field

.field private final explicitOffset:Ljava/lang/ThreadLocal;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ThreadLocal<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final explicitTag:Ljava/lang/ThreadLocal;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ThreadLocal<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private volatile lastLogFormat:Lcom/king/logx/logger/LogFormat;

.field private volatile lastOffset:I

.field private final logFormat:Lcom/king/logx/logger/LogFormat;

.field private final methodOffset:I

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/king/logx/logger/Logger$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/king/logx/logger/Logger$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/king/logx/logger/Logger;->Companion:Lcom/king/logx/logger/Logger$Companion;
    return-void
.end method

.method public constructor <init>()V
  .registers 4
    const/4 v0, 0
    const/4 v1, 3
    const/4 v2, 0
    invoke-direct { p0, v2, v0, v1, v2 }, Lcom/king/logx/logger/Logger;-><init>(Lcom/king/logx/logger/LogFormat;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Lcom/king/logx/logger/LogFormat;)V
  .registers 5
    const-string v0, "logFormat"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 2
    const/4 v1, 0
    const/4 v2, 0
    invoke-direct { p0, p1, v2, v0, v1 }, Lcom/king/logx/logger/Logger;-><init>(Lcom/king/logx/logger/LogFormat;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Lcom/king/logx/logger/LogFormat;I)V
  .registers 4
    const-string v0, "logFormat"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 28
    sget-object v0, Lcom/king/logx/logger/config/LoggerConfig;->Companion:Lcom/king/logx/logger/config/LoggerConfig$Companion;
  .line 268
    new-instance v0, Lcom/king/logx/logger/config/LoggerConfig$Builder;
    invoke-direct { v0 }, Lcom/king/logx/logger/config/LoggerConfig$Builder;-><init>()V
  .line 29
    invoke-virtual { v0, p1 }, Lcom/king/logx/logger/config/LoggerConfig$Builder;->setLogFormat(Lcom/king/logx/logger/LogFormat;)V
  .line 30
    invoke-virtual { v0, p2 }, Lcom/king/logx/logger/config/LoggerConfig$Builder;->setMethodOffset(I)V
  .line 268
    invoke-virtual { v0 }, Lcom/king/logx/logger/config/LoggerConfig$Builder;->build()Lcom/king/logx/logger/config/LoggerConfig;
    move-result-object p1
  .line 27
    invoke-direct { p0, p1 }, Lcom/king/logx/logger/Logger;-><init>(Lcom/king/logx/logger/config/LoggerConfig;)V
    return-void
.end method

.method public synthetic constructor <init>(Lcom/king/logx/logger/LogFormat;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p4, p3, 1
    if-eqz p4, :L0
  .line 27
    sget-object p1, Lcom/king/logx/logger/LogFormat;->PRETTY:Lcom/king/logx/logger/LogFormat;
  :L0
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L1
    const/4 p2, 0
  :L1
    invoke-direct { p0, p1, p2 }, Lcom/king/logx/logger/Logger;-><init>(Lcom/king/logx/logger/LogFormat;I)V
    return-void
.end method

.method public constructor <init>(Lcom/king/logx/logger/config/LoggerConfig;)V
  .registers 4
    const-string v0, "config"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    invoke-virtual { p1 }, Lcom/king/logx/logger/config/LoggerConfig;->getLogFormat()Lcom/king/logx/logger/LogFormat;
    move-result-object v0
    iput-object v0, p0, Lcom/king/logx/logger/Logger;->logFormat:Lcom/king/logx/logger/LogFormat;
  .line 35
    invoke-virtual { p1 }, Lcom/king/logx/logger/config/LoggerConfig;->getMethodOffset()I
    move-result p1
    iput p1, p0, Lcom/king/logx/logger/Logger;->methodOffset:I
  .line 38
    new-instance v1, Ljava/lang/ThreadLocal;
    invoke-direct { v1 }, Ljava/lang/ThreadLocal;-><init>()V
    iput-object v1, p0, Lcom/king/logx/logger/Logger;->explicitLogFormat:Ljava/lang/ThreadLocal;
  .line 52
    iput-object v0, p0, Lcom/king/logx/logger/Logger;->lastLogFormat:Lcom/king/logx/logger/LogFormat;
  .line 56
    new-instance v0, Ljava/lang/ThreadLocal;
    invoke-direct { v0 }, Ljava/lang/ThreadLocal;-><init>()V
    iput-object v0, p0, Lcom/king/logx/logger/Logger;->explicitOffset:Ljava/lang/ThreadLocal;
  .line 70
    iput p1, p0, Lcom/king/logx/logger/Logger;->lastOffset:I
  .line 74
    new-instance p1, Ljava/lang/ThreadLocal;
    invoke-direct { p1 }, Ljava/lang/ThreadLocal;-><init>()V
    iput-object p1, p0, Lcom/king/logx/logger/Logger;->explicitTag:Ljava/lang/ThreadLocal;
    return-void
.end method

.method private final synthetic getFormat()Lcom/king/logx/logger/LogFormat;
  .registers 3
  .line 43
    iget-object v0, p0, Lcom/king/logx/logger/Logger;->explicitLogFormat:Ljava/lang/ThreadLocal;
    invoke-virtual { v0 }, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/king/logx/logger/LogFormat;
    if-eqz v0, :L0
  .line 45
    iget-object v1, p0, Lcom/king/logx/logger/Logger;->explicitLogFormat:Ljava/lang/ThreadLocal;
    invoke-virtual { v1 }, Ljava/lang/ThreadLocal;->remove()V
    return-object v0
  :L0
  .line 48
    iget-object v0, p0, Lcom/king/logx/logger/Logger;->logFormat:Lcom/king/logx/logger/LogFormat;
    return-object v0
.end method

.method private final synthetic getOffset()I
  .registers 3
  .line 61
    iget-object v0, p0, Lcom/king/logx/logger/Logger;->explicitOffset:Ljava/lang/ThreadLocal;
    invoke-virtual { v0 }, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    if-eqz v0, :L0
  .line 63
    iget-object v1, p0, Lcom/king/logx/logger/Logger;->explicitOffset:Ljava/lang/ThreadLocal;
    invoke-virtual { v1 }, Ljava/lang/ThreadLocal;->remove()V
  .line 64
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
  :L0
  .line 66
    iget v0, p0, Lcom/king/logx/logger/Logger;->methodOffset:I
    return v0
.end method

.method private final synthetic getTag()Ljava/lang/String;
  .registers 4
  .line 79
    iget-object v0, p0, Lcom/king/logx/logger/Logger;->explicitTag:Ljava/lang/ThreadLocal;
    invoke-virtual { v0 }, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    if-eqz v0, :L0
  .line 81
    iget-object v1, p0, Lcom/king/logx/logger/Logger;->explicitTag:Ljava/lang/ThreadLocal;
    invoke-virtual { v1 }, Ljava/lang/ThreadLocal;->remove()V
    return-object v0
  :L0
  .line 84
    invoke-virtual { p0 }, Lcom/king/logx/logger/Logger;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v0
  .line 85
    invoke-virtual { p0, v0 }, Lcom/king/logx/logger/Logger;->getStackOffset([Ljava/lang/StackTraceElement;)I
    move-result v1
    iget v2, p0, Lcom/king/logx/logger/Logger;->lastOffset:I
    add-int/2addr v1, v2
    invoke-static { v0, v1 }, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/StackTraceElement;
    if-eqz v0, :L1
  .line 86
    sget-object v1, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v1, v0 }, Lcom/king/logx/util/Utils$Companion;->createStackElementTag(Ljava/lang/StackTraceElement;)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
    const/4 v0, 0
    return-object v0
.end method

.method private final varargs declared-synchronized prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .catchall { :L0 .. :L1 } :L7
  .catchall { :L2 .. :L6 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 7
    monitor-enter p0
  :L0
  .line 197
    invoke-direct { p0 }, Lcom/king/logx/logger/Logger;->getOffset()I
    move-result v0
    iput v0, p0, Lcom/king/logx/logger/Logger;->lastOffset:I
  .line 198
    invoke-direct { p0 }, Lcom/king/logx/logger/Logger;->getFormat()Lcom/king/logx/logger/LogFormat;
    move-result-object v0
    iput-object v0, p0, Lcom/king/logx/logger/Logger;->lastLogFormat:Lcom/king/logx/logger/LogFormat;
  .line 199
    invoke-direct { p0 }, Lcom/king/logx/logger/Logger;->getTag()Ljava/lang/String;
    move-result-object v0
  .line 200
    invoke-virtual { p0, p1, v0 }, Lcom/king/logx/logger/Logger;->isLoggable(ILjava/lang/String;)Z
    move-result v1
  :L1
    if-nez v1, :L2
  .line 201
    monitor-exit p0
    return-void
  :L2
  .line 203
    array-length v1, p4
    if-nez v1, :L3
    const/4 v1, 1
    goto :L4
  :L3
    const/4 v1, 0
  :L4
    if-nez v1, :L5
    invoke-virtual { p0, p3, p4 }, Lcom/king/logx/logger/Logger;->formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p3
  :L5
  .line 204
    invoke-virtual { p0, p1, v0, p3, p2 }, Lcom/king/logx/logger/Logger;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  :L6
  .line 205
    monitor-exit p0
    return-void
  :L7
    move-exception p1
  :L8
    monitor-exit p0
  :L9
    throw p1
.end method

.method public varargs d(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 117
    array-length v0, p2
    invoke-static { p2, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p2
    const/4 v0, 3
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public d(Ljava/lang/Throwable;)V
  .registers 5
    const/4 v0, 0
  .line 125
    new-array v0, v0, [Ljava/lang/Object;
    const/4 v1, 3
    const/4 v2, 0
    invoke-direct { p0, v1, p1, v2, v0 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 121
    array-length v0, p3
    invoke-static { p3, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p3
    const/4 v0, 3
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs e(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 153
    array-length v0, p2
    invoke-static { p2, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p2
    const/4 v0, 6
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public e(Ljava/lang/Throwable;)V
  .registers 5
    const/4 v0, 0
  .line 161
    new-array v0, v0, [Ljava/lang/Object;
    const/4 v1, 6
    const/4 v2, 0
    invoke-direct { p0, v1, p1, v2, v0 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 157
    array-length v0, p3
    invoke-static { p3, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p3
    const/4 v0, 6
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public format(Lcom/king/logx/logger/LogFormat;)Lcom/king/logx/logger/ILogger;
  .registers 3
    const-string v0, "logFormat"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 90
    iget-object v0, p0, Lcom/king/logx/logger/Logger;->explicitLogFormat:Ljava/lang/ThreadLocal;
    invoke-virtual { v0, p1 }, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
  .line 91
    move-object p1, p0
    check-cast p1, Lcom/king/logx/logger/ILogger;
    return-object p1
.end method

.method protected formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
  .registers 4
    const-string v0, "args"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    if-eqz p1, :L0
  .line 213
    array-length v0, p2
    invoke-static { p2, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p2
    array-length v0, p2
    invoke-static { p2, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p2
    invoke-static { p1, p2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    const-string p2, "format(this, *args)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method public final getLastLogFormat()Lcom/king/logx/logger/LogFormat;
  .registers 2
  .line 52
    iget-object v0, p0, Lcom/king/logx/logger/Logger;->lastLogFormat:Lcom/king/logx/logger/LogFormat;
    return-object v0
.end method

.method public final getLastOffset()I
  .registers 2
  .line 70
    iget v0, p0, Lcom/king/logx/logger/Logger;->lastOffset:I
    return v0
.end method

.method protected final getStackOffset([Ljava/lang/StackTraceElement;)I
  .registers 6
    const-string/jumbo v0, "trace"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 232
    array-length v0, p1
    const/4 v1, 5
  :L0
    if-ge v1, v0, :L2
  .line 233
    sget-object v2, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v2 }, Lcom/king/logx/LogX$Companion;->getInternalIgnore$logx_release()Ljava/util/Set;
    move-result-object v2
    aget-object v3, p1, v1
    invoke-virtual { v3 }, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;
    move-result-object v3
    invoke-interface { v2, v3 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L1
    return v1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 p1, 0
    return p1
.end method

.method protected getStackTrace()[Ljava/lang/StackTraceElement;
  .registers 3
  .line 221
    new-instance v0, Ljava/lang/Throwable;
    invoke-direct { v0 }, Ljava/lang/Throwable;-><init>()V
    invoke-virtual { v0 }, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v0
    const-string v1, "Throwable().stackTrace"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object v0
.end method

.method public varargs i(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 129
    array-length v0, p2
    invoke-static { p2, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p2
    const/4 v0, 4
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public i(Ljava/lang/Throwable;)V
  .registers 5
    const/4 v0, 0
  .line 137
    new-array v0, v0, [Ljava/lang/Object;
    const/4 v1, 4
    const/4 v2, 0
    invoke-direct { p0, v1, p1, v2, v0 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs i(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 133
    array-length v0, p3
    invoke-static { p3, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p3
    const/4 v0, 4
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method protected isLoggable(ILjava/lang/String;)Z
  .registers 3
  .line 193
    sget-object p1, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { p1 }, Lcom/king/logx/LogX$Companion;->isDebug$logx_release()Z
    move-result p1
    return p1
.end method

.method public log(ILjava/lang/String;)V
  .registers 5
    const/4 v0, 0
  .line 177
    new-array v0, v0, [Ljava/lang/Object;
    const/4 v1, 0
    invoke-direct { p0, p1, v1, p2, v0 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method protected abstract log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
.end method

.method public log(ILjava/lang/Throwable;)V
  .registers 5
    const/4 v0, 0
  .line 185
    new-array v0, v0, [Ljava/lang/Object;
    const/4 v1, 0
    invoke-direct { p0, p1, p2, v1, v0 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public log(ILjava/lang/Throwable;Ljava/lang/String;)V
  .registers 5
    const/4 v0, 0
  .line 181
    new-array v0, v0, [Ljava/lang/Object;
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public offset(I)Lcom/king/logx/logger/ILogger;
  .registers 3
  .line 95
    iget-object v0, p0, Lcom/king/logx/logger/Logger;->explicitOffset:Ljava/lang/ThreadLocal;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
  .line 96
    move-object p1, p0
    check-cast p1, Lcom/king/logx/logger/ILogger;
    return-object p1
.end method

.method public final setLastLogFormat$logx_release(Lcom/king/logx/logger/LogFormat;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 53
    iput-object p1, p0, Lcom/king/logx/logger/Logger;->lastLogFormat:Lcom/king/logx/logger/LogFormat;
    return-void
.end method

.method public final setLastOffset$logx_release(I)V
  .registers 2
  .line 71
    iput p1, p0, Lcom/king/logx/logger/Logger;->lastOffset:I
    return-void
.end method

.method public tag(Ljava/lang/String;)Lcom/king/logx/logger/ILogger;
  .registers 3
    const-string v0, "tag"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 100
    iget-object v0, p0, Lcom/king/logx/logger/Logger;->explicitTag:Ljava/lang/ThreadLocal;
    invoke-virtual { v0, p1 }, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
  .line 101
    move-object p1, p0
    check-cast p1, Lcom/king/logx/logger/ILogger;
    return-object p1
.end method

.method public varargs v(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 105
    array-length v0, p2
    invoke-static { p2, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p2
    const/4 v0, 2
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public v(Ljava/lang/Throwable;)V
  .registers 5
    const/4 v0, 0
  .line 113
    new-array v0, v0, [Ljava/lang/Object;
    const/4 v1, 2
    const/4 v2, 0
    invoke-direct { p0, v1, p1, v2, v0 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 109
    array-length v0, p3
    invoke-static { p3, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p3
    const/4 v0, 2
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs w(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 141
    array-length v0, p2
    invoke-static { p2, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p2
    const/4 v0, 5
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public w(Ljava/lang/Throwable;)V
  .registers 5
    const/4 v0, 0
  .line 149
    new-array v0, v0, [Ljava/lang/Object;
    const/4 v1, 5
    const/4 v2, 0
    invoke-direct { p0, v1, p1, v2, v0 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 145
    array-length v0, p3
    invoke-static { p3, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p3
    const/4 v0, 5
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs wtf(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 165
    array-length v0, p2
    invoke-static { p2, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p2
    const/4 v0, 7
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public wtf(Ljava/lang/Throwable;)V
  .registers 5
    const/4 v0, 0
  .line 173
    new-array v0, v0, [Ljava/lang/Object;
    const/4 v1, 7
    const/4 v2, 0
    invoke-direct { p0, v1, p1, v2, v0 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs wtf(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const-string v0, "args"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 169
    array-length v0, p3
    invoke-static { p3, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p3
    const/4 v0, 7
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/king/logx/logger/Logger;->prepareLog(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method
