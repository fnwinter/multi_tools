package com.baidu.bbalbscesium.n;

import android.content.Context;
import com.baidu.bbalbscesium.o.c;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.ArrayList;

public class a {
  private static final String c = "Cesium";
  
  private static final boolean d = false;
  
  private static final String e = ".cesium";
  
  private Context a;
  
  private a b;
  
  public a(Context paramContext) {
    this.a = paramContext;
    b().mkdirs();
  }
  
  public static String a(File paramFile, String paramString1, String paramString2, boolean paramBoolean) {
    a(paramFile);
    File file = new File(paramFile, paramString1);
    byte[] arrayOfByte = null;
    paramString1 = null;
    try {
      FileInputStream fileInputStream1;
      byte[] arrayOfByte1;
      FileInputStream fileInputStream2;
      ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
      this();
      try {
      
      } catch (Exception exception) {
      
      } finally {
        paramString2 = null;
        arrayOfByte = null;
        fileInputStream2 = fileInputStream1;
      } 
      c.a((Closeable)arrayOfByte1);
      c.a(fileInputStream2);
      throw paramString2;
    } catch (Exception exception) {
    
    } finally {
      paramFile = null;
      c.a((Closeable)paramFile);
      c.a((Closeable)paramString1);
    } 
    c.a((Closeable)paramString1);
    c.a((Closeable)paramFile);
    return "";
  }
  
  public static void a(File paramFile) {
    paramFile.mkdirs();
  }
  
  public static boolean a(File paramFile, String paramString1, String paramString2, String paramString3, boolean paramBoolean) {
    a(paramFile);
    File file2 = new File(paramFile, paramString1);
    paramString1 = null;
    File file1 = null;
    try {
      FileOutputStream fileOutputStream = new FileOutputStream();
    } catch (Exception exception) {
    
    } finally {
      paramFile = file1;
      c.a((Closeable)paramFile);
    } 
    c.a((Closeable)paramFile);
    return false;
  }
  
  private File b() {
    return new File(a(), ".cesium");
  }
  
  public File a() {
    return new File((this.a.getApplicationInfo()).dataDir);
  }
  
  public a c() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield b : Lcom/baidu/bbalbscesium/n/a$a;
    //   6: ifnonnull -> 26
    //   9: new com/baidu/bbalbscesium/n/a$a
    //   12: astore_1
    //   13: aload_1
    //   14: aload_0
    //   15: ldc '.cesium'
    //   17: aconst_null
    //   18: invokespecial <init> : (Lcom/baidu/bbalbscesium/n/a;Ljava/lang/String;Lcom/baidu/bbalbscesium/n/a$a;)V
    //   21: aload_0
    //   22: aload_1
    //   23: putfield b : Lcom/baidu/bbalbscesium/n/a$a;
    //   26: aload_0
    //   27: getfield b : Lcom/baidu/bbalbscesium/n/a$a;
    //   30: astore_1
    //   31: aload_0
    //   32: monitorexit
    //   33: aload_1
    //   34: areturn
    //   35: astore_1
    //   36: aload_0
    //   37: monitorexit
    //   38: aload_1
    //   39: athrow
    // Exception table:
    //   from	to	target	type
    //   2	26	35	finally
    //   26	31	35	finally
    //   36	38	35	finally
  }
  
  public final class a {
    private File a;
    
    private String b;
    
    private a c;
    
    private boolean d;
    
    final a e;
    
    a(a this$0, File param1File) {
      this.d = true;
      this.a = param1File;
      this.b = param1File.getName();
    }
    
    a(a this$0, String param1String, a param1a) {
      this.b = param1String;
      this.c = param1a;
      this.d = false;
    }
    
    public a a(File param1File) {
      if (!this.d) {
        ArrayList<String> arrayList = new ArrayList();
        a a1 = this;
        while (true) {
          arrayList.add(a1.c());
          a a2 = a1.d();
          a1 = a2;
          if (a2 == null) {
            for (int i = arrayList.size() - 1; i >= 0; i--)
              param1File = new File(param1File, arrayList.get(i)); 
            return new a(this.e, param1File);
          } 
        } 
      } 
      throw new IllegalStateException("isolate session is not support");
    }
    
    public File a(String param1String) {
      return new File(this.a, param1String);
    }
    
    public String a(String param1String, boolean param1Boolean) {
      return a.a(b(), param1String, "UTF-8", param1Boolean);
    }
    
    public void a() {
      b().mkdirs();
    }
    
    public boolean a(String param1String1, String param1String2, boolean param1Boolean) {
      return a.a(b(), param1String1, param1String2, "UTF-8", param1Boolean);
    }
    
    public a b(String param1String) {
      return new a(this.e, param1String, this);
    }
    
    public File b() {
      File file = this.a;
      if (file != null)
        return file; 
      if (this.c == null) {
        file = new File(this.e.a(), this.b);
      } else {
        file = new File(this.c.b(), this.b);
      } 
      this.a = file;
      return file;
    }
    
    public String c() {
      return this.b;
    }
    
    public a d() {
      return this.c;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\n\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */