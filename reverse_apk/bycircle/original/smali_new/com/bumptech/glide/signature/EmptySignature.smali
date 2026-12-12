.class public final Lcom/bumptech/glide/signature/EmptySignature;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/Key;
.source "EmptySignature.java"

.field private final static EMPTY_KEY:Lcom/bumptech/glide/signature/EmptySignature;

.method static constructor <clinit>()V
  .registers 1
  .line 9
    new-instance v0, Lcom/bumptech/glide/signature/EmptySignature;
    invoke-direct { v0 }, Lcom/bumptech/glide/signature/EmptySignature;-><init>()V
    sput-object v0, Lcom/bumptech/glide/signature/EmptySignature;->EMPTY_KEY:Lcom/bumptech/glide/signature/EmptySignature;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static obtain()Lcom/bumptech/glide/signature/EmptySignature;
  .registers 1
  .line 13
    sget-object v0, Lcom/bumptech/glide/signature/EmptySignature;->EMPTY_KEY:Lcom/bumptech/glide/signature/EmptySignature;
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 22
    const-string v0, "EmptySignature"
    return-object v0
.end method

.method public updateDiskCacheKey(Ljava/security/MessageDigest;)V
  .registers 2
    return-void
.end method
