.class public final Lcom/google/zxing/NotFoundException;
.super Lcom/google/zxing/ReaderException;
.source "NotFoundException.java"

.field private final static INSTANCE:Lcom/google/zxing/NotFoundException;

.method static constructor <clinit>()V
  .registers 2
  .line 27
    new-instance v0, Lcom/google/zxing/NotFoundException;
    invoke-direct { v0 }, Lcom/google/zxing/NotFoundException;-><init>()V
    sput-object v0, Lcom/google/zxing/NotFoundException;->INSTANCE:Lcom/google/zxing/NotFoundException;
  .line 29
    sget-object v1, Lcom/google/zxing/NotFoundException;->NO_TRACE:[Ljava/lang/StackTraceElement;
    invoke-virtual { v0, v1 }, Lcom/google/zxing/NotFoundException;->setStackTrace([Ljava/lang/StackTraceElement;)V
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Lcom/google/zxing/ReaderException;-><init>()V
    return-void
.end method

.method public static getNotFoundInstance()Lcom/google/zxing/NotFoundException;
  .registers 1
  .line 37
    sget-boolean v0, Lcom/google/zxing/NotFoundException;->isStackTrace:Z
    if-eqz v0, :L0
    new-instance v0, Lcom/google/zxing/NotFoundException;
    invoke-direct { v0 }, Lcom/google/zxing/NotFoundException;-><init>()V
    return-object v0
  :L0
    sget-object v0, Lcom/google/zxing/NotFoundException;->INSTANCE:Lcom/google/zxing/NotFoundException;
    return-object v0
.end method
