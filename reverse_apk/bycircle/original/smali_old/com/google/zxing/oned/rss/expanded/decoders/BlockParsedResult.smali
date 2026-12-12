.class final Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
.super Ljava/lang/Object;
.source "BlockParsedResult.java"

.field private final decodedInformation:Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;

.field private final finished:Z

.method constructor <init>()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 0
  .line 39
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;-><init>(Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;Z)V
    return-void
.end method

.method constructor <init>(Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;Z)V
  .registers 3
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    iput-boolean p2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;->finished:Z
  .line 44
    iput-object p1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;->decodedInformation:Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    return-void
.end method

.method getDecodedInformation()Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
  .registers 2
  .line 48
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;->decodedInformation:Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    return-object v0
.end method

.method isFinished()Z
  .registers 2
  .line 52
    iget-boolean v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;->finished:Z
    return v0
.end method
