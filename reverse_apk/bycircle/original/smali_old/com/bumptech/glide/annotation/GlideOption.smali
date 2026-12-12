.class public interface abstract annotation Lcom/bumptech/glide/annotation/GlideOption;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "GlideOption.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Lcom/bumptech/glide/annotation/GlideOption;
    memoizeStaticMethod = false
    override = 0
    skipStaticMethod = false
    staticMethodName = ""
  .end subannotation
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
    .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
  }
.end annotation

.field public final static OVERRIDE_EXTEND:I = 1

.field public final static OVERRIDE_NONE:I = 0

.field public final static OVERRIDE_REPLACE:I = 2

.method public abstract memoizeStaticMethod()Z
.end method

.method public abstract override()I
.end method

.method public abstract skipStaticMethod()Z
.end method

.method public abstract staticMethodName()Ljava/lang/String;
.end method
