.class public Lcom/king/logx/logger/DefaultLogger;
.super Lcom/king/logx/logger/Logger;
.source "DefaultLogger.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/logx/logger/DefaultLogger$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDefaultLogger.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DefaultLogger.kt\ncom/king/logx/logger/DefaultLogger\n+ 2 DefaultLoggerConfig.kt\ncom/king/logx/logger/config/DefaultLoggerConfig$Companion\n+ 3 DefaultLoggerConfig.kt\ncom/king/logx/logger/config/DefaultLoggerConfig$Companion$build$1\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 5 DefaultLogger.kt\ncom/king/logx/logger/DefaultLogger$logContent$1\n+ 6 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,179:1\n111#1:183\n112#1,2:185\n139#1,12:187\n114#1,2:199\n151#1,13:201\n117#1,3:214\n120#1:218\n105#1,7:219\n112#1,2:227\n139#1,12:229\n114#1:241\n115#1:243\n151#1,13:244\n117#1,3:257\n120#1:261\n139#1,25:264\n116#2,2:180\n116#3:182\n1295#4:184\n1296#4:217\n1295#4:226\n1296#4:260\n1295#4:263\n1296#4:289\n1295#4,2:290\n109#5:242\n1#6:262\n*S KotlinDebug\n*F\n+ 1 DefaultLogger.kt\ncom/king/logx/logger/DefaultLogger\n*L\n38#1:183\n38#1:185,2\n38#1:187,12\n38#1:199,2\n38#1:201,13\n38#1:214,3\n38#1:218\n45#1:219,7\n45#1:227,2\n45#1:229,12\n45#1:241\n45#1:243\n45#1:244,13\n45#1:257,3\n45#1:261\n113#1:264,25\n21#1:180,2\n21#1:182\n38#1:184\n38#1:217\n45#1:226\n45#1:260\n111#1:263\n111#1:289\n111#1:290,2\n45#1:242\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0016\u0018\u00002\u00020\u0001B\u0011\u0008\u0007\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J.\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\r2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0014J\u001a\u0010\u0011\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0002J9\u0010\u0012\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\r2\u0014\u0008\u0006\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0\u0014H\u0082\u0008J\u001a\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0002J\u001a\u0010\u0016\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0002J\u001a\u0010\u0017\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0002J\"\u0010\u0018\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\rH\u0014J\u0010\u0010\u0019\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\rH\u0002J'\u0010\u001a\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\r2\u0014\u0008\u0004\u0010\u001b\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\n0\u0014H\u0082\u0008R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
  }
  d2 = {
    "Lcom/king/logx/logger/DefaultLogger;",
    "Lcom/king/logx/logger/Logger;",
    "config",
    "Lcom/king/logx/logger/config/DefaultLoggerConfig;",
    "(Lcom/king/logx/logger/config/DefaultLoggerConfig;)V",
    "methodCount",
    "",
    "showThreadInfo",
    "",
    "log",
    "",
    "priority",
    "tag",
    "",
    "message",
    "t",
    "",
    "logBottomBorder",
    "logContent",
    "transform",
    "Lkotlin/Function1;",
    "logDivider",
    "logStackTrace",
    "logTopBorder",
    "println",
    "shouldSplitChunks",
    "splitLogChunks",
    "onChunk",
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

.field private final methodCount:I

.field private final showThreadInfo:Z

.method public constructor <init>()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 1
    invoke-direct { p0, v0, v1, v0 }, Lcom/king/logx/logger/DefaultLogger;-><init>(Lcom/king/logx/logger/config/DefaultLoggerConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Lcom/king/logx/logger/config/DefaultLoggerConfig;)V
  .registers 3
    const-string v0, "config"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 22
    move-object v0, p1
    check-cast v0, Lcom/king/logx/logger/config/LoggerConfig;
    invoke-direct { p0, v0 }, Lcom/king/logx/logger/Logger;-><init>(Lcom/king/logx/logger/config/LoggerConfig;)V
  .line 24
    invoke-virtual { p1 }, Lcom/king/logx/logger/config/DefaultLoggerConfig;->getShowThreadInfo()Z
    move-result v0
    iput-boolean v0, p0, Lcom/king/logx/logger/DefaultLogger;->showThreadInfo:Z
  .line 25
    invoke-virtual { p1 }, Lcom/king/logx/logger/config/DefaultLoggerConfig;->getMethodCount()I
    move-result p1
    iput p1, p0, Lcom/king/logx/logger/DefaultLogger;->methodCount:I
    return-void
.end method

.method public synthetic constructor <init>(Lcom/king/logx/logger/config/DefaultLoggerConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 4
    and-int/lit8 p2, p2, 1
    if-eqz p2, :L0
  .line 21
    sget-object p1, Lcom/king/logx/logger/config/DefaultLoggerConfig;->Companion:Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;
  .line 181
    new-instance p1, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;
    invoke-direct { p1 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;-><init>()V
    invoke-virtual { p1 }, Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;->build()Lcom/king/logx/logger/config/DefaultLoggerConfig;
    move-result-object p1
  :L0
  .line 20
    invoke-direct { p0, p1 }, Lcom/king/logx/logger/DefaultLogger;-><init>(Lcom/king/logx/logger/config/DefaultLoggerConfig;)V
    return-void
.end method

.method public final static synthetic access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 20
    invoke-virtual { p0, p1, p2, p3 }, Lcom/king/logx/logger/DefaultLogger;->println(ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$shouldSplitChunks(Lcom/king/logx/logger/DefaultLogger;Ljava/lang/String;)Z
  .registers 2
  .line 20
    invoke-direct { p0, p1 }, Lcom/king/logx/logger/DefaultLogger;->shouldSplitChunks(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method private final logBottomBorder(ILjava/lang/String;)V
  .registers 4
  .line 102
    const-string/jumbo v0, "\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
    invoke-virtual { p0, p1, p2, v0 }, Lcom/king/logx/logger/DefaultLogger;->println(ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private final logContent(ILjava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 12
  .line 111
    check-cast p3, Ljava/lang/CharSequence;
    invoke-static { p3 }, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;
    move-result-object p3
  .line 263
    invoke-interface { p3 }, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L0
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 112
    invoke-static { p0, v0 }, Lcom/king/logx/logger/DefaultLogger;->access$shouldSplitChunks(Lcom/king/logx/logger/DefaultLogger;Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L4
  .line 266
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    const/4 v2, 0
    move v3, v2
    move v4, v3
  :L1
    if-ge v2, v1, :L3
  .line 270
    invoke-virtual { v0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v5
  .line 271
    sget-object v6, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v6, v5 }, Lcom/king/logx/util/Utils$Companion;->utf8ByteSize(C)I
    move-result v5
    add-int/2addr v4, v5
    const/16 v6, 4000
    if-le v4, v6, :L2
  .line 275
    invoke-virtual { v0, v3, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    const-string/jumbo v4, "this as java.lang.String\u2026ing(startIndex, endIndex)"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 114
    invoke-interface { p4, v3 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-static { p0, p1, p2, v3 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    move v3, v2
    move v4, v5
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
    if-ge v3, v1, :L0
  .line 286
    invoke-virtual { v0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "this as java.lang.String).substring(startIndex)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 114
    invoke-interface { p4, v0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { p0, p1, p2, v0 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    goto :L0
  :L4
  .line 117
    invoke-interface { p4, v0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { p0, p1, p2, v0 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    goto :L0
  :L5
    return-void
.end method

.method static synthetic logContent$default(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
  .registers 12
    if-nez p6, :L7
    and-int/lit8 p5, p5, 8
    if-eqz p5, :L0
  .line 109
    sget-object p4, Lcom/king/logx/logger/DefaultLogger$logContent$1;->INSTANCE:Lcom/king/logx/logger/DefaultLogger$logContent$1;
    check-cast p4, Lkotlin/jvm/functions/Function1;
  :L0
  .line 111
    check-cast p3, Ljava/lang/CharSequence;
    invoke-static { p3 }, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;
    move-result-object p3
  .line 290
    invoke-interface { p3 }, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L1
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result p5
    if-eqz p5, :L6
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p5
    check-cast p5, Ljava/lang/String;
  .line 112
    invoke-static { p0, p5 }, Lcom/king/logx/logger/DefaultLogger;->access$shouldSplitChunks(Lcom/king/logx/logger/DefaultLogger;Ljava/lang/String;)Z
    move-result p6
    if-eqz p6, :L5
  .line 266
    invoke-virtual { p5 }, Ljava/lang/String;->length()I
    move-result p6
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L2
    if-ge v0, p6, :L4
  .line 270
    invoke-virtual { p5, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v3
  .line 271
    sget-object v4, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v4, v3 }, Lcom/king/logx/util/Utils$Companion;->utf8ByteSize(C)I
    move-result v3
    add-int/2addr v2, v3
    const/16 v4, 4000
    if-le v2, v4, :L3
  .line 275
    invoke-virtual { p5, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    const-string/jumbo v2, "this as java.lang.String\u2026ing(startIndex, endIndex)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 114
    invoke-interface { p4, v1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static { p0, p1, p2, v1 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    move v1, v0
    move v2, v3
  :L3
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
    if-ge v1, p6, :L1
  .line 286
    invoke-virtual { p5, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p5
    const-string/jumbo p6, "this as java.lang.String).substring(startIndex)"
    invoke-static { p5, p6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 114
    invoke-interface { p4, p5 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p5
    check-cast p5, Ljava/lang/String;
    invoke-static { p0, p1, p2, p5 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    goto :L1
  :L5
  .line 117
    invoke-interface { p4, p5 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p5
    check-cast p5, Ljava/lang/String;
    invoke-static { p0, p1, p2, p5 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    goto :L1
  :L6
    return-void
  :L7
  .line 105
    new-instance p0, Ljava/lang/UnsupportedOperationException;
    const-string p1, "Super calls with default arguments not supported in this target, function: logContent"
    invoke-direct { p0, p1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private final logDivider(ILjava/lang/String;)V
  .registers 4
  .line 98
    const-string/jumbo v0, "\u251c\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504\u2504"
    invoke-virtual { p0, p1, p2, v0 }, Lcom/king/logx/logger/DefaultLogger;->println(ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private final logStackTrace(ILjava/lang/String;)V
  .registers 13
  .line 55
    iget-boolean v0, p0, Lcom/king/logx/logger/DefaultLogger;->showThreadInfo:Z
    if-eqz v0, :L0
  .line 56
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v1, "\u2502 Thread: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Thread;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, p1, p2, v0 }, Lcom/king/logx/logger/DefaultLogger;->println(ILjava/lang/String;Ljava/lang/String;)V
  .line 57
    invoke-direct { p0, p1, p2 }, Lcom/king/logx/logger/DefaultLogger;->logDivider(ILjava/lang/String;)V
  :L0
  .line 60
    iget v0, p0, Lcom/king/logx/logger/DefaultLogger;->methodCount:I
    if-gtz v0, :L1
    goto :L2
  :L1
  .line 62
    invoke-virtual { p0 }, Lcom/king/logx/logger/DefaultLogger;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v0
  .line 63
    invoke-virtual { p0, v0 }, Lcom/king/logx/logger/DefaultLogger;->getStackOffset([Ljava/lang/StackTraceElement;)I
    move-result v1
    invoke-virtual { p0 }, Lcom/king/logx/logger/DefaultLogger;->getLastOffset()I
    move-result v2
    add-int/2addr v1, v2
  .line 64
    iget v2, p0, Lcom/king/logx/logger/DefaultLogger;->methodCount:I
    array-length v3, v0
    sub-int/2addr v3, v1
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    if-gtz v2, :L3
  :L2
    return-void
  :L3
    add-int v3, v1, v2
    add-int/lit8 v3, v3, -1
  .line 70
    new-instance v4, Ljava/lang/StringBuilder;
    mul-int/lit16 v2, v2, 128
    invoke-direct { v4, v2 }, Ljava/lang/StringBuilder;-><init>(I)V
    if-gt v1, v3, :L5
  .line 73
    const-string v2, ""
  :L4
  .line 74
    aget-object v5, v0, v3
    const/16 v6, 9474
  .line 76
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/16 v6, 32
  .line 77
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 78
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 79
    invoke-virtual { v5 }, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;
    move-result-object v6
    const-string v7, "stackElement.className"
    invoke-static { v6, v7 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v7, 2
    const/16 v8, 46
    const/4 v9, 0
    invoke-static { v6, v8, v9, v7, v9 }, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 80
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 81
    invoke-virtual { v5 }, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/16 v6, 40
  .line 82
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 83
    invoke-virtual { v5 }, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/16 v6, 58
  .line 84
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 85
    invoke-virtual { v5 }, Ljava/lang/StackTraceElement;->getLineNumber()I
    move-result v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const/16 v5, 41
  .line 86
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 87
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
  .line 88
    const-string v6, "it"
    invoke-static { v5, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p0, p1, p2, v5 }, Lcom/king/logx/logger/DefaultLogger;->println(ILjava/lang/String;Ljava/lang/String;)V
  .line 90
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v5, "    "
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 91
    invoke-static { v4 }, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    if-eq v3, v1, :L5
    add-int/lit8 v3, v3, -1
    goto :L4
  :L5
  .line 94
    invoke-direct { p0, p1, p2 }, Lcom/king/logx/logger/DefaultLogger;->logDivider(ILjava/lang/String;)V
    return-void
.end method

.method private final logTopBorder(ILjava/lang/String;)V
  .registers 4
  .line 51
    const-string/jumbo v0, "\u250c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
    invoke-virtual { p0, p1, p2, v0 }, Lcom/king/logx/logger/DefaultLogger;->println(ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private final shouldSplitChunks(Ljava/lang/String;)Z
  .registers 10
  .line 124
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 1333
    const/4 v2, 0
    if-gt v0, v1, :L0
    return v2
  :L0
  .line 127
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 4000
    const/4 v3, 1
    if-le v0, v1, :L1
    return v3
  :L1
  .line 131
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    move v4, v2
    move v5, v4
  :L2
    if-ge v4, v0, :L4
    invoke-virtual { p1, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v6
  .line 132
    sget-object v7, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v7, v6 }, Lcom/king/logx/util/Utils$Companion;->utf8ByteSize(C)I
    move-result v6
    add-int/2addr v5, v6
    if-le v5, v1, :L3
    return v3
  :L3
    add-int/lit8 v4, v4, 1
    goto :L2
  :L4
    return v2
.end method

.method private final splitLogChunks(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Ljava/lang/String;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 141
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
    if-ge v1, v0, :L2
  .line 145
    invoke-virtual { p1, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v4
  .line 146
    sget-object v5, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v5, v4 }, Lcom/king/logx/util/Utils$Companion;->utf8ByteSize(C)I
    move-result v4
    add-int/2addr v3, v4
    const/16 v5, 4000
    if-le v3, v5, :L1
  .line 150
    invoke-virtual { p1, v2, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    const-string/jumbo v3, "this as java.lang.String\u2026ing(startIndex, endIndex)"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-interface { p2, v2 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move v2, v1
    move v3, v4
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    if-ge v2, v0, :L3
  .line 161
    invoke-virtual { p1, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    const-string/jumbo v0, "this as java.lang.String).substring(startIndex)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-interface { p2, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    return-void
.end method

.method protected log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 16
  .line 29
    move-object v0, p3
    check-cast v0, Ljava/lang/CharSequence;
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-nez v0, :L1
  :L0
    if-eqz p4, :L1
    sget-object p3, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { p3, p4 }, Lcom/king/logx/util/Utils$Companion;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object p3
    goto :L3
  :L1
    if-eqz p4, :L2
  .line 30
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const/16 v0, 10
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p3
    sget-object v0, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v0, p4 }, Lcom/king/logx/util/Utils$Companion;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object p4
    invoke-virtual { p3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    goto :L3
  :L2
  .line 31
    invoke-static { p3 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p3
  :L3
  .line 34
    invoke-virtual { p0 }, Lcom/king/logx/logger/DefaultLogger;->getLastLogFormat()Lcom/king/logx/logger/LogFormat;
    move-result-object p4
    sget-object v0, Lcom/king/logx/logger/DefaultLogger$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p4 }, Lcom/king/logx/logger/LogFormat;->ordinal()I
    move-result p4
    aget p4, v0, p4
    const-string/jumbo v0, "this as java.lang.String\u2026ing(startIndex, endIndex)"
    const-string/jumbo v1, "this as java.lang.String).substring(startIndex)"
    const/16 v2, 4000
    const/4 v3, 1
    const/4 v4, 0
    if-eq p4, v3, :L11
    const/4 v3, 2
    if-eq p4, v3, :L4
    goto :L10
  :L4
  .line 225
    check-cast p3, Ljava/lang/CharSequence;
    invoke-static { p3 }, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;
    move-result-object p3
  .line 226
    invoke-interface { p3 }, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L5
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result p4
    if-eqz p4, :L10
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/String;
  .line 227
    invoke-static { p0, p4 }, Lcom/king/logx/logger/DefaultLogger;->access$shouldSplitChunks(Lcom/king/logx/logger/DefaultLogger;Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L9
  .line 231
    invoke-virtual { p4 }, Ljava/lang/String;->length()I
    move-result v3
    move v5, v4
    move v6, v5
    move v7, v6
  :L6
    if-ge v5, v3, :L8
  .line 235
    invoke-virtual { p4, v5 }, Ljava/lang/String;->charAt(I)C
    move-result v8
  .line 236
    sget-object v9, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v9, v8 }, Lcom/king/logx/util/Utils$Companion;->utf8ByteSize(C)I
    move-result v8
    add-int/2addr v7, v8
    if-le v7, v2, :L7
  .line 240
    invoke-virtual { p4, v6, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v6
    invoke-static { v6, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 241
    invoke-static { p0, p1, p2, v6 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    move v6, v5
    move v7, v8
  :L7
    add-int/lit8 v5, v5, 1
    goto :L6
  :L8
    if-ge v6, v3, :L5
  .line 254
    invoke-virtual { p4, v6 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p4
    invoke-static { p4, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 241
    invoke-static { p0, p1, p2, p4 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    goto :L5
  :L9
  .line 257
    invoke-static { p0, p1, p2, p4 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    goto :L5
  :L10
    return-void
  :L11
  .line 36
    invoke-direct { p0, p1, p2 }, Lcom/king/logx/logger/DefaultLogger;->logTopBorder(ILjava/lang/String;)V
  .line 37
    invoke-direct { p0, p1, p2 }, Lcom/king/logx/logger/DefaultLogger;->logStackTrace(ILjava/lang/String;)V
  .line 183
    check-cast p3, Ljava/lang/CharSequence;
    invoke-static { p3 }, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;
    move-result-object p3
  .line 184
    invoke-interface { p3 }, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L12
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result p4
    if-eqz p4, :L17
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/String;
  .line 185
    invoke-static { p0, p4 }, Lcom/king/logx/logger/DefaultLogger;->access$shouldSplitChunks(Lcom/king/logx/logger/DefaultLogger;Ljava/lang/String;)Z
    move-result v3
    const-string/jumbo v5, "\u2502 "
    if-eqz v3, :L16
  .line 189
    invoke-virtual { p4 }, Ljava/lang/String;->length()I
    move-result v3
    move v6, v4
    move v7, v6
    move v8, v7
  :L13
    if-ge v6, v3, :L15
  .line 193
    invoke-virtual { p4, v6 }, Ljava/lang/String;->charAt(I)C
    move-result v9
  .line 194
    sget-object v10, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v10, v9 }, Lcom/king/logx/util/Utils$Companion;->utf8ByteSize(C)I
    move-result v9
    add-int/2addr v8, v9
    if-le v8, v2, :L14
  .line 198
    invoke-virtual { p4, v7, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v7
    invoke-static { v7, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
  .line 199
    invoke-static { p0, p1, p2, v7 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    move v7, v6
    move v8, v9
  :L14
    add-int/lit8 v6, v6, 1
    goto :L13
  :L15
    if-ge v7, v3, :L12
  .line 211
    invoke-virtual { p4, v7 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p4
    invoke-static { p4, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p4
  .line 199
    invoke-static { p0, p1, p2, p4 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    goto :L12
  :L16
  .line 39
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p4
  .line 214
    invoke-static { p0, p1, p2, p4 }, Lcom/king/logx/logger/DefaultLogger;->access$println(Lcom/king/logx/logger/DefaultLogger;ILjava/lang/String;Ljava/lang/String;)V
    goto :L12
  :L17
  .line 41
    invoke-direct { p0, p1, p2 }, Lcom/king/logx/logger/DefaultLogger;->logBottomBorder(ILjava/lang/String;)V
    return-void
.end method

.method protected println(ILjava/lang/String;Ljava/lang/String;)V
  .registers 5
    const-string v0, "message"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 175
    invoke-static { p1, p2, p3 }, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I
    return-void
.end method
