.class final Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;
.super Ljava/lang/Object;
.source "ByteBufferUtil.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/util/ByteBufferUtil;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "SafeArray"
.end annotation

.field final data:[B

.field final limit:I

.field final offset:I

.method constructor <init>([BII)V
  .registers 4
  .line 171
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 172
    iput-object p1, p0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->data:[B
  .line 173
    iput p2, p0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->offset:I
  .line 174
    iput p3, p0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->limit:I
    return-void
.end method
