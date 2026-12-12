.class public interface abstract annotation Landroidx/room/Insert;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "Insert.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Landroidx/room/Insert;
    entity = Ljava/lang/Object;
    onConflict = 3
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

.method public abstract entity()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end method

.method public abstract onConflict()I
.end method
