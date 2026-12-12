.class public interface abstract annotation Landroidx/room/ColumnInfo;
.super Ljava/lang/Object;
.implements Ljava/lang/annotation/Annotation;
.source "ColumnInfo.java"

.annotation system Ldalvik/annotation/AnnotationDefault;
  value = .subannotation Landroidx/room/ColumnInfo;
    collate = 1
    defaultValue = "[value-unspecified]"
    index = false
    name = "[field-name]"
    typeAffinity = 1
  .end subannotation
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/ColumnInfo$Collate;,
    Landroidx/room/ColumnInfo$SQLiteTypeAffinity;
  }
.end annotation
.annotation runtime Ljava/lang/annotation/Retention;
  value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation
.annotation runtime Ljava/lang/annotation/Target;
  value = {
    .enum Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;,
    .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
  }
.end annotation

.field public final static BINARY:I = 2

.field public final static BLOB:I = 5

.field public final static INHERIT_FIELD_NAME:Ljava/lang/String; = "[field-name]"

.field public final static INTEGER:I = 3

.field public final static LOCALIZED:I = 5

.field public final static NOCASE:I = 3

.field public final static REAL:I = 4

.field public final static RTRIM:I = 4

.field public final static TEXT:I = 2

.field public final static UNDEFINED:I = 1

.field public final static UNICODE:I = 6

.field public final static UNSPECIFIED:I = 1

.field public final static VALUE_UNSPECIFIED:Ljava/lang/String; = "[value-unspecified]"

.method public abstract collate()I
.end method

.method public abstract defaultValue()Ljava/lang/String;
.end method

.method public abstract index()Z
.end method

.method public abstract name()Ljava/lang/String;
.end method

.method public abstract typeAffinity()I
.end method
