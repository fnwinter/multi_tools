package com.baidu.bbalbscesium;

import android.content.Context;
import android.os.Environment;
import android.os.Process;
import android.provider.Settings;
import android.util.Log;
import com.baidu.bbalbscesium.k.a.c;
import com.baidu.bbalbscesium.k.a.g;
import com.baidu.bbalbscesium.m.b;
import com.baidu.bbalbscesium.o.c;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.util.Iterator;
import java.util.List;

public class g {
  private static final boolean c = false;
  
  private static final String d = "CuidV266Manager";
  
  private static final String e = "com.baidu.deviceid";
  
  private static final String f = "com.baidu.deviceid.v2";
  
  private static final String g = "backups/.SystemConfig";
  
  private static final String h = ".cuid2";
  
  private static final String i = "bd_setting_i";
  
  private static final String j = "";
  
  private static final String k = ".cuid";
  
  private static final String l = "baidu";
  
  private static final boolean m = false;
  
  private Context a;
  
  private d b;
  
  public g(Context paramContext, d paramd) {
    this.a = paramContext;
    this.b = paramd;
  }
  
  private f a() {
    return f.a(e("com.baidu.deviceid"), e("bd_setting_i"));
  }
  
  private f a(Context paramContext) {
    f f;
    List<c> list = this.b.b(paramContext);
    String str = null;
    File file = null;
    if (list != null) {
      File file1 = paramContext.getFilesDir();
      str = file1.getName();
      String str1 = "files";
      if (!"files".equals(str)) {
        Log.e("CuidV266Manager", "fetal error:: app files dir name is unexpectedly :: " + file1.getAbsolutePath());
        str1 = file1.getName();
      } 
      Iterator<c> iterator = list.iterator();
      file1 = file;
      while (true) {
        File file2 = file1;
        if (iterator.hasNext()) {
          c c = iterator.next();
          if (c.d)
            continue; 
          File file3 = new File(new File(c.a.dataDir, str1), "libcuid.so");
          if (file3.exists()) {
            f = f.a(c.a(file3));
            f f1 = f;
            if (f != null)
              break; 
          } 
          continue;
        } 
        break;
      } 
    } 
    return f;
  }
  
  private boolean a(String paramString) {
    boolean bool;
    if (this.a.checkPermission(paramString, Process.myPid(), Process.myUid()) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private f b() {
    File file = new File(Environment.getExternalStorageDirectory(), "backups/.SystemConfig/.cuid2");
    return file.exists() ? f.a(c.a(file)) : null;
  }
  
  private String c(String paramString) {
    return "0";
  }
  
  private f d(String paramString) {
    String str2 = "";
    File file = new File(Environment.getExternalStorageDirectory(), "baidu/.cuid");
    if (!file.exists())
      file = new File(Environment.getExternalStorageDirectory(), "backups/.SystemConfig/.cuid"); 
    try {
      FileReader fileReader = new FileReader();
      this(file);
      BufferedReader bufferedReader = new BufferedReader();
      this(fileReader);
      StringBuilder stringBuilder = new StringBuilder();
      this();
      while (true) {
        String str6 = bufferedReader.readLine();
        if (str6 != null) {
          stringBuilder.append(str6);
          stringBuilder.append("\r\n");
          continue;
        } 
        bufferedReader.close();
        byte[] arrayOfByte = g.a();
        String str5 = new String();
        this(c.a(arrayOfByte, arrayOfByte, b.a(stringBuilder.toString().getBytes())));
        String[] arrayOfString = str5.split("=");
        if (arrayOfString != null && arrayOfString.length == 2) {
          str2 = arrayOfString[0];
          String str = arrayOfString[1];
          return f.a(str, str2);
        } 
        str5 = "";
        String str4 = str2;
        str2 = str5;
        return f.a(str4, str2);
      } 
    } catch (FileNotFoundException|java.io.IOException|Exception fileNotFoundException) {}
    String str3 = "";
    String str1 = str2;
    str2 = str3;
    return f.a(str1, str2);
  }
  
  private String e(String paramString) {
    try {
      return Settings.System.getString(this.a.getContentResolver(), paramString);
    } catch (Exception exception) {
      c.a(exception);
      return null;
    } 
  }
  
  private boolean f(String paramString) {
    FileOutputStream fileOutputStream2 = null;
    FileOutputStream fileOutputStream1 = null;
    try {
      FileOutputStream fileOutputStream = this.a.openFileOutput("libcuid.so", 0);
      fileOutputStream1 = fileOutputStream;
      fileOutputStream2 = fileOutputStream;
      fileOutputStream.write(paramString.getBytes());
      fileOutputStream1 = fileOutputStream;
      fileOutputStream2 = fileOutputStream;
      fileOutputStream.flush();
      if (fileOutputStream != null)
        try {
          fileOutputStream.close();
        } catch (Exception exception) {
          c.a(exception);
        }  
      return true;
    } catch (Exception exception) {
      fileOutputStream1 = fileOutputStream2;
      c.a(exception);
      if (fileOutputStream2 != null)
        try {
          fileOutputStream2.close();
        } catch (Exception exception1) {
          c.a(exception1);
        }  
      return false;
    } finally {}
    if (fileOutputStream1 != null)
      try {
        fileOutputStream1.close();
      } catch (Exception exception) {
        c.a(exception);
      }  
    throw paramString;
  }
  
  public void a(f paramf) {
    File file = new File(this.a.getFilesDir(), "libcuid.so");
    String str = paramf.e();
    if (file.exists()) {
      f f1 = f.a(c.a(file));
      if (f1 != null) {
        if (f1.a()) {
          str = f1.e();
        } else {
          return;
        } 
      } else {
        if (f1 == null) {
          f(str);
          return;
        } 
        return;
      } 
    } 
    f(str);
  }
  
  public f b(String paramString) {
    boolean bool;
    f f1 = a(this.a);
    f f2 = f1;
    if (f1 == null)
      f2 = f.a(e("com.baidu.deviceid.v2")); 
    boolean bool1 = a("android.permission.READ_EXTERNAL_STORAGE");
    f1 = f2;
    if (f2 == null) {
      f1 = f2;
      if (bool1)
        f1 = b(); 
    } 
    f2 = f1;
    if (f1 == null)
      f2 = a(); 
    if (f2 == null && bool1) {
      f2 = d(c(""));
      bool = true;
    } else {
      bool = false;
    } 
    if (!bool)
      c(""); 
    if (f2 != null)
      f2.a(); 
    return f2;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\g.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */