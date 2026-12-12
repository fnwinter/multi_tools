package com.ltwoo.estep.utils;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0002\n\002\030\002\n\002\020\000\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\016\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\030\020\004\032\004\030\0010\0052\006\020\006\032\0020\0072\006\020\b\032\0020\tJ\032\020\n\032\004\030\0010\0132\006\020\006\032\0020\0072\006\020\b\032\0020\tH\002J\032\020\f\032\0020\r2\b\020\016\032\004\030\0010\0172\006\020\020\032\0020\005H\002¨\006\021"}, d2 = {"Lcom/ltwoo/estep/utils/UriToFileConverter;", "", "<init>", "()V", "uriToFile", "Ljava/io/File;", "context", "Landroid/content/Context;", "uri", "Landroid/net/Uri;", "getFileName", "", "copyInputStreamToFile", "", "inputStream", "Ljava/io/InputStream;", "file", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class UriToFileConverter {
  public static final UriToFileConverter INSTANCE = new UriToFileConverter();
  
  private final void copyInputStreamToFile(InputStream paramInputStream, File paramFile) {
    if (paramInputStream != null) {
      paramInputStream = paramInputStream;
      try {
        InputStream inputStream = paramInputStream;
        FileOutputStream fileOutputStream2 = new FileOutputStream();
        this(paramFile);
        FileOutputStream fileOutputStream1 = fileOutputStream2;
      } finally {
        Exception exception = null;
      } 
    } 
  }
  
  private final String getFileName(Context paramContext, Uri paramUri) {
    Cursor cursor = paramContext.getContentResolver().query(paramUri, null, null, null, null);
    paramContext = null;
    if (cursor != null) {
      Closeable closeable = (Closeable)cursor;
      try {
        Cursor cursor1 = (Cursor)closeable;
        cursor1.moveToFirst();
        String str = cursor1.getString(cursor1.getColumnIndexOrThrow("_display_name"));
      } finally {
        Exception exception = null;
      } 
    } 
    return (String)paramContext;
  }
  
  public final File uriToFile(Context paramContext, Uri paramUri) {
    File file;
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramUri, "uri");
    String str3 = paramUri.getScheme();
    String str2 = null;
    String str1 = str2;
    if (str3 != null) {
      int i = str3.hashCode();
      if (i != 3143036) {
        if (i != 951530617) {
          str1 = str2;
        } else if (!str3.equals("content")) {
          str1 = str2;
        } else {
          str1 = getFileName(paramContext, paramUri);
          if (str1 == null)
            return null; 
          file = new File(paramContext.getCacheDir(), str1);
          copyInputStreamToFile(paramContext.getContentResolver().openInputStream(paramUri), file);
        } 
      } else if (!str3.equals("file")) {
        str1 = str2;
      } else {
        file = new File(paramUri.getPath());
      } 
    } 
    return file;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\UriToFileConverter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */