.class public Lcom/bigkoo/pickerview/utils/ChinaDate;
.super Ljava/lang/Object;
.source "ChinaDate.java"

.field private final static Animals:[Ljava/lang/String;

.field private final static Gan:[Ljava/lang/String;

.field private final static Zhi:[Ljava/lang/String;

.field private final static lunarInfo:[J

.field private final static nStr1:[Ljava/lang/String;

.field private static sdf:Ljava/text/SimpleDateFormat;

.method static constructor <clinit>()V
  .registers 14
    const/16 v0, 201
  .line 23
    new-array v0, v0, [J
    fill-array-data v0, :L0
    sput-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->lunarInfo:[J
    const/16 v0, 13
  .line 46
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, ""
    const/4 v2, 0
    aput-object v1, v0, v2
    const-string/jumbo v1, "\u6b63"
    const/4 v3, 1
    aput-object v1, v0, v3
    const-string/jumbo v1, "\u4e8c"
    const/4 v4, 2
    aput-object v1, v0, v4
    const-string/jumbo v1, "\u4e09"
    const/4 v5, 3
    aput-object v1, v0, v5
    const-string/jumbo v1, "\u56db"
    const/4 v6, 4
    aput-object v1, v0, v6
    const-string/jumbo v1, "\u4e94"
    const/4 v7, 5
    aput-object v1, v0, v7
    const-string/jumbo v1, "\u516d"
    const/4 v8, 6
    aput-object v1, v0, v8
    const-string/jumbo v1, "\u4e03"
    const/4 v9, 7
    aput-object v1, v0, v9
    const-string/jumbo v1, "\u516b"
    const/16 v10, 8
    aput-object v1, v0, v10
    const-string/jumbo v1, "\u4e5d"
    const/16 v11, 9
    aput-object v1, v0, v11
    const-string/jumbo v1, "\u5341"
    const/16 v12, 10
    aput-object v1, v0, v12
    const/16 v1, 11
    const-string/jumbo v13, "\u51ac"
    aput-object v13, v0, v1
    const/16 v1, 12
    const-string/jumbo v13, "\u814a"
    aput-object v13, v0, v1
    sput-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->nStr1:[Ljava/lang/String;
  .line 48
    new-array v0, v12, [Ljava/lang/String;
    const-string/jumbo v1, "\u7532"
    aput-object v1, v0, v2
    const-string/jumbo v1, "\u4e59"
    aput-object v1, v0, v3
    const-string/jumbo v1, "\u4e19"
    aput-object v1, v0, v4
    const-string/jumbo v1, "\u4e01"
    aput-object v1, v0, v5
    const-string/jumbo v1, "\u620a"
    aput-object v1, v0, v6
    const-string/jumbo v1, "\u5df1"
    aput-object v1, v0, v7
    const-string/jumbo v1, "\u5e9a"
    aput-object v1, v0, v8
    const-string/jumbo v1, "\u8f9b"
    aput-object v1, v0, v9
    const-string/jumbo v1, "\u58ec"
    aput-object v1, v0, v10
    const-string/jumbo v1, "\u7678"
    aput-object v1, v0, v11
    sput-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->Gan:[Ljava/lang/String;
    const/16 v0, 12
  .line 50
    new-array v0, v0, [Ljava/lang/String;
    const-string/jumbo v1, "\u5b50"
    aput-object v1, v0, v2
    const-string/jumbo v1, "\u4e11"
    aput-object v1, v0, v3
    const-string/jumbo v1, "\u5bc5"
    aput-object v1, v0, v4
    const-string/jumbo v1, "\u536f"
    aput-object v1, v0, v5
    const-string/jumbo v1, "\u8fb0"
    aput-object v1, v0, v6
    const-string/jumbo v1, "\u5df3"
    aput-object v1, v0, v7
    const-string/jumbo v1, "\u5348"
    aput-object v1, v0, v8
    const-string/jumbo v1, "\u672a"
    aput-object v1, v0, v9
    const-string/jumbo v1, "\u7533"
    aput-object v1, v0, v10
    const-string/jumbo v1, "\u9149"
    aput-object v1, v0, v11
    const-string/jumbo v1, "\u620c"
    aput-object v1, v0, v12
    const/16 v1, 11
    const-string/jumbo v13, "\u4ea5"
    aput-object v13, v0, v1
    sput-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->Zhi:[Ljava/lang/String;
    const/16 v0, 12
  .line 52
    new-array v0, v0, [Ljava/lang/String;
    const-string/jumbo v1, "\u9f20"
    aput-object v1, v0, v2
    const-string/jumbo v1, "\u725b"
    aput-object v1, v0, v3
    const-string/jumbo v1, "\u864e"
    aput-object v1, v0, v4
    const-string/jumbo v1, "\u5154"
    aput-object v1, v0, v5
    const-string/jumbo v1, "\u9f99"
    aput-object v1, v0, v6
    const-string/jumbo v1, "\u86c7"
    aput-object v1, v0, v7
    const-string/jumbo v1, "\u9a6c"
    aput-object v1, v0, v8
    const-string/jumbo v1, "\u7f8a"
    aput-object v1, v0, v9
    const-string/jumbo v1, "\u7334"
    aput-object v1, v0, v10
    const-string/jumbo v1, "\u9e21"
    aput-object v1, v0, v11
    const-string/jumbo v1, "\u72d7"
    aput-object v1, v0, v12
    const/16 v1, 11
    const-string/jumbo v2, "\u732a"
    aput-object v2, v0, v1
    sput-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->Animals:[Ljava/lang/String;
  .line 300
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy\u5e74M\u6708d\u65e5 EEEEE"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->sdf:Ljava/text/SimpleDateFormat;
    return-void
  :L0
  .array-data 8
    -40t 75t 0t 0t 0t 0t 0t 0t
    -32t 74t 0t 0t 0t 0t 0t 0t
    112t -91t 0t 0t 0t 0t 0t 0t
    -43t 84t 0t 0t 0t 0t 0t 0t
    96t -46t 0t 0t 0t 0t 0t 0t
    80t -39t 0t 0t 0t 0t 0t 0t
    84t 101t 1t 0t 0t 0t 0t 0t
    -96t 86t 0t 0t 0t 0t 0t 0t
    -48t -102t 0t 0t 0t 0t 0t 0t
    -46t 85t 0t 0t 0t 0t 0t 0t
    -32t 74t 0t 0t 0t 0t 0t 0t
    -74t -91t 0t 0t 0t 0t 0t 0t
    -48t -92t 0t 0t 0t 0t 0t 0t
    80t -46t 0t 0t 0t 0t 0t 0t
    85t -46t 1t 0t 0t 0t 0t 0t
    64t -75t 0t 0t 0t 0t 0t 0t
    -96t -42t 0t 0t 0t 0t 0t 0t
    -94t -83t 0t 0t 0t 0t 0t 0t
    -80t -107t 0t 0t 0t 0t 0t 0t
    119t 73t 1t 0t 0t 0t 0t 0t
    112t 73t 0t 0t 0t 0t 0t 0t
    -80t -92t 0t 0t 0t 0t 0t 0t
    -75t -76t 0t 0t 0t 0t 0t 0t
    80t 106t 0t 0t 0t 0t 0t 0t
    64t 109t 0t 0t 0t 0t 0t 0t
    84t -85t 1t 0t 0t 0t 0t 0t
    96t 43t 0t 0t 0t 0t 0t 0t
    112t -107t 0t 0t 0t 0t 0t 0t
    -14t 82t 0t 0t 0t 0t 0t 0t
    112t 73t 0t 0t 0t 0t 0t 0t
    102t 101t 0t 0t 0t 0t 0t 0t
    -96t -44t 0t 0t 0t 0t 0t 0t
    80t -22t 0t 0t 0t 0t 0t 0t
    -107t 110t 0t 0t 0t 0t 0t 0t
    -48t 90t 0t 0t 0t 0t 0t 0t
    96t 43t 0t 0t 0t 0t 0t 0t
    -29t -122t 1t 0t 0t 0t 0t 0t
    -32t -110t 0t 0t 0t 0t 0t 0t
    -41t -56t 1t 0t 0t 0t 0t 0t
    80t -55t 0t 0t 0t 0t 0t 0t
    -96t -44t 0t 0t 0t 0t 0t 0t
    -90t -40t 1t 0t 0t 0t 0t 0t
    80t -75t 0t 0t 0t 0t 0t 0t
    -96t 86t 0t 0t 0t 0t 0t 0t
    -76t -91t 1t 0t 0t 0t 0t 0t
    -48t 37t 0t 0t 0t 0t 0t 0t
    -48t -110t 0t 0t 0t 0t 0t 0t
    -78t -46t 0t 0t 0t 0t 0t 0t
    80t -87t 0t 0t 0t 0t 0t 0t
    87t -75t 0t 0t 0t 0t 0t 0t
    -96t 108t 0t 0t 0t 0t 0t 0t
    80t -75t 0t 0t 0t 0t 0t 0t
    85t 83t 1t 0t 0t 0t 0t 0t
    -96t 77t 0t 0t 0t 0t 0t 0t
    -80t -91t 0t 0t 0t 0t 0t 0t
    115t 69t 1t 0t 0t 0t 0t 0t
    -80t 82t 0t 0t 0t 0t 0t 0t
    -88t -87t 0t 0t 0t 0t 0t 0t
    80t -23t 0t 0t 0t 0t 0t 0t
    -96t 106t 0t 0t 0t 0t 0t 0t
    -90t -82t 0t 0t 0t 0t 0t 0t
    80t -85t 0t 0t 0t 0t 0t 0t
    96t 75t 0t 0t 0t 0t 0t 0t
    -28t -86t 0t 0t 0t 0t 0t 0t
    112t -91t 0t 0t 0t 0t 0t 0t
    96t 82t 0t 0t 0t 0t 0t 0t
    99t -14t 0t 0t 0t 0t 0t 0t
    80t -39t 0t 0t 0t 0t 0t 0t
    87t 91t 0t 0t 0t 0t 0t 0t
    -96t 86t 0t 0t 0t 0t 0t 0t
    -48t -106t 0t 0t 0t 0t 0t 0t
    -43t 77t 0t 0t 0t 0t 0t 0t
    -48t 74t 0t 0t 0t 0t 0t 0t
    -48t -92t 0t 0t 0t 0t 0t 0t
    -44t -44t 0t 0t 0t 0t 0t 0t
    80t -46t 0t 0t 0t 0t 0t 0t
    88t -43t 0t 0t 0t 0t 0t 0t
    64t -75t 0t 0t 0t 0t 0t 0t
    -96t -74t 0t 0t 0t 0t 0t 0t
    -90t -107t 1t 0t 0t 0t 0t 0t
    -80t -107t 0t 0t 0t 0t 0t 0t
    -80t 73t 0t 0t 0t 0t 0t 0t
    116t -87t 0t 0t 0t 0t 0t 0t
    -80t -92t 0t 0t 0t 0t 0t 0t
    122t -78t 0t 0t 0t 0t 0t 0t
    80t 106t 0t 0t 0t 0t 0t 0t
    64t 109t 0t 0t 0t 0t 0t 0t
    70t -81t 0t 0t 0t 0t 0t 0t
    96t -85t 0t 0t 0t 0t 0t 0t
    112t -107t 0t 0t 0t 0t 0t 0t
    -11t 74t 0t 0t 0t 0t 0t 0t
    112t 73t 0t 0t 0t 0t 0t 0t
    -80t 100t 0t 0t 0t 0t 0t 0t
    -93t 116t 0t 0t 0t 0t 0t 0t
    80t -22t 0t 0t 0t 0t 0t 0t
    88t 107t 0t 0t 0t 0t 0t 0t
    -64t 85t 0t 0t 0t 0t 0t 0t
    96t -85t 0t 0t 0t 0t 0t 0t
    -43t -106t 0t 0t 0t 0t 0t 0t
    -32t -110t 0t 0t 0t 0t 0t 0t
    96t -55t 0t 0t 0t 0t 0t 0t
    84t -39t 0t 0t 0t 0t 0t 0t
    -96t -44t 0t 0t 0t 0t 0t 0t
    80t -38t 0t 0t 0t 0t 0t 0t
    82t 117t 0t 0t 0t 0t 0t 0t
    -96t 86t 0t 0t 0t 0t 0t 0t
    -73t -85t 0t 0t 0t 0t 0t 0t
    -48t 37t 0t 0t 0t 0t 0t 0t
    -48t -110t 0t 0t 0t 0t 0t 0t
    -75t -54t 0t 0t 0t 0t 0t 0t
    80t -87t 0t 0t 0t 0t 0t 0t
    -96t -76t 0t 0t 0t 0t 0t 0t
    -92t -70t 0t 0t 0t 0t 0t 0t
    80t -83t 0t 0t 0t 0t 0t 0t
    -39t 85t 0t 0t 0t 0t 0t 0t
    -96t 75t 0t 0t 0t 0t 0t 0t
    -80t -91t 0t 0t 0t 0t 0t 0t
    118t 81t 1t 0t 0t 0t 0t 0t
    -80t 82t 0t 0t 0t 0t 0t 0t
    48t -87t 0t 0t 0t 0t 0t 0t
    84t 121t 0t 0t 0t 0t 0t 0t
    -96t 106t 0t 0t 0t 0t 0t 0t
    80t -83t 0t 0t 0t 0t 0t 0t
    82t 91t 0t 0t 0t 0t 0t 0t
    96t 75t 0t 0t 0t 0t 0t 0t
    -26t -90t 0t 0t 0t 0t 0t 0t
    -32t -92t 0t 0t 0t 0t 0t 0t
    96t -46t 0t 0t 0t 0t 0t 0t
    101t -22t 0t 0t 0t 0t 0t 0t
    48t -43t 0t 0t 0t 0t 0t 0t
    -96t 90t 0t 0t 0t 0t 0t 0t
    -93t 118t 0t 0t 0t 0t 0t 0t
    -48t -106t 0t 0t 0t 0t 0t 0t
    -5t 74t 0t 0t 0t 0t 0t 0t
    -48t 74t 0t 0t 0t 0t 0t 0t
    -48t -92t 0t 0t 0t 0t 0t 0t
    -74t -48t 1t 0t 0t 0t 0t 0t
    80t -46t 0t 0t 0t 0t 0t 0t
    32t -43t 0t 0t 0t 0t 0t 0t
    69t -35t 0t 0t 0t 0t 0t 0t
    -96t -75t 0t 0t 0t 0t 0t 0t
    -48t 86t 0t 0t 0t 0t 0t 0t
    -78t 85t 0t 0t 0t 0t 0t 0t
    -80t 73t 0t 0t 0t 0t 0t 0t
    119t -91t 0t 0t 0t 0t 0t 0t
    -80t -92t 0t 0t 0t 0t 0t 0t
    80t -86t 0t 0t 0t 0t 0t 0t
    85t -78t 1t 0t 0t 0t 0t 0t
    32t 109t 0t 0t 0t 0t 0t 0t
    -96t -83t 0t 0t 0t 0t 0t 0t
    99t 75t 1t 0t 0t 0t 0t 0t
    112t -109t 0t 0t 0t 0t 0t 0t
    -8t 73t 0t 0t 0t 0t 0t 0t
    112t 73t 0t 0t 0t 0t 0t 0t
    -80t 100t 0t 0t 0t 0t 0t 0t
    -90t 104t 1t 0t 0t 0t 0t 0t
    80t -22t 0t 0t 0t 0t 0t 0t
    32t 107t 0t 0t 0t 0t 0t 0t
    -60t -90t 1t 0t 0t 0t 0t 0t
    -32t -86t 0t 0t 0t 0t 0t 0t
    -32t -94t 0t 0t 0t 0t 0t 0t
    -29t -46t 0t 0t 0t 0t 0t 0t
    96t -55t 0t 0t 0t 0t 0t 0t
    87t -43t 0t 0t 0t 0t 0t 0t
    -96t -44t 0t 0t 0t 0t 0t 0t
    80t -38t 0t 0t 0t 0t 0t 0t
    85t 93t 0t 0t 0t 0t 0t 0t
    -96t 86t 0t 0t 0t 0t 0t 0t
    -48t -90t 0t 0t 0t 0t 0t 0t
    -44t 85t 0t 0t 0t 0t 0t 0t
    -48t 82t 0t 0t 0t 0t 0t 0t
    -72t -87t 0t 0t 0t 0t 0t 0t
    80t -87t 0t 0t 0t 0t 0t 0t
    -96t -76t 0t 0t 0t 0t 0t 0t
    -90t -74t 0t 0t 0t 0t 0t 0t
    80t -83t 0t 0t 0t 0t 0t 0t
    -96t 85t 0t 0t 0t 0t 0t 0t
    -92t -85t 0t 0t 0t 0t 0t 0t
    -80t -91t 0t 0t 0t 0t 0t 0t
    -80t 82t 0t 0t 0t 0t 0t 0t
    115t -78t 0t 0t 0t 0t 0t 0t
    48t 105t 0t 0t 0t 0t 0t 0t
    55t 115t 0t 0t 0t 0t 0t 0t
    -96t 106t 0t 0t 0t 0t 0t 0t
    80t -83t 0t 0t 0t 0t 0t 0t
    85t 75t 1t 0t 0t 0t 0t 0t
    96t 75t 0t 0t 0t 0t 0t 0t
    112t -91t 0t 0t 0t 0t 0t 0t
    -28t 84t 0t 0t 0t 0t 0t 0t
    96t -47t 0t 0t 0t 0t 0t 0t
    104t -23t 0t 0t 0t 0t 0t 0t
    32t -43t 0t 0t 0t 0t 0t 0t
    -96t -38t 0t 0t 0t 0t 0t 0t
    -90t 106t 1t 0t 0t 0t 0t 0t
    -48t 86t 0t 0t 0t 0t 0t 0t
    -32t 74t 0t 0t 0t 0t 0t 0t
    -44t -87t 0t 0t 0t 0t 0t 0t
    -48t -94t 0t 0t 0t 0t 0t 0t
    80t -47t 0t 0t 0t 0t 0t 0t
    82t -14t 0t 0t 0t 0t 0t 0t
    32t -43t 0t 0t 0t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final static AnimalsYear(I)Ljava/lang/String;
  .registers 2
  .line 117
    sget-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->Animals:[Ljava/lang/String;
    add-int/lit8 p0, p0, -4
    rem-int/lit8 p0, p0, 12
    aget-object p0, v0, p0
    return-object p0
.end method

.method public final static calElement(III)[J
  .registers 20
    const/4 v0, 7
  .line 151
    new-array v0, v0, [J
  .line 153
    new-instance v1, Ljava/util/GregorianCalendar;
    const/16 v2, 31
    const/16 v3, 1900
    const/4 v4, 0
    invoke-direct { v1, v3, v4, v2 }, Ljava/util/GregorianCalendar;-><init>(III)V
    invoke-virtual { v1 }, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;
    move-result-object v1
  .line 154
    new-instance v2, Ljava/util/GregorianCalendar;
    const/4 v5, 1
    add-int/lit8 v6, p1, -1
    move/from16 v7, p0
    move/from16 v8, p2
    invoke-direct { v2, v7, v6, v8 }, Ljava/util/GregorianCalendar;-><init>(III)V
    invoke-virtual { v2 }, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;
    move-result-object v2
  .line 155
    invoke-virtual { v2 }, Ljava/util/Date;->getTime()J
    move-result-wide v6
    invoke-virtual { v1 }, Ljava/util/Date;->getTime()J
    move-result-wide v1
    sub-long/2addr v6, v1
    const-wide/32 v1, 86400000
    div-long/2addr v6, v1
    const-wide/16 v1, 40
    add-long/2addr v1, v6
    const/4 v8, 5
  .line 156
    aput-wide v1, v0, v8
    const-wide/16 v1, 14
    const/4 v8, 4
  .line 157
    aput-wide v1, v0, v8
    move v1, v4
  :L0
    const/16 v2, 2100
    const-wide/16 v9, 12
    const-wide/16 v11, 0
    if-ge v3, v2, :L1
    cmp-long v2, v6, v11
    if-lez v2, :L1
  .line 159
    invoke-static { v3 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->lYearDays(I)I
    move-result v1
    int-to-long v11, v1
    sub-long/2addr v6, v11
  .line 161
    aget-wide v11, v0, v8
    add-long/2addr v11, v9
    aput-wide v11, v0, v8
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
    cmp-long v2, v6, v11
    if-gez v2, :L2
    int-to-long v13, v1
    add-long/2addr v6, v13
    add-int/lit8 v3, v3, -1
  .line 166
    aget-wide v13, v0, v8
    sub-long/2addr v13, v9
    aput-wide v13, v0, v8
  :L2
    int-to-long v9, v3
  .line 168
    aput-wide v9, v0, v4
    add-int/lit16 v2, v3, -1864
    int-to-long v9, v2
    const/4 v2, 3
  .line 169
    aput-wide v9, v0, v2
  .line 170
    invoke-static { v3 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v2
    const/4 v3, 6
  .line 171
    aput-wide v11, v0, v3
    move v9, v5
  :L3
    const/16 v10, 13
    const-wide/16 v13, 1
    if-ge v9, v10, :L8
    cmp-long v10, v6, v11
    if-lez v10, :L8
    if-lez v2, :L4
    add-int/lit8 v1, v2, 1
    if-ne v9, v1, :L4
  .line 174
    aget-wide v15, v0, v3
    cmp-long v1, v15, v11
    if-nez v1, :L4
    add-int/lit8 v9, v9, -1
  .line 176
    aput-wide v13, v0, v3
    move/from16 p1, v9
  .line 177
    aget-wide v8, v0, v4
    long-to-int v1, v8
    invoke-static { v1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapDays(I)I
    move-result v1
    move/from16 v9, p1
    move-wide/from16 p1, v6
    goto :L5
  :L4
    move-wide/from16 p1, v6
  .line 179
    aget-wide v5, v0, v4
    long-to-int v1, v5
    invoke-static { v1, v9 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->monthDays(II)I
    move-result v1
  :L5
  .line 182
    aget-wide v5, v0, v3
    cmp-long v5, v5, v13
    if-nez v5, :L6
    add-int/lit8 v5, v2, 1
    if-ne v9, v5, :L6
  .line 183
    aput-wide v11, v0, v3
  :L6
    int-to-long v5, v1
    move-wide/from16 v15, p1
    sub-long v6, v15, v5
  .line 185
    aget-wide v15, v0, v3
    cmp-long v5, v15, v11
    if-nez v5, :L7
    const/4 v5, 4
  .line 186
    aget-wide v15, v0, v5
    add-long/2addr v15, v13
    aput-wide v15, v0, v5
  :L7
    add-int/lit8 v9, v9, 1
    const/4 v5, 1
    const/4 v8, 4
    goto :L3
  :L8
    move-wide v15, v6
    cmp-long v4, v15, v11
    if-nez v4, :L10
    if-lez v2, :L10
    const/4 v5, 1
    add-int/2addr v2, v5
    if-ne v9, v2, :L10
  .line 189
    aget-wide v5, v0, v3
    cmp-long v2, v5, v13
    if-nez v2, :L9
  .line 190
    aput-wide v11, v0, v3
    goto :L10
  :L9
  .line 192
    aput-wide v13, v0, v3
    add-int/lit8 v9, v9, -1
    const/4 v2, 4
  .line 194
    aget-wide v5, v0, v2
    sub-long/2addr v5, v13
    aput-wide v5, v0, v2
    goto :L11
  :L10
    const/4 v2, 4
  :L11
    if-gez v4, :L12
    int-to-long v3, v1
    add-long v6, v15, v3
    add-int/lit8 v9, v9, -1
  .line 200
    aget-wide v3, v0, v2
    sub-long/2addr v3, v13
    aput-wide v3, v0, v2
    goto :L13
  :L12
    move-wide v6, v15
  :L13
    int-to-long v1, v9
    const/4 v3, 1
  .line 202
    aput-wide v1, v0, v3
    const/4 v1, 2
    add-long/2addr v6, v13
  .line 203
    aput-wide v6, v0, v1
    return-object v0
.end method

.method public final static cyclical(I)Ljava/lang/String;
  .registers 1
    add-int/lit16 p0, p0, -1864
  .line 138
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->cyclicalm(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private final static cyclicalm(I)Ljava/lang/String;
  .registers 4
  .line 127
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v1, Lcom/bigkoo/pickerview/utils/ChinaDate;->Gan:[Ljava/lang/String;
    rem-int/lit8 v2, p0, 10
    aget-object v1, v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Lcom/bigkoo/pickerview/utils/ChinaDate;->Zhi:[Ljava/lang/String;
    rem-int/lit8 p0, p0, 12
    aget-object p0, v1, p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public final static getChinaDate(I)Ljava/lang/String;
  .registers 6
    const/16 v0, 10
    if-ne p0, v0, :L0
  .line 210
    const-string/jumbo p0, "\u521d\u5341"
    return-object p0
  :L0
    const/16 v1, 20
    if-ne p0, v1, :L1
  .line 212
    const-string/jumbo p0, "\u4e8c\u5341"
    return-object p0
  :L1
    const/16 v1, 30
    if-ne p0, v1, :L2
  .line 214
    const-string/jumbo p0, "\u4e09\u5341"
    return-object p0
  :L2
  .line 215
    div-int/lit8 v1, p0, 10
    if-nez v1, :L3
  .line 217
    const-string/jumbo v2, "\u521d"
    goto :L4
  :L3
  .line 216
    const-string v2, ""
  :L4
    const/4 v3, 1
    if-ne v1, v3, :L5
  .line 219
    const-string/jumbo v2, "\u5341"
  :L5
    const/4 v3, 2
    if-ne v1, v3, :L6
  .line 221
    const-string/jumbo v2, "\u5eff"
  :L6
    const/4 v3, 3
  .line 222
    const-string/jumbo v4, "\u4e09"
    if-ne v1, v3, :L7
    move-object v2, v4
  :L7
  .line 224
    rem-int/2addr p0, v0
    packed-switch p0, :L18
    goto :L17
  :L8
  .line 251
    const-string/jumbo p0, "\u4e5d"
    invoke-virtual { v2, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L17
  :L9
  .line 248
    const-string/jumbo p0, "\u516b"
    invoke-virtual { v2, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L17
  :L10
  .line 245
    const-string/jumbo p0, "\u4e03"
    invoke-virtual { v2, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L17
  :L11
  .line 242
    const-string/jumbo p0, "\u516d"
    invoke-virtual { v2, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L17
  :L12
  .line 239
    const-string/jumbo p0, "\u4e94"
    invoke-virtual { v2, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L17
  :L13
  .line 236
    const-string/jumbo p0, "\u56db"
    invoke-virtual { v2, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L17
  :L14
  .line 233
    invoke-virtual { v2, v4 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L17
  :L15
  .line 230
    const-string/jumbo p0, "\u4e8c"
    invoke-virtual { v2, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L17
  :L16
  .line 227
    const-string/jumbo p0, "\u4e00"
    invoke-virtual { v2, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  :L17
    return-object v2
  :L18
  .packed-switch 1
    :L16
    :L15
    :L14
    :L13
    :L12
    :L11
    :L10
    :L9
    :L8
  .end packed-switch
.end method

.method public static getCurrentLunarDate()Ljava/lang/String;
  .registers 7
  .line 258
    sget-object v0, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;
    invoke-static { v0 }, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;
    move-result-object v0
    const/4 v1, 1
  .line 259
    invoke-virtual { v0, v1 }, Ljava/util/Calendar;->get(I)I
    move-result v2
    const/4 v3, 2
  .line 260
    invoke-virtual { v0, v3 }, Ljava/util/Calendar;->get(I)I
    move-result v4
    add-int/2addr v4, v1
    const/4 v5, 5
  .line 261
    invoke-virtual { v0, v5 }, Ljava/util/Calendar;->get(I)I
    move-result v5
  .line 262
    invoke-static { v2, v4, v5 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->calElement(III)[J
    move-result-object v4
  .line 263
    new-instance v5, Ljava/lang/StringBuffer;
    invoke-direct { v5 }, Ljava/lang/StringBuffer;-><init>()V
  .line 265
    sget-object v6, Lcom/bigkoo/pickerview/utils/ChinaDate;->sdf:Ljava/text/SimpleDateFormat;
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTime()Ljava/util/Date;
    move-result-object v0
    invoke-virtual { v6, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 266
    const-string v0, " \u519c\u5386"
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 267
    invoke-static { v2 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->cyclical(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    const/16 v0, 40
  .line 268
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
  .line 269
    invoke-static { v2 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->AnimalsYear(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 270
    const-string v0, ")\u5e74"
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 271
    sget-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->nStr1:[Ljava/lang/String;
    aget-wide v1, v4, v1
    long-to-int v1, v1
    aget-object v0, v0, v1
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 272
    const-string/jumbo v0, "\u6708"
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 273
    aget-wide v0, v4, v3
    long-to-int v0, v0
    invoke-static { v0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getChinaDate(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 274
    invoke-virtual { v5 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getLunarDays(I)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 346
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 1
  :L0
    if-gt v1, p0, :L1
  .line 348
    invoke-static { v1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getChinaDate(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method

.method public static getLunarYearText(I)Ljava/lang/String;
  .registers 4
  .line 310
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v1, Lcom/bigkoo/pickerview/utils/ChinaDate;->Gan:[Ljava/lang/String;
    add-int/lit8 p0, p0, -4
    rem-int/lit8 v2, p0, 10
    aget-object v1, v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Lcom/bigkoo/pickerview/utils/ChinaDate;->Zhi:[Ljava/lang/String;
    rem-int/lit8 p0, p0, 12
    aget-object p0, v1, p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string/jumbo v0, "\u5e74"
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getMonths(I)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 7
  .line 329
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 1
  :L0
  .line 330
    sget-object v2, Lcom/bigkoo/pickerview/utils/ChinaDate;->nStr1:[Ljava/lang/String;
    array-length v3, v2
    const-string/jumbo v4, "\u6708"
    if-ge v1, v3, :L1
  .line 331
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    aget-object v2, v2, v1
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 333
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v1
    if-eqz v1, :L2
  .line 334
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v1
    new-instance v3, Ljava/lang/StringBuilder;
    const-string/jumbo v5, "\u95f0"
    invoke-direct { v3, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result p0
    aget-object p0, v2, p0
    invoke-virtual { v3, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, v1, p0 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
  :L2
    return-object v0
.end method

.method public static getYears(II)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II)",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 5
  .line 315
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  :L0
    if-ge p0, p1, :L1
  .line 317
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getLunarYearText(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v1, v2 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "%s(%d)"
    invoke-static { v2, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 p0, p0, 1
    goto :L0
  :L1
    return-object v0
.end method

.method private final static lYearDays(I)I
  .registers 8
    const/16 v0, 348
    const v1, 32768
  :L0
    const/16 v2, 8
    if-le v1, v2, :L2
  .line 64
    sget-object v2, Lcom/bigkoo/pickerview/utils/ChinaDate;->lunarInfo:[J
    add-int/lit16 v3, p0, -1900
    aget-wide v3, v2, v3
    int-to-long v5, v1
    and-long v2, v3, v5
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-eqz v2, :L1
    add-int/lit8 v0, v0, 1
  :L1
    shr-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 67
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapDays(I)I
    move-result p0
    add-int/2addr v0, p0
    return v0
.end method

.method public final static leapDays(I)I
  .registers 6
  .line 77
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v0
    if-eqz v0, :L1
  .line 78
    sget-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->lunarInfo:[J
    add-int/lit16 p0, p0, -1900
    aget-wide v1, v0, p0
    const-wide/32 v3, 65536
    and-long v0, v1, v3
    const-wide/16 v2, 0
    cmp-long p0, v0, v2
    if-eqz p0, :L0
    const/16 p0, 30
    return p0
  :L0
    const/16 p0, 29
    return p0
  :L1
    const/4 p0, 0
    return p0
.end method

.method public final static leapMonth(I)I
  .registers 6
  .line 93
    sget-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->lunarInfo:[J
    add-int/lit16 p0, p0, -1900
    aget-wide v1, v0, p0
    const-wide/16 v3, 15
    and-long v0, v1, v3
    long-to-int p0, v0
    return p0
.end method

.method public final static monthDays(II)I
  .registers 5
  .line 104
    sget-object v0, Lcom/bigkoo/pickerview/utils/ChinaDate;->lunarInfo:[J
    add-int/lit16 p0, p0, -1900
    aget-wide v1, v0, p0
    const/high16 p0, 1
    shr-int/2addr p0, p1
    int-to-long p0, p0
    and-long/2addr p0, v1
    const-wide/16 v0, 0
    cmp-long p0, p0, v0
    if-nez p0, :L0
    const/16 p0, 29
    return p0
  :L0
    const/16 p0, 30
    return p0
.end method

.method public static oneDay(III)Ljava/lang/String;
  .registers 5
  .line 282
    invoke-static { p0, p1, p2 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->calElement(III)[J
    move-result-object p1
  .line 283
    new-instance p2, Ljava/lang/StringBuffer;
    const-string v0, " \u519c\u5386"
    invoke-direct { p2, v0 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
  .line 287
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->cyclical(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    const/16 v0, 40
  .line 288
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
  .line 289
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->AnimalsYear(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 290
    const-string p0, ")\u5e74"
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 291
    sget-object p0, Lcom/bigkoo/pickerview/utils/ChinaDate;->nStr1:[Ljava/lang/String;
    const/4 v0, 1
    aget-wide v0, p1, v0
    long-to-int v0, v0
    aget-object p0, p0, v0
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 292
    const-string/jumbo p0, "\u6708"
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    const/4 p0, 2
  .line 293
    aget-wide p0, p1, p0
    long-to-int p0, p0
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getChinaDate(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  .line 294
    invoke-virtual { p2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
