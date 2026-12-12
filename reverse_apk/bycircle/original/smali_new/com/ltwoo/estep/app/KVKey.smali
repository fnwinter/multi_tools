.class public final Lcom/ltwoo/estep/app/KVKey;
.super Ljava/lang/Object;
.source "KVKey.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0008\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
  }
  d2 = {
    "Lcom/ltwoo/estep/app/KVKey;",
    "",
    "<init>",
    "()V",
    "TOKEN",
    "",
    "LOGIN_CODE",
    "SP_LANGUAGE",
    "SP_COUNTRY",
    "AVATAR",
    "ERROR_LOGIN",
    "LOGIN_ERROR_NUM",
    "LOGIN_ERROR_LAST_TIME",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field public final static AVATAR:Ljava/lang/String; = "avatar"

.field public final static ERROR_LOGIN:Ljava/lang/String; = "error_login"

.field public final static INSTANCE:Lcom/ltwoo/estep/app/KVKey;

.field public final static LOGIN_CODE:Ljava/lang/String; = "login_code"

.field public final static LOGIN_ERROR_LAST_TIME:Ljava/lang/String; = "login_error_last_time"

.field public final static LOGIN_ERROR_NUM:Ljava/lang/String; = "login_error_num"

.field public final static SP_COUNTRY:Ljava/lang/String; = "SP_COUNTRY"

.field public final static SP_LANGUAGE:Ljava/lang/String; = "SP_LANGUAGE"

.field public final static TOKEN:Ljava/lang/String; = "token"

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/app/KVKey;
    invoke-direct { v0 }, Lcom/ltwoo/estep/app/KVKey;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/app/KVKey;->INSTANCE:Lcom/ltwoo/estep/app/KVKey;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
