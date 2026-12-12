.class public Lcom/bumptech/glide/load/data/StreamLocalUriFetcher;
.super Lcom/bumptech/glide/load/data/LocalUriFetcher;
.source "StreamLocalUriFetcher.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/bumptech/glide/load/data/LocalUriFetcher<",
    "Ljava/io/InputStream;",
    ">;"
  }
.end annotation

.field private final static ID_CONTACTS_CONTACT:I = 3

.field private final static ID_CONTACTS_LOOKUP:I = 1

.field private final static ID_CONTACTS_PHOTO:I = 4

.field private final static ID_CONTACTS_THUMBNAIL:I = 2

.field private final static ID_LOOKUP_BY_PHONE:I = 5

.field private final static URI_MATCHER:Landroid/content/UriMatcher;

.method static constructor <clinit>()V
  .registers 4
  .line 34
    new-instance v0, Landroid/content/UriMatcher;
    const/4 v1, -1
    invoke-direct { v0, v1 }, Landroid/content/UriMatcher;-><init>(I)V
    sput-object v0, Lcom/bumptech/glide/load/data/StreamLocalUriFetcher;->URI_MATCHER:Landroid/content/UriMatcher;
  .line 35
    const-string v1, "com.android.contacts"
    const-string v2, "contacts/lookup/*/#"
    const/4 v3, 1
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
  .line 36
    const-string v2, "contacts/lookup/*"
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
  .line 37
    const-string v2, "contacts/#/photo"
    const/4 v3, 2
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
  .line 38
    const-string v2, "contacts/#"
    const/4 v3, 3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
  .line 39
    const-string v2, "contacts/#/display_photo"
    const/4 v3, 4
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
  .line 40
    const-string v2, "phone_lookup/*"
    const/4 v3, 5
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/ContentResolver;Landroid/net/Uri;)V
  .registers 3
  .line 44
    invoke-direct { p0, p1, p2 }, Lcom/bumptech/glide/load/data/LocalUriFetcher;-><init>(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    return-void
.end method

.method private loadResourceFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Ljava/io/InputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 5
  .line 59
    sget-object v0, Lcom/bumptech/glide/load/data/StreamLocalUriFetcher;->URI_MATCHER:Landroid/content/UriMatcher;
    invoke-virtual { v0, p1 }, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 3
    if-eq v0, v1, :L0
    const/4 v1, 5
    if-eq v0, v1, :L1
  .line 74
    invoke-virtual { p2, p1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p1
    return-object p1
  :L0
  .line 61
    invoke-direct { p0, p2, p1 }, Lcom/bumptech/glide/load/data/StreamLocalUriFetcher;->openContactPhotoInputStream(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p1
    return-object p1
  :L1
  .line 65
    invoke-static { p2, p1 }, Landroid/provider/ContactsContract$Contacts;->lookupContact(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/net/Uri;
    move-result-object p1
    if-eqz p1, :L2
  .line 69
    invoke-direct { p0, p2, p1 }, Lcom/bumptech/glide/load/data/StreamLocalUriFetcher;->openContactPhotoInputStream(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p1
    return-object p1
  :L2
  .line 67
    new-instance p1, Ljava/io/FileNotFoundException;
    const-string p2, "Contact cannot be found"
    invoke-direct { p1, p2 }, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private openContactPhotoInputStream(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/io/InputStream;
  .registers 4
    const/4 v0, 1
  .line 79
    invoke-static { p1, p2, v0 }, Landroid/provider/ContactsContract$Contacts;->openContactPhotoInputStream(Landroid/content/ContentResolver;Landroid/net/Uri;Z)Ljava/io/InputStream;
    move-result-object p1
    return-object p1
.end method

.method protected close(Ljava/io/InputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 85
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
    return-void
.end method

.method protected bridge synthetic close(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 13
    check-cast p1, Ljava/io/InputStream;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/data/StreamLocalUriFetcher;->close(Ljava/io/InputStream;)V
    return-void
.end method

.method public getDataClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "Ljava/io/InputStream;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 91
    const-class v0, Ljava/io/InputStream;
    return-object v0
.end method

.method protected loadResource(Landroid/net/Uri;Landroid/content/ContentResolver;)Ljava/io/InputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 5
  .line 50
    invoke-direct { p0, p1, p2 }, Lcom/bumptech/glide/load/data/StreamLocalUriFetcher;->loadResourceFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Ljava/io/InputStream;
    move-result-object p2
    if-eqz p2, :L0
    return-object p2
  :L0
  .line 52
    new-instance p2, Ljava/io/FileNotFoundException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "InputStream is null for "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method protected bridge synthetic loadResource(Landroid/net/Uri;Landroid/content/ContentResolver;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 3
  .line 13
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/load/data/StreamLocalUriFetcher;->loadResource(Landroid/net/Uri;Landroid/content/ContentResolver;)Ljava/io/InputStream;
    move-result-object p1
    return-object p1
.end method
