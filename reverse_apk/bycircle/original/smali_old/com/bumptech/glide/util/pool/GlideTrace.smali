.class public final Lcom/bumptech/glide/util/pool/GlideTrace;
.super Ljava/lang/Object;
.source "GlideTrace.java"

.field private final static MAX_LENGTH:I = 127

.field private final static TRACING_ENABLED:Z = false

.method private constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static beginSection(Ljava/lang/String;)V
  .registers 1
    return-void
.end method

.method public static beginSectionFormat(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 2
    return-void
.end method

.method public static beginSectionFormat(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
  .registers 3
    return-void
.end method

.method public static beginSectionFormat(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
  .registers 4
    return-void
.end method

.method public static endSection()V
  .registers 0
    return-void
.end method

.method private static truncateTag(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 19
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 127
    if-le v0, v1, :L0
    const/4 v0, 0
    const/16 v1, 126
  .line 20
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
  :L0
    return-object p0
.end method
