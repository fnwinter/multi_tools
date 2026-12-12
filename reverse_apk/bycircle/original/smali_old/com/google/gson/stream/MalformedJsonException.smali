.class public final Lcom/google/gson/stream/MalformedJsonException;
.super Ljava/io/IOException;
.source "MalformedJsonException.java"

.field private final static serialVersionUID:J = 1L

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 30
    invoke-direct { p0, p1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 34
    invoke-direct { p0, p1, p2 }, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
  .registers 2
  .line 38
    invoke-direct { p0, p1 }, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V
    return-void
.end method
