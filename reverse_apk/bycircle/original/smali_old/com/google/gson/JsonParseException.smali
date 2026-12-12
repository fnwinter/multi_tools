.class public Lcom/google/gson/JsonParseException;
.super Ljava/lang/RuntimeException;
.source "JsonParseException.java"

.field final static serialVersionUID:J = -4086729973971783390L

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 42
    invoke-direct { p0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 52
    invoke-direct { p0, p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
  .registers 2
  .line 62
    invoke-direct { p0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    return-void
.end method
