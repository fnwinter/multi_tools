package com.baidubce.util;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.HashMap;
import java.util.StringTokenizer;

public class Mimetypes {
  public static final String MIMETYPE_OCTET_STREAM = "application/octet-stream";
  
  private static Mimetypes mimetypes;
  
  private HashMap<String, String> extensionToMimetypeMap = new HashMap<>();
  
  public static Mimetypes getInstance() {
    // Byte code:
    //   0: ldc com/baidubce/util/Mimetypes
    //   2: monitorenter
    //   3: getstatic com/baidubce/util/Mimetypes.mimetypes : Lcom/baidubce/util/Mimetypes;
    //   6: astore_0
    //   7: aload_0
    //   8: ifnull -> 16
    //   11: ldc com/baidubce/util/Mimetypes
    //   13: monitorexit
    //   14: aload_0
    //   15: areturn
    //   16: new com/baidubce/util/Mimetypes
    //   19: astore_0
    //   20: aload_0
    //   21: invokespecial <init> : ()V
    //   24: aload_0
    //   25: putstatic com/baidubce/util/Mimetypes.mimetypes : Lcom/baidubce/util/Mimetypes;
    //   28: aload_0
    //   29: invokevirtual getClass : ()Ljava/lang/Class;
    //   32: ldc '/mime.types'
    //   34: invokevirtual getResourceAsStream : (Ljava/lang/String;)Ljava/io/InputStream;
    //   37: astore_1
    //   38: aload_1
    //   39: ifnull -> 109
    //   42: ldc 'Loading mime types from file in the classpath: mime.types'
    //   44: invokestatic debug : (Ljava/lang/String;)V
    //   47: getstatic com/baidubce/util/Mimetypes.mimetypes : Lcom/baidubce/util/Mimetypes;
    //   50: aload_1
    //   51: invokevirtual loadAndReplaceMimetypes : (Ljava/io/InputStream;)V
    //   54: aload_1
    //   55: invokevirtual close : ()V
    //   58: goto -> 114
    //   61: astore_0
    //   62: ldc ''
    //   64: aload_0
    //   65: invokestatic debug : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   68: goto -> 114
    //   71: astore_0
    //   72: goto -> 93
    //   75: astore_0
    //   76: ldc 'Failed to load mime types from file in the classpath: mime.types'
    //   78: aload_0
    //   79: invokestatic error : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   82: aload_1
    //   83: invokevirtual close : ()V
    //   86: goto -> 114
    //   89: astore_0
    //   90: goto -> 62
    //   93: aload_1
    //   94: invokevirtual close : ()V
    //   97: goto -> 107
    //   100: astore_1
    //   101: ldc ''
    //   103: aload_1
    //   104: invokestatic debug : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   107: aload_0
    //   108: athrow
    //   109: ldc 'Unable to find 'mime.types' file in classpath'
    //   111: invokestatic warn : (Ljava/lang/String;)V
    //   114: getstatic com/baidubce/util/Mimetypes.mimetypes : Lcom/baidubce/util/Mimetypes;
    //   117: astore_0
    //   118: ldc com/baidubce/util/Mimetypes
    //   120: monitorexit
    //   121: aload_0
    //   122: areturn
    //   123: astore_0
    //   124: ldc com/baidubce/util/Mimetypes
    //   126: monitorexit
    //   127: aload_0
    //   128: athrow
    // Exception table:
    //   from	to	target	type
    //   3	7	123	finally
    //   16	38	123	finally
    //   42	47	123	finally
    //   47	54	75	java/io/IOException
    //   47	54	71	finally
    //   54	58	61	java/io/IOException
    //   54	58	123	finally
    //   62	68	123	finally
    //   76	82	71	finally
    //   82	86	89	java/io/IOException
    //   82	86	123	finally
    //   93	97	100	java/io/IOException
    //   93	97	123	finally
    //   101	107	123	finally
    //   107	109	123	finally
    //   109	114	123	finally
    //   114	118	123	finally
    //   124	127	123	finally
  }
  
  public String getMimetype(File paramFile) {
    return getMimetype(paramFile.getName());
  }
  
  public String getMimetype(String paramString) {
    int i = paramString.lastIndexOf(".");
    if (i > 0 && ++i < paramString.length()) {
      String str = paramString.substring(i).toLowerCase();
      if (this.extensionToMimetypeMap.keySet().contains(str)) {
        paramString = this.extensionToMimetypeMap.get(str);
        BLog.debug("Recognised extension '" + str + "', mimetype is: '" + paramString + "'");
        return paramString;
      } 
      BLog.debug("Extension '" + str + "' is unrecognized in mime type listing, using default mime type: 'application/octet-stream'");
    } else {
      BLog.debug("File name has no extension, mime type cannot be recognised for: " + paramString);
    } 
    return "application/octet-stream";
  }
  
  public void loadAndReplaceMimetypes(InputStream paramInputStream) throws IOException {
    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(paramInputStream));
    while (true) {
      String str = bufferedReader.readLine();
      if (str != null) {
        String str1 = str.trim();
        if (!str1.startsWith("#") && str1.length() != 0) {
          StringTokenizer stringTokenizer = new StringTokenizer(str1, " \t");
          if (stringTokenizer.countTokens() > 1) {
            str1 = stringTokenizer.nextToken();
            while (stringTokenizer.hasMoreTokens()) {
              String str2 = stringTokenizer.nextToken();
              this.extensionToMimetypeMap.put(str2.toLowerCase(), str1);
              BLog.debug("Setting mime type for extension '" + str2.toLowerCase() + "' to '" + str1 + "'");
            } 
            continue;
          } 
          BLog.debug("Ignoring mimetype with no associated file extensions: '" + str1 + "'");
        } 
        continue;
      } 
      break;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\Mimetypes.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */