.class public interface abstract annotation Landroidx/resourceinspection/annotation/Attribute$IntMap;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "Attribute.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Landroidx/resourceinspection/annotation/Attribute$IntMap;
    mask = 0
  .end subannotation
.end annotation
.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/resourceinspection/annotation/Attribute;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9737
  name = "IntMap"
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
  }
.end annotation

.method public abstract mask()I
.end method

.method public abstract name()Ljava/lang/String;
.end method

.method public abstract value()I
.end method
