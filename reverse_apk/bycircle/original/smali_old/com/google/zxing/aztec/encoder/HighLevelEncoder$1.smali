.class Lcom/google/zxing/aztec/encoder/HighLevelEncoder$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "HighLevelEncoder.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->encode()Lcom/google/zxing/common/BitArray;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "Lcom/google/zxing/aztec/encoder/State;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/google/zxing/aztec/encoder/HighLevelEncoder;

.method constructor <init>(Lcom/google/zxing/aztec/encoder/HighLevelEncoder;)V
  .registers 2
  .line 210
    iput-object p1, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder$1;->this$0:Lcom/google/zxing/aztec/encoder/HighLevelEncoder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Lcom/google/zxing/aztec/encoder/State;Lcom/google/zxing/aztec/encoder/State;)I
  .registers 3
  .line 213
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/encoder/State;->getBitCount()I
    move-result p1
    invoke-virtual { p2 }, Lcom/google/zxing/aztec/encoder/State;->getBitCount()I
    move-result p2
    sub-int/2addr p1, p2
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
  .line 210
    check-cast p1, Lcom/google/zxing/aztec/encoder/State;
    check-cast p2, Lcom/google/zxing/aztec/encoder/State;
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder$1;->compare(Lcom/google/zxing/aztec/encoder/State;Lcom/google/zxing/aztec/encoder/State;)I
    move-result p1
    return p1
.end method
