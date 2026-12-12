.class public Lcom/baidu/bbalbscesium/h$a;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/h;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "a"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/bbalbscesium/h$a$a;
  }
.end annotation

.field private final static g:Ljava/lang/String; = "dik"

.field private final static h:Ljava/lang/String; = "v270fk"

.field private final static i:Ljava/lang/String; = "cck"

.field private final static j:Ljava/lang/String; = "ek"

.field private final static k:Ljava/lang/String; = "ctk"

.field private final static l:Ljava/lang/String; = "vsk"

.field private final static m:I = 1

.field public final static n:[Ljava/lang/String;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:J

.field private e:Ljava/lang/String;

.field private f:I

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 3
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "V"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "O"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "0"
    aput-object v2, v0, v1
    sput-object v0, Lcom/baidu/bbalbscesium/h$a;->n:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
    iput v0, p0, Lcom/baidu/bbalbscesium/h$a;->f:I
    return-void
.end method

.method static synthetic a(Lcom/baidu/bbalbscesium/h$a;I)I
  .registers 2
    iput p1, p0, Lcom/baidu/bbalbscesium/h$a;->f:I
    return p1
.end method

.method static synthetic a(Lcom/baidu/bbalbscesium/h$a;J)J
  .registers 3
    iput-wide p1, p0, Lcom/baidu/bbalbscesium/h$a;->d:J
    return-wide p1
.end method

.method static synthetic a(Lcom/baidu/bbalbscesium/h$a;)Ljava/lang/String;
  .registers 1
    iget-object p0, p0, Lcom/baidu/bbalbscesium/h$a;->a:Ljava/lang/String;
    return-object p0
.end method

.method static synthetic a(Lcom/baidu/bbalbscesium/h$a;Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    iput-object p1, p0, Lcom/baidu/bbalbscesium/h$a;->a:Ljava/lang/String;
    return-object p1
.end method

.method static synthetic b(Lcom/baidu/bbalbscesium/h$a;)Ljava/lang/String;
  .registers 1
    iget-object p0, p0, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    return-object p0
.end method

.method static synthetic b(Lcom/baidu/bbalbscesium/h$a;Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    iput-object p1, p0, Lcom/baidu/bbalbscesium/h$a;->c:Ljava/lang/String;
    return-object p1
.end method

.method static synthetic c(Lcom/baidu/bbalbscesium/h$a;Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    iput-object p1, p0, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    return-object p1
.end method

.method static synthetic d(Lcom/baidu/bbalbscesium/h$a;Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    iput-object p1, p0, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    return-object p1
.end method

.method public a()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/h$a;->c:Ljava/lang/String;
    return-object v0
.end method

.method public b()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/h$a;->a:Ljava/lang/String;
    return-object v0
.end method

.method public c()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    return-object v0
.end method

.method public d()Ljava/lang/String;
  .registers 5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
    const-string v0, "0"
  :L0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->a:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string/jumbo v3, "|"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "V"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/baidu/bbalbscesium/h$a;->c:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
    iget-object v0, p0, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public e()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
    const/4 v1, 0
    if-eqz p1, :L4
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v3, Lcom/baidu/bbalbscesium/h$a;
    if-eq v3, v2, :L1
    goto :L4
  :L1
    check-cast p1, Lcom/baidu/bbalbscesium/h$a;
    iget v2, p0, Lcom/baidu/bbalbscesium/h$a;->f:I
    iget v3, p1, Lcom/baidu/bbalbscesium/h$a;->f:I
    if-ne v2, v3, :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->a:Ljava/lang/String;
    iget-object v3, p1, Lcom/baidu/bbalbscesium/h$a;->a:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    iget-object v3, p1, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->c:Ljava/lang/String;
    iget-object v3, p1, Lcom/baidu/bbalbscesium/h$a;->c:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    iget-object p1, p1, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    if-eq v2, p1, :L3
    if-eqz v2, :L2
    invoke-virtual { v2, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
    goto :L3
  :L2
    move v0, v1
  :L3
    return v0
  :L4
    return v1
.end method

.method public f()Ljava/lang/String;
  .catch Lorg/json/JSONException; { :L0 .. :L1 } :L14
  .catch Lorg/json/JSONException; { :L2 .. :L3 } :L14
  .catch Lorg/json/JSONException; { :L4 .. :L5 } :L14
  .catch Lorg/json/JSONException; { :L6 .. :L7 } :L14
  .catch Lorg/json/JSONException; { :L8 .. :L9 } :L14
  .catch Lorg/json/JSONException; { :L10 .. :L11 } :L14
  .catch Lorg/json/JSONException; { :L12 .. :L13 } :L14
  .registers 5
  :L0
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0 }, Lorg/json/JSONObject;-><init>()V
  :L1
    const-string v1, "dik"
  :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->a:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L3
    const-string v1, "v270fk"
  :L4
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L5
    const-string v1, "cck"
  :L6
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->c:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L7
    const-string v1, "vsk"
  :L8
    iget v2, p0, Lcom/baidu/bbalbscesium/h$a;->f:I
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
  :L9
    const-string v1, "ctk"
  :L10
    iget-wide v2, p0, Lcom/baidu/bbalbscesium/h$a;->d:J
    invoke-virtual { v0, v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
  :L11
    const-string v1, "ek"
  :L12
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    invoke-virtual { v0 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v0
  :L13
    return-object v0
  :L14
    move-exception v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
    const/4 v0, 0
    return-object v0
.end method

.method public g()Lcom/baidu/bbalbscesium/f;
  .registers 5
    new-instance v0, Lcom/baidu/bbalbscesium/f;
    invoke-direct { v0 }, Lcom/baidu/bbalbscesium/f;-><init>()V
    iget-object v1, p0, Lcom/baidu/bbalbscesium/h$a;->a:Ljava/lang/String;
    iput-object v1, v0, Lcom/baidu/bbalbscesium/f;->a:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    const-string v3, "V"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->c:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L0
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L1
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lcom/baidu/bbalbscesium/f;->b:Ljava/lang/String;
    return-object v0
.end method

.method public hashCode()I
  .registers 6
    iget-object v0, p0, Lcom/baidu/bbalbscesium/h$a;->a:Ljava/lang/String;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/h$a;->b:Ljava/lang/String;
    iget-object v2, p0, Lcom/baidu/bbalbscesium/h$a;->c:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/bbalbscesium/h$a;->e:Ljava/lang/String;
    iget v4, p0, Lcom/baidu/bbalbscesium/h$a;->f:I
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { v0, v1, v2, v3, v4 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I
    move-result v0
    return v0
.end method
