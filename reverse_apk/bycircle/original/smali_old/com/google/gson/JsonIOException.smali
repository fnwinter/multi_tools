.class public final Lcom/google/gson/JsonIOException;
.super Lcom/google/gson/JsonParseException;
.source "JsonIOException.java"

.field private final static serialVersionUID:J = 1L

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 28
    invoke-direct { p0, p1 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 32
    invoke-direct { p0, p1, p2 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
  .registers 2
  .line 42
    invoke-direct { p0, p1 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/Throwable;)V
    return-void
.end method
