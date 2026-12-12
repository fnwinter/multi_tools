.class public interface abstract annotation Landroidx/room/ForeignKey;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "ForeignKey.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Landroidx/room/ForeignKey;
    deferred = false
    onDelete = 1
    onUpdate = 1
  .end subannotation
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/ForeignKey$Action;
  }
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
  }
.end annotation

.field public final static CASCADE:I = 5

.field public final static NO_ACTION:I = 1

.field public final static RESTRICT:I = 2

.field public final static SET_DEFAULT:I = 4

.field public final static SET_NULL:I = 3

.method public abstract childColumns()[Ljava/lang/String;
.end method

.method public abstract deferred()Z
.end method

.method public abstract entity()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end method

.method public abstract onDelete()I
.end method

.method public abstract onUpdate()I
.end method

.method public abstract parentColumns()[Ljava/lang/String;
.end method
