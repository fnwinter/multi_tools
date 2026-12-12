.class public final enum Lcom/google/errorprone/annotations/Modifier;
.super Ljava/lang/Enum;
.source "Modifier.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/errorprone/annotations/Modifier;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/errorprone/annotations/Modifier;

.field public final static enum ABSTRACT:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum DEFAULT:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum FINAL:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum NATIVE:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum PRIVATE:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum PROTECTED:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum PUBLIC:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum STATIC:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum STRICTFP:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum SYNCHRONIZED:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum TRANSIENT:Lcom/google/errorprone/annotations/Modifier;

.field public final static enum VOLATILE:Lcom/google/errorprone/annotations/Modifier;

.method private static synthetic $values()[Lcom/google/errorprone/annotations/Modifier;
  .registers 12
  .line 29
    sget-object v0, Lcom/google/errorprone/annotations/Modifier;->PUBLIC:Lcom/google/errorprone/annotations/Modifier;
    sget-object v1, Lcom/google/errorprone/annotations/Modifier;->PROTECTED:Lcom/google/errorprone/annotations/Modifier;
    sget-object v2, Lcom/google/errorprone/annotations/Modifier;->PRIVATE:Lcom/google/errorprone/annotations/Modifier;
    sget-object v3, Lcom/google/errorprone/annotations/Modifier;->ABSTRACT:Lcom/google/errorprone/annotations/Modifier;
    sget-object v4, Lcom/google/errorprone/annotations/Modifier;->DEFAULT:Lcom/google/errorprone/annotations/Modifier;
    sget-object v5, Lcom/google/errorprone/annotations/Modifier;->STATIC:Lcom/google/errorprone/annotations/Modifier;
    sget-object v6, Lcom/google/errorprone/annotations/Modifier;->FINAL:Lcom/google/errorprone/annotations/Modifier;
    sget-object v7, Lcom/google/errorprone/annotations/Modifier;->TRANSIENT:Lcom/google/errorprone/annotations/Modifier;
    sget-object v8, Lcom/google/errorprone/annotations/Modifier;->VOLATILE:Lcom/google/errorprone/annotations/Modifier;
    sget-object v9, Lcom/google/errorprone/annotations/Modifier;->SYNCHRONIZED:Lcom/google/errorprone/annotations/Modifier;
    sget-object v10, Lcom/google/errorprone/annotations/Modifier;->NATIVE:Lcom/google/errorprone/annotations/Modifier;
    sget-object v11, Lcom/google/errorprone/annotations/Modifier;->STRICTFP:Lcom/google/errorprone/annotations/Modifier;
    filled-new-array/range { v0 .. v11 }, [Lcom/google/errorprone/annotations/Modifier;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 30
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "PUBLIC"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->PUBLIC:Lcom/google/errorprone/annotations/Modifier;
  .line 31
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "PROTECTED"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->PROTECTED:Lcom/google/errorprone/annotations/Modifier;
  .line 32
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "PRIVATE"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->PRIVATE:Lcom/google/errorprone/annotations/Modifier;
  .line 33
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "ABSTRACT"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->ABSTRACT:Lcom/google/errorprone/annotations/Modifier;
  .line 34
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "DEFAULT"
    const/4 v2, 4
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->DEFAULT:Lcom/google/errorprone/annotations/Modifier;
  .line 35
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "STATIC"
    const/4 v2, 5
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->STATIC:Lcom/google/errorprone/annotations/Modifier;
  .line 36
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "FINAL"
    const/4 v2, 6
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->FINAL:Lcom/google/errorprone/annotations/Modifier;
  .line 37
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "TRANSIENT"
    const/4 v2, 7
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->TRANSIENT:Lcom/google/errorprone/annotations/Modifier;
  .line 38
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "VOLATILE"
    const/16 v2, 8
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->VOLATILE:Lcom/google/errorprone/annotations/Modifier;
  .line 39
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "SYNCHRONIZED"
    const/16 v2, 9
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->SYNCHRONIZED:Lcom/google/errorprone/annotations/Modifier;
  .line 40
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "NATIVE"
    const/16 v2, 10
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->NATIVE:Lcom/google/errorprone/annotations/Modifier;
  .line 41
    new-instance v0, Lcom/google/errorprone/annotations/Modifier;
    const-string v1, "STRICTFP"
    const/16 v2, 11
    invoke-direct { v0, v1, v2 }, Lcom/google/errorprone/annotations/Modifier;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->STRICTFP:Lcom/google/errorprone/annotations/Modifier;
  .line 29
    invoke-static { }, Lcom/google/errorprone/annotations/Modifier;->$values()[Lcom/google/errorprone/annotations/Modifier;
    move-result-object v0
    sput-object v0, Lcom/google/errorprone/annotations/Modifier;->$VALUES:[Lcom/google/errorprone/annotations/Modifier;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 29
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/errorprone/annotations/Modifier;
  .registers 2
  .line 29
    const-class v0, Lcom/google/errorprone/annotations/Modifier;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/errorprone/annotations/Modifier;
    return-object p0
.end method

.method public static values()[Lcom/google/errorprone/annotations/Modifier;
  .registers 1
  .line 29
    sget-object v0, Lcom/google/errorprone/annotations/Modifier;->$VALUES:[Lcom/google/errorprone/annotations/Modifier;
    invoke-virtual { v0 }, [Lcom/google/errorprone/annotations/Modifier;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/errorprone/annotations/Modifier;
    return-object v0
.end method
