.class public final Lcom/google/gson/JsonArray;
.super Lcom/google/gson/JsonElement;
.implements Ljava/lang/Iterable;
.source "JsonArray.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/gson/JsonElement;",
    "Ljava/lang/Iterable<",
    "Lcom/google/gson/JsonElement;",
    ">;"
  }
.end annotation

.field private final elements:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/google/gson/JsonElement;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 47
    invoke-direct { p0 }, Lcom/google/gson/JsonElement;-><init>()V
  .line 48
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    return-void
.end method

.method public constructor <init>(I)V
  .registers 3
  .line 59
    invoke-direct { p0 }, Lcom/google/gson/JsonElement;-><init>()V
  .line 60
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0, p1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    return-void
.end method

.method private getAsSingleElement()Lcom/google/gson/JsonElement;
  .registers 5
  .line 236
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 238
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonElement;
    return-object v0
  :L0
  .line 240
    new-instance v1, Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Array must have size 1, but has size "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public add(Lcom/google/gson/JsonElement;)V
  .registers 3
    if-nez p1, :L0
  .line 127
    sget-object p1, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
  :L0
  .line 129
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public add(Ljava/lang/Boolean;)V
  .registers 4
  .line 87
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    if-nez p1, :L0
    sget-object p1, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
    goto :L1
  :L0
    new-instance v1, Lcom/google/gson/JsonPrimitive;
    invoke-direct { v1, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Boolean;)V
    move-object p1, v1
  :L1
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public add(Ljava/lang/Character;)V
  .registers 4
  .line 97
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    if-nez p1, :L0
    sget-object p1, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
    goto :L1
  :L0
    new-instance v1, Lcom/google/gson/JsonPrimitive;
    invoke-direct { v1, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Character;)V
    move-object p1, v1
  :L1
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public add(Ljava/lang/Number;)V
  .registers 4
  .line 107
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    if-nez p1, :L0
    sget-object p1, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
    goto :L1
  :L0
    new-instance v1, Lcom/google/gson/JsonPrimitive;
    invoke-direct { v1, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Number;)V
    move-object p1, v1
  :L1
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public add(Ljava/lang/String;)V
  .registers 4
  .line 117
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    if-nez p1, :L0
    sget-object p1, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
    goto :L1
  :L0
    new-instance v1, Lcom/google/gson/JsonPrimitive;
    invoke-direct { v1, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V
    move-object p1, v1
  :L1
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public addAll(Lcom/google/gson/JsonArray;)V
  .registers 3
  .line 138
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    iget-object p1, p1, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    return-void
.end method

.method public asList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/gson/JsonElement;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 416
    new-instance v0, Lcom/google/gson/internal/NonNullElementWrapperList;
    iget-object v1, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-direct { v0, v1 }, Lcom/google/gson/internal/NonNullElementWrapperList;-><init>(Ljava/util/ArrayList;)V
    return-object v0
.end method

.method public contains(Lcom/google/gson/JsonElement;)Z
  .registers 3
  .line 190
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public deepCopy()Lcom/google/gson/JsonArray;
  .registers 4
  .line 70
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
  .line 71
    new-instance v0, Lcom/google/gson/JsonArray;
    iget-object v1, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    invoke-direct { v0, v1 }, Lcom/google/gson/JsonArray;-><init>(I)V
  .line 72
    iget-object v1, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/gson/JsonElement;
  .line 73
    invoke-virtual { v2 }, Lcom/google/gson/JsonElement;->deepCopy()Lcom/google/gson/JsonElement;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V
    goto :L0
  :L1
    return-object v0
  :L2
  .line 77
    new-instance v0, Lcom/google/gson/JsonArray;
    invoke-direct { v0 }, Lcom/google/gson/JsonArray;-><init>()V
    return-object v0
.end method

.method public bridge synthetic deepCopy()Lcom/google/gson/JsonElement;
  .registers 2
  .line 42
    invoke-virtual { p0 }, Lcom/google/gson/JsonArray;->deepCopy()Lcom/google/gson/JsonArray;
    move-result-object v0
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 3
    if-eq p1, p0, :L1
  .line 425
    instance-of v0, p1, Lcom/google/gson/JsonArray;
    if-eqz v0, :L0
    check-cast p1, Lcom/google/gson/JsonArray;
    iget-object p1, p1, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public get(I)Lcom/google/gson/JsonElement;
  .registers 3
  .line 232
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/gson/JsonElement;
    return-object p1
.end method

.method public getAsBigDecimal()Ljava/math/BigDecimal;
  .registers 2
  .line 293
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsBigDecimal()Ljava/math/BigDecimal;
    move-result-object v0
    return-object v0
.end method

.method public getAsBigInteger()Ljava/math/BigInteger;
  .registers 2
  .line 307
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsBigInteger()Ljava/math/BigInteger;
    move-result-object v0
    return-object v0
.end method

.method public getAsBoolean()Z
  .registers 2
  .line 401
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsBoolean()Z
    move-result v0
    return v0
.end method

.method public getAsByte()B
  .registers 2
  .line 359
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsByte()B
    move-result v0
    return v0
.end method

.method public getAsCharacter()C
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 375
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsCharacter()C
    move-result v0
    return v0
.end method

.method public getAsDouble()D
  .registers 3
  .line 279
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsDouble()D
    move-result-wide v0
    return-wide v0
.end method

.method public getAsFloat()F
  .registers 2
  .line 320
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsFloat()F
    move-result v0
    return v0
.end method

.method public getAsInt()I
  .registers 2
  .line 346
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsInt()I
    move-result v0
    return v0
.end method

.method public getAsLong()J
  .registers 3
  .line 333
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsLong()J
    move-result-wide v0
    return-wide v0
.end method

.method public getAsNumber()Ljava/lang/Number;
  .registers 2
  .line 253
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    return-object v0
.end method

.method public getAsShort()S
  .registers 2
  .line 388
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsShort()S
    move-result v0
    return v0
.end method

.method public getAsString()Ljava/lang/String;
  .registers 2
  .line 266
    invoke-direct { p0 }, Lcom/google/gson/JsonArray;->getAsSingleElement()Lcom/google/gson/JsonElement;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public hashCode()I
  .registers 2
  .line 434
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->hashCode()I
    move-result v0
    return v0
.end method

.method public isEmpty()Z
  .registers 2
  .line 209
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Iterator<",
      "Lcom/google/gson/JsonElement;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 220
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
    return-object v0
.end method

.method public remove(I)Lcom/google/gson/JsonElement;
  .registers 3
  .line 179
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/gson/JsonElement;
    return-object p1
.end method

.method public remove(Lcom/google/gson/JsonElement;)Z
  .registers 3
  .line 164
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public set(ILcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;
  .registers 4
  .line 151
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    if-nez p2, :L0
    sget-object p2, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
  :L0
    invoke-virtual { v0, p1, p2 }, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/gson/JsonElement;
    return-object p1
.end method

.method public size()I
  .registers 2
  .line 199
    iget-object v0, p0, Lcom/google/gson/JsonArray;->elements:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    return v0
.end method
