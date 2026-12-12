.class final Lcom/bumptech/glide/GlideBuilder$ManualOverrideHardwareBitmapMaxFdCount;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/GlideExperiments$Experiment;
.source "GlideBuilder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/GlideBuilder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "ManualOverrideHardwareBitmapMaxFdCount"
.end annotation

.field final fdCount:I

.method constructor <init>(I)V
  .registers 2
  .line 582
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 583
    iput p1, p0, Lcom/bumptech/glide/GlideBuilder$ManualOverrideHardwareBitmapMaxFdCount;->fdCount:I
    return-void
.end method
