.class public final Lcom/bumptech/glide/Registry$NoImageHeaderParserException;
.super Lcom/bumptech/glide/Registry$MissingComponentException;
.source "Registry.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/Registry;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "NoImageHeaderParserException"
.end annotation

.method public constructor <init>()V
  .registers 2
  .line 664
    const-string v0, "Failed to find image header parser."
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/Registry$MissingComponentException;-><init>(Ljava/lang/String;)V
    return-void
.end method
