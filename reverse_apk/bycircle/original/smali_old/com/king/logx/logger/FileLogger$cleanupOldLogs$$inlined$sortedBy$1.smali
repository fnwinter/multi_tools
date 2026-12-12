.class public final Lcom/king/logx/logger/FileLogger$cleanupOldLogs$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "Comparisons.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/king/logx/logger/FileLogger;->cleanupOldLogs()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Ljava/util/Comparator;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 FileLogger.kt\ncom/king/logx/logger/FileLogger\n*L\n1#1,328:1\n216#2:329\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
  }
  d2 = {
    "<anonymous>",
    "",
    "T",
    "a",
    "kotlin.jvm.PlatformType",
    "b",
    "compare",
    "(Ljava/lang/Object;Ljava/lang/Object;)I",
    "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2"
  }
  k = 3
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;TT;)I"
    }
  .end annotation
  .registers 5
  .line 102
    check-cast p1, Ljava/io/File;
  .line 329
    invoke-virtual { p1 }, Ljava/io/File;->lastModified()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
  .line 102
    check-cast p1, Ljava/lang/Comparable;
    check-cast p2, Ljava/io/File;
  .line 329
    invoke-virtual { p2 }, Ljava/io/File;->lastModified()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p2
  .line 102
    check-cast p2, Ljava/lang/Comparable;
    invoke-static { p1, p2 }, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I
    move-result p1
    return p1
.end method
