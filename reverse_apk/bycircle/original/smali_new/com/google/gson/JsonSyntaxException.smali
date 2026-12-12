.class public final Lcom/google/gson/JsonSyntaxException;
.super Lcom/google/gson/JsonParseException;
.source "JsonSyntaxException.java"

.field private final static serialVersionUID:J = 1L

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 29
    invoke-direct { p0, p1 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 33
    invoke-direct { p0, p1, p2 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
  .registers 2
  .line 43
    invoke-direct { p0, p1 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/Throwable;)V
    return-void
.end method
