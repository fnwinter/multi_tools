.class public interface abstract Lcom/google/gson/ReflectionAccessFilter;
.super Ljava/lang/Object;
.source "ReflectionAccessFilter.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/gson/ReflectionAccessFilter$FilterResult;
  }
.end annotation

.field public final static BLOCK_ALL_ANDROID:Lcom/google/gson/ReflectionAccessFilter;

.field public final static BLOCK_ALL_JAVA:Lcom/google/gson/ReflectionAccessFilter;

.field public final static BLOCK_ALL_PLATFORM:Lcom/google/gson/ReflectionAccessFilter;

.field public final static BLOCK_INACCESSIBLE_JAVA:Lcom/google/gson/ReflectionAccessFilter;

.method static constructor <clinit>()V
  .registers 1
  .line 112
    new-instance v0, Lcom/google/gson/ReflectionAccessFilter$1;
    invoke-direct { v0 }, Lcom/google/gson/ReflectionAccessFilter$1;-><init>()V
    sput-object v0, Lcom/google/gson/ReflectionAccessFilter;->BLOCK_INACCESSIBLE_JAVA:Lcom/google/gson/ReflectionAccessFilter;
  .line 143
    new-instance v0, Lcom/google/gson/ReflectionAccessFilter$2;
    invoke-direct { v0 }, Lcom/google/gson/ReflectionAccessFilter$2;-><init>()V
    sput-object v0, Lcom/google/gson/ReflectionAccessFilter;->BLOCK_ALL_JAVA:Lcom/google/gson/ReflectionAccessFilter;
  .line 174
    new-instance v0, Lcom/google/gson/ReflectionAccessFilter$3;
    invoke-direct { v0 }, Lcom/google/gson/ReflectionAccessFilter$3;-><init>()V
    sput-object v0, Lcom/google/gson/ReflectionAccessFilter;->BLOCK_ALL_ANDROID:Lcom/google/gson/ReflectionAccessFilter;
  .line 206
    new-instance v0, Lcom/google/gson/ReflectionAccessFilter$4;
    invoke-direct { v0 }, Lcom/google/gson/ReflectionAccessFilter$4;-><init>()V
    sput-object v0, Lcom/google/gson/ReflectionAccessFilter;->BLOCK_ALL_PLATFORM:Lcom/google/gson/ReflectionAccessFilter;
    return-void
.end method

.method public abstract check(Ljava/lang/Class;)Lcom/google/gson/ReflectionAccessFilter$FilterResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)",
      "Lcom/google/gson/ReflectionAccessFilter$FilterResult;"
    }
  .end annotation
.end method
