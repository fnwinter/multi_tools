.class Lcom/google/gson/internal/UnsafeAllocator$2;
.super Lcom/google/gson/internal/UnsafeAllocator;
.source "UnsafeAllocator.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/gson/internal/UnsafeAllocator;->create()Lcom/google/gson/internal/UnsafeAllocator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$constructorId:I

.field final synthetic val$newInstance:Ljava/lang/reflect/Method;

.method constructor <init>(Ljava/lang/reflect/Method;I)V
  .registers 3
  .line 84
    iput-object p1, p0, Lcom/google/gson/internal/UnsafeAllocator$2;->val$newInstance:Ljava/lang/reflect/Method;
    iput p2, p0, Lcom/google/gson/internal/UnsafeAllocator$2;->val$constructorId:I
    invoke-direct { p0 }, Lcom/google/gson/internal/UnsafeAllocator;-><init>()V
    return-void
.end method

.method public newInstance(Ljava/lang/Class;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;)TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 4
  .line 88
    invoke-static { p1 }, Lcom/google/gson/internal/UnsafeAllocator;->access$000(Ljava/lang/Class;)V
  .line 89
    iget-object v0, p0, Lcom/google/gson/internal/UnsafeAllocator$2;->val$newInstance:Ljava/lang/reflect/Method;
    iget v1, p0, Lcom/google/gson/internal/UnsafeAllocator$2;->val$constructorId:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    filled-new-array { p1, v1 }, [Ljava/lang/Object;
    move-result-object p1
    const/4 v1, 0
    invoke-virtual { v0, v1, p1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method
