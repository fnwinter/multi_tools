package com.luck.picture.lib.loader;

import android.content.Context;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.LocalMediaFolder;
import com.luck.picture.lib.utils.SortUtils;
import java.io.File;
import java.io.FileFilter;
import java.util.ArrayList;

public final class SandboxFileLoader {
  public static ArrayList<LocalMedia> loadInAppSandboxFile(Context paramContext, String paramString) {
    // Byte code:
    //   0: aload_1
    //   1: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   4: ifeq -> 9
    //   7: aconst_null
    //   8: areturn
    //   9: new java/util/ArrayList
    //   12: dup
    //   13: invokespecial <init> : ()V
    //   16: astore #19
    //   18: new java/io/File
    //   21: dup
    //   22: aload_1
    //   23: invokespecial <init> : (Ljava/lang/String;)V
    //   26: astore #21
    //   28: aload #19
    //   30: astore #20
    //   32: aload #21
    //   34: invokevirtual exists : ()Z
    //   37: ifeq -> 772
    //   40: aload #21
    //   42: new com/luck/picture/lib/loader/SandboxFileLoader$1
    //   45: dup
    //   46: invokespecial <init> : ()V
    //   49: invokevirtual listFiles : (Ljava/io/FileFilter;)[Ljava/io/File;
    //   52: astore #18
    //   54: aload #18
    //   56: ifnonnull -> 62
    //   59: aload #19
    //   61: areturn
    //   62: invokestatic getInstance : ()Lcom/luck/picture/lib/config/SelectorProviders;
    //   65: invokevirtual getSelectorConfig : ()Lcom/luck/picture/lib/config/SelectorConfig;
    //   68: astore #22
    //   70: ldc 'MD5'
    //   72: invokestatic getInstance : (Ljava/lang/String;)Ljava/security/MessageDigest;
    //   75: astore #17
    //   77: goto -> 88
    //   80: astore_1
    //   81: aload_1
    //   82: invokevirtual printStackTrace : ()V
    //   85: aconst_null
    //   86: astore #17
    //   88: aload #18
    //   90: arraylength
    //   91: istore #5
    //   93: iconst_0
    //   94: istore #4
    //   96: aload #19
    //   98: astore_1
    //   99: aload_1
    //   100: astore #20
    //   102: iload #4
    //   104: iload #5
    //   106: if_icmpge -> 772
    //   109: aload #18
    //   111: iload #4
    //   113: aaload
    //   114: astore #23
    //   116: aload #23
    //   118: invokevirtual getAbsolutePath : ()Ljava/lang/String;
    //   121: invokestatic getMimeTypeFromMediaUrl : (Ljava/lang/String;)Ljava/lang/String;
    //   124: astore #20
    //   126: aload #22
    //   128: getfield chooseMode : I
    //   131: invokestatic ofImage : ()I
    //   134: if_icmpne -> 187
    //   137: aload #20
    //   139: invokestatic isHasImage : (Ljava/lang/String;)Z
    //   142: ifne -> 148
    //   145: goto -> 766
    //   148: aload #22
    //   150: getfield queryOnlyImageList : Ljava/util/List;
    //   153: ifnull -> 309
    //   156: aload #22
    //   158: getfield queryOnlyImageList : Ljava/util/List;
    //   161: invokeinterface size : ()I
    //   166: ifle -> 309
    //   169: aload #22
    //   171: getfield queryOnlyImageList : Ljava/util/List;
    //   174: aload #20
    //   176: invokeinterface contains : (Ljava/lang/Object;)Z
    //   181: ifne -> 309
    //   184: goto -> 145
    //   187: aload #22
    //   189: getfield chooseMode : I
    //   192: invokestatic ofVideo : ()I
    //   195: if_icmpne -> 248
    //   198: aload #20
    //   200: invokestatic isHasVideo : (Ljava/lang/String;)Z
    //   203: ifne -> 209
    //   206: goto -> 145
    //   209: aload #22
    //   211: getfield queryOnlyVideoList : Ljava/util/List;
    //   214: ifnull -> 309
    //   217: aload #22
    //   219: getfield queryOnlyVideoList : Ljava/util/List;
    //   222: invokeinterface size : ()I
    //   227: ifle -> 309
    //   230: aload #22
    //   232: getfield queryOnlyVideoList : Ljava/util/List;
    //   235: aload #20
    //   237: invokeinterface contains : (Ljava/lang/Object;)Z
    //   242: ifne -> 309
    //   245: goto -> 145
    //   248: aload #22
    //   250: getfield chooseMode : I
    //   253: invokestatic ofAudio : ()I
    //   256: if_icmpne -> 309
    //   259: aload #20
    //   261: invokestatic isHasAudio : (Ljava/lang/String;)Z
    //   264: ifne -> 270
    //   267: goto -> 145
    //   270: aload #22
    //   272: getfield queryOnlyAudioList : Ljava/util/List;
    //   275: ifnull -> 309
    //   278: aload #22
    //   280: getfield queryOnlyAudioList : Ljava/util/List;
    //   283: invokeinterface size : ()I
    //   288: ifle -> 309
    //   291: aload #22
    //   293: getfield queryOnlyAudioList : Ljava/util/List;
    //   296: aload #20
    //   298: invokeinterface contains : (Ljava/lang/Object;)Z
    //   303: ifne -> 309
    //   306: goto -> 145
    //   309: aload #22
    //   311: getfield isGif : Z
    //   314: ifne -> 328
    //   317: aload #20
    //   319: invokestatic isHasGif : (Ljava/lang/String;)Z
    //   322: ifeq -> 328
    //   325: goto -> 145
    //   328: aload #23
    //   330: invokevirtual getAbsolutePath : ()Ljava/lang/String;
    //   333: astore #19
    //   335: aload #23
    //   337: invokevirtual length : ()J
    //   340: lstore #11
    //   342: lload #11
    //   344: lconst_0
    //   345: lcmp
    //   346: ifgt -> 352
    //   349: goto -> 145
    //   352: aload #17
    //   354: ifnull -> 388
    //   357: aload #17
    //   359: aload #19
    //   361: invokevirtual getBytes : ()[B
    //   364: invokevirtual update : ([B)V
    //   367: new java/math/BigInteger
    //   370: dup
    //   371: iconst_1
    //   372: aload #17
    //   374: invokevirtual digest : ()[B
    //   377: invokespecial <init> : (I[B)V
    //   380: invokevirtual longValue : ()J
    //   383: lstore #9
    //   385: goto -> 399
    //   388: aload #23
    //   390: invokevirtual lastModified : ()J
    //   393: ldc2_w 1000
    //   396: ldiv
    //   397: lstore #9
    //   399: aload #21
    //   401: invokevirtual getName : ()Ljava/lang/String;
    //   404: invokevirtual hashCode : ()I
    //   407: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   410: invokestatic toLong : (Ljava/lang/Object;)J
    //   413: lstore #15
    //   415: aload #23
    //   417: invokevirtual lastModified : ()J
    //   420: ldc2_w 1000
    //   423: ldiv
    //   424: lstore #13
    //   426: aload #20
    //   428: invokestatic isHasVideo : (Ljava/lang/String;)Z
    //   431: ifeq -> 472
    //   434: aload_0
    //   435: aload #19
    //   437: invokestatic getVideoSize : (Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/MediaExtraInfo;
    //   440: astore #24
    //   442: aload #24
    //   444: invokevirtual getWidth : ()I
    //   447: istore_3
    //   448: aload #24
    //   450: invokevirtual getHeight : ()I
    //   453: istore_2
    //   454: aload #24
    //   456: invokevirtual getDuration : ()J
    //   459: lstore #7
    //   461: iload_2
    //   462: istore #6
    //   464: iload_3
    //   465: istore_2
    //   466: iload #6
    //   468: istore_3
    //   469: goto -> 533
    //   472: aload #20
    //   474: invokestatic isHasAudio : (Ljava/lang/String;)Z
    //   477: ifeq -> 510
    //   480: aload_0
    //   481: aload #19
    //   483: invokestatic getAudioSize : (Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/MediaExtraInfo;
    //   486: astore #24
    //   488: aload #24
    //   490: invokevirtual getWidth : ()I
    //   493: istore_3
    //   494: aload #24
    //   496: invokevirtual getHeight : ()I
    //   499: istore_2
    //   500: aload #24
    //   502: invokevirtual getDuration : ()J
    //   505: lstore #7
    //   507: goto -> 461
    //   510: aload_0
    //   511: aload #19
    //   513: invokestatic getImageSize : (Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/MediaExtraInfo;
    //   516: astore #24
    //   518: aload #24
    //   520: invokevirtual getWidth : ()I
    //   523: istore_2
    //   524: aload #24
    //   526: invokevirtual getHeight : ()I
    //   529: istore_3
    //   530: lconst_0
    //   531: lstore #7
    //   533: aload #20
    //   535: invokestatic isHasVideo : (Ljava/lang/String;)Z
    //   538: ifne -> 555
    //   541: aload #20
    //   543: invokestatic isHasAudio : (Ljava/lang/String;)Z
    //   546: ifeq -> 552
    //   549: goto -> 555
    //   552: goto -> 611
    //   555: aload #22
    //   557: getfield filterVideoMinSecond : I
    //   560: ifle -> 578
    //   563: lload #7
    //   565: aload #22
    //   567: getfield filterVideoMinSecond : I
    //   570: i2l
    //   571: lcmp
    //   572: ifge -> 578
    //   575: goto -> 766
    //   578: aload #22
    //   580: getfield filterVideoMaxSecond : I
    //   583: ifle -> 601
    //   586: lload #7
    //   588: aload #22
    //   590: getfield filterVideoMaxSecond : I
    //   593: i2l
    //   594: lcmp
    //   595: ifle -> 601
    //   598: goto -> 608
    //   601: lload #7
    //   603: lconst_0
    //   604: lcmp
    //   605: ifne -> 611
    //   608: goto -> 575
    //   611: invokestatic create : ()Lcom/luck/picture/lib/entity/LocalMedia;
    //   614: astore #24
    //   616: aload #24
    //   618: lload #9
    //   620: invokevirtual setId : (J)V
    //   623: aload #24
    //   625: aload #19
    //   627: invokevirtual setPath : (Ljava/lang/String;)V
    //   630: aload #24
    //   632: aload #19
    //   634: invokevirtual setRealPath : (Ljava/lang/String;)V
    //   637: aload #24
    //   639: aload #23
    //   641: invokevirtual getName : ()Ljava/lang/String;
    //   644: invokevirtual setFileName : (Ljava/lang/String;)V
    //   647: aload #24
    //   649: aload #21
    //   651: invokevirtual getName : ()Ljava/lang/String;
    //   654: invokevirtual setParentFolderName : (Ljava/lang/String;)V
    //   657: aload #24
    //   659: lload #7
    //   661: invokevirtual setDuration : (J)V
    //   664: aload #24
    //   666: aload #22
    //   668: getfield chooseMode : I
    //   671: invokevirtual setChooseModel : (I)V
    //   674: aload #24
    //   676: aload #20
    //   678: invokevirtual setMimeType : (Ljava/lang/String;)V
    //   681: aload #24
    //   683: iload_2
    //   684: invokevirtual setWidth : (I)V
    //   687: aload #24
    //   689: iload_3
    //   690: invokevirtual setHeight : (I)V
    //   693: aload #24
    //   695: lload #11
    //   697: invokevirtual setSize : (J)V
    //   700: aload #24
    //   702: lload #15
    //   704: invokevirtual setBucketId : (J)V
    //   707: aload #24
    //   709: lload #13
    //   711: invokevirtual setDateAddedTime : (J)V
    //   714: aload #22
    //   716: getfield onQueryFilterListener : Lcom/luck/picture/lib/interfaces/OnQueryFilterListener;
    //   719: ifnull -> 740
    //   722: aload #22
    //   724: getfield onQueryFilterListener : Lcom/luck/picture/lib/interfaces/OnQueryFilterListener;
    //   727: aload #24
    //   729: invokeinterface onFilter : (Lcom/luck/picture/lib/entity/LocalMedia;)Z
    //   734: ifeq -> 740
    //   737: goto -> 608
    //   740: invokestatic isQ : ()Z
    //   743: ifeq -> 749
    //   746: goto -> 752
    //   749: aconst_null
    //   750: astore #19
    //   752: aload #24
    //   754: aload #19
    //   756: invokevirtual setSandboxPath : (Ljava/lang/String;)V
    //   759: aload_1
    //   760: aload #24
    //   762: invokevirtual add : (Ljava/lang/Object;)Z
    //   765: pop
    //   766: iinc #4, 1
    //   769: goto -> 99
    //   772: aload #20
    //   774: areturn
    // Exception table:
    //   from	to	target	type
    //   70	77	80	java/security/NoSuchAlgorithmException
  }
  
  public static LocalMediaFolder loadInAppSandboxFolderFile(Context paramContext, String paramString) {
    ArrayList<LocalMedia> arrayList = loadInAppSandboxFile(paramContext, paramString);
    if (arrayList != null && arrayList.size() > 0) {
      SortUtils.sortLocalMediaAddedTime(arrayList);
      LocalMedia localMedia = arrayList.get(0);
      LocalMediaFolder localMediaFolder = new LocalMediaFolder();
      localMediaFolder.setFolderName(localMedia.getParentFolderName());
      localMediaFolder.setFirstImagePath(localMedia.getPath());
      localMediaFolder.setFirstMimeType(localMedia.getMimeType());
      localMediaFolder.setBucketId(localMedia.getBucketId());
      localMediaFolder.setFolderTotalNum(arrayList.size());
      localMediaFolder.setData(arrayList);
    } else {
      paramContext = null;
    } 
    return (LocalMediaFolder)paramContext;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\loader\SandboxFileLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */