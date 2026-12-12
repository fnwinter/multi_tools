.class public final Lcom/baidu/trace/f;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/f$b;,
    Lcom/baidu/trace/f$a;
  }
.end annotation

.field private static d:Ljava/lang/reflect/Method;

.field private static e:Ljava/lang/reflect/Method;

.field private static f:Ljava/lang/reflect/Method;

.field private static g:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end field

.field private static m:[C

.field private a:Landroid/content/Context;

.field private b:Landroid/telephony/TelephonyManager;

.field private c:Lcom/baidu/trace/f$a;

.field private h:Landroid/net/wifi/WifiManager;

.field private i:Lcom/baidu/trace/f$b;

.field private j:Ljava/lang/String;

.field private k:I

.field private l:Ljava/lang/String;

.method static bridge synthetic \u002d$$Nest$fgetj(Lcom/baidu/trace/f;)Ljava/lang/String;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/f;->j:Ljava/lang/String;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetk(Lcom/baidu/trace/f;)I
  .registers 1
    iget p0, p0, Lcom/baidu/trace/f;->k:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fputk(Lcom/baidu/trace/f;I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/f;->k:I
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$mc(Lcom/baidu/trace/f;)Z
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/f;->c()Z
    move-result p0
    return p0
.end method

.method static constructor <clinit>()V
  .registers 1
    const-string v0, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_."
    invoke-virtual { v0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/f;->m:[C
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/f;->a:Landroid/content/Context;
    iput-object v0, p0, Lcom/baidu/trace/f;->b:Landroid/telephony/TelephonyManager;
    new-instance v1, Lcom/baidu/trace/f$a;
    invoke-direct { v1, p0 }, Lcom/baidu/trace/f$a;-><init>(Lcom/baidu/trace/f;)V
    iput-object v1, p0, Lcom/baidu/trace/f;->c:Lcom/baidu/trace/f$a;
    iput-object v0, p0, Lcom/baidu/trace/f;->h:Landroid/net/wifi/WifiManager;
    iput-object v0, p0, Lcom/baidu/trace/f;->i:Lcom/baidu/trace/f$b;
    iput-object v0, p0, Lcom/baidu/trace/f;->j:Ljava/lang/String;
    const/4 v1, 0
    iput v1, p0, Lcom/baidu/trace/f;->k:I
    iput-object v0, p0, Lcom/baidu/trace/f;->l:Ljava/lang/String;
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/trace/f;->a:Landroid/content/Context;
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object p1
  :L0
    iget-object v0, p0, Lcom/baidu/trace/f;->a:Landroid/content/Context;
    const-string v1, "phone"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    iput-object v0, p0, Lcom/baidu/trace/f;->b:Landroid/telephony/TelephonyManager;
  :L1
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "&"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "&null"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/trace/f;->l:Ljava/lang/String;
    iget-object p1, p0, Lcom/baidu/trace/f;->a:Landroid/content/Context;
    const-string/jumbo v0, "wifi"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/net/wifi/WifiManager;
    iput-object p1, p0, Lcom/baidu/trace/f;->h:Landroid/net/wifi/WifiManager;
    return-void
.end method

.method private a(Landroid/telephony/CellInfo;)Lcom/baidu/trace/f$a;
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L6
  .catch Ljava/lang/Exception; { :L10 .. :L12 } :L33
  .catchall { :L13 .. :L14 } :L14
  .catch Ljava/lang/Exception; { :L14 .. :L15 } :L33
  .catchall { :L16 .. :L17 } :L17
  .catch Ljava/lang/Exception; { :L17 .. :L19 } :L33
  .catchall { :L20 .. :L21 } :L22
  .catch Ljava/lang/Exception; { :L23 .. :L25 } :L33
  .catchall { :L26 .. :L27 } :L27
  .catch Ljava/lang/Exception; { :L27 .. :L28 } :L33
  .catchall { :L29 .. :L30 } :L30
  .catch Ljava/lang/Exception; { :L30 .. :L33 } :L33
  .catch Ljava/lang/Error; { :L33 .. :L34 } :L35
  .registers 15
    new-instance v1, Lcom/baidu/trace/f$a;
    invoke-direct { v1, p0 }, Lcom/baidu/trace/f$a;-><init>(Lcom/baidu/trace/f;)V
    instance-of v0, p1, Landroid/telephony/CellInfoGsm;
    const/4 v2, 1
    const/16 v3, 103
    if-eqz v0, :L0
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoGsm;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityGsm;->getMcc()I
    move-result v5
    invoke-static { v5 }, Lcom/baidu/trace/f;->b(I)I
    move-result v5
    iput v5, v1, Lcom/baidu/trace/f$a;->c:I
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityGsm;->getMnc()I
    move-result v5
    invoke-static { v5 }, Lcom/baidu/trace/f;->b(I)I
    move-result v5
    iput v5, v1, Lcom/baidu/trace/f$a;->d:I
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityGsm;->getLac()I
    move-result v5
    invoke-static { v5 }, Lcom/baidu/trace/f;->b(I)I
    move-result v5
    iput v5, v1, Lcom/baidu/trace/f$a;->a:I
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityGsm;->getCid()I
    move-result v4
    invoke-static { v4 }, Lcom/baidu/trace/f;->b(I)I
    move-result v4
    int-to-long v4, v4
    iput-wide v4, v1, Lcom/baidu/trace/f$a;->b:J
    iput-char v3, v1, Lcom/baidu/trace/f$a;->f:C
    invoke-virtual { v0 }, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthGsm;->getAsuLevel()I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/f$a;->e:I
    const/4 v0, 2
    iput v0, v1, Lcom/baidu/trace/f$a;->h:I
    goto/16 :L9
  :L0
    instance-of v0, p1, Landroid/telephony/CellInfoCdma;
    const/4 v4, 0
    const/4 v5, 3
    if-eqz v0, :L7
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoCdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getLatitude()I
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getLongitude()I
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getSystemId()I
    move-result v7
    invoke-static { v7 }, Lcom/baidu/trace/f;->b(I)I
    move-result v7
    iput v7, v1, Lcom/baidu/trace/f$a;->d:I
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getNetworkId()I
    move-result v7
    invoke-static { v7 }, Lcom/baidu/trace/f;->b(I)I
    move-result v7
    iput v7, v1, Lcom/baidu/trace/f$a;->a:I
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getBasestationId()I
    move-result v6
    invoke-static { v6 }, Lcom/baidu/trace/f;->b(I)I
    move-result v6
    int-to-long v6, v6
    iput-wide v6, v1, Lcom/baidu/trace/f$a;->b:J
    const/16 v6, 99
    iput-char v6, v1, Lcom/baidu/trace/f$a;->f:C
    invoke-virtual { v0 }, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthCdma;->getCdmaDbm()I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/f$a;->e:I
    iput v2, v1, Lcom/baidu/trace/f$a;->h:I
    iget-object v0, p0, Lcom/baidu/trace/f;->c:Lcom/baidu/trace/f$a;
    if-eqz v0, :L2
    iget v0, v0, Lcom/baidu/trace/f$a;->c:I
    if-lez v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/f;->c:Lcom/baidu/trace/f$a;
    iget v0, v0, Lcom/baidu/trace/f$a;->c:I
  :L1
    iput v0, v1, Lcom/baidu/trace/f$a;->c:I
    goto :L9
  :L2
    const/4 v0, -1
  :L3
    iget-object v6, p0, Lcom/baidu/trace/f;->b:Landroid/telephony/TelephonyManager;
    invoke-virtual { v6 }, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;
    move-result-object v6
    if-eqz v6, :L6
    invoke-virtual { v6 }, Ljava/lang/String;->length()I
    move-result v7
    if-lez v7, :L6
    invoke-virtual { v6 }, Ljava/lang/String;->length()I
    move-result v7
    if-lt v7, v5, :L6
    invoke-virtual { v6, v4, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
  :L4
    if-gez v4, :L5
    goto :L6
  :L5
    move v0, v4
  :L6
    if-lez v0, :L9
    goto :L1
  :L7
    instance-of v0, p1, Landroid/telephony/CellInfoLte;
    if-eqz v0, :L8
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoLte;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityLte;->getMcc()I
    move-result v6
    invoke-static { v6 }, Lcom/baidu/trace/f;->b(I)I
    move-result v6
    iput v6, v1, Lcom/baidu/trace/f$a;->c:I
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityLte;->getMnc()I
    move-result v6
    invoke-static { v6 }, Lcom/baidu/trace/f;->b(I)I
    move-result v6
    iput v6, v1, Lcom/baidu/trace/f$a;->d:I
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityLte;->getTac()I
    move-result v6
    invoke-static { v6 }, Lcom/baidu/trace/f;->b(I)I
    move-result v6
    iput v6, v1, Lcom/baidu/trace/f$a;->a:I
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityLte;->getCi()I
    move-result v4
    invoke-static { v4 }, Lcom/baidu/trace/f;->b(I)I
    move-result v4
    int-to-long v6, v4
    iput-wide v6, v1, Lcom/baidu/trace/f$a;->b:J
    iput-char v3, v1, Lcom/baidu/trace/f$a;->f:C
    invoke-virtual { v0 }, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthLte;->getAsuLevel()I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/f$a;->e:I
    iput v5, v1, Lcom/baidu/trace/f$a;->h:I
    goto :L9
  :L8
    move v2, v4
  :L9
    if-nez v2, :L33
  :L10
    instance-of v0, p1, Landroid/telephony/CellInfoWcdma;
    if-eqz v0, :L11
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoWcdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityWcdma;->getMcc()I
    move-result v2
    invoke-static { v2 }, Lcom/baidu/trace/f;->b(I)I
    move-result v2
    iput v2, v1, Lcom/baidu/trace/f$a;->c:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityWcdma;->getMnc()I
    move-result v2
    invoke-static { v2 }, Lcom/baidu/trace/f;->b(I)I
    move-result v2
    iput v2, v1, Lcom/baidu/trace/f$a;->d:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityWcdma;->getLac()I
    move-result v2
    invoke-static { v2 }, Lcom/baidu/trace/f;->b(I)I
    move-result v2
    iput v2, v1, Lcom/baidu/trace/f$a;->a:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityWcdma;->getCid()I
    move-result v0
    invoke-static { v0 }, Lcom/baidu/trace/f;->b(I)I
    move-result v0
    int-to-long v4, v0
    iput-wide v4, v1, Lcom/baidu/trace/f$a;->b:J
    iput-char v3, v1, Lcom/baidu/trace/f$a;->f:C
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoWcdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthWcdma;->getAsuLevel()I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/f$a;->e:I
    const/4 v0, 4
    iput v0, v1, Lcom/baidu/trace/f$a;->h:I
    goto/16 :L33
  :L11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 29
    if-lt v0, v2, :L33
    instance-of v0, p1, Landroid/telephony/CellInfoTdscdma;
    const/16 v2, 28
    if-eqz v0, :L18
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoTdscdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoTdscdma;->getCellIdentity()Landroid/telephony/CellIdentityTdscdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getMccString()Ljava/lang/String;
    move-result-object v4
  :L12
    if-eqz v4, :L14
  :L13
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getMccString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    iput v4, v1, Lcom/baidu/trace/f$a;->c:I
  :L14
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getMncString()Ljava/lang/String;
    move-result-object v4
  :L15
    if-eqz v4, :L17
  :L16
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getMncString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    iput v4, v1, Lcom/baidu/trace/f$a;->d:I
  :L17
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getLac()I
    move-result v4
    invoke-static { v4 }, Lcom/baidu/trace/f;->b(I)I
    move-result v4
    iput v4, v1, Lcom/baidu/trace/f$a;->a:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getCid()I
    move-result v0
    invoke-static { v0 }, Lcom/baidu/trace/f;->b(I)I
    move-result v0
    int-to-long v4, v0
    iput-wide v4, v1, Lcom/baidu/trace/f$a;->b:J
    iput-char v3, v1, Lcom/baidu/trace/f$a;->f:C
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoTdscdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoTdscdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthTdscdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthTdscdma;->getAsuLevel()I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/f$a;->e:I
    const/4 v0, 5
    iput v0, v1, Lcom/baidu/trace/f$a;->h:I
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    if-lt v0, v2, :L33
    invoke-virtual { p1 }, Landroid/telephony/CellInfo;->getCellConnectionStatus()I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/f$a;->g:I
    goto/16 :L33
  :L18
    instance-of v0, p1, Landroid/telephony/CellInfoNr;
  :L19
    if-eqz v0, :L33
  :L20
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoNr;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoNr;->getCellIdentity()Landroid/telephony/CellIdentity;
    move-result-object v0
    check-cast v0, Landroid/telephony/CellIdentityNr;
  :L21
    goto :L24
  :L22
    move-exception v0
  :L23
    invoke-virtual { v0 }, Ljava/lang/Throwable;->printStackTrace()V
    const/4 v0, 0
  :L24
    if-eqz v0, :L33
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getMccString()Ljava/lang/String;
    move-result-object v4
  :L25
    if-eqz v4, :L27
  :L26
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getMccString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    iput v4, v1, Lcom/baidu/trace/f$a;->c:I
  :L27
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getMncString()Ljava/lang/String;
    move-result-object v4
  :L28
    if-eqz v4, :L30
  :L29
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getMncString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    iput v4, v1, Lcom/baidu/trace/f$a;->d:I
  :L30
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getTac()I
    move-result v4
    invoke-static { v4 }, Lcom/baidu/trace/f;->b(I)I
    move-result v4
    iput v4, v1, Lcom/baidu/trace/f$a;->a:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getNci()J
    move-result-wide v4
    const-wide v6, 9223372036854775807L
    cmp-long v4, v4, v6
    if-eqz v4, :L31
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getNci()J
    move-result-wide v4
    iput-wide v4, v1, Lcom/baidu/trace/f$a;->b:J
  :L31
    iput-char v3, v1, Lcom/baidu/trace/f$a;->f:C
    const/4 v0, 6
    iput v0, v1, Lcom/baidu/trace/f$a;->h:I
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    if-lt v0, v2, :L32
    invoke-virtual { p1 }, Landroid/telephony/CellInfo;->getCellConnectionStatus()I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/f$a;->g:I
  :L32
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoNr;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoNr;->getCellSignalStrength()Landroid/telephony/CellSignalStrength;
    move-result-object v0
    check-cast v0, Landroid/telephony/CellSignalStrengthNr;
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getAsuLevel()I
    move-result v2
    iput v2, v1, Lcom/baidu/trace/f$a;->e:I
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;
    const-string v3, "%d|%d|%d|%d|%d|%d|%d|%d"
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getCsiRsrp()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getCsiRsrq()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getCsiSinr()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getDbm()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v8
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getLevel()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getSsRsrp()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v10
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getSsRsrq()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v11
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getSsSinr()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v12
    filled-new-array/range { v5 .. v12 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { v2, v3, v0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, v1, Lcom/baidu/trace/f$a;->i:Ljava/lang/String;
  :L33
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtimeNanos()J
    invoke-virtual { p1 }, Landroid/telephony/CellInfo;->getTimeStamp()J
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
  :L34
    goto :L36
  :L35
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
  :L36
    return-object v1
.end method

.method private a(I)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L27
  .catch Ljava/lang/Exception; { :L5 .. :L12 } :L12
  .catch Ljava/lang/Exception; { :L12 .. :L14 } :L27
  .catch Ljava/lang/Exception; { :L15 .. :L16 } :L17
  .catch Ljava/lang/Exception; { :L17 .. :L19 } :L27
  .catch Ljava/lang/Exception; { :L20 .. :L22 } :L23
  .catch Ljava/lang/Exception; { :L22 .. :L26 } :L27
  .catch Ljava/lang/Exception; { :L29 .. :L32 } :L34
  .catch Ljava/lang/Exception; { :L32 .. :L33 } :L35
  .registers 10
    const/4 p1, 0
  :L0
    invoke-direct { p0 }, Lcom/baidu/trace/f;->b()Lcom/baidu/trace/f$a;
    move-result-object v0
    if-eqz v0, :L2
    invoke-virtual { v0 }, Lcom/baidu/trace/f$a;->a()Z
    move-result v1
    if-nez v1, :L1
    goto :L2
  :L1
    iput-object v0, p0, Lcom/baidu/trace/f;->c:Lcom/baidu/trace/f$a;
    goto/16 :L23
  :L2
    iget-object v0, p0, Lcom/baidu/trace/f;->b:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getCellLocation()Landroid/telephony/CellLocation;
    move-result-object v0
    if-eqz v0, :L23
    iget-object v1, p0, Lcom/baidu/trace/f;->b:Landroid/telephony/TelephonyManager;
    if-nez v1, :L3
    goto/16 :L23
  :L3
    new-instance v1, Lcom/baidu/trace/f$a;
    invoke-direct { v1, p0 }, Lcom/baidu/trace/f$a;-><init>(Lcom/baidu/trace/f;)V
    iget-object v2, p0, Lcom/baidu/trace/f;->b:Landroid/telephony/TelephonyManager;
    invoke-virtual { v2 }, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    if-eqz v2, :L12
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v4
  :L4
    if-lez v4, :L12
  :L5
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v4
    const/4 v5, 3
    if-lt v4, v5, :L7
    invoke-virtual { v2, v3, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    if-gez v4, :L6
    iget-object v4, p0, Lcom/baidu/trace/f;->c:Lcom/baidu/trace/f$a;
    iget v4, v4, Lcom/baidu/trace/f$a;->c:I
  :L6
    iput v4, v1, Lcom/baidu/trace/f$a;->c:I
  :L7
    invoke-virtual { v2, v5 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L9
    invoke-virtual { v2 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v4
    move v5, v3
  :L8
    array-length v6, v4
    if-ge v5, v6, :L10
    aget-char v6, v4, v5
    invoke-static { v6 }, Ljava/lang/Character;->isDigit(C)Z
    move-result v6
    if-eqz v6, :L10
    add-int/lit8 v5, v5, 1
    goto :L8
  :L9
    move v5, v3
  :L10
    invoke-virtual { v2, v3, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    if-gez v2, :L11
    iget-object v2, p0, Lcom/baidu/trace/f;->c:Lcom/baidu/trace/f$a;
    iget v2, v2, Lcom/baidu/trace/f$a;->d:I
  :L11
    iput v2, v1, Lcom/baidu/trace/f$a;->d:I
  :L12
    instance-of v2, v0, Landroid/telephony/gsm/GsmCellLocation;
    if-eqz v2, :L13
    move-object v2, v0
    check-cast v2, Landroid/telephony/gsm/GsmCellLocation;
    invoke-virtual { v2 }, Landroid/telephony/gsm/GsmCellLocation;->getLac()I
    move-result v2
    iput v2, v1, Lcom/baidu/trace/f$a;->a:I
    check-cast v0, Landroid/telephony/gsm/GsmCellLocation;
    invoke-virtual { v0 }, Landroid/telephony/gsm/GsmCellLocation;->getCid()I
    move-result v0
    int-to-long v2, v0
    iput-wide v2, v1, Lcom/baidu/trace/f$a;->b:J
    const/16 v0, 103
    iput-char v0, v1, Lcom/baidu/trace/f$a;->f:C
    goto/16 :L22
  :L13
    instance-of v2, v0, Landroid/telephony/cdma/CdmaCellLocation;
    if-eqz v2, :L22
    const/16 v2, 119
    iput-char v2, v1, Lcom/baidu/trace/f$a;->f:C
    sget-object v2, Lcom/baidu/trace/f;->g:Ljava/lang/Class;
  :L14
    if-nez v2, :L18
  :L15
    const-string v2, "android.telephony.cdma.CdmaCellLocation"
    invoke-static { v2 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v2
    sput-object v2, Lcom/baidu/trace/f;->g:Ljava/lang/Class;
    const-string v4, "getBaseStationId"
    new-array v5, v3, [Ljava/lang/Class;
    invoke-virtual { v2, v4, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    sput-object v2, Lcom/baidu/trace/f;->d:Ljava/lang/reflect/Method;
    sget-object v2, Lcom/baidu/trace/f;->g:Ljava/lang/Class;
    const-string v4, "getNetworkId"
    new-array v5, v3, [Ljava/lang/Class;
    invoke-virtual { v2, v4, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    sput-object v2, Lcom/baidu/trace/f;->e:Ljava/lang/reflect/Method;
    sget-object v2, Lcom/baidu/trace/f;->g:Ljava/lang/Class;
    const-string v4, "getSystemId"
    new-array v5, v3, [Ljava/lang/Class;
    invoke-virtual { v2, v4, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    sput-object v2, Lcom/baidu/trace/f;->f:Ljava/lang/reflect/Method;
  :L16
    goto :L18
  :L17
    sput-object p1, Lcom/baidu/trace/f;->g:Ljava/lang/Class;
    goto :L23
  :L18
    sget-object v2, Lcom/baidu/trace/f;->g:Ljava/lang/Class;
    if-eqz v2, :L22
    invoke-virtual { v2, v0 }, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z
    move-result v2
  :L19
    if-eqz v2, :L22
  :L20
    sget-object v2, Lcom/baidu/trace/f;->f:Ljava/lang/reflect/Method;
    new-array v4, v3, [Ljava/lang/Object;
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    if-gez v2, :L21
    iget-object v2, p0, Lcom/baidu/trace/f;->c:Lcom/baidu/trace/f$a;
    iget v2, v2, Lcom/baidu/trace/f$a;->d:I
  :L21
    iput v2, v1, Lcom/baidu/trace/f$a;->d:I
    sget-object v2, Lcom/baidu/trace/f;->d:Ljava/lang/reflect/Method;
    new-array v4, v3, [Ljava/lang/Object;
    invoke-virtual { v2, v0, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    int-to-long v4, v2
    iput-wide v4, v1, Lcom/baidu/trace/f$a;->b:J
    sget-object v2, Lcom/baidu/trace/f;->e:Ljava/lang/reflect/Method;
    new-array v3, v3, [Ljava/lang/Object;
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/f$a;->a:I
  :L22
    invoke-virtual { v1 }, Lcom/baidu/trace/f$a;->a()Z
    move-result v0
    if-eqz v0, :L23
    iput-object v1, p0, Lcom/baidu/trace/f;->c:Lcom/baidu/trace/f$a;
  :L23
    iget-object v0, p0, Lcom/baidu/trace/f;->c:Lcom/baidu/trace/f$a;
    invoke-virtual { v0 }, Lcom/baidu/trace/f$a;->a()Z
    move-result v1
    if-nez v1, :L24
    goto :L27
  :L24
    new-instance v1, Ljava/lang/StringBuffer;
    const/16 v2, 128
    invoke-direct { v1, v2 }, Ljava/lang/StringBuffer;-><init>(I)V
    iget-char v2, v0, Lcom/baidu/trace/f$a;->f:C
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    const-string v2, "h"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget v2, v0, Lcom/baidu/trace/f$a;->c:I
    const/16 v3, 460
    if-eq v2, v3, :L25
    iget v2, v0, Lcom/baidu/trace/f$a;->c:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
  :L25
    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;
    const-string v3, "h%xh%xh%x"
    iget v4, v0, Lcom/baidu/trace/f$a;->d:I
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    iget v5, v0, Lcom/baidu/trace/f$a;->a:I
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    iget-wide v6, v0, Lcom/baidu/trace/f$a;->b:J
    invoke-static { v6, v7 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    filled-new-array { v4, v5, v0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { v2, v3, v0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
  :L26
    goto :L28
  :L27
    move-object v0, p1
  :L28
    const-string v1, "Z"
    if-nez v0, :L29
    move-object v0, v1
  :L29
    iget-object v2, p0, Lcom/baidu/trace/f;->i:Lcom/baidu/trace/f$b;
    if-eqz v2, :L30
    invoke-static { v2 }, Lcom/baidu/trace/f$b;->\u002d$$Nest$mc(Lcom/baidu/trace/f$b;)Z
    move-result v2
    if-eqz v2, :L31
  :L30
    new-instance v2, Lcom/baidu/trace/f$b;
    iget-object v3, p0, Lcom/baidu/trace/f;->h:Landroid/net/wifi/WifiManager;
    invoke-virtual { v3 }, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;
    move-result-object v3
    invoke-direct { v2, p0, v3 }, Lcom/baidu/trace/f$b;-><init>(Lcom/baidu/trace/f;Ljava/util/List;)V
    iput-object v2, p0, Lcom/baidu/trace/f;->i:Lcom/baidu/trace/f$b;
  :L31
    iget-object v2, p0, Lcom/baidu/trace/f;->i:Lcom/baidu/trace/f$b;
    const/16 v3, 15
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/f$b;->a(I)Ljava/lang/String;
    move-result-object v2
  :L32
    iget-object v3, p0, Lcom/baidu/trace/f;->i:Lcom/baidu/trace/f$b;
    iget-object v3, v3, Lcom/baidu/trace/f$b;->a:Ljava/lang/String;
  :L33
    goto :L36
  :L34
    move-object v2, p1
  :L35
    move-object v3, p1
  :L36
    if-eqz v2, :L37
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L37
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L38
    return-object p1
  :L38
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    iget-object p1, p0, Lcom/baidu/trace/f;->l:Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, "t"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "&"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/trace/f;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
  .registers 9
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    new-instance v0, Ljava/util/Random;
    invoke-direct { v0 }, Ljava/util/Random;-><init>()V
    const/16 v1, 255
    invoke-virtual { v0, v1 }, Ljava/util/Random;->nextInt(I)I
    move-result v0
    int-to-byte v0, v0
    new-instance v2, Ljava/util/Random;
    invoke-direct { v2 }, Ljava/util/Random;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/util/Random;->nextInt(I)I
    move-result v1
    int-to-byte v1, v1
    array-length v2, p0
    add-int/lit8 v2, v2, 2
    new-array v2, v2, [B
    array-length v3, p0
    const/4 v4, 0
    move v5, v4
  :L1
    if-ge v4, v3, :L2
    aget-byte v6, p0, v4
    add-int/lit8 v7, v5, 1
    xor-int/2addr v6, v0
    int-to-byte v6, v6
    aput-byte v6, v2, v5
    add-int/lit8 v4, v4, 1
    move v5, v7
    goto :L1
  :L2
    add-int/lit8 p0, v5, 1
    aput-byte v0, v2, v5
    aput-byte v1, v2, p0
    invoke-static { v2 }, Lcom/baidu/trace/f;->a([B)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static a([B)Ljava/lang/String;
  .registers 11
    array-length v0, p0
    add-int/lit8 v0, v0, 2
    div-int/lit8 v0, v0, 3
    shl-int/lit8 v0, v0, 2
    new-array v0, v0, [C
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
    array-length v4, p0
    if-ge v2, v4, :L8
    aget-byte v4, p0, v2
    and-int/lit16 v4, v4, 255
    shl-int/lit8 v4, v4, 8
    add-int/lit8 v5, v2, 1
    array-length v6, p0
    const/4 v7, 1
    if-ge v5, v6, :L1
    aget-byte v5, p0, v5
    and-int/lit16 v5, v5, 255
    or-int/2addr v4, v5
    move v5, v7
    goto :L2
  :L1
    move v5, v1
  :L2
    shl-int/lit8 v4, v4, 8
    add-int/lit8 v6, v2, 2
    array-length v8, p0
    if-ge v6, v8, :L3
    aget-byte v6, p0, v6
    and-int/lit16 v6, v6, 255
    or-int/2addr v4, v6
    goto :L4
  :L3
    move v7, v1
  :L4
    add-int/lit8 v6, v3, 3
    sget-object v8, Lcom/baidu/trace/f;->m:[C
    const/16 v9, 64
    if-eqz v7, :L5
    and-int/lit8 v7, v4, 63
    rsub-int/lit8 v7, v7, 63
    goto :L6
  :L5
    move v7, v9
  :L6
    aget-char v7, v8, v7
    aput-char v7, v0, v6
    shr-int/lit8 v6, v4, 6
    add-int/lit8 v7, v3, 2
    if-eqz v5, :L7
    and-int/lit8 v5, v6, 63
    rsub-int/lit8 v9, v5, 63
  :L7
    aget-char v5, v8, v9
    aput-char v5, v0, v7
    shr-int/lit8 v5, v4, 12
    add-int/lit8 v6, v3, 1
    and-int/lit8 v5, v5, 63
    rsub-int/lit8 v5, v5, 63
    aget-char v5, v8, v5
    aput-char v5, v0, v6
    shr-int/lit8 v4, v4, 18
    and-int/lit8 v4, v4, 63
    rsub-int/lit8 v4, v4, 63
    aget-char v4, v8, v4
    aput-char v4, v0, v3
    add-int/lit8 v2, v2, 3
    add-int/lit8 v3, v3, 4
    goto :L0
  :L8
    new-instance p0, Ljava/lang/String;
    invoke-direct { p0, v0 }, Ljava/lang/String;-><init>([C)V
    return-object p0
.end method

.method private static b(I)I
  .registers 2
    const v0, 2147483647
    if-ne p0, v0, :L0
    const/4 p0, -1
  :L0
    return p0
.end method

.method private b()Lcom/baidu/trace/f$a;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L11
  .catch Ljava/lang/NoSuchMethodError; { :L0 .. :L1 } :L11
  .catch Ljava/lang/Exception; { :L2 .. :L7 } :L10
  .catch Ljava/lang/NoSuchMethodError; { :L2 .. :L7 } :L11
  .registers 14
    const/4 v0, 0
  :L0
    iget-object v1, p0, Lcom/baidu/trace/f;->b:Landroid/telephony/TelephonyManager;
    invoke-virtual { v1 }, Landroid/telephony/TelephonyManager;->getAllCellInfo()Ljava/util/List;
    move-result-object v1
    if-eqz v1, :L11
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v2
    if-lez v2, :L11
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    move-object v2, v0
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L9
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/telephony/CellInfo;
    invoke-virtual { v3 }, Landroid/telephony/CellInfo;->isRegistered()Z
    move-result v4
    if-eqz v4, :L2
    if-eqz v2, :L3
    const/4 v4, 1
    goto :L4
  :L3
    const/4 v4, 0
  :L4
    invoke-direct { p0, v3 }, Lcom/baidu/trace/f;->a(Landroid/telephony/CellInfo;)Lcom/baidu/trace/f$a;
    move-result-object v3
    if-eqz v3, :L2
    invoke-virtual { v3 }, Lcom/baidu/trace/f$a;->a()Z
    move-result v5
    if-nez v5, :L5
    move-object v3, v0
    goto :L8
  :L5
    if-eqz v4, :L8
    if-eqz v2, :L8
    new-instance v1, Ljava/lang/StringBuffer;
    const/16 v4, 128
    invoke-direct { v1, v4 }, Ljava/lang/StringBuffer;-><init>(I)V
    const-string v4, "&nw2="
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-char v4, v3, Lcom/baidu/trace/f$a;->f:C
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    sget-object v4, Ljava/util/Locale;->CHINA:Ljava/util/Locale;
    const-string v5, "&cl2=%d|%d|%d|%d&cl_s2=%d&clp2=%d"
    iget v6, v3, Lcom/baidu/trace/f$a;->c:I
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    iget v6, v3, Lcom/baidu/trace/f$a;->d:I
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v8
    iget v6, v3, Lcom/baidu/trace/f$a;->a:I
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    iget-wide v10, v3, Lcom/baidu/trace/f$a;->b:J
    invoke-static { v10, v11 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v10
    iget v6, v3, Lcom/baidu/trace/f$a;->e:I
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v11
    iget v6, v3, Lcom/baidu/trace/f$a;->h:I
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v12
    filled-new-array/range { v7 .. v12 }, [Ljava/lang/Object;
    move-result-object v6
    invoke-static { v4, v5, v6 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget v4, v3, Lcom/baidu/trace/f$a;->g:I
    const v5, 2147483647
    if-eq v4, v5, :L6
    const-string v4, "&cl_cs2="
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget v4, v3, Lcom/baidu/trace/f$a;->g:I
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
  :L6
    iget-object v4, v3, Lcom/baidu/trace/f$a;->i:Ljava/lang/String;
    if-eqz v4, :L9
    const-string v4, "&clnrs2="
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v0, v3, Lcom/baidu/trace/f$a;->i:Ljava/lang/String;
  :L7
    return-object v2
  :L8
    if-nez v2, :L2
    move-object v2, v3
    goto/16 :L2
  :L9
    return-object v2
  :L10
    move-object v0, v2
    nop
  :L11
    return-object v0
.end method

.method private c()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L6
  .catch Ljava/lang/Exception; { :L2 .. :L5 } :L6
  .registers 5
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/f;->j:Ljava/lang/String;
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/trace/f;->k:I
    iget-object v1, p0, Lcom/baidu/trace/f;->h:Landroid/net/wifi/WifiManager;
    invoke-virtual { v1 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v1
    if-nez v1, :L0
    return v0
  :L0
    invoke-virtual { v1 }, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;
    move-result-object v1
  :L1
    const-string v2, ""
    if-eqz v1, :L3
  :L2
    const-string v3, ":"
    invoke-virtual { v1, v3, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v2
  :L3
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v1
    const/16 v3, 12
    if-eq v1, v3, :L4
    return v0
  :L4
    new-instance v1, Ljava/lang/String;
    invoke-direct { v1, v2 }, Ljava/lang/String;-><init>(Ljava/lang/String;)V
    iput-object v1, p0, Lcom/baidu/trace/f;->j:Ljava/lang/String;
  :L5
    const/4 v0, 1
  :L6
    return v0
.end method

.method public final a()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
    const/16 v0, 15
  :L0
    invoke-direct { p0, v0 }, Lcom/baidu/trace/f;->a(I)Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
    const/4 v0, 0
    return-object v0
.end method
