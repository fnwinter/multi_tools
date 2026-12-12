.class final Lcom/bumptech/glide/load/engine/CallbackException;
.super Ljava/lang/RuntimeException;
.source "CallbackException.java"

.field private final static serialVersionUID:J = -7530898992688511851L

.method constructor <init>(Ljava/lang/Throwable;)V
  .registers 3
  .line 13
    const-string v0, "Unexpected exception thrown by non-Glide code"
    invoke-direct { p0, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    return-void
.end method
