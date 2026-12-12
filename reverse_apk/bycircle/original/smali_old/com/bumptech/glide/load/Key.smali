.class public interface abstract Lcom/bumptech/glide/load/Key;
.super Ljava/lang/Object;
.source "Key.java"

.field public final static CHARSET:Ljava/nio/charset/Charset;

.field public final static STRING_CHARSET_NAME:Ljava/lang/String; = "UTF-8"

.method static constructor <clinit>()V
  .registers 1
  .line 17
    const-string v0, "UTF-8"
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/Key;->CHARSET:Ljava/nio/charset/Charset;
    return-void
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract hashCode()I
.end method

.method public abstract updateDiskCacheKey(Ljava/security/MessageDigest;)V
.end method
