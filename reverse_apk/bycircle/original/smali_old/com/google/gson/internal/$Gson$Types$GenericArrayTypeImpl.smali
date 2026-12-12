.class final Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;
.super Ljava/lang/Object;
.implements Ljava/lang/reflect/GenericArrayType;
.implements Ljava/io/Serializable;
.source "$Gson$Types.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/$Gson$Types;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "GenericArrayTypeImpl"
.end annotation

.field private final static serialVersionUID:J

.field private final componentType:Ljava/lang/reflect/Type;

.method public constructor <init>(Ljava/lang/reflect/Type;)V
  .registers 2
  .line 593
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 594
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 595
    invoke-static { p1 }, Lcom/google/gson/internal/$Gson$Types;->canonicalize(Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
    move-result-object p1
    iput-object p1, p0, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;->componentType:Ljava/lang/reflect/Type;
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 3
  .line 605
    instance-of v0, p1, Ljava/lang/reflect/GenericArrayType;
    if-eqz v0, :L0
    check-cast p1, Ljava/lang/reflect/GenericArrayType;
    invoke-static { p0, p1 }, Lcom/google/gson/internal/$Gson$Types;->equals(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public getGenericComponentType()Ljava/lang/reflect/Type;
  .registers 2
  .line 600
    iget-object v0, p0, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;->componentType:Ljava/lang/reflect/Type;
    return-object v0
.end method

.method public hashCode()I
  .registers 2
  .line 610
    iget-object v0, p0, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;->componentType:Ljava/lang/reflect/Type;
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 615
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;->componentType:Ljava/lang/reflect/Type;
    invoke-static { v1 }, Lcom/google/gson/internal/$Gson$Types;->typeToString(Ljava/lang/reflect/Type;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "[]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
