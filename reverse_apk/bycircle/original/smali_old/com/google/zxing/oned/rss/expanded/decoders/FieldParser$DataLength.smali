.class final Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser$DataLength;
.super Ljava/lang/Object;
.source "FieldParser.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "DataLength"
.end annotation

.field final length:I

.field final variable:Z

.method private constructor <init>(ZI)V
  .registers 3
  .line 292
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 293
    iput-boolean p1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser$DataLength;->variable:Z
  .line 294
    iput p2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser$DataLength;->length:I
    return-void
.end method

.method static fixed(I)Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser$DataLength;
  .registers 3
  .line 298
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser$DataLength;
    const/4 v1, 0
    invoke-direct { v0, v1, p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser$DataLength;-><init>(ZI)V
    return-object v0
.end method

.method static variable(I)Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser$DataLength;
  .registers 3
  .line 302
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser$DataLength;
    const/4 v1, 1
    invoke-direct { v0, v1, p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser$DataLength;-><init>(ZI)V
    return-object v0
.end method
