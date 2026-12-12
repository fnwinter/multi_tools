.class final Lcom/google/zxing/oned/EANManufacturerOrgSupport;
.super Ljava/lang/Object;
.source "EANManufacturerOrgSupport.java"

.field private final countryIdentifiers:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final ranges:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "[I>;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;
  .line 34
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->countryIdentifiers:Ljava/util/List;
    return-void
.end method

.method private add([ILjava/lang/String;)V
  .registers 4
  .line 55
    iget-object v0, p0, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 56
    iget-object p1, p0, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->countryIdentifiers:Ljava/util/List;
    invoke-interface { p1, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method private declared-synchronized initIfNeeded()V
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L3 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 3
    monitor-enter p0
  :L0
  .line 60
    iget-object v0, p0, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
  :L1
    if-nez v0, :L2
  .line 61
    monitor-exit p0
    return-void
  :L2
    const/16 v0, 19
    const/4 v1, 0
  :L3
  .line 63
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "US/CA"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 39
    const/16 v1, 30
  .line 64
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "US"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 139
    const/16 v1, 60
  .line 65
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "US/CA"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 379
    const/16 v1, 300
  .line 66
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "FR"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 380
  .line 67
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "BG"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 383
  .line 68
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "SI"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 385
  .line 69
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "HR"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 387
  .line 70
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "BA"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 440
    const/16 v1, 400
  .line 71
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "DE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 459
    const/16 v1, 450
  .line 72
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "JP"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 469
    const/16 v1, 460
  .line 73
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "RU"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 471
  .line 74
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "TW"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 474
  .line 75
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "EE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 475
  .line 76
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "LV"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 476
  .line 77
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "AZ"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 477
  .line 78
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "LT"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 478
  .line 79
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "UZ"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 479
  .line 80
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "LK"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 480
  .line 81
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "PH"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 481
  .line 82
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "BY"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 482
  .line 83
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "UA"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 484
  .line 84
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "MD"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 485
  .line 85
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "AM"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 486
  .line 86
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "GE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 487
  .line 87
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "KZ"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 489
  .line 88
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "HK"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 499
    const/16 v1, 490
  .line 89
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "JP"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 509
    const/16 v1, 500
  .line 90
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "GB"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 520
  .line 91
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "GR"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 528
  .line 92
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "LB"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 529
  .line 93
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "CY"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 531
  .line 94
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "MK"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 535
  .line 95
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "MT"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 539
  .line 96
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "IE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 549
    const/16 v1, 540
  .line 97
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "BE/LU"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 560
  .line 98
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "PT"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 569
  .line 99
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "IS"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 579
    const/16 v1, 570
  .line 100
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "DK"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 590
  .line 101
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "PL"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 594
  .line 102
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "RO"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 599
  .line 103
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "HU"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 601
    const/16 v1, 600
  .line 104
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "ZA"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 603
  .line 105
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "GH"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 608
  .line 106
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "BH"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 609
  .line 107
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "MU"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 611
  .line 108
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "MA"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 613
  .line 109
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "DZ"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 616
  .line 110
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "KE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 618
  .line 111
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "CI"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 619
  .line 112
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "TN"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 621
  .line 113
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "SY"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 622
  .line 114
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "EG"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 624
  .line 115
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "LY"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 625
  .line 116
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "JO"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 626
  .line 117
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "IR"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 627
  .line 118
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "KW"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 628
  .line 119
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "SA"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 629
  .line 120
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "AE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 649
    const/16 v1, 640
  .line 121
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "FI"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 695
    const/16 v1, 690
  .line 122
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "CN"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 709
    const/16 v1, 700
  .line 123
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "NO"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 729
  .line 124
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "IL"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 739
    const/16 v1, 730
  .line 125
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "SE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 740
  .line 126
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "GT"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 741
  .line 127
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "SV"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 742
  .line 128
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "HN"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 743
  .line 129
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "NI"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 744
  .line 130
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "CR"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 745
  .line 131
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "PA"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 746
  .line 132
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "DO"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 750
  .line 133
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "MX"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 755
    const/16 v1, 754
  .line 134
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "CA"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 759
  .line 135
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "VE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 769
    const/16 v1, 760
  .line 136
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "CH"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 770
  .line 137
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "CO"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 773
  .line 138
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "UY"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 775
  .line 139
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "PE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 777
  .line 140
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "BO"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 779
  .line 141
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "AR"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 780
  .line 142
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "CL"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 784
  .line 143
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "PY"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 785
  .line 144
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "PE"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 786
  .line 145
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "EC"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 790
    const/16 v1, 789
  .line 146
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "BR"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 839
    const/16 v1, 800
  .line 147
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "IT"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 849
    const/16 v1, 840
  .line 148
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "ES"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 850
  .line 149
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "CU"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 858
  .line 150
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "SK"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 859
  .line 151
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "CZ"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 860
  .line 152
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "YU"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 865
  .line 153
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "MN"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 867
  .line 154
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "KP"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 869
    const/16 v1, 868
  .line 155
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "TR"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 879
    const/16 v1, 870
  .line 156
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "NL"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 880
  .line 157
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "KR"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 885
  .line 158
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "TH"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 888
  .line 159
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "SG"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 890
  .line 160
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "IN"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 893
  .line 161
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "VN"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 896
  .line 162
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "PK"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 899
  .line 163
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "ID"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 919
    const/16 v1, 900
  .line 164
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "AT"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 939
    const/16 v1, 930
  .line 165
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "AU"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 949
    const/16 v1, 940
  .line 166
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const-string v1, "AZ"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 955
  .line 167
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "MY"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    const/16 v0, 958
  .line 168
    filled-new-array { v0 }, [I
    move-result-object v0
    const-string v1, "MO"
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
  :L4
  .line 169
    monitor-exit p0
    return-void
  :L5
    move-exception v0
  :L6
    monitor-exit p0
  :L7
    throw v0
.end method

.method lookupCountryIdentifier(Ljava/lang/String;)Ljava/lang/String;
  .registers 9
  .line 37
    invoke-direct { p0 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->initIfNeeded()V
    const/4 v0, 3
    const/4 v1, 0
  .line 38
    invoke-virtual { p1, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
  .line 39
    iget-object v0, p0, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    move v2, v1
  :L0
    const/4 v3, 0
    if-ge v2, v0, :L5
  .line 41
    iget-object v4, p0, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;
    invoke-interface { v4, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, [I
  .line 42
    aget v5, v4, v1
    if-ge p1, v5, :L1
    return-object v3
  :L1
  .line 46
    array-length v3, v4
    const/4 v6, 1
    if-ne v3, v6, :L2
    goto :L3
  :L2
    aget v5, v4, v6
  :L3
    if-gt p1, v5, :L4
  .line 48
    iget-object p1, p0, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->countryIdentifiers:Ljava/util/List;
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    return-object p1
  :L4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L5
    return-object v3
.end method
