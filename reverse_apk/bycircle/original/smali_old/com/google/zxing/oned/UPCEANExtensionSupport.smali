.class final Lcom/google/zxing/oned/UPCEANExtensionSupport;
.super Ljava/lang/Object;
.source "UPCEANExtensionSupport.java"

.field private final static EXTENSION_START_PATTERN:[I

.field private final fiveSupport:Lcom/google/zxing/oned/UPCEANExtension5Support;

.field private final twoSupport:Lcom/google/zxing/oned/UPCEANExtension2Support;

.method static constructor <clinit>()V
  .registers 2
    const/4 v0, 1
    const/4 v1, 2
  .line 26
    filled-new-array { v0, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/UPCEANExtensionSupport;->EXTENSION_START_PATTERN:[I
    return-void
.end method

.method constructor <init>()V
  .registers 2
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    new-instance v0, Lcom/google/zxing/oned/UPCEANExtension2Support;
    invoke-direct { v0 }, Lcom/google/zxing/oned/UPCEANExtension2Support;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEANExtensionSupport;->twoSupport:Lcom/google/zxing/oned/UPCEANExtension2Support;
  .line 29
    new-instance v0, Lcom/google/zxing/oned/UPCEANExtension5Support;
    invoke-direct { v0 }, Lcom/google/zxing/oned/UPCEANExtension5Support;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEANExtensionSupport;->fiveSupport:Lcom/google/zxing/oned/UPCEANExtension5Support;
    return-void
.end method

.method decodeRow(ILcom/google/zxing/common/BitArray;I)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Lcom/google/zxing/ReaderException; { :L0 .. :L1 } :L2
  .registers 6
    const/4 v0, 0
  .line 32
    sget-object v1, Lcom/google/zxing/oned/UPCEANExtensionSupport;->EXTENSION_START_PATTERN:[I
    invoke-static { p2, p3, v0, v1 }, Lcom/google/zxing/oned/UPCEANReader;->findGuardPattern(Lcom/google/zxing/common/BitArray;IZ[I)[I
    move-result-object p3
  :L0
  .line 34
    iget-object v0, p0, Lcom/google/zxing/oned/UPCEANExtensionSupport;->fiveSupport:Lcom/google/zxing/oned/UPCEANExtension5Support;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/google/zxing/oned/UPCEANExtension5Support;->decodeRow(ILcom/google/zxing/common/BitArray;[I)Lcom/google/zxing/Result;
    move-result-object p1
  :L1
    return-object p1
  :L2
  .line 36
    iget-object v0, p0, Lcom/google/zxing/oned/UPCEANExtensionSupport;->twoSupport:Lcom/google/zxing/oned/UPCEANExtension2Support;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/google/zxing/oned/UPCEANExtension2Support;->decodeRow(ILcom/google/zxing/common/BitArray;[I)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method
