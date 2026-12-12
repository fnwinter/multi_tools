.class public abstract enum Lcom/google/gson/FieldNamingPolicy;
.super Ljava/lang/Enum;
.implements Lcom/google/gson/FieldNamingStrategy;
.source "FieldNamingPolicy.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/gson/FieldNamingPolicy;",
    ">;",
    "Lcom/google/gson/FieldNamingStrategy;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/gson/FieldNamingPolicy;

.field public final static enum IDENTITY:Lcom/google/gson/FieldNamingPolicy;

.field public final static enum LOWER_CASE_WITH_DASHES:Lcom/google/gson/FieldNamingPolicy;

.field public final static enum LOWER_CASE_WITH_DOTS:Lcom/google/gson/FieldNamingPolicy;

.field public final static enum LOWER_CASE_WITH_UNDERSCORES:Lcom/google/gson/FieldNamingPolicy;

.field public final static enum UPPER_CAMEL_CASE:Lcom/google/gson/FieldNamingPolicy;

.field public final static enum UPPER_CAMEL_CASE_WITH_SPACES:Lcom/google/gson/FieldNamingPolicy;

.field public final static enum UPPER_CASE_WITH_UNDERSCORES:Lcom/google/gson/FieldNamingPolicy;

.method static constructor <clinit>()V
  .registers 15
  .line 34
    new-instance v0, Lcom/google/gson/FieldNamingPolicy$1;
    const-string v1, "IDENTITY"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/gson/FieldNamingPolicy$1;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/gson/FieldNamingPolicy;->IDENTITY:Lcom/google/gson/FieldNamingPolicy;
  .line 52
    new-instance v1, Lcom/google/gson/FieldNamingPolicy$2;
    const-string v3, "UPPER_CAMEL_CASE"
    const/4 v4, 1
    invoke-direct { v1, v3, v4 }, Lcom/google/gson/FieldNamingPolicy$2;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/google/gson/FieldNamingPolicy;->UPPER_CAMEL_CASE:Lcom/google/gson/FieldNamingPolicy;
  .line 72
    new-instance v3, Lcom/google/gson/FieldNamingPolicy$3;
    const-string v5, "UPPER_CAMEL_CASE_WITH_SPACES"
    const/4 v6, 2
    invoke-direct { v3, v5, v6 }, Lcom/google/gson/FieldNamingPolicy$3;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/google/gson/FieldNamingPolicy;->UPPER_CAMEL_CASE_WITH_SPACES:Lcom/google/gson/FieldNamingPolicy;
  .line 94
    new-instance v5, Lcom/google/gson/FieldNamingPolicy$4;
    const-string v7, "UPPER_CASE_WITH_UNDERSCORES"
    const/4 v8, 3
    invoke-direct { v5, v7, v8 }, Lcom/google/gson/FieldNamingPolicy$4;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/google/gson/FieldNamingPolicy;->UPPER_CASE_WITH_UNDERSCORES:Lcom/google/gson/FieldNamingPolicy;
  .line 114
    new-instance v7, Lcom/google/gson/FieldNamingPolicy$5;
    const-string v9, "LOWER_CASE_WITH_UNDERSCORES"
    const/4 v10, 4
    invoke-direct { v7, v9, v10 }, Lcom/google/gson/FieldNamingPolicy$5;-><init>(Ljava/lang/String;I)V
    sput-object v7, Lcom/google/gson/FieldNamingPolicy;->LOWER_CASE_WITH_UNDERSCORES:Lcom/google/gson/FieldNamingPolicy;
  .line 141
    new-instance v9, Lcom/google/gson/FieldNamingPolicy$6;
    const-string v11, "LOWER_CASE_WITH_DASHES"
    const/4 v12, 5
    invoke-direct { v9, v11, v12 }, Lcom/google/gson/FieldNamingPolicy$6;-><init>(Ljava/lang/String;I)V
    sput-object v9, Lcom/google/gson/FieldNamingPolicy;->LOWER_CASE_WITH_DASHES:Lcom/google/gson/FieldNamingPolicy;
  .line 168
    new-instance v11, Lcom/google/gson/FieldNamingPolicy$7;
    const-string v13, "LOWER_CASE_WITH_DOTS"
    const/4 v14, 6
    invoke-direct { v11, v13, v14 }, Lcom/google/gson/FieldNamingPolicy$7;-><init>(Ljava/lang/String;I)V
    sput-object v11, Lcom/google/gson/FieldNamingPolicy;->LOWER_CASE_WITH_DOTS:Lcom/google/gson/FieldNamingPolicy;
    const/4 v13, 7
  .line 31
    new-array v13, v13, [Lcom/google/gson/FieldNamingPolicy;
    aput-object v0, v13, v2
    aput-object v1, v13, v4
    aput-object v3, v13, v6
    aput-object v5, v13, v8
    aput-object v7, v13, v10
    aput-object v9, v13, v12
    aput-object v11, v13, v14
    sput-object v13, Lcom/google/gson/FieldNamingPolicy;->$VALUES:[Lcom/google/gson/FieldNamingPolicy;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 31
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/google/gson/FieldNamingPolicy$1;)V
  .registers 4
  .line 31
    invoke-direct { p0, p1, p2 }, Lcom/google/gson/FieldNamingPolicy;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method static separateCamelCase(Ljava/lang/String;C)Ljava/lang/String;
  .registers 7
  .line 180
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 181
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
  .line 182
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v3
  .line 183
    invoke-static { v3 }, Ljava/lang/Character;->isUpperCase(C)Z
    move-result v4
    if-eqz v4, :L1
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    if-eqz v4, :L1
  .line 184
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 186
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 188
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static upperCaseFirstLetter(Ljava/lang/String;)Ljava/lang/String;
  .registers 6
  .line 193
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L4
  .line 195
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v3
  .line 196
    invoke-static { v3 }, Ljava/lang/Character;->isLetter(C)Z
    move-result v4
    if-eqz v4, :L3
  .line 197
    invoke-static { v3 }, Ljava/lang/Character;->isUpperCase(C)Z
    move-result v0
    if-eqz v0, :L1
    return-object p0
  :L1
  .line 201
    invoke-static { v3 }, Ljava/lang/Character;->toUpperCase(C)C
    move-result v0
    const/4 v3, 1
    if-nez v2, :L2
  .line 204
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 206
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    add-int/2addr v2, v3
    invoke-virtual { p0, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
    add-int/lit8 v2, v2, 1
    goto :L0
  :L4
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/gson/FieldNamingPolicy;
  .registers 2
  .line 31
    const-class v0, Lcom/google/gson/FieldNamingPolicy;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/gson/FieldNamingPolicy;
    return-object p0
.end method

.method public static values()[Lcom/google/gson/FieldNamingPolicy;
  .registers 1
  .line 31
    sget-object v0, Lcom/google/gson/FieldNamingPolicy;->$VALUES:[Lcom/google/gson/FieldNamingPolicy;
    invoke-virtual { v0 }, [Lcom/google/gson/FieldNamingPolicy;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/gson/FieldNamingPolicy;
    return-object v0
.end method
