.class final enum Lcom/google/gson/FieldNamingPolicy$7;
.super Lcom/google/gson/FieldNamingPolicy;
.source "FieldNamingPolicy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/FieldNamingPolicy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16400
  name = null
.end annotation

.method constructor <init>(Ljava/lang/String;I)V
  .registers 4
    const/4 v0, 0
  .line 168
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/gson/FieldNamingPolicy;-><init>(Ljava/lang/String;ILcom/google/gson/FieldNamingPolicy$1;)V
    return-void
.end method

.method public translateName(Ljava/lang/reflect/Field;)Ljava/lang/String;
  .registers 3
  .line 171
    invoke-virtual { p1 }, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;
    move-result-object p1
    const/16 v0, 46
    invoke-static { p1, v0 }, Lcom/google/gson/FieldNamingPolicy$7;->separateCamelCase(Ljava/lang/String;C)Ljava/lang/String;
    move-result-object p1
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method
