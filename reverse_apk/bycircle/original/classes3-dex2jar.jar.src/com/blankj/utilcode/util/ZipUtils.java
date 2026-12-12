package com.blankj.utilcode.util;

import android.util.Log;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Enumeration;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;

public final class ZipUtils {
  private static final int BUFFER_LEN = 8192;
  
  private ZipUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static List<String> getComments(File paramFile) throws IOException {
    if (paramFile == null)
      return null; 
    ArrayList<String> arrayList = new ArrayList();
    ZipFile zipFile = new ZipFile(paramFile);
    Enumeration<? extends ZipEntry> enumeration = zipFile.entries();
    while (enumeration.hasMoreElements())
      arrayList.add(((ZipEntry)enumeration.nextElement()).getComment()); 
    zipFile.close();
    return arrayList;
  }
  
  public static List<String> getComments(String paramString) throws IOException {
    return getComments(UtilsBridge.getFileByPath(paramString));
  }
  
  public static List<String> getFilesPath(File paramFile) throws IOException {
    if (paramFile == null)
      return null; 
    ArrayList<String> arrayList = new ArrayList();
    ZipFile zipFile = new ZipFile(paramFile);
    Enumeration<? extends ZipEntry> enumeration = zipFile.entries();
    while (enumeration.hasMoreElements()) {
      String str = ((ZipEntry)enumeration.nextElement()).getName().replace("\\", "/");
      if (str.contains("../")) {
        Log.e("ZipUtils", "entryName: " + str + " is dangerous!");
        arrayList.add(str);
        continue;
      } 
      arrayList.add(str);
    } 
    zipFile.close();
    return arrayList;
  }
  
  public static List<String> getFilesPath(String paramString) throws IOException {
    return getFilesPath(UtilsBridge.getFileByPath(paramString));
  }
  
  private static boolean unzipChildFile(File paramFile, List<File> paramList, ZipFile paramZipFile, ZipEntry paramZipEntry, String paramString) throws IOException {
    File file = new File(paramFile, paramString);
    paramList.add(file);
    if (paramZipEntry.isDirectory())
      return UtilsBridge.createOrExistsDir(file); 
    if (!UtilsBridge.createOrExistsFile(file))
      return false; 
    try {
      BufferedInputStream bufferedInputStream = new BufferedInputStream();
      this(paramZipFile.getInputStream(paramZipEntry));
    } finally {
      paramList = null;
    } 
    paramZipEntry = null;
    List<File> list = paramList;
    ZipEntry zipEntry = paramZipEntry;
  }
  
  public static List<File> unzipFile(File paramFile1, File paramFile2) throws IOException {
    return unzipFileByKeyword(paramFile1, paramFile2, (String)null);
  }
  
  public static List<File> unzipFile(String paramString1, String paramString2) throws IOException {
    return unzipFileByKeyword(paramString1, paramString2, (String)null);
  }
  
  public static List<File> unzipFileByKeyword(File paramFile1, File paramFile2, String paramString) throws IOException {
    if (paramFile1 == null || paramFile2 == null)
      return null; 
    ArrayList<File> arrayList = new ArrayList();
    ZipFile zipFile = new ZipFile(paramFile1);
    Enumeration<? extends ZipEntry> enumeration = zipFile.entries();
    try {
      boolean bool = UtilsBridge.isSpace(paramString);
      if (bool) {
        while (enumeration.hasMoreElements()) {
          StringBuilder stringBuilder;
          ZipEntry zipEntry = enumeration.nextElement();
          paramString = zipEntry.getName().replace("\\", "/");
          if (paramString.contains("../")) {
            stringBuilder = new StringBuilder();
            this();
            Log.e("ZipUtils", stringBuilder.append("entryName: ").append(paramString).append(" is dangerous!").toString());
            continue;
          } 
          bool = unzipChildFile(paramFile2, arrayList, zipFile, (ZipEntry)stringBuilder, paramString);
          if (!bool)
            return arrayList; 
        } 
      } else {
        while (enumeration.hasMoreElements()) {
          StringBuilder stringBuilder;
          ZipEntry zipEntry = enumeration.nextElement();
          String str = zipEntry.getName().replace("\\", "/");
          if (str.contains("../")) {
            stringBuilder = new StringBuilder();
            this();
            Log.e("ZipUtils", stringBuilder.append("entryName: ").append(str).append(" is dangerous!").toString());
            continue;
          } 
          if (str.contains(paramString)) {
            bool = unzipChildFile(paramFile2, arrayList, zipFile, (ZipEntry)stringBuilder, str);
            if (!bool)
              return arrayList; 
          } 
        } 
      } 
      return arrayList;
    } finally {
      zipFile.close();
    } 
  }
  
  public static List<File> unzipFileByKeyword(String paramString1, String paramString2, String paramString3) throws IOException {
    return unzipFileByKeyword(UtilsBridge.getFileByPath(paramString1), UtilsBridge.getFileByPath(paramString2), paramString3);
  }
  
  public static boolean zipFile(File paramFile1, File paramFile2) throws IOException {
    return zipFile(paramFile1, paramFile2, (String)null);
  }
  
  public static boolean zipFile(File paramFile1, File paramFile2, String paramString) throws IOException {
    if (paramFile1 == null || paramFile2 == null)
      return false; 
    File file = null;
    try {
      ZipOutputStream zipOutputStream = new ZipOutputStream();
      FileOutputStream fileOutputStream = new FileOutputStream();
      this(paramFile2);
      this(fileOutputStream);
    } finally {
      paramFile1 = null;
    } 
    if (paramFile2 != null)
      paramFile2.close(); 
    throw paramFile1;
  }
  
  private static boolean zipFile(File paramFile, String paramString1, ZipOutputStream paramZipOutputStream, String paramString2) throws IOException {
    ZipEntry zipEntry;
    StringBuilder stringBuilder = (new StringBuilder()).append(paramString1);
    if (UtilsBridge.isSpace(paramString1)) {
      paramString1 = "";
    } else {
      paramString1 = File.separator;
    } 
    String str = stringBuilder.append(paramString1).append(paramFile.getName()).toString();
    if (paramFile.isDirectory()) {
      File[] arrayOfFile = paramFile.listFiles();
      if (arrayOfFile == null || arrayOfFile.length <= 0) {
        zipEntry = new ZipEntry(str + '/');
        zipEntry.setComment(paramString2);
        paramZipOutputStream.putNextEntry(zipEntry);
        paramZipOutputStream.closeEntry();
        return true;
      } 
      int i = zipEntry.length;
      for (byte b = 0; b < i; b++) {
        if (!zipFile((File)zipEntry[b], str, paramZipOutputStream, paramString2))
          return false; 
      } 
    } else {
      StringBuilder stringBuilder1;
      stringBuilder = null;
      try {
        BufferedInputStream bufferedInputStream = new BufferedInputStream();
        FileInputStream fileInputStream = new FileInputStream();
        this((File)zipEntry);
        this(fileInputStream);
      } finally {
        zipEntry = null;
      } 
      if (stringBuilder1 != null)
        stringBuilder1.close(); 
      throw zipEntry;
    } 
    return true;
  }
  
  public static boolean zipFile(String paramString1, String paramString2) throws IOException {
    return zipFile(UtilsBridge.getFileByPath(paramString1), UtilsBridge.getFileByPath(paramString2), (String)null);
  }
  
  public static boolean zipFile(String paramString1, String paramString2, String paramString3) throws IOException {
    return zipFile(UtilsBridge.getFileByPath(paramString1), UtilsBridge.getFileByPath(paramString2), paramString3);
  }
  
  public static boolean zipFiles(Collection<File> paramCollection, File paramFile) throws IOException {
    return zipFiles(paramCollection, paramFile, (String)null);
  }
  
  public static boolean zipFiles(Collection<File> paramCollection, File paramFile, String paramString) throws IOException {
    if (paramCollection == null || paramFile == null)
      return false; 
    File file = null;
    try {
      ZipOutputStream zipOutputStream = new ZipOutputStream();
      FileOutputStream fileOutputStream = new FileOutputStream();
      this(paramFile);
      this(fileOutputStream);
    } finally {
      paramCollection = null;
    } 
    if (paramFile != null) {
      paramFile.finish();
      paramFile.close();
    } 
    throw paramCollection;
  }
  
  public static boolean zipFiles(Collection<String> paramCollection, String paramString) throws IOException {
    return zipFiles(paramCollection, paramString, (String)null);
  }
  
  public static boolean zipFiles(Collection<String> paramCollection, String paramString1, String paramString2) throws IOException {
    if (paramCollection == null || paramString1 == null)
      return false; 
    String str = null;
    try {
      ZipOutputStream zipOutputStream = new ZipOutputStream();
      FileOutputStream fileOutputStream = new FileOutputStream();
      this(paramString1);
      this(fileOutputStream);
    } finally {
      paramCollection = null;
    } 
    if (paramString1 != null) {
      paramString1.finish();
      paramString1.close();
    } 
    throw paramCollection;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ZipUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */