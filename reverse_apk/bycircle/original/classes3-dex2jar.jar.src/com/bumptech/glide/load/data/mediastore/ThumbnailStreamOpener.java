package com.bumptech.glide.load.data.mediastore;

import android.content.ContentResolver;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Log;
import com.bumptech.glide.load.ImageHeaderParser;
import com.bumptech.glide.load.ImageHeaderParserUtils;
import com.bumptech.glide.load.engine.bitmap_recycle.ArrayPool;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.List;

class ThumbnailStreamOpener {
  private static final FileService DEFAULT_SERVICE = new FileService();
  
  private static final String TAG = "ThumbStreamOpener";
  
  private final ArrayPool byteArrayPool;
  
  private final ContentResolver contentResolver;
  
  private final List<ImageHeaderParser> parsers;
  
  private final ThumbnailQuery query;
  
  private final FileService service;
  
  ThumbnailStreamOpener(List<ImageHeaderParser> paramList, FileService paramFileService, ThumbnailQuery paramThumbnailQuery, ArrayPool paramArrayPool, ContentResolver paramContentResolver) {
    this.service = paramFileService;
    this.query = paramThumbnailQuery;
    this.byteArrayPool = paramArrayPool;
    this.contentResolver = paramContentResolver;
    this.parsers = paramList;
  }
  
  ThumbnailStreamOpener(List<ImageHeaderParser> paramList, ThumbnailQuery paramThumbnailQuery, ArrayPool paramArrayPool, ContentResolver paramContentResolver) {
    this(paramList, DEFAULT_SERVICE, paramThumbnailQuery, paramArrayPool, paramContentResolver);
  }
  
  private String getPath(Uri paramUri) {
    // Byte code:
    //   0: aconst_null
    //   1: astore_2
    //   2: aload_0
    //   3: getfield query : Lcom/bumptech/glide/load/data/mediastore/ThumbnailQuery;
    //   6: aload_1
    //   7: invokeinterface query : (Landroid/net/Uri;)Landroid/database/Cursor;
    //   12: astore_3
    //   13: aload_3
    //   14: ifnull -> 57
    //   17: aload_3
    //   18: astore_2
    //   19: aload_3
    //   20: invokeinterface moveToFirst : ()Z
    //   25: ifeq -> 57
    //   28: aload_3
    //   29: astore_2
    //   30: aload_3
    //   31: iconst_0
    //   32: invokeinterface getString : (I)Ljava/lang/String;
    //   37: astore #4
    //   39: aload_3
    //   40: ifnull -> 49
    //   43: aload_3
    //   44: invokeinterface close : ()V
    //   49: aload #4
    //   51: areturn
    //   52: astore #4
    //   54: goto -> 77
    //   57: aload_3
    //   58: ifnull -> 67
    //   61: aload_3
    //   62: invokeinterface close : ()V
    //   67: aconst_null
    //   68: areturn
    //   69: astore_1
    //   70: goto -> 136
    //   73: astore #4
    //   75: aconst_null
    //   76: astore_3
    //   77: aload_3
    //   78: astore_2
    //   79: ldc 'ThumbStreamOpener'
    //   81: iconst_3
    //   82: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   85: ifeq -> 123
    //   88: aload_3
    //   89: astore_2
    //   90: new java/lang/StringBuilder
    //   93: astore #5
    //   95: aload_3
    //   96: astore_2
    //   97: aload #5
    //   99: ldc 'Failed to query for thumbnail for Uri: '
    //   101: invokespecial <init> : (Ljava/lang/String;)V
    //   104: aload_3
    //   105: astore_2
    //   106: ldc 'ThumbStreamOpener'
    //   108: aload #5
    //   110: aload_1
    //   111: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   114: invokevirtual toString : ()Ljava/lang/String;
    //   117: aload #4
    //   119: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   122: pop
    //   123: aload_3
    //   124: ifnull -> 133
    //   127: aload_3
    //   128: invokeinterface close : ()V
    //   133: aconst_null
    //   134: areturn
    //   135: astore_1
    //   136: aload_2
    //   137: ifnull -> 146
    //   140: aload_2
    //   141: invokeinterface close : ()V
    //   146: aload_1
    //   147: athrow
    // Exception table:
    //   from	to	target	type
    //   2	13	73	java/lang/SecurityException
    //   2	13	69	finally
    //   19	28	52	java/lang/SecurityException
    //   19	28	135	finally
    //   30	39	52	java/lang/SecurityException
    //   30	39	135	finally
    //   79	88	135	finally
    //   90	95	135	finally
    //   97	104	135	finally
    //   106	123	135	finally
  }
  
  private boolean isValid(File paramFile) {
    boolean bool;
    if (this.service.exists(paramFile) && 0L < this.service.length(paramFile)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  int getOrientation(Uri paramUri) {
    InputStream inputStream2 = null;
    InputStream inputStream3 = null;
    InputStream inputStream1 = null;
    try {
      InputStream inputStream = this.contentResolver.openInputStream(paramUri);
      inputStream1 = inputStream;
      inputStream2 = inputStream;
      inputStream3 = inputStream;
      int i = ImageHeaderParserUtils.getOrientation(this.parsers, inputStream, this.byteArrayPool);
      if (inputStream != null)
        try {
          inputStream.close();
        } catch (IOException iOException) {} 
      return i;
    } catch (IOException iOException) {
      inputStream2 = inputStream3;
    } catch (NullPointerException nullPointerException) {
    
    } finally {}
    inputStream1 = inputStream2;
    if (Log.isLoggable("ThumbStreamOpener", 3)) {
      inputStream1 = inputStream2;
      StringBuilder stringBuilder = new StringBuilder();
      inputStream1 = inputStream2;
      this("Failed to open uri: ");
      inputStream1 = inputStream2;
      Log.d("ThumbStreamOpener", stringBuilder.append(paramUri).toString(), nullPointerException);
    } 
    if (inputStream2 != null)
      try {
        inputStream2.close();
      } catch (IOException iOException) {} 
    return -1;
  }
  
  public InputStream open(Uri paramUri) throws FileNotFoundException {
    String str = getPath(paramUri);
    if (TextUtils.isEmpty(str))
      return null; 
    File file = this.service.get(str);
    if (!isValid(file))
      return null; 
    Uri uri = Uri.fromFile(file);
    try {
      return this.contentResolver.openInputStream(uri);
    } catch (NullPointerException nullPointerException) {
      throw (FileNotFoundException)(new FileNotFoundException("NPE opening uri: " + paramUri + " -> " + uri)).initCause(nullPointerException);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\data\mediastore\ThumbnailStreamOpener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */