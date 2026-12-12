.class public abstract enum Lcom/google/gson/LongSerializationPolicy;
.super Ljava/lang/Enum;
.source "LongSerializationPolicy.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/gson/LongSerializationPolicy;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/gson/LongSerializationPolicy;

.field public final static enum DEFAULT:Lcom/google/gson/LongSerializationPolicy;

.field public final static enum STRING:Lcom/google/gson/LongSerializationPolicy;

.method static constructor <clinit>()V
  .registers 5
  .line 34
    new-instance v0, Lcom/google/gson/LongSerializationPolicy$1;
    const-string v1, "DEFAULT"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/gson/LongSerializationPolicy$1;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/gson/LongSerializationPolicy;->DEFAULT:Lcom/google/gson/LongSerializationPolicy;
  .line 50
    new-instance v1, Lcom/google/gson/LongSerializationPolicy$2;
    const-string v3, "STRING"
    const/4 v4, 1
    invoke-direct { v1, v3, v4 }, Lcom/google/gson/LongSerializationPolicy$2;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/gson/LongSerializationPolicy;->STRING:Lcom/google/gson/LongSerializationPolicy;
    const/4 v3, 2
  .line 26
    new-array v3, v3, [Lcom/google/gson/LongSerializationPolicy;
    aput-object v0, v3, v2
    aput-object v1, v3, v4
    sput-object v3, Lcom/google/gson/LongSerializationPolicy;->$VALUES:[Lcom/google/gson/LongSerializationPolicy;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 26
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/google/gson/LongSerializationPolicy$1;)V
  .registers 4
  .line 26
    invoke-direct { p0, p1, p2 }, Lcom/google/gson/LongSerializationPolicy;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/gson/LongSerializationPolicy;
  .registers 2
  .line 26
    const-class v0, Lcom/google/gson/LongSerializationPolicy;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/gson/LongSerializationPolicy;
    return-object p0
.end method

.method public static values()[Lcom/google/gson/LongSerializationPolicy;
  .registers 1
  .line 26
    sget-object v0, Lcom/google/gson/LongSerializationPolicy;->$VALUES:[Lcom/google/gson/LongSerializationPolicy;
    invoke-virtual { v0 }, [Lcom/google/gson/LongSerializationPolicy;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/gson/LongSerializationPolicy;
    return-object v0
.end method

.method public abstract serialize(Ljava/lang/Long;)Lcom/google/gson/JsonElement;
.end method
