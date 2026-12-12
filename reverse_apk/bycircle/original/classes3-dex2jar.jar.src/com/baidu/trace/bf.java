package com.baidu.trace;

import android.text.TextUtils;
import com.baidu.trace.b.i;
import java.util.Deque;
import java.util.LinkedList;
import org.json.JSONObject;

public class bf implements i {
  public static Deque<az.a> a;
  
  protected static long b = 2L;
  
  protected static int c = 0;
  
  private static byte d = 1;
  
  private static Deque<az.a> e;
  
  private static int f = 0;
  
  private static String g = "";
  
  public static void a(int paramInt) {
    if (ab.s == 1) {
      LinkedList<az.a> linkedList = new LinkedList();
      while (e.size() > 0)
        linkedList.offer(e.poll()); 
      bn.a(paramInt, linkedList);
    } 
    f = 0;
  }
  
  public static void a(int paramInt1, int paramInt2) {
    bn.a(paramInt1, paramInt2);
    if (paramInt1 <= 0)
      return; 
    if ((bn.g || (!bn.d && bn.h)) && c > 0 && !TextUtils.isEmpty(g))
      as.a(g, c); 
    bn.a(paramInt1);
  }
  
  private void a(Deque<az.a> paramDeque) {
    int k = f();
    int j = paramDeque.size();
    while (f < k && j > 0 && e.size() < 10) {
      az.a a = paramDeque.poll();
      int m = j - 1;
      j = m;
      if (a != null) {
        if (a.b == null) {
          j = m;
          continue;
        } 
        if (k - f >= a.b.length) {
          e.offer(a);
          f += a.b.length;
          j = m;
          continue;
        } 
        paramDeque.offerFirst(a);
        break;
      } 
    } 
  }
  
  protected static void b() {
    if (e == null)
      e = new LinkedList<>(); 
    if (a == null)
      a = new LinkedList<>(); 
  }
  
  public static void c() {
    while (e.size() > 0) {
      az.a a = e.poll();
      a.offerLast(a);
    } 
    f = 0;
  }
  
  protected static void d() {
    Deque<az.a> deque = e;
    if (deque != null) {
      deque.clear();
      e = null;
    } 
    deque = a;
    if (deque != null) {
      deque.clear();
      a = null;
    } 
  }
  
  private static byte[] e() {
    int m = f;
    byte[] arrayOfByte = new byte[m];
    int k = e.size();
    byte b = 0;
    for (int j = 0; b < k; j = n) {
      az.a a = e.poll();
      int n = j;
      if (a != null)
        if (a.b == null) {
          n = j;
        } else {
          if (a.b.length + j > m)
            return arrayOfByte; 
          for (n = 0; n < a.b.length; n++)
            arrayOfByte[j + n] = a.b[n]; 
          n = j + a.b.length;
          e.offer(a);
        }  
      b++;
    } 
    return arrayOfByte;
  }
  
  private static int f() {
    return (d == 1) ? ((ab.r << 5) * 3) : (ab.r << 5);
  }
  
  public final void a() {
    // Byte code:
    //   0: invokestatic b : ()V
    //   3: iconst_0
    //   4: putstatic com/baidu/trace/bf.f : I
    //   7: getstatic com/baidu/trace/bf.a : Ljava/util/Deque;
    //   10: invokeinterface size : ()I
    //   15: ifle -> 30
    //   18: getstatic com/baidu/trace/bf.a : Ljava/util/Deque;
    //   21: astore_1
    //   22: aload_0
    //   23: aload_1
    //   24: invokespecial a : (Ljava/util/Deque;)V
    //   27: goto -> 90
    //   30: getstatic com/baidu/trace/bn.g : Z
    //   33: ifne -> 48
    //   36: getstatic com/baidu/trace/bn.d : Z
    //   39: ifne -> 77
    //   42: getstatic com/baidu/trace/bn.h : Z
    //   45: ifeq -> 77
    //   48: new java/util/LinkedList
    //   51: dup
    //   52: invokespecial <init> : ()V
    //   55: astore_1
    //   56: getstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   59: bipush #10
    //   61: aload_1
    //   62: invokestatic a : (Ljava/lang/String;ILjava/util/Deque;)Ljava/lang/String;
    //   65: putstatic com/baidu/trace/bf.g : Ljava/lang/String;
    //   68: getstatic com/baidu/trace/bf.c : I
    //   71: ifle -> 77
    //   74: goto -> 22
    //   77: getstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   80: putstatic com/baidu/trace/bf.g : Ljava/lang/String;
    //   83: getstatic com/baidu/trace/bn.c : Ljava/util/Deque;
    //   86: astore_1
    //   87: goto -> 22
    //   90: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   93: getstatic com/baidu/trace/bf.d : B
    //   96: invokestatic e : ()[B
    //   99: invokevirtual setPackData : (B[B)V
    //   102: return
  }
  
  public final void a(JSONObject paramJSONObject) {
    av av = new av();
    try {
      av.a = paramJSONObject.getInt("msg_flag");
      int k = paramJSONObject.getInt("upload_length");
      int j = 0;
      byte b = 0;
      while (j < k) {
        int m = j + 1;
        StringBuilder stringBuilder = new StringBuilder();
        this();
        int n = paramJSONObject.getInt(stringBuilder.append(m).toString());
        j = m;
        if (n != 0) {
          av.c.add(Integer.valueOf(n));
          b++;
          j = m;
        } 
      } 
      av.b = b;
      bm.a();
      bm.a(av);
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bf.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */