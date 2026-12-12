.class public abstract Lcom/baidubce/internal/RestartableInputStream;
.super Ljava/io/InputStream;
.source "RestartableInputStream.java"

.method public constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Ljava/io/InputStream;-><init>()V
    return-void
.end method

.method public static wrap([B)Lcom/baidubce/internal/RestartableInputStream;
  .registers 2
  .line 25
    new-instance v0, Ljava/io/ByteArrayInputStream;
    invoke-direct { v0, p0 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
  .line 26
    array-length p0, p0
    invoke-virtual { v0, p0 }, Ljava/io/ByteArrayInputStream;->mark(I)V
  .line 27
    new-instance p0, Lcom/baidubce/internal/RestartableResettableInputStream;
    invoke-direct { p0, v0 }, Lcom/baidubce/internal/RestartableResettableInputStream;-><init>(Ljava/io/InputStream;)V
    return-object p0
.end method

.method public abstract restart()V
.end method
