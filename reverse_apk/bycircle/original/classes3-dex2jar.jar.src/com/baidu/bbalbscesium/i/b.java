package com.baidu.bbalbscesium.i;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.ObjectStreamField;
import java.io.Serializable;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.LongBuffer;
import java.util.Arrays;

public class b implements Cloneable, Serializable {
  private static final int d = 6;
  
  private static final int e = 64;
  
  private static final int f = 63;
  
  private static final long g = -1L;
  
  private static final ObjectStreamField[] h = new ObjectStreamField[] { new ObjectStreamField("bits", long[].class) };
  
  private static final long i = 7997698588986878753L;
  
  static final boolean j = true;
  
  private long[] a;
  
  private transient int b = 0;
  
  private transient boolean c = false;
  
  public b() {
    f(64);
    this.c = false;
  }
  
  public b(int paramInt) {
    if (paramInt >= 0) {
      f(paramInt);
      this.c = true;
      return;
    } 
    throw new NegativeArraySizeException("nbits < 0: " + paramInt);
  }
  
  private b(long[] paramArrayOflong) {
    this.a = paramArrayOflong;
    this.b = paramArrayOflong.length;
    b();
  }
  
  public static b a(ByteBuffer paramByteBuffer) {
    ByteBuffer byteBuffer = paramByteBuffer.slice().order(ByteOrder.LITTLE_ENDIAN);
    int i;
    for (i = byteBuffer.remaining(); i > 0 && byteBuffer.get(i - 1) == 0; i--);
    long[] arrayOfLong = new long[(i + 7) / 8];
    byteBuffer.limit(i);
    byte b1 = 0;
    for (i = 0; byteBuffer.remaining() >= 8; i++)
      arrayOfLong[i] = byteBuffer.getLong(); 
    int j = byteBuffer.remaining();
    while (b1 < j) {
      arrayOfLong[i] = arrayOfLong[i] | (byteBuffer.get() & 0xFFL) << b1 * 8;
      b1++;
    } 
    return new b(arrayOfLong);
  }
  
  public static b a(LongBuffer paramLongBuffer) {
    paramLongBuffer = paramLongBuffer.slice();
    int i;
    for (i = paramLongBuffer.remaining(); i > 0 && paramLongBuffer.get(i - 1) == 0L; i--);
    long[] arrayOfLong = new long[i];
    paramLongBuffer.get(arrayOfLong);
    return new b(arrayOfLong);
  }
  
  public static b a(byte[] paramArrayOfbyte) {
    return a(ByteBuffer.wrap(paramArrayOfbyte));
  }
  
  public static b a(long[] paramArrayOflong) {
    int i;
    for (i = paramArrayOflong.length; i > 0 && paramArrayOflong[i - 1] == 0L; i--);
    return new b(Arrays.copyOf(paramArrayOflong, i));
  }
  
  private static void a(int paramInt1, int paramInt2) {
    if (paramInt1 >= 0) {
      if (paramInt2 >= 0) {
        if (paramInt1 <= paramInt2)
          return; 
        throw new IndexOutOfBoundsException("fromIndex: " + paramInt1 + " > toIndex: " + paramInt2);
      } 
      throw new IndexOutOfBoundsException("toIndex < 0: " + paramInt2);
    } 
    throw new IndexOutOfBoundsException("fromIndex < 0: " + paramInt1);
  }
  
  private void a(ObjectInputStream paramObjectInputStream) throws IOException, ClassNotFoundException {
    long[] arrayOfLong = (long[])paramObjectInputStream.readFields().get("bits", (Object)null);
    this.a = arrayOfLong;
    this.b = arrayOfLong.length;
    f();
    arrayOfLong = this.a;
    if (arrayOfLong.length > 0) {
      int i = arrayOfLong.length;
      boolean bool1 = true;
      if (arrayOfLong[i - 1] == 0L) {
        this.c = bool1;
        b();
        return;
      } 
    } 
    boolean bool = false;
    this.c = bool;
    b();
  }
  
  private void a(ObjectOutputStream paramObjectOutputStream) throws IOException {
    b();
    if (!this.c)
      j(); 
    paramObjectOutputStream.putFields().put("bits", this.a);
    paramObjectOutputStream.writeFields();
  }
  
  private void b() {
    boolean bool = j;
    if (!bool) {
      int i = this.b;
      if (i != 0 && this.a[i - 1] == 0L)
        throw new AssertionError(); 
    } 
    if (!bool) {
      int i = this.b;
      if (i < 0 || i > this.a.length)
        throw new AssertionError(); 
    } 
    if (!bool) {
      int i = this.b;
      long[] arrayOfLong = this.a;
      if (i != arrayOfLong.length && arrayOfLong[i] != 0L)
        throw new AssertionError(); 
    } 
  }
  
  private void b(int paramInt) {
    long[] arrayOfLong = this.a;
    if (arrayOfLong.length < paramInt) {
      paramInt = Math.max(arrayOfLong.length * 2, paramInt);
      this.a = Arrays.copyOf(this.a, paramInt);
      this.c = false;
    } 
  }
  
  private void c(int paramInt) {
    if (this.b < ++paramInt) {
      b(paramInt);
      this.b = paramInt;
    } 
  }
  
  private void f() {
    int i;
    for (i = this.b - 1; i >= 0 && this.a[i] == 0L; i--);
    this.b = i + 1;
  }
  
  private void f(int paramInt) {
    this.a = new long[l(paramInt - 1) + 1];
  }
  
  private void j() {
    int i = this.b;
    long[] arrayOfLong = this.a;
    if (i != arrayOfLong.length) {
      this.a = Arrays.copyOf(arrayOfLong, i);
      b();
    } 
  }
  
  private static int l(int paramInt) {
    return paramInt >> 6;
  }
  
  public int a() {
    byte b1 = 0;
    int i = 0;
    while (b1 < this.b) {
      i += Long.bitCount(this.a[b1]);
      b1++;
    } 
    return i;
  }
  
  public void a(int paramInt) {
    if (paramInt >= 0) {
      int i = l(paramInt);
      if (i >= this.b)
        return; 
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = arrayOfLong[i] & (1L << paramInt ^ 0xFFFFFFFFFFFFFFFFL);
      f();
      b();
      return;
    } 
    throw new IndexOutOfBoundsException("bitIndex < 0: " + paramInt);
  }
  
  public void a(int paramInt1, int paramInt2, boolean paramBoolean) {
    if (paramBoolean) {
      e(paramInt1, paramInt2);
    } else {
      b(paramInt1, paramInt2);
    } 
  }
  
  public void a(int paramInt, boolean paramBoolean) {
    if (paramBoolean) {
      k(paramInt);
    } else {
      a(paramInt);
    } 
  }
  
  public void a(b paramb) {
    if (this == paramb)
      return; 
    while (true) {
      int i = this.b;
      if (i > paramb.b) {
        long[] arrayOfLong = this.a;
        this.b = --i;
        arrayOfLong[i] = 0L;
        continue;
      } 
      for (i = 0; i < this.b; i++) {
        long[] arrayOfLong = this.a;
        arrayOfLong[i] = arrayOfLong[i] & paramb.a[i];
      } 
      f();
      b();
      return;
    } 
  }
  
  public void b(int paramInt1, int paramInt2) {
    a(paramInt1, paramInt2);
    if (paramInt1 == paramInt2)
      return; 
    int j = l(paramInt1);
    if (j >= this.b)
      return; 
    int k = l(paramInt2 - 1);
    int i = k;
    if (k >= this.b) {
      paramInt2 = e();
      i = this.b - 1;
    } 
    long l2 = -1L << paramInt1;
    long l1 = -1L >>> -paramInt2;
    if (j == i) {
      long[] arrayOfLong = this.a;
      arrayOfLong[j] = (l1 & l2 ^ 0xFFFFFFFFFFFFFFFFL) & arrayOfLong[j];
    } else {
      long[] arrayOfLong = this.a;
      arrayOfLong[j] = (l2 ^ 0xFFFFFFFFFFFFFFFFL) & arrayOfLong[j];
      paramInt1 = j;
      while (++paramInt1 < i)
        this.a[paramInt1] = 0L; 
      arrayOfLong = this.a;
      arrayOfLong[i] = (l1 ^ 0xFFFFFFFFFFFFFFFFL) & arrayOfLong[i];
    } 
    f();
    b();
  }
  
  public void b(b paramb) {
    for (int i = Math.min(this.b, paramb.b) - 1; i >= 0; i--) {
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = arrayOfLong[i] & (paramb.a[i] ^ 0xFFFFFFFFFFFFFFFFL);
    } 
    f();
    b();
  }
  
  public void c() {
    while (true) {
      int i = this.b;
      if (i > 0) {
        long[] arrayOfLong = this.a;
        this.b = --i;
        arrayOfLong[i] = 0L;
        continue;
      } 
      break;
    } 
  }
  
  public void c(int paramInt1, int paramInt2) {
    a(paramInt1, paramInt2);
    if (paramInt1 == paramInt2)
      return; 
    int i = l(paramInt1);
    int j = l(paramInt2 - 1);
    c(j);
    long l2 = -1L << paramInt1;
    long l1 = -1L >>> -paramInt2;
    if (i == j) {
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = l1 & l2 ^ arrayOfLong[i];
    } else {
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = arrayOfLong[i] ^ l2;
      paramInt1 = i;
      while (++paramInt1 < j) {
        arrayOfLong = this.a;
        arrayOfLong[paramInt1] = arrayOfLong[paramInt1] ^ 0xFFFFFFFFFFFFFFFFL;
      } 
      arrayOfLong = this.a;
      arrayOfLong[j] = l1 ^ arrayOfLong[j];
    } 
    f();
    b();
  }
  
  public boolean c(b paramb) {
    for (int i = Math.min(this.b, paramb.b) - 1; i >= 0; i--) {
      if ((this.a[i] & paramb.a[i]) != 0L)
        return true; 
    } 
    return false;
  }
  
  public Object clone() {
    if (!this.c)
      j(); 
    try {
      b b1 = (b)super.clone();
      b1.a = (long[])this.a.clone();
      b1.b();
      return b1;
    } catch (CloneNotSupportedException cloneNotSupportedException) {
      throw new InternalError();
    } 
  }
  
  public b d(int paramInt1, int paramInt2) {
    long l1;
    int i = paramInt2;
    a(paramInt1, paramInt2);
    b();
    int j = e();
    byte b1 = 0;
    if (j <= paramInt1 || paramInt1 == i)
      return new b(0); 
    paramInt2 = i;
    if (i > j)
      paramInt2 = j; 
    i = paramInt2 - paramInt1;
    b b2 = new b(i);
    int k = l(i - 1);
    j = l(paramInt1);
    int m = paramInt1 & 0x3F;
    if (m == 0) {
      i = 1;
    } else {
      i = 0;
    } 
    while (b1 < k) {
      long[] arrayOfLong1 = b2.a;
      long[] arrayOfLong2 = this.a;
      if (i != 0) {
        l1 = arrayOfLong2[j];
      } else {
        l1 = arrayOfLong2[j] >>> paramInt1 | arrayOfLong2[j + 1] << -paramInt1;
      } 
      arrayOfLong1[b1] = l1;
      b1++;
      j++;
    } 
    long l2 = -1L >>> -paramInt2;
    long[] arrayOfLong = b2.a;
    if ((paramInt2 - 1 & 0x3F) < m) {
      long[] arrayOfLong1 = this.a;
      l1 = arrayOfLong1[j];
      l1 = (arrayOfLong1[j + 1] & l2) << -paramInt1 | l1 >>> paramInt1;
    } else {
      l1 = (this.a[j] & l2) >>> paramInt1;
    } 
    arrayOfLong[k] = l1;
    b2.b = k + 1;
    b2.f();
    b2.b();
    return b2;
  }
  
  public void d(int paramInt) {
    if (paramInt >= 0) {
      int i = l(paramInt);
      c(i);
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = arrayOfLong[i] ^ 1L << paramInt;
      f();
      b();
      return;
    } 
    throw new IndexOutOfBoundsException("bitIndex < 0: " + paramInt);
  }
  
  public void d(b paramb) {
    if (this == paramb)
      return; 
    int j = Math.min(this.b, paramb.b);
    int k = this.b;
    int i = paramb.b;
    if (k < i) {
      b(i);
      this.b = paramb.b;
    } 
    for (i = 0; i < j; i++) {
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = arrayOfLong[i] | paramb.a[i];
    } 
    if (j < paramb.b)
      System.arraycopy(paramb.a, j, this.a, j, this.b - j); 
    b();
  }
  
  public boolean d() {
    boolean bool;
    if (this.b == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int e() {
    int i = this.b;
    return (i == 0) ? 0 : (--i * 64 + 64 - Long.numberOfLeadingZeros(this.a[i]));
  }
  
  public void e(int paramInt1, int paramInt2) {
    a(paramInt1, paramInt2);
    if (paramInt1 == paramInt2)
      return; 
    int i = l(paramInt1);
    int j = l(paramInt2 - 1);
    c(j);
    long l2 = -1L << paramInt1;
    long l1 = -1L >>> -paramInt2;
    if (i == j) {
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = l1 & l2 | arrayOfLong[i];
    } else {
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = l2 | arrayOfLong[i];
      paramInt1 = i;
      while (++paramInt1 < j)
        this.a[paramInt1] = -1L; 
      arrayOfLong = this.a;
      arrayOfLong[j] = l1 | arrayOfLong[j];
    } 
    b();
  }
  
  public void e(b paramb) {
    int j = Math.min(this.b, paramb.b);
    int i = this.b;
    int k = paramb.b;
    if (i < k) {
      b(k);
      this.b = paramb.b;
    } 
    for (i = 0; i < j; i++) {
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = arrayOfLong[i] ^ paramb.a[i];
    } 
    i = paramb.b;
    if (j < i)
      System.arraycopy(paramb.a, j, this.a, j, i - j); 
    f();
    b();
  }
  
  public boolean e(int paramInt) {
    if (paramInt >= 0) {
      boolean bool;
      b();
      int i = l(paramInt);
      if (i < this.b && (this.a[i] & 1L << paramInt) != 0L) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
    throw new IndexOutOfBoundsException("bitIndex < 0: " + paramInt);
  }
  
  public boolean equals(Object paramObject) {
    if (!(paramObject instanceof b))
      return false; 
    if (this == paramObject)
      return true; 
    paramObject = paramObject;
    b();
    paramObject.b();
    if (this.b != ((b)paramObject).b)
      return false; 
    for (byte b1 = 0; b1 < this.b; b1++) {
      if (this.a[b1] != ((b)paramObject).a[b1])
        return false; 
    } 
    return true;
  }
  
  public int g() {
    return this.a.length * 64;
  }
  
  public int g(int paramInt) {
    if (paramInt >= 0) {
      b();
      int i = l(paramInt);
      if (i >= this.b)
        return paramInt; 
      long l = (this.a[i] ^ 0xFFFFFFFFFFFFFFFFL) & -1L << paramInt;
      paramInt = i;
      while (true) {
        if (l != 0L)
          return paramInt * 64 + Long.numberOfTrailingZeros(l); 
        paramInt++;
        i = this.b;
        if (paramInt == i)
          return i * 64; 
        l = this.a[paramInt] ^ 0xFFFFFFFFFFFFFFFFL;
      } 
    } 
    throw new IndexOutOfBoundsException("fromIndex < 0: " + paramInt);
  }
  
  public int h(int paramInt) {
    if (paramInt >= 0) {
      b();
      int i = l(paramInt);
      if (i >= this.b)
        return -1; 
      long l = this.a[i] & -1L << paramInt;
      paramInt = i;
      while (true) {
        if (l != 0L)
          return paramInt * 64 + Long.numberOfTrailingZeros(l); 
        if (++paramInt == this.b)
          return -1; 
        l = this.a[paramInt];
      } 
    } 
    throw new IndexOutOfBoundsException("fromIndex < 0: " + paramInt);
  }
  
  public byte[] h() {
    int i = this.b;
    boolean bool = false;
    if (i == 0)
      return new byte[0]; 
    int j = i - 1;
    i = j * 8;
    long l;
    for (l = this.a[j]; l != 0L; l >>>= 8L)
      i++; 
    byte[] arrayOfByte = new byte[i];
    ByteBuffer byteBuffer = ByteBuffer.wrap(arrayOfByte).order(ByteOrder.LITTLE_ENDIAN);
    for (i = bool; i < j; i++)
      byteBuffer.putLong(this.a[i]); 
    for (l = this.a[j]; l != 0L; l >>>= 8L)
      byteBuffer.put((byte)(int)(0xFFL & l)); 
    return arrayOfByte;
  }
  
  public int hashCode() {
    int i = this.b;
    long l = 1234L;
    while (true) {
      int j = i - 1;
      if (j >= 0) {
        l ^= this.a[j] * i;
        i = j;
        continue;
      } 
      return (int)(l >> 32L ^ l);
    } 
  }
  
  public int i(int paramInt) {
    if (paramInt < 0) {
      if (paramInt == -1)
        return -1; 
      throw new IndexOutOfBoundsException("fromIndex < -1: " + paramInt);
    } 
    b();
    int i = l(paramInt);
    if (i >= this.b)
      return paramInt; 
    long l = (this.a[i] ^ 0xFFFFFFFFFFFFFFFFL) & -1L >>> -(paramInt + 1);
    for (paramInt = i;; paramInt = i) {
      if (l != 0L)
        return (paramInt + 1) * 64 - 1 - Long.numberOfLeadingZeros(l); 
      i = paramInt - 1;
      if (paramInt == 0)
        return -1; 
      l = this.a[i] ^ 0xFFFFFFFFFFFFFFFFL;
    } 
  }
  
  public long[] i() {
    return Arrays.copyOf(this.a, this.b);
  }
  
  public int j(int paramInt) {
    if (paramInt < 0) {
      if (paramInt == -1)
        return -1; 
      throw new IndexOutOfBoundsException("fromIndex < -1: " + paramInt);
    } 
    b();
    int i = l(paramInt);
    if (i >= this.b)
      return e() - 1; 
    long l = this.a[i] & -1L >>> -(paramInt + 1);
    for (paramInt = i;; paramInt = i) {
      if (l != 0L)
        return (paramInt + 1) * 64 - 1 - Long.numberOfLeadingZeros(l); 
      i = paramInt - 1;
      if (paramInt == 0)
        return -1; 
      l = this.a[i];
    } 
  }
  
  public void k(int paramInt) {
    if (paramInt >= 0) {
      int i = l(paramInt);
      c(i);
      long[] arrayOfLong = this.a;
      arrayOfLong[i] = arrayOfLong[i] | 1L << paramInt;
      b();
      return;
    } 
    throw new IndexOutOfBoundsException("bitIndex < 0: " + paramInt);
  }
  
  public String toString() {
    b();
    int i = this.b;
    if (i > 128) {
      i = a();
    } else {
      i *= 64;
    } 
    StringBuilder stringBuilder = new StringBuilder(i * 6 + 2);
    stringBuilder.append('{');
    i = h(0);
    if (i != -1) {
      stringBuilder.append(i);
      i++;
      label21: while (true) {
        i = h(i);
        if (i >= 0) {
          int j = g(i);
          while (true) {
            stringBuilder.append(", ").append(i);
            int k = i + 1;
            if (k >= j) {
              i += 2;
              continue label21;
            } 
            i = k;
          } 
        } 
        break;
      } 
    } 
    stringBuilder.append('}');
    return stringBuilder.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\i\b.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */