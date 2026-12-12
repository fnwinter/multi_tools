package com.luck.picture.lib.loader;

import android.content.Context;
import android.database.Cursor;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.LocalMediaFolder;
import com.luck.picture.lib.entity.MediaData;
import com.luck.picture.lib.interfaces.OnQueryAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryAllAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryDataResultListener;
import com.luck.picture.lib.thread.PictureThreadUtils;
import com.luck.picture.lib.utils.MediaUtils;
import com.luck.picture.lib.utils.PictureFileUtils;
import com.luck.picture.lib.utils.SdkVersionUtils;
import com.luck.picture.lib.utils.SortUtils;
import com.luck.picture.lib.utils.ValueOf;
import java.util.ArrayList;
import java.util.List;

public final class LocalMediaPageLoader extends IBridgeMediaLoader {
  public LocalMediaPageLoader(Context paramContext, SelectorConfig paramSelectorConfig) {
    super(paramContext, paramSelectorConfig);
  }
  
  private static String getFirstCoverMimeType(Cursor paramCursor) {
    return paramCursor.getString(paramCursor.getColumnIndexOrThrow("mime_type"));
  }
  
  private static String getFirstUri(Cursor paramCursor) {
    return MediaUtils.getRealPathUri(paramCursor.getLong(paramCursor.getColumnIndexOrThrow("_id")), paramCursor.getString(paramCursor.getColumnIndexOrThrow("mime_type")));
  }
  
  private static String getFirstUrl(Cursor paramCursor) {
    return paramCursor.getString(paramCursor.getColumnIndexOrThrow("_data"));
  }
  
  private String getPageSelection(long paramLong) {
    String str1 = getDurationCondition();
    String str2 = getFileSizeCondition();
    int i = (getConfig()).chooseMode;
    return (i != 0) ? ((i != 1) ? ((i != 2) ? ((i != 3) ? null : getPageSelectionArgsForAudioMediaCondition(paramLong, getAudioMimeTypeCondition(), str1, str2)) : getPageSelectionArgsForVideoMediaCondition(paramLong, getVideoMimeTypeCondition(), str1, str2)) : getPageSelectionArgsForImageMediaCondition(paramLong, getImageMimeTypeCondition(), str2)) : getPageSelectionArgsForAllMediaCondition(paramLong, getImageMimeTypeCondition(), getVideoMimeTypeCondition(), str1, str2);
  }
  
  private String[] getPageSelectionArgs(long paramLong) {
    int i = (getConfig()).chooseMode;
    return (i != 0) ? ((i != 1) ? ((i != 2) ? ((i != 3) ? null : getSelectionArgsForPageSingleMediaType(2, paramLong)) : getSelectionArgsForPageSingleMediaType(3, paramLong)) : getSelectionArgsForPageSingleMediaType(1, paramLong)) : ((paramLong == -1L) ? new String[] { String.valueOf(1), String.valueOf(3) } : new String[] { String.valueOf(1), String.valueOf(3), ValueOf.toString(Long.valueOf(paramLong)) });
  }
  
  private static String getPageSelectionArgsForAllMediaCondition(long paramLong, String paramString1, String paramString2, String paramString3, String paramString4) {
    StringBuilder stringBuilder = new StringBuilder("(media_type=?");
    stringBuilder.append(paramString1).append(" OR media_type=?").append(paramString2).append(" AND ").append(paramString3).append(") AND ");
    return (paramLong == -1L) ? stringBuilder.append(paramString4).toString() : stringBuilder.append("bucket_id=? AND ").append(paramString4).toString();
  }
  
  private static String getPageSelectionArgsForAudioMediaCondition(long paramLong, String paramString1, String paramString2, String paramString3) {
    StringBuilder stringBuilder = new StringBuilder("(media_type=?");
    stringBuilder.append(paramString1).append(" AND ").append(paramString2).append(") AND ");
    return (paramLong == -1L) ? stringBuilder.append(paramString3).toString() : stringBuilder.append("bucket_id=? AND ").append(paramString3).toString();
  }
  
  private static String getPageSelectionArgsForImageMediaCondition(long paramLong, String paramString1, String paramString2) {
    StringBuilder stringBuilder = new StringBuilder("(media_type=?");
    return (paramLong == -1L) ? stringBuilder.append(paramString1).append(") AND ").append(paramString2).toString() : stringBuilder.append(paramString1).append(") AND bucket_id=? AND ").append(paramString2).toString();
  }
  
  private static String getPageSelectionArgsForVideoMediaCondition(long paramLong, String paramString1, String paramString2, String paramString3) {
    StringBuilder stringBuilder = new StringBuilder("(media_type=?");
    stringBuilder.append(paramString1).append(" AND ").append(paramString2).append(") AND ");
    return (paramLong == -1L) ? stringBuilder.append(paramString3).toString() : stringBuilder.append("bucket_id=? AND ").append(paramString3).toString();
  }
  
  private String getSelectionArgsForAllMediaCondition(String paramString1, String paramString2, String paramString3, String paramString4) {
    StringBuilder stringBuilder = new StringBuilder("(media_type=?");
    stringBuilder.append(paramString3).append(" OR media_type=?").append(paramString4).append(" AND ").append(paramString1).append(") AND ").append(paramString2);
    return isWithAllQuery() ? stringBuilder.toString() : stringBuilder.append(") GROUP BY (bucket_id").toString();
  }
  
  private String getSelectionArgsForAudioMediaCondition(String paramString1, String paramString2) {
    StringBuilder stringBuilder = new StringBuilder();
    return isWithAllQuery() ? stringBuilder.append("media_type=?").append(paramString2).append(" AND ").append(paramString1).toString() : stringBuilder.append("(media_type=?").append(paramString2).append(") AND ").append(paramString1).append(") GROUP BY (bucket_id").toString();
  }
  
  private String getSelectionArgsForImageMediaCondition(String paramString1, String paramString2) {
    StringBuilder stringBuilder = new StringBuilder();
    return isWithAllQuery() ? stringBuilder.append("media_type=?").append(paramString2).append(" AND ").append(paramString1).toString() : stringBuilder.append("(media_type=?").append(paramString2).append(") AND ").append(paramString1).append(") GROUP BY (bucket_id").toString();
  }
  
  private static String[] getSelectionArgsForPageSingleMediaType(int paramInt, long paramLong) {
    String[] arrayOfString;
    if (paramLong == -1L) {
      arrayOfString = new String[1];
      arrayOfString[0] = String.valueOf(paramInt);
    } else {
      arrayOfString = new String[] { String.valueOf(paramInt), ValueOf.toString(Long.valueOf(paramLong)) };
    } 
    return arrayOfString;
  }
  
  private String getSelectionArgsForVideoMediaCondition(String paramString1, String paramString2) {
    StringBuilder stringBuilder = new StringBuilder();
    return isWithAllQuery() ? stringBuilder.append("media_type=?").append(paramString2).append(" AND ").append(paramString1).toString() : stringBuilder.append("(media_type=?").append(paramString2).append(") AND ").append(paramString1).append(") GROUP BY (bucket_id").toString();
  }
  
  private boolean isWithAllQuery() {
    return SdkVersionUtils.isQ() ? true : (getConfig()).isPageSyncAsCount;
  }
  
  private void synchronousFirstCover(List<LocalMediaFolder> paramList) {
    for (byte b = 0; b < paramList.size(); b++) {
      LocalMediaFolder localMediaFolder = paramList.get(b);
      if (localMediaFolder != null) {
        String str = getAlbumFirstCover(localMediaFolder.getBucketId());
        if (!TextUtils.isEmpty(str))
          localMediaFolder.setFirstImagePath(str); 
      } 
    } 
  }
  
  public String getAlbumFirstCover(long paramLong) {
    // Byte code:
    //   0: aconst_null
    //   1: astore #5
    //   3: invokestatic isR : ()Z
    //   6: istore_3
    //   7: iload_3
    //   8: ifeq -> 72
    //   11: aload_0
    //   12: lload_1
    //   13: invokespecial getPageSelection : (J)Ljava/lang/String;
    //   16: aload_0
    //   17: lload_1
    //   18: invokespecial getPageSelectionArgs : (J)[Ljava/lang/String;
    //   21: iconst_1
    //   22: iconst_0
    //   23: aload_0
    //   24: invokevirtual getSortOrder : ()Ljava/lang/String;
    //   27: invokestatic createQueryArgsBundle : (Ljava/lang/String;[Ljava/lang/String;IILjava/lang/String;)Landroid/os/Bundle;
    //   30: astore #4
    //   32: aload_0
    //   33: invokevirtual getContext : ()Landroid/content/Context;
    //   36: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   39: getstatic com/luck/picture/lib/loader/LocalMediaPageLoader.QUERY_URI : Landroid/net/Uri;
    //   42: iconst_3
    //   43: anewarray java/lang/String
    //   46: dup
    //   47: iconst_0
    //   48: ldc '_id'
    //   50: aastore
    //   51: dup
    //   52: iconst_1
    //   53: ldc 'mime_type'
    //   55: aastore
    //   56: dup
    //   57: iconst_2
    //   58: ldc '_data'
    //   60: aastore
    //   61: aload #4
    //   63: aconst_null
    //   64: invokevirtual query : (Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    //   67: astore #4
    //   69: goto -> 166
    //   72: new java/lang/StringBuilder
    //   75: astore #4
    //   77: aload #4
    //   79: invokespecial <init> : ()V
    //   82: aload #4
    //   84: aload_0
    //   85: invokevirtual getSortOrder : ()Ljava/lang/String;
    //   88: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   91: ldc ' limit 1 offset 0'
    //   93: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   96: invokevirtual toString : ()Ljava/lang/String;
    //   99: astore #8
    //   101: aload_0
    //   102: invokevirtual getContext : ()Landroid/content/Context;
    //   105: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   108: astore #9
    //   110: getstatic com/luck/picture/lib/loader/LocalMediaPageLoader.QUERY_URI : Landroid/net/Uri;
    //   113: astore #4
    //   115: aload_0
    //   116: lload_1
    //   117: invokespecial getPageSelection : (J)Ljava/lang/String;
    //   120: astore #7
    //   122: aload_0
    //   123: lload_1
    //   124: invokespecial getPageSelectionArgs : (J)[Ljava/lang/String;
    //   127: astore #6
    //   129: aload #9
    //   131: aload #4
    //   133: iconst_3
    //   134: anewarray java/lang/String
    //   137: dup
    //   138: iconst_0
    //   139: ldc '_id'
    //   141: aastore
    //   142: dup
    //   143: iconst_1
    //   144: ldc 'mime_type'
    //   146: aastore
    //   147: dup
    //   148: iconst_2
    //   149: ldc '_data'
    //   151: aastore
    //   152: aload #7
    //   154: aload #6
    //   156: aload #8
    //   158: invokevirtual query : (Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    //   161: astore #4
    //   163: goto -> 69
    //   166: aload #4
    //   168: ifnull -> 351
    //   171: aload #4
    //   173: astore #5
    //   175: aload #4
    //   177: invokeinterface getCount : ()I
    //   182: ifle -> 351
    //   185: aload #4
    //   187: astore #5
    //   189: aload #4
    //   191: invokeinterface moveToFirst : ()Z
    //   196: ifeq -> 322
    //   199: aload #4
    //   201: astore #5
    //   203: aload #4
    //   205: aload #4
    //   207: ldc '_id'
    //   209: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
    //   214: invokeinterface getLong : (I)J
    //   219: lstore_1
    //   220: aload #4
    //   222: astore #5
    //   224: aload #4
    //   226: aload #4
    //   228: ldc 'mime_type'
    //   230: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
    //   235: invokeinterface getString : (I)Ljava/lang/String;
    //   240: astore #6
    //   242: aload #4
    //   244: astore #5
    //   246: invokestatic isQ : ()Z
    //   249: ifeq -> 271
    //   252: aload #4
    //   254: astore #5
    //   256: lload_1
    //   257: aload #6
    //   259: invokestatic getRealPathUri : (JLjava/lang/String;)Ljava/lang/String;
    //   262: astore #6
    //   264: aload #6
    //   266: astore #5
    //   268: goto -> 297
    //   271: aload #4
    //   273: astore #5
    //   275: aload #4
    //   277: aload #4
    //   279: ldc '_data'
    //   281: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
    //   286: invokeinterface getString : (I)Ljava/lang/String;
    //   291: astore #6
    //   293: aload #6
    //   295: astore #5
    //   297: aload #4
    //   299: ifnull -> 319
    //   302: aload #4
    //   304: invokeinterface isClosed : ()Z
    //   309: ifne -> 319
    //   312: aload #4
    //   314: invokeinterface close : ()V
    //   319: aload #5
    //   321: areturn
    //   322: aload #4
    //   324: ifnull -> 344
    //   327: aload #4
    //   329: invokeinterface isClosed : ()Z
    //   334: ifne -> 344
    //   337: aload #4
    //   339: invokeinterface close : ()V
    //   344: aconst_null
    //   345: areturn
    //   346: astore #6
    //   348: goto -> 379
    //   351: aload #4
    //   353: ifnull -> 410
    //   356: aload #4
    //   358: invokeinterface isClosed : ()Z
    //   363: ifne -> 410
    //   366: goto -> 403
    //   369: astore #4
    //   371: goto -> 414
    //   374: astore #6
    //   376: aconst_null
    //   377: astore #4
    //   379: aload #4
    //   381: astore #5
    //   383: aload #6
    //   385: invokevirtual printStackTrace : ()V
    //   388: aload #4
    //   390: ifnull -> 410
    //   393: aload #4
    //   395: invokeinterface isClosed : ()Z
    //   400: ifne -> 410
    //   403: aload #4
    //   405: invokeinterface close : ()V
    //   410: aconst_null
    //   411: areturn
    //   412: astore #4
    //   414: aload #5
    //   416: ifnull -> 436
    //   419: aload #5
    //   421: invokeinterface isClosed : ()Z
    //   426: ifne -> 436
    //   429: aload #5
    //   431: invokeinterface close : ()V
    //   436: aload #4
    //   438: athrow
    // Exception table:
    //   from	to	target	type
    //   3	7	374	java/lang/Exception
    //   3	7	369	finally
    //   11	69	374	java/lang/Exception
    //   11	69	369	finally
    //   72	163	374	java/lang/Exception
    //   72	163	369	finally
    //   175	185	346	java/lang/Exception
    //   175	185	412	finally
    //   189	199	346	java/lang/Exception
    //   189	199	412	finally
    //   203	220	346	java/lang/Exception
    //   203	220	412	finally
    //   224	242	346	java/lang/Exception
    //   224	242	412	finally
    //   246	252	346	java/lang/Exception
    //   246	252	412	finally
    //   256	264	346	java/lang/Exception
    //   256	264	412	finally
    //   275	293	346	java/lang/Exception
    //   275	293	412	finally
    //   383	388	412	finally
  }
  
  protected String getSelection() {
    String str1 = getDurationCondition();
    String str2 = getFileSizeCondition();
    int i = (getConfig()).chooseMode;
    return (i != 0) ? ((i != 1) ? ((i != 2) ? ((i != 3) ? null : getSelectionArgsForAudioMediaCondition(str1, getAudioMimeTypeCondition())) : getSelectionArgsForVideoMediaCondition(str1, getVideoMimeTypeCondition())) : getSelectionArgsForImageMediaCondition(str2, getImageMimeTypeCondition())) : getSelectionArgsForAllMediaCondition(str1, str2, getImageMimeTypeCondition(), getVideoMimeTypeCondition());
  }
  
  protected String[] getSelectionArgs() {
    int i = (getConfig()).chooseMode;
    return (i != 0) ? ((i != 1) ? ((i != 2) ? ((i != 3) ? null : new String[] { String.valueOf(2) }) : new String[] { String.valueOf(3) }) : new String[] { String.valueOf(1) }) : new String[] { String.valueOf(1), String.valueOf(3) };
  }
  
  protected String getSortOrder() {
    String str;
    if (TextUtils.isEmpty((getConfig()).sortOrder)) {
      str = "date_modified DESC";
    } else {
      str = (getConfig()).sortOrder;
    } 
    return str;
  }
  
  public void loadAllAlbum(final OnQueryAllAlbumListener<LocalMediaFolder> query) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<List<LocalMediaFolder>>() {
          final LocalMediaPageLoader this$0;
          
          final OnQueryAllAlbumListener val$query;
          
          public List<LocalMediaFolder> doInBackground() {
            // Byte code:
            //   0: aload_0
            //   1: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   4: invokevirtual getContext : ()Landroid/content/Context;
            //   7: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
            //   10: astore #12
            //   12: getstatic com/luck/picture/lib/loader/IBridgeMediaLoader.QUERY_URI : Landroid/net/Uri;
            //   15: astore #11
            //   17: aload_0
            //   18: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   21: invokestatic access$200 : (Lcom/luck/picture/lib/loader/LocalMediaPageLoader;)Z
            //   24: ifeq -> 35
            //   27: getstatic com/luck/picture/lib/loader/IBridgeMediaLoader.PROJECTION : [Ljava/lang/String;
            //   30: astore #10
            //   32: goto -> 40
            //   35: getstatic com/luck/picture/lib/loader/IBridgeMediaLoader.ALL_PROJECTION : [Ljava/lang/String;
            //   38: astore #10
            //   40: aload #12
            //   42: aload #11
            //   44: aload #10
            //   46: aload_0
            //   47: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   50: invokevirtual getSelection : ()Ljava/lang/String;
            //   53: aload_0
            //   54: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   57: invokevirtual getSelectionArgs : ()[Ljava/lang/String;
            //   60: aload_0
            //   61: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   64: invokevirtual getSortOrder : ()Ljava/lang/String;
            //   67: invokevirtual query : (Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
            //   70: astore #13
            //   72: aload #13
            //   74: ifnull -> 1318
            //   77: aload #13
            //   79: invokeinterface getCount : ()I
            //   84: istore_1
            //   85: new java/util/ArrayList
            //   88: astore #14
            //   90: aload #14
            //   92: invokespecial <init> : ()V
            //   95: iload_1
            //   96: ifle -> 1318
            //   99: aload_0
            //   100: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   103: invokestatic access$200 : (Lcom/luck/picture/lib/loader/LocalMediaPageLoader;)Z
            //   106: istore #9
            //   108: ldc 'bucket_id'
            //   110: astore #11
            //   112: ldc 'mime_type'
            //   114: astore #10
            //   116: iload #9
            //   118: ifeq -> 522
            //   121: new java/util/HashMap
            //   124: astore #15
            //   126: aload #15
            //   128: invokespecial <init> : ()V
            //   131: new java/util/HashSet
            //   134: astore #16
            //   136: aload #16
            //   138: invokespecial <init> : ()V
            //   141: aload #13
            //   143: invokeinterface moveToNext : ()Z
            //   148: ifeq -> 455
            //   151: aload_0
            //   152: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   155: invokevirtual getConfig : ()Lcom/luck/picture/lib/config/SelectorConfig;
            //   158: getfield isPageSyncAsCount : Z
            //   161: ifeq -> 189
            //   164: aload_0
            //   165: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   168: aload #13
            //   170: iconst_1
            //   171: invokevirtual parseLocalMedia : (Landroid/database/Cursor;Z)Lcom/luck/picture/lib/entity/LocalMedia;
            //   174: astore #12
            //   176: aload #12
            //   178: ifnonnull -> 184
            //   181: goto -> 141
            //   184: aload #12
            //   186: invokevirtual recycle : ()V
            //   189: aload #13
            //   191: aload #13
            //   193: aload #11
            //   195: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
            //   200: invokeinterface getLong : (I)J
            //   205: lstore #7
            //   207: aload #15
            //   209: lload #7
            //   211: invokestatic valueOf : (J)Ljava/lang/Long;
            //   214: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
            //   219: checkcast java/lang/Long
            //   222: astore #12
            //   224: aload #12
            //   226: ifnonnull -> 238
            //   229: lconst_1
            //   230: invokestatic valueOf : (J)Ljava/lang/Long;
            //   233: astore #12
            //   235: goto -> 250
            //   238: aload #12
            //   240: invokevirtual longValue : ()J
            //   243: lconst_1
            //   244: ladd
            //   245: invokestatic valueOf : (J)Ljava/lang/Long;
            //   248: astore #12
            //   250: aload #15
            //   252: lload #7
            //   254: invokestatic valueOf : (J)Ljava/lang/Long;
            //   257: aload #12
            //   259: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
            //   264: pop
            //   265: aload #16
            //   267: lload #7
            //   269: invokestatic valueOf : (J)Ljava/lang/Long;
            //   272: invokeinterface contains : (Ljava/lang/Object;)Z
            //   277: ifeq -> 283
            //   280: goto -> 141
            //   283: new com/luck/picture/lib/entity/LocalMediaFolder
            //   286: astore #12
            //   288: aload #12
            //   290: invokespecial <init> : ()V
            //   293: aload #12
            //   295: lload #7
            //   297: invokevirtual setBucketId : (J)V
            //   300: aload #13
            //   302: aload #13
            //   304: ldc 'bucket_display_name'
            //   306: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
            //   311: invokeinterface getString : (I)Ljava/lang/String;
            //   316: astore #17
            //   318: aload #13
            //   320: aload #13
            //   322: aload #10
            //   324: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
            //   329: invokeinterface getString : (I)Ljava/lang/String;
            //   334: astore #18
            //   336: aload #15
            //   338: lload #7
            //   340: invokestatic valueOf : (J)Ljava/lang/Long;
            //   343: invokeinterface containsKey : (Ljava/lang/Object;)Z
            //   348: ifne -> 354
            //   351: goto -> 141
            //   354: aload #15
            //   356: lload #7
            //   358: invokestatic valueOf : (J)Ljava/lang/Long;
            //   361: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
            //   366: checkcast java/lang/Long
            //   369: invokevirtual longValue : ()J
            //   372: lstore #5
            //   374: aload #13
            //   376: aload #13
            //   378: ldc '_id'
            //   380: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
            //   385: invokeinterface getLong : (I)J
            //   390: lstore_3
            //   391: aload #12
            //   393: aload #17
            //   395: invokevirtual setFolderName : (Ljava/lang/String;)V
            //   398: aload #12
            //   400: lload #5
            //   402: invokestatic valueOf : (J)Ljava/lang/Long;
            //   405: invokestatic toInt : (Ljava/lang/Object;)I
            //   408: invokevirtual setFolderTotalNum : (I)V
            //   411: aload #12
            //   413: lload_3
            //   414: aload #18
            //   416: invokestatic getRealPathUri : (JLjava/lang/String;)Ljava/lang/String;
            //   419: invokevirtual setFirstImagePath : (Ljava/lang/String;)V
            //   422: aload #12
            //   424: aload #18
            //   426: invokevirtual setFirstMimeType : (Ljava/lang/String;)V
            //   429: aload #14
            //   431: aload #12
            //   433: invokeinterface add : (Ljava/lang/Object;)Z
            //   438: pop
            //   439: aload #16
            //   441: lload #7
            //   443: invokestatic valueOf : (J)Ljava/lang/Long;
            //   446: invokeinterface add : (Ljava/lang/Object;)Z
            //   451: pop
            //   452: goto -> 141
            //   455: aload #14
            //   457: invokeinterface iterator : ()Ljava/util/Iterator;
            //   462: astore #10
            //   464: iconst_0
            //   465: istore_1
            //   466: iload_1
            //   467: istore_2
            //   468: aload #10
            //   470: invokeinterface hasNext : ()Z
            //   475: ifeq -> 697
            //   478: aload #10
            //   480: invokeinterface next : ()Ljava/lang/Object;
            //   485: checkcast com/luck/picture/lib/entity/LocalMediaFolder
            //   488: astore #11
            //   490: aload #15
            //   492: aload #11
            //   494: invokevirtual getBucketId : ()J
            //   497: invokestatic valueOf : (J)Ljava/lang/Long;
            //   500: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
            //   505: invokestatic toInt : (Ljava/lang/Object;)I
            //   508: istore_2
            //   509: aload #11
            //   511: iload_2
            //   512: invokevirtual setFolderTotalNum : (I)V
            //   515: iload_1
            //   516: iload_2
            //   517: iadd
            //   518: istore_1
            //   519: goto -> 466
            //   522: ldc 'bucket_id'
            //   524: astore #10
            //   526: ldc 'mime_type'
            //   528: astore #11
            //   530: aload #13
            //   532: invokeinterface moveToFirst : ()Z
            //   537: pop
            //   538: iconst_0
            //   539: istore_1
            //   540: aload #13
            //   542: aload #13
            //   544: ldc '_data'
            //   546: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
            //   551: invokeinterface getString : (I)Ljava/lang/String;
            //   556: astore #17
            //   558: aload #13
            //   560: aload #13
            //   562: ldc 'bucket_display_name'
            //   564: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
            //   569: invokeinterface getString : (I)Ljava/lang/String;
            //   574: astore #15
            //   576: aload #13
            //   578: aload #13
            //   580: aload #11
            //   582: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
            //   587: invokeinterface getString : (I)Ljava/lang/String;
            //   592: astore #16
            //   594: aload #13
            //   596: aload #13
            //   598: aload #10
            //   600: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
            //   605: invokeinterface getLong : (I)J
            //   610: lstore_3
            //   611: aload #13
            //   613: aload #13
            //   615: ldc 'count'
            //   617: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
            //   622: invokeinterface getInt : (I)I
            //   627: istore_2
            //   628: new com/luck/picture/lib/entity/LocalMediaFolder
            //   631: astore #12
            //   633: aload #12
            //   635: invokespecial <init> : ()V
            //   638: aload #12
            //   640: lload_3
            //   641: invokevirtual setBucketId : (J)V
            //   644: aload #12
            //   646: aload #17
            //   648: invokevirtual setFirstImagePath : (Ljava/lang/String;)V
            //   651: aload #12
            //   653: aload #15
            //   655: invokevirtual setFolderName : (Ljava/lang/String;)V
            //   658: aload #12
            //   660: aload #16
            //   662: invokevirtual setFirstMimeType : (Ljava/lang/String;)V
            //   665: aload #12
            //   667: iload_2
            //   668: invokevirtual setFolderTotalNum : (I)V
            //   671: aload #14
            //   673: aload #12
            //   675: invokeinterface add : (Ljava/lang/Object;)Z
            //   680: pop
            //   681: iload_1
            //   682: iload_2
            //   683: iadd
            //   684: istore_1
            //   685: aload #13
            //   687: invokeinterface moveToNext : ()Z
            //   692: ifne -> 1220
            //   695: iload_1
            //   696: istore_2
            //   697: new com/luck/picture/lib/entity/LocalMediaFolder
            //   700: astore #11
            //   702: aload #11
            //   704: invokespecial <init> : ()V
            //   707: aload_0
            //   708: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   711: invokevirtual getContext : ()Landroid/content/Context;
            //   714: aload_0
            //   715: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   718: invokevirtual getConfig : ()Lcom/luck/picture/lib/config/SelectorConfig;
            //   721: getfield sandboxDir : Ljava/lang/String;
            //   724: invokestatic loadInAppSandboxFolderFile : (Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/LocalMediaFolder;
            //   727: astore #12
            //   729: aload #12
            //   731: ifnull -> 954
            //   734: aload #14
            //   736: aload #12
            //   738: invokeinterface add : (Ljava/lang/Object;)Z
            //   743: pop
            //   744: aload #12
            //   746: invokevirtual getFirstImagePath : ()Ljava/lang/String;
            //   749: astore #10
            //   751: new java/io/File
            //   754: astore #15
            //   756: aload #15
            //   758: aload #10
            //   760: invokespecial <init> : (Ljava/lang/String;)V
            //   763: aload #15
            //   765: invokevirtual lastModified : ()J
            //   768: lstore #5
            //   770: iload_2
            //   771: aload #12
            //   773: invokevirtual getFolderTotalNum : ()I
            //   776: iadd
            //   777: istore_2
            //   778: new java/util/ArrayList
            //   781: astore #10
            //   783: aload #10
            //   785: invokespecial <init> : ()V
            //   788: aload #11
            //   790: aload #10
            //   792: invokevirtual setData : (Ljava/util/ArrayList;)V
            //   795: iload_2
            //   796: istore_1
            //   797: aload #13
            //   799: invokeinterface moveToFirst : ()Z
            //   804: ifeq -> 1008
            //   807: invokestatic isQ : ()Z
            //   810: ifeq -> 823
            //   813: aload #13
            //   815: invokestatic access$300 : (Landroid/database/Cursor;)Ljava/lang/String;
            //   818: astore #10
            //   820: goto -> 830
            //   823: aload #13
            //   825: invokestatic access$400 : (Landroid/database/Cursor;)Ljava/lang/String;
            //   828: astore #10
            //   830: aload #11
            //   832: aload #10
            //   834: invokevirtual setFirstImagePath : (Ljava/lang/String;)V
            //   837: aload #11
            //   839: aload #13
            //   841: invokestatic access$500 : (Landroid/database/Cursor;)Ljava/lang/String;
            //   844: invokevirtual setFirstMimeType : (Ljava/lang/String;)V
            //   847: aload #11
            //   849: invokevirtual getFirstImagePath : ()Ljava/lang/String;
            //   852: invokestatic isContent : (Ljava/lang/String;)Z
            //   855: ifeq -> 899
            //   858: aload_0
            //   859: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   862: invokevirtual getContext : ()Landroid/content/Context;
            //   865: aload #11
            //   867: invokevirtual getFirstImagePath : ()Ljava/lang/String;
            //   870: invokestatic parse : (Ljava/lang/String;)Landroid/net/Uri;
            //   873: invokestatic getPath : (Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
            //   876: astore #15
            //   878: new java/io/File
            //   881: astore #10
            //   883: aload #10
            //   885: aload #15
            //   887: invokespecial <init> : (Ljava/lang/String;)V
            //   890: aload #10
            //   892: invokevirtual lastModified : ()J
            //   895: lstore_3
            //   896: goto -> 920
            //   899: new java/io/File
            //   902: astore #10
            //   904: aload #10
            //   906: aload #11
            //   908: invokevirtual getFirstImagePath : ()Ljava/lang/String;
            //   911: invokespecial <init> : (Ljava/lang/String;)V
            //   914: aload #10
            //   916: invokevirtual lastModified : ()J
            //   919: lstore_3
            //   920: iload_2
            //   921: istore_1
            //   922: lload #5
            //   924: lload_3
            //   925: lcmp
            //   926: ifle -> 1008
            //   929: aload #11
            //   931: aload #12
            //   933: invokevirtual getFirstImagePath : ()Ljava/lang/String;
            //   936: invokevirtual setFirstImagePath : (Ljava/lang/String;)V
            //   939: aload #11
            //   941: aload #12
            //   943: invokevirtual getFirstMimeType : ()Ljava/lang/String;
            //   946: invokevirtual setFirstMimeType : (Ljava/lang/String;)V
            //   949: iload_2
            //   950: istore_1
            //   951: goto -> 1008
            //   954: iload_2
            //   955: istore_1
            //   956: aload #13
            //   958: invokeinterface moveToFirst : ()Z
            //   963: ifeq -> 1008
            //   966: invokestatic isQ : ()Z
            //   969: ifeq -> 982
            //   972: aload #13
            //   974: invokestatic access$300 : (Landroid/database/Cursor;)Ljava/lang/String;
            //   977: astore #10
            //   979: goto -> 989
            //   982: aload #13
            //   984: invokestatic access$400 : (Landroid/database/Cursor;)Ljava/lang/String;
            //   987: astore #10
            //   989: aload #11
            //   991: aload #10
            //   993: invokevirtual setFirstImagePath : (Ljava/lang/String;)V
            //   996: aload #11
            //   998: aload #13
            //   1000: invokestatic access$500 : (Landroid/database/Cursor;)Ljava/lang/String;
            //   1003: invokevirtual setFirstMimeType : (Ljava/lang/String;)V
            //   1006: iload_2
            //   1007: istore_1
            //   1008: iload_1
            //   1009: ifne -> 1037
            //   1012: aload #13
            //   1014: ifnull -> 1034
            //   1017: aload #13
            //   1019: invokeinterface isClosed : ()Z
            //   1024: ifne -> 1034
            //   1027: aload #13
            //   1029: invokeinterface close : ()V
            //   1034: aload #14
            //   1036: areturn
            //   1037: aload #14
            //   1039: invokestatic sortFolder : (Ljava/util/List;)V
            //   1042: aload #11
            //   1044: iload_1
            //   1045: invokevirtual setFolderTotalNum : (I)V
            //   1048: aload #11
            //   1050: ldc2_w -1
            //   1053: invokevirtual setBucketId : (J)V
            //   1056: aload_0
            //   1057: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   1060: invokevirtual getConfig : ()Lcom/luck/picture/lib/config/SelectorConfig;
            //   1063: getfield defaultAlbumName : Ljava/lang/String;
            //   1066: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
            //   1069: ifeq -> 1128
            //   1072: aload_0
            //   1073: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   1076: invokevirtual getConfig : ()Lcom/luck/picture/lib/config/SelectorConfig;
            //   1079: getfield chooseMode : I
            //   1082: invokestatic ofAudio : ()I
            //   1085: if_icmpne -> 1112
            //   1088: aload_0
            //   1089: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   1092: invokevirtual getContext : ()Landroid/content/Context;
            //   1095: astore #10
            //   1097: getstatic com/luck/picture/lib/R$string.ps_all_audio : I
            //   1100: istore_1
            //   1101: aload #10
            //   1103: iload_1
            //   1104: invokevirtual getString : (I)Ljava/lang/String;
            //   1107: astore #10
            //   1109: goto -> 1140
            //   1112: aload_0
            //   1113: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   1116: invokevirtual getContext : ()Landroid/content/Context;
            //   1119: astore #10
            //   1121: getstatic com/luck/picture/lib/R$string.ps_camera_roll : I
            //   1124: istore_1
            //   1125: goto -> 1101
            //   1128: aload_0
            //   1129: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   1132: invokevirtual getConfig : ()Lcom/luck/picture/lib/config/SelectorConfig;
            //   1135: getfield defaultAlbumName : Ljava/lang/String;
            //   1138: astore #10
            //   1140: aload #11
            //   1142: aload #10
            //   1144: invokevirtual setFolderName : (Ljava/lang/String;)V
            //   1147: aload #14
            //   1149: iconst_0
            //   1150: aload #11
            //   1152: invokeinterface add : (ILjava/lang/Object;)V
            //   1157: aload_0
            //   1158: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   1161: invokevirtual getConfig : ()Lcom/luck/picture/lib/config/SelectorConfig;
            //   1164: getfield isSyncCover : Z
            //   1167: ifeq -> 1195
            //   1170: aload_0
            //   1171: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   1174: invokevirtual getConfig : ()Lcom/luck/picture/lib/config/SelectorConfig;
            //   1177: getfield chooseMode : I
            //   1180: invokestatic ofAll : ()I
            //   1183: if_icmpne -> 1195
            //   1186: aload_0
            //   1187: getfield this$0 : Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
            //   1190: aload #14
            //   1192: invokestatic access$600 : (Lcom/luck/picture/lib/loader/LocalMediaPageLoader;Ljava/util/List;)V
            //   1195: aload #13
            //   1197: ifnull -> 1217
            //   1200: aload #13
            //   1202: invokeinterface isClosed : ()Z
            //   1207: ifne -> 1217
            //   1210: aload #13
            //   1212: invokeinterface close : ()V
            //   1217: aload #14
            //   1219: areturn
            //   1220: goto -> 540
            //   1223: astore #10
            //   1225: goto -> 1293
            //   1228: astore #10
            //   1230: aload #10
            //   1232: invokevirtual printStackTrace : ()V
            //   1235: getstatic com/luck/picture/lib/loader/IBridgeMediaLoader.TAG : Ljava/lang/String;
            //   1238: astore #12
            //   1240: new java/lang/StringBuilder
            //   1243: astore #11
            //   1245: aload #11
            //   1247: invokespecial <init> : ()V
            //   1250: aload #12
            //   1252: aload #11
            //   1254: ldc_w 'loadAllMedia Data Error: '
            //   1257: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
            //   1260: aload #10
            //   1262: invokevirtual getMessage : ()Ljava/lang/String;
            //   1265: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
            //   1268: invokevirtual toString : ()Ljava/lang/String;
            //   1271: invokestatic i : (Ljava/lang/String;Ljava/lang/String;)I
            //   1274: pop
            //   1275: aload #13
            //   1277: ifnull -> 1340
            //   1280: aload #13
            //   1282: invokeinterface isClosed : ()Z
            //   1287: ifne -> 1340
            //   1290: goto -> 1333
            //   1293: aload #13
            //   1295: ifnull -> 1315
            //   1298: aload #13
            //   1300: invokeinterface isClosed : ()Z
            //   1305: ifne -> 1315
            //   1308: aload #13
            //   1310: invokeinterface close : ()V
            //   1315: aload #10
            //   1317: athrow
            //   1318: aload #13
            //   1320: ifnull -> 1340
            //   1323: aload #13
            //   1325: invokeinterface isClosed : ()Z
            //   1330: ifne -> 1340
            //   1333: aload #13
            //   1335: invokeinterface close : ()V
            //   1340: new java/util/ArrayList
            //   1343: dup
            //   1344: invokespecial <init> : ()V
            //   1347: areturn
            // Exception table:
            //   from	to	target	type
            //   77	95	1228	java/lang/Exception
            //   77	95	1223	finally
            //   99	108	1228	java/lang/Exception
            //   99	108	1223	finally
            //   121	141	1228	java/lang/Exception
            //   121	141	1223	finally
            //   141	176	1228	java/lang/Exception
            //   141	176	1223	finally
            //   184	189	1228	java/lang/Exception
            //   184	189	1223	finally
            //   189	224	1228	java/lang/Exception
            //   189	224	1223	finally
            //   229	235	1228	java/lang/Exception
            //   229	235	1223	finally
            //   238	250	1228	java/lang/Exception
            //   238	250	1223	finally
            //   250	280	1228	java/lang/Exception
            //   250	280	1223	finally
            //   283	351	1228	java/lang/Exception
            //   283	351	1223	finally
            //   354	452	1228	java/lang/Exception
            //   354	452	1223	finally
            //   455	464	1228	java/lang/Exception
            //   455	464	1223	finally
            //   468	515	1228	java/lang/Exception
            //   468	515	1223	finally
            //   530	538	1228	java/lang/Exception
            //   530	538	1223	finally
            //   540	681	1228	java/lang/Exception
            //   540	681	1223	finally
            //   685	695	1228	java/lang/Exception
            //   685	695	1223	finally
            //   697	729	1228	java/lang/Exception
            //   697	729	1223	finally
            //   734	795	1228	java/lang/Exception
            //   734	795	1223	finally
            //   797	820	1228	java/lang/Exception
            //   797	820	1223	finally
            //   823	830	1228	java/lang/Exception
            //   823	830	1223	finally
            //   830	896	1228	java/lang/Exception
            //   830	896	1223	finally
            //   899	920	1228	java/lang/Exception
            //   899	920	1223	finally
            //   929	949	1228	java/lang/Exception
            //   929	949	1223	finally
            //   956	979	1228	java/lang/Exception
            //   956	979	1223	finally
            //   982	989	1228	java/lang/Exception
            //   982	989	1223	finally
            //   989	1006	1228	java/lang/Exception
            //   989	1006	1223	finally
            //   1037	1101	1228	java/lang/Exception
            //   1037	1101	1223	finally
            //   1101	1109	1228	java/lang/Exception
            //   1101	1109	1223	finally
            //   1112	1125	1228	java/lang/Exception
            //   1112	1125	1223	finally
            //   1128	1140	1228	java/lang/Exception
            //   1128	1140	1223	finally
            //   1140	1195	1228	java/lang/Exception
            //   1140	1195	1223	finally
            //   1230	1275	1223	finally
          }
          
          public void onSuccess(List<LocalMediaFolder> param1List) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            LocalMedia.destroyPool();
            OnQueryAllAlbumListener onQueryAllAlbumListener = query;
            if (onQueryAllAlbumListener != null)
              onQueryAllAlbumListener.onComplete(param1List); 
          }
        });
  }
  
  public void loadOnlyInAppDirAllMedia(final OnQueryAlbumListener<LocalMediaFolder> query) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<LocalMediaFolder>() {
          final LocalMediaPageLoader this$0;
          
          final OnQueryAlbumListener val$query;
          
          public LocalMediaFolder doInBackground() {
            return SandboxFileLoader.loadInAppSandboxFolderFile(LocalMediaPageLoader.this.getContext(), (LocalMediaPageLoader.this.getConfig()).sandboxDir);
          }
          
          public void onSuccess(LocalMediaFolder param1LocalMediaFolder) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            OnQueryAlbumListener onQueryAlbumListener = query;
            if (onQueryAlbumListener != null)
              onQueryAlbumListener.onComplete(param1LocalMediaFolder); 
          }
        });
  }
  
  public void loadPageMediaData(final long bucketId, final int page, final int pageSize, final OnQueryDataResultListener<LocalMedia> listener) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<MediaData>() {
          final LocalMediaPageLoader this$0;
          
          final long val$bucketId;
          
          final OnQueryDataResultListener val$listener;
          
          final int val$page;
          
          final int val$pageSize;
          
          public MediaData doInBackground() {
            Exception exception;
            Cursor cursor3 = null;
            Cursor cursor4 = null;
            Cursor cursor1 = cursor4;
            Cursor cursor2 = cursor3;
            try {
              Cursor cursor;
              boolean bool1 = SdkVersionUtils.isR();
              boolean bool = true;
              if (bool1) {
                cursor1 = cursor4;
                cursor2 = cursor3;
                String str = LocalMediaPageLoader.this.getPageSelection(bucketId);
                cursor1 = cursor4;
                cursor2 = cursor3;
                String[] arrayOfString = LocalMediaPageLoader.this.getPageSelectionArgs(bucketId);
                cursor1 = cursor4;
                cursor2 = cursor3;
                int i = pageSize;
                cursor1 = cursor4;
                cursor2 = cursor3;
                Bundle bundle = MediaUtils.createQueryArgsBundle(str, arrayOfString, i, (page - 1) * i, LocalMediaPageLoader.this.getSortOrder());
                cursor1 = cursor4;
                cursor2 = cursor3;
                cursor = LocalMediaPageLoader.this.getContext().getContentResolver().query(IBridgeMediaLoader.QUERY_URI, IBridgeMediaLoader.PROJECTION, bundle, null);
              } else {
                String str;
                cursor1 = cursor4;
                cursor2 = cursor3;
                if (page == -1) {
                  cursor1 = cursor4;
                  cursor2 = cursor3;
                  str = LocalMediaPageLoader.this.getSortOrder();
                } else {
                  cursor1 = cursor4;
                  cursor2 = cursor3;
                  StringBuilder stringBuilder = new StringBuilder();
                  cursor1 = cursor4;
                  cursor2 = cursor3;
                  this();
                  cursor1 = cursor4;
                  cursor2 = cursor3;
                  str = stringBuilder.append(LocalMediaPageLoader.this.getSortOrder()).append(" limit ").append(pageSize).append(" offset ").append((page - 1) * pageSize).toString();
                } 
                cursor1 = cursor4;
                cursor2 = cursor3;
                cursor = LocalMediaPageLoader.this.getContext().getContentResolver().query(IBridgeMediaLoader.QUERY_URI, IBridgeMediaLoader.PROJECTION, LocalMediaPageLoader.this.getPageSelection(bucketId), LocalMediaPageLoader.this.getPageSelectionArgs(bucketId), str);
              } 
              if (cursor != null) {
                cursor1 = cursor;
                cursor2 = cursor;
                ArrayList<LocalMedia> arrayList = new ArrayList();
                cursor1 = cursor;
                cursor2 = cursor;
                this();
                cursor1 = cursor;
                cursor2 = cursor;
                if (cursor.getCount() > 0) {
                  cursor1 = cursor;
                  cursor2 = cursor;
                  cursor.moveToFirst();
                  do {
                    cursor1 = cursor;
                    cursor2 = cursor;
                    LocalMedia localMedia = LocalMediaPageLoader.this.parseLocalMedia(cursor, false);
                    if (localMedia != null) {
                      cursor1 = cursor;
                      cursor2 = cursor;
                      arrayList.add(localMedia);
                    } 
                    cursor1 = cursor;
                    cursor2 = cursor;
                  } while (cursor.moveToNext());
                } 
                cursor1 = cursor;
                cursor2 = cursor;
                if (bucketId == -1L) {
                  cursor1 = cursor;
                  cursor2 = cursor;
                  if (page == 1) {
                    cursor1 = cursor;
                    cursor2 = cursor;
                    ArrayList<LocalMedia> arrayList1 = SandboxFileLoader.loadInAppSandboxFile(LocalMediaPageLoader.this.getContext(), (LocalMediaPageLoader.this.getConfig()).sandboxDir);
                    if (arrayList1 != null) {
                      cursor1 = cursor;
                      cursor2 = cursor;
                      arrayList.addAll(arrayList1);
                      cursor1 = cursor;
                      cursor2 = cursor;
                      SortUtils.sortLocalMediaAddedTime(arrayList);
                    } 
                  } 
                } 
                cursor1 = cursor;
                cursor2 = cursor;
                if (cursor.getCount() <= 0)
                  bool = false; 
                cursor1 = cursor;
                cursor2 = cursor;
                MediaData mediaData = new MediaData(bool, arrayList);
                if (cursor != null && !cursor.isClosed())
                  cursor.close(); 
                return mediaData;
              } 
              if (cursor != null && !cursor.isClosed())
                cursor.close(); 
              return new MediaData();
            } catch (Exception exception1) {
              cursor1 = cursor2;
              exception1.printStackTrace();
              cursor1 = cursor2;
              String str = IBridgeMediaLoader.TAG;
              cursor1 = cursor2;
              StringBuilder stringBuilder = new StringBuilder();
              cursor1 = cursor2;
              this();
              cursor1 = cursor2;
              Log.i(str, stringBuilder.append("loadMedia Page Data Error: ").append(exception1.getMessage()).toString());
              cursor1 = cursor2;
              MediaData mediaData = new MediaData();
              if (cursor2 != null && !cursor2.isClosed())
                cursor2.close(); 
              return mediaData;
            } finally {}
            if (cursor1 != null && !cursor1.isClosed())
              cursor1.close(); 
            throw exception;
          }
          
          public void onSuccess(MediaData param1MediaData) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            OnQueryDataResultListener onQueryDataResultListener = listener;
            if (onQueryDataResultListener != null) {
              ArrayList arrayList;
              if (param1MediaData.data != null) {
                arrayList = param1MediaData.data;
              } else {
                arrayList = new ArrayList();
              } 
              onQueryDataResultListener.onComplete(arrayList, param1MediaData.isHasNextMore);
            } 
          }
        });
  }
  
  protected LocalMedia parseLocalMedia(Cursor paramCursor, boolean paramBoolean) {
    String str3;
    LocalMedia localMedia;
    int j = paramCursor.getColumnIndexOrThrow(PROJECTION[0]);
    int i = paramCursor.getColumnIndexOrThrow(PROJECTION[1]);
    int i7 = paramCursor.getColumnIndexOrThrow(PROJECTION[2]);
    int i4 = paramCursor.getColumnIndexOrThrow(PROJECTION[3]);
    int i5 = paramCursor.getColumnIndexOrThrow(PROJECTION[4]);
    int i2 = paramCursor.getColumnIndexOrThrow(PROJECTION[5]);
    int i3 = paramCursor.getColumnIndexOrThrow(PROJECTION[6]);
    int n = paramCursor.getColumnIndexOrThrow(PROJECTION[7]);
    int k = paramCursor.getColumnIndexOrThrow(PROJECTION[8]);
    int m = paramCursor.getColumnIndexOrThrow(PROJECTION[9]);
    int i1 = paramCursor.getColumnIndexOrThrow(PROJECTION[10]);
    int i6 = paramCursor.getColumnIndexOrThrow(PROJECTION[11]);
    long l4 = paramCursor.getLong(j);
    String str4 = paramCursor.getString(i7);
    String str5 = paramCursor.getString(i);
    if (SdkVersionUtils.isQ()) {
      str3 = MediaUtils.getRealPathUri(l4, str4);
    } else {
      str3 = str5;
    } 
    String str2 = str4;
    if (TextUtils.isEmpty(str4))
      str2 = PictureMimeType.ofJPEG(); 
    if ((getConfig()).isFilterInvalidFile)
      if (PictureMimeType.isHasImage(str2)) {
        if (!TextUtils.isEmpty(str5) && !PictureFileUtils.isImageFileExists(str5))
          return null; 
      } else if (!PictureFileUtils.isFileExists(str5)) {
        return null;
      }  
    if (str2.endsWith("image/*")) {
      str4 = MediaUtils.getMimeTypeFromMediaUrl(str5);
      str2 = str4;
      if (!(getConfig()).isGif) {
        str2 = str4;
        if (PictureMimeType.isHasGif(str4))
          return null; 
      } 
    } 
    if (str2.endsWith("image/*"))
      return null; 
    if (!(getConfig()).isWebp && str2.startsWith(PictureMimeType.ofWEBP()))
      return null; 
    if (!(getConfig()).isBmp && PictureMimeType.isHasBmp(str2))
      return null; 
    if (!(getConfig()).isHeic && PictureMimeType.isHasHeic(str2))
      return null; 
    i = paramCursor.getInt(i4);
    j = paramCursor.getInt(i5);
    i6 = paramCursor.getInt(i6);
    if (i6 == 90 || i6 == 270) {
      i = paramCursor.getInt(i5);
      j = paramCursor.getInt(i4);
    } 
    long l5 = paramCursor.getLong(i2);
    long l1 = paramCursor.getLong(i3);
    String str6 = paramCursor.getString(n);
    str4 = paramCursor.getString(k);
    long l3 = paramCursor.getLong(m);
    long l2 = paramCursor.getLong(i1);
    String str1 = str4;
    if (TextUtils.isEmpty(str4))
      str1 = PictureMimeType.getUrlToFileName(str5); 
    if ((getConfig()).isFilterSizeDuration && l1 > 0L && l1 < 1024L)
      return null; 
    if (PictureMimeType.isHasVideo(str2) || PictureMimeType.isHasAudio(str2)) {
      if ((getConfig()).filterVideoMinSecond > 0 && l5 < (getConfig()).filterVideoMinSecond)
        return null; 
      if ((getConfig()).filterVideoMaxSecond > 0 && l5 > (getConfig()).filterVideoMaxSecond)
        return null; 
      if ((getConfig()).isFilterSizeDuration && l5 <= 0L)
        return null; 
    } 
    if (paramBoolean) {
      localMedia = LocalMedia.obtain();
    } else {
      localMedia = LocalMedia.create();
    } 
    localMedia.setId(l4);
    localMedia.setBucketId(l3);
    localMedia.setPath(str3);
    localMedia.setRealPath(str5);
    localMedia.setFileName(str1);
    localMedia.setParentFolderName(str6);
    localMedia.setDuration(l5);
    localMedia.setChooseModel((getConfig()).chooseMode);
    localMedia.setMimeType(str2);
    localMedia.setWidth(i);
    localMedia.setHeight(j);
    localMedia.setSize(l1);
    localMedia.setDateAddedTime(l2);
    return (this.mConfig.onQueryFilterListener != null && this.mConfig.onQueryFilterListener.onFilter(localMedia)) ? null : localMedia;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\loader\LocalMediaPageLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */