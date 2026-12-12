package com.baidu.trace.a;

import android.os.Handler;
import java.io.DataInputStream;
import java.io.IOException;

public final class a {
  private static int a = a.a;
  
  private static b b;
  
  public static int a() {
    return a;
  }
  
  public static void a(int paramInt, e parame) {
    // Byte code:
    //   0: iload_0
    //   1: putstatic com/baidu/trace/a/a.a : I
    //   4: getstatic com/baidu/trace/a/a$a.a : I
    //   7: iload_0
    //   8: if_icmpne -> 54
    //   11: getstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   14: astore_2
    //   15: aload_2
    //   16: ifnull -> 38
    //   19: aload_2
    //   20: invokeinterface a : ()V
    //   25: getstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   28: instanceof com/baidu/trace/a/l
    //   31: ifeq -> 44
    //   34: aconst_null
    //   35: putstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   38: invokestatic e : ()Lcom/baidu/trace/a/k;
    //   41: putstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   44: getstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   47: aload_1
    //   48: invokeinterface a : (Lcom/baidu/trace/a/e;)V
    //   53: return
    //   54: getstatic com/baidu/trace/a/a$a.b : I
    //   57: iload_0
    //   58: if_icmpne -> 120
    //   61: getstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   64: astore_2
    //   65: aload_2
    //   66: ifnull -> 100
    //   69: aload_2
    //   70: invokeinterface a : ()V
    //   75: getstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   78: astore_2
    //   79: aload_2
    //   80: instanceof com/baidu/trace/a/k
    //   83: ifeq -> 111
    //   86: aload_2
    //   87: invokeinterface c : ()I
    //   92: istore_0
    //   93: aconst_null
    //   94: putstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   97: goto -> 104
    //   100: sipush #8300
    //   103: istore_0
    //   104: iload_0
    //   105: invokestatic a : (I)Lcom/baidu/trace/a/l;
    //   108: putstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   111: getstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   114: aload_1
    //   115: invokeinterface a : (Lcom/baidu/trace/a/e;)V
    //   120: return
  }
  
  public static void a(byte[] paramArrayOfbyte, Handler paramHandler) {
    // Byte code:
    //   0: ldc com/baidu/trace/a/a
    //   2: monitorenter
    //   3: invokestatic d : ()Z
    //   6: istore_2
    //   7: iload_2
    //   8: ifeq -> 45
    //   11: getstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   14: aload_0
    //   15: invokeinterface a : ([B)V
    //   20: goto -> 57
    //   23: astore_0
    //   24: goto -> 43
    //   27: astore_0
    //   28: aload_1
    //   29: ifnull -> 57
    //   32: aload_1
    //   33: iconst_4
    //   34: invokevirtual obtainMessage : (I)Landroid/os/Message;
    //   37: invokevirtual sendToTarget : ()V
    //   40: goto -> 57
    //   43: aload_0
    //   44: athrow
    //   45: aload_1
    //   46: ifnull -> 57
    //   49: aload_1
    //   50: iconst_4
    //   51: invokevirtual obtainMessage : (I)Landroid/os/Message;
    //   54: invokevirtual sendToTarget : ()V
    //   57: ldc com/baidu/trace/a/a
    //   59: monitorexit
    //   60: return
    //   61: astore_0
    //   62: ldc com/baidu/trace/a/a
    //   64: monitorexit
    //   65: aload_0
    //   66: athrow
    // Exception table:
    //   from	to	target	type
    //   3	7	61	finally
    //   11	20	27	java/lang/Exception
    //   11	20	23	finally
    //   32	40	23	finally
    //   43	45	61	finally
    //   49	57	61	finally
    //   62	65	61	finally
  }
  
  public static b b() {
    return b;
  }
  
  protected static DataInputStream c() throws IOException {
    // Byte code:
    //   0: ldc com/baidu/trace/a/a
    //   2: monitorenter
    //   3: invokestatic d : ()Z
    //   6: ifeq -> 41
    //   9: getstatic com/baidu/trace/a/a.b : Lcom/baidu/trace/a/b;
    //   12: invokeinterface d : ()Ljava/io/InputStream;
    //   17: astore_0
    //   18: aload_0
    //   19: ifnull -> 36
    //   22: new java/io/DataInputStream
    //   25: dup
    //   26: aload_0
    //   27: invokespecial <init> : (Ljava/io/InputStream;)V
    //   30: astore_0
    //   31: ldc com/baidu/trace/a/a
    //   33: monitorexit
    //   34: aload_0
    //   35: areturn
    //   36: ldc com/baidu/trace/a/a
    //   38: monitorexit
    //   39: aconst_null
    //   40: areturn
    //   41: new java/io/IOException
    //   44: astore_0
    //   45: aload_0
    //   46: invokespecial <init> : ()V
    //   49: aload_0
    //   50: athrow
    //   51: astore_0
    //   52: ldc com/baidu/trace/a/a
    //   54: monitorexit
    //   55: aload_0
    //   56: athrow
    // Exception table:
    //   from	to	target	type
    //   3	18	51	finally
    //   22	31	51	finally
    //   41	51	51	finally
    //   52	55	51	finally
  }
  
  public static boolean d() {
    b b1 = b;
    if (b1 == null)
      return false; 
    try {
      return b1.b();
    } catch (Exception exception) {
      return false;
    } 
  }
  
  public static void e() {
    b b1 = b;
    if (b1 != null)
      b1.a(); 
  }
  
  public enum a {
    public static final int a = 1;
    
    public static final int b = 2;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */