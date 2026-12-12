.class public final Landroidx/window/core/Version$Companion;
.super Ljava/lang/Object;
.source "Version.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/core/Version;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0080\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010\u000f\u001a\u0004\u0018\u00010\u00042\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u000eH\u0007R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006R\u0011\u0010\t\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0006R\u0011\u0010\u000b\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u0006R\u000e\u0010\r\u001a\u00020\u000eX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
  }
  d2 = {
    "Landroidx/window/core/Version$Companion;",
    "",
    "()V",
    "CURRENT",
    "Landroidx/window/core/Version;",
    "getCURRENT",
    "()Landroidx/window/core/Version;",
    "UNKNOWN",
    "getUNKNOWN",
    "VERSION_0_1",
    "getVERSION_0_1",
    "VERSION_1_0",
    "getVERSION_1_0",
    "VERSION_PATTERN_STRING",
    "",
    "parse",
    "versionString",
    "window_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 77
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Landroidx/window/core/Version$Companion;-><init>()V
    return-void
.end method

.method public final getCURRENT()Landroidx/window/core/Version;
  .registers 2
  .line 81
    invoke-static { }, Landroidx/window/core/Version;->access$getCURRENT$cp()Landroidx/window/core/Version;
    move-result-object v0
    return-object v0
.end method

.method public final getUNKNOWN()Landroidx/window/core/Version;
  .registers 2
  .line 78
    invoke-static { }, Landroidx/window/core/Version;->access$getUNKNOWN$cp()Landroidx/window/core/Version;
    move-result-object v0
    return-object v0
.end method

.method public final getVERSION_0_1()Landroidx/window/core/Version;
  .registers 2
  .line 79
    invoke-static { }, Landroidx/window/core/Version;->access$getVERSION_0_1$cp()Landroidx/window/core/Version;
    move-result-object v0
    return-object v0
.end method

.method public final getVERSION_1_0()Landroidx/window/core/Version;
  .registers 2
  .line 80
    invoke-static { }, Landroidx/window/core/Version;->access$getVERSION_1_0$cp()Landroidx/window/core/Version;
    move-result-object v0
    return-object v0
.end method

.method public final parse(Ljava/lang/String;)Landroidx/window/core/Version;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 10
    const/4 v0, 0
    if-eqz p1, :L13
  .line 93
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1 }, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
    goto/16 :L13
  :L0
  .line 96
    const-string v1, "(\\d+)(?:\\.(\\d+))(?:\\.(\\d+))(?:-(.+))?"
    invoke-static { v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
  .line 97
    invoke-virtual { p1 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v1
    if-nez v1, :L1
    return-object v0
  :L1
    const/4 v1, 1
  .line 100
    invoke-virtual { p1, v1 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :L2
    move-object v1, v0
    goto :L3
  :L2
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
  :L3
    if-nez v1, :L4
    return-object v0
  :L4
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    const/4 v1, 2
  .line 101
    invoke-virtual { p1, v1 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :L5
    move-object v1, v0
    goto :L6
  :L5
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
  :L6
    if-nez v1, :L7
    return-object v0
  :L7
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    const/4 v1, 3
  .line 102
    invoke-virtual { p1, v1 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :L8
    move-object v1, v0
    goto :L9
  :L8
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
  :L9
    if-nez v1, :L10
    return-object v0
  :L10
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    const/4 v0, 4
  .line 103
    invoke-virtual { p1, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L11
    invoke-virtual { p1, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object p1
    goto :L12
  :L11
    const-string p1, ""
  :L12
    move-object v6, p1
  .line 104
    new-instance v2, Landroidx/window/core/Version;
    const-string p1, "description"
    invoke-static { v6, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v7, 0
    invoke-direct/range { v2 .. v7 }, Landroidx/window/core/Version;-><init>(IIILjava/lang/String;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object v2
  :L13
    return-object v0
.end method
