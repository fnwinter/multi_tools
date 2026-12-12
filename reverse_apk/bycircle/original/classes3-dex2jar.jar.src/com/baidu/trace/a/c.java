package com.baidu.trace.a;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

public final class c extends BroadcastReceiver {
  public final void onReceive(Context paramContext, Intent paramIntent) {
    // Byte code:
    //   0: aload_1
    //   1: ifnull -> 319
    //   4: aload_2
    //   5: ifnonnull -> 11
    //   8: goto -> 319
    //   11: aload_2
    //   12: invokevirtual getAction : ()Ljava/lang/String;
    //   15: astore_2
    //   16: ldc 'android.net.conn.CONNECTIVITY_CHANGE'
    //   18: aload_2
    //   19: invokevirtual equals : (Ljava/lang/Object;)Z
    //   22: ifne -> 34
    //   25: ldc 'com.baidu.trace.action.SOCKET_RECONNECT'
    //   27: aload_2
    //   28: invokevirtual equals : (Ljava/lang/Object;)Z
    //   31: ifeq -> 319
    //   34: aload_1
    //   35: invokevirtual getApplicationContext : ()Landroid/content/Context;
    //   38: ldc 'connectivity'
    //   40: invokevirtual getSystemService : (Ljava/lang/String;)Ljava/lang/Object;
    //   43: checkcast android/net/ConnectivityManager
    //   46: astore_2
    //   47: aload_2
    //   48: ifnonnull -> 52
    //   51: return
    //   52: getstatic android/os/Build$VERSION.SDK_INT : I
    //   55: bipush #29
    //   57: if_icmplt -> 204
    //   60: aload_2
    //   61: aload_2
    //   62: invokevirtual getActiveNetwork : ()Landroid/net/Network;
    //   65: invokevirtual getNetworkCapabilities : (Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    //   68: astore_2
    //   69: aload_2
    //   70: ifnull -> 238
    //   73: aload_2
    //   74: bipush #12
    //   76: invokevirtual hasCapability : (I)Z
    //   79: ifeq -> 238
    //   82: aload_2
    //   83: iconst_1
    //   84: invokevirtual hasTransport : (I)Z
    //   87: istore #10
    //   89: aload_2
    //   90: iconst_0
    //   91: invokevirtual hasTransport : (I)Z
    //   94: istore #9
    //   96: iconst_3
    //   97: istore_3
    //   98: aload_2
    //   99: iconst_3
    //   100: invokevirtual hasTransport : (I)Z
    //   103: istore #5
    //   105: aload_2
    //   106: bipush #6
    //   108: invokevirtual hasTransport : (I)Z
    //   111: istore #7
    //   113: aload_2
    //   114: iconst_4
    //   115: invokevirtual hasTransport : (I)Z
    //   118: istore #8
    //   120: aload_2
    //   121: iconst_5
    //   122: invokevirtual hasTransport : (I)Z
    //   125: istore #6
    //   127: iload #10
    //   129: ifeq -> 140
    //   132: iconst_1
    //   133: istore #4
    //   135: iconst_1
    //   136: istore_3
    //   137: goto -> 244
    //   140: iload #9
    //   142: ifeq -> 150
    //   145: iconst_0
    //   146: istore_3
    //   147: goto -> 232
    //   150: iload #5
    //   152: ifeq -> 158
    //   155: goto -> 232
    //   158: iload #7
    //   160: ifeq -> 172
    //   163: iconst_1
    //   164: istore #4
    //   166: bipush #6
    //   168: istore_3
    //   169: goto -> 244
    //   172: iload #8
    //   174: ifeq -> 185
    //   177: iconst_1
    //   178: istore #4
    //   180: iconst_4
    //   181: istore_3
    //   182: goto -> 244
    //   185: iload #6
    //   187: ifeq -> 198
    //   190: iconst_1
    //   191: istore #4
    //   193: iconst_5
    //   194: istore_3
    //   195: goto -> 244
    //   198: ldc -2147483648
    //   200: istore_3
    //   201: goto -> 232
    //   204: aload_2
    //   205: invokevirtual getActiveNetworkInfo : ()Landroid/net/NetworkInfo;
    //   208: astore_2
    //   209: aload_2
    //   210: ifnull -> 238
    //   213: aload_2
    //   214: invokevirtual isConnected : ()Z
    //   217: ifeq -> 238
    //   220: aload_2
    //   221: invokevirtual isAvailable : ()Z
    //   224: ifeq -> 238
    //   227: aload_2
    //   228: invokevirtual getType : ()I
    //   231: istore_3
    //   232: iconst_1
    //   233: istore #4
    //   235: goto -> 244
    //   238: ldc -2147483648
    //   240: istore_3
    //   241: iconst_0
    //   242: istore #4
    //   244: iload #4
    //   246: ifeq -> 314
    //   249: invokestatic h : ()Z
    //   252: ifeq -> 273
    //   255: invokestatic b : ()J
    //   258: invokestatic i : ()J
    //   261: lsub
    //   262: ldc2_w 60
    //   265: lcmp
    //   266: ifle -> 273
    //   269: iconst_0
    //   270: invokestatic a : (Z)V
    //   273: iload_3
    //   274: invokestatic a : (I)Z
    //   277: ifne -> 287
    //   280: aload_1
    //   281: invokestatic a : (Landroid/content/Context;)Z
    //   284: ifeq -> 319
    //   287: invokestatic h : ()Z
    //   290: ifne -> 319
    //   293: iload_3
    //   294: invokestatic b : (I)V
    //   297: iconst_1
    //   298: invokestatic a : (Z)V
    //   301: invokestatic b : ()J
    //   304: invokestatic a : (J)V
    //   307: invokestatic a : ()Lcom/baidu/trace/a/d;
    //   310: invokevirtual d : ()V
    //   313: return
    //   314: ldc -2147483648
    //   316: invokestatic b : (I)V
    //   319: return
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a\c.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */