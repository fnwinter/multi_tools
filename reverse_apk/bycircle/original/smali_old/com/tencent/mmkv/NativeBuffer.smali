.class public final Lcom/tencent/mmkv/NativeBuffer;
.super Ljava/lang/Object;
.source "NativeBuffer.java"

.field public pointer:J

.field public size:I

.method public constructor <init>(JI)V
  .registers 4
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    iput-wide p1, p0, Lcom/tencent/mmkv/NativeBuffer;->pointer:J
  .line 34
    iput p3, p0, Lcom/tencent/mmkv/NativeBuffer;->size:I
    return-void
.end method
