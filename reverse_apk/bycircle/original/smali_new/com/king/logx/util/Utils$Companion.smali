.class public final Lcom/king/logx/util/Utils$Companion;
.super Ljava/lang/Object;
.source "Utils.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/logx/util/Utils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0003\n\u0000\n\u0002\u0010\u000c\n\u0002\u0010\t\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008J\u0016\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0006J\u000e\u0010\u000e\u001a\u00020\u00062\u0006\u0010\u000f\u001a\u00020\u0004J\u000e\u0010\u0010\u001a\u00020\u00062\u0006\u0010\u0011\u001a\u00020\u0012J\n\u0010\u0013\u001a\u00020\u0004*\u00020\u0014J\n\u0010\u0013\u001a\u00020\u0015*\u00020\u0006R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/king/logx/util/Utils$Companion;",
    "",
    "()V",
    "MAX_TAG_LENGTH",
    "",
    "createStackElementTag",
    "",
    "element",
    "Ljava/lang/StackTraceElement;",
    "getCacheFileDir",
    "Ljava/io/File;",
    "context",
    "Landroid/content/Context;",
    "childDir",
    "getLogLevel",
    "priority",
    "getStackTraceString",
    "t",
    "",
    "utf8ByteSize",
    "",
    "",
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
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Lcom/king/logx/util/Utils$Companion;-><init>()V
    return-void
.end method

.method public final createStackElementTag(Ljava/lang/StackTraceElement;)Ljava/lang/String;
  .registers 5
    const-string v0, "element"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 53
    invoke-virtual { p1 }, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;
    move-result-object p1
    const-string v0, "element.className"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/16 v0, 46
    const/4 v1, 0
    const/4 v2, 2
    invoke-static { p1, v0, v1, v2, v1 }, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    const/16 v0, 36
    invoke-static { p1, v0, v1, v2, v1 }, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    move-result-object p1
  .line 54
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    return-object p1
.end method

.method public final getCacheFileDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "childDir"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 106
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    if-nez v0, :L0
    invoke-virtual { p1 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object p1
    const-string v0, "context.filesDir"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p2 }, Lkotlin/io/FilesKt;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    return-object p1
  :L0
    return-object v0
.end method

.method public final getLogLevel(I)Ljava/lang/String;
  .registers 2
    packed-switch p1, :L6
  .line 73
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 72
    const-string p1, "A"
    return-object p1
  :L1
  .line 71
    const-string p1, "E"
    return-object p1
  :L2
  .line 70
    const-string p1, "W"
    return-object p1
  :L3
  .line 69
    const-string p1, "I"
    return-object p1
  :L4
  .line 68
    const-string p1, "D"
    return-object p1
  :L5
  .line 67
    const-string p1, "V"
    return-object p1
  :L6
  .packed-switch 2
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method public final getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
  .registers 6
    const-string v0, "t"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    new-instance v0, Ljava/io/StringWriter;
    const/16 v1, 256
    invoke-direct { v0, v1 }, Ljava/io/StringWriter;-><init>(I)V
  .line 40
    new-instance v1, Ljava/io/PrintWriter;
    move-object v2, v0
    check-cast v2, Ljava/io/Writer;
    const/4 v3, 0
    invoke-direct { v1, v2, v3 }, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;Z)V
  .line 41
    invoke-virtual { p1, v1 }, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
  .line 42
    invoke-virtual { v1 }, Ljava/io/PrintWriter;->flush()V
  .line 43
    invoke-virtual { v0 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v0, "sw.toString()"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public final utf8ByteSize(C)I
  .registers 3
    const/16 v0, 128
    if-ltz p1, :L0
    if-ge p1, v0, :L0
    const/4 p1, 1
    return p1
  :L0
    if-gt v0, p1, :L1
    const/16 v0, 2048
    if-ge p1, v0, :L1
    const/4 p1, 2
    return p1
  :L1
    const/4 p1, 3
    return p1
.end method

.method public final utf8ByteSize(Ljava/lang/String;)J
  .registers 8
    const-string v0, "<this>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 96
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const-wide/16 v1, 0
    const/4 v3, 0
  :L0
    if-ge v3, v0, :L1
    invoke-virtual { p1, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v4
  .line 97
    invoke-virtual { p0, v4 }, Lcom/king/logx/util/Utils$Companion;->utf8ByteSize(C)I
    move-result v4
    int-to-long v4, v4
    add-long/2addr v1, v4
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
    return-wide v1
.end method
