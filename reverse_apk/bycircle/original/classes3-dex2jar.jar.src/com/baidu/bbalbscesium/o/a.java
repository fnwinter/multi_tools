package com.baidu.bbalbscesium.o;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;

public class a {
  public static final String d = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567=";
  
  public static final String e = "0123456789ABCDEFGHIJKLMNOPQRSTUV=";
  
  private String a;
  
  private boolean b;
  
  private boolean c;
  
  public a(String paramString, boolean paramBoolean1, boolean paramBoolean2) {
    this.a = paramString;
    this.b = paramBoolean1;
    this.c = paramBoolean2;
  }
  
  private static int a(int paramInt) {
    return (paramInt != 1) ? ((paramInt != 2) ? ((paramInt != 3) ? ((paramInt != 4) ? ((paramInt != 5) ? -1 : 0) : 1) : 3) : 4) : 6;
  }
  
  private static int b(int paramInt) {
    return (paramInt != 0) ? ((paramInt != 1) ? ((paramInt != 3) ? ((paramInt != 4) ? ((paramInt != 6) ? -1 : 1) : 2) : 3) : 4) : 5;
  }
  
  public String a(byte[] paramArrayOfbyte) {
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    for (byte b = 0; b < (paramArrayOfbyte.length + 4) / 5; b++) {
      short[] arrayOfShort = new short[5];
      int i = 0;
      int j = 5;
      while (i < 5) {
        int m = b * 5 + i;
        if (m < paramArrayOfbyte.length) {
          arrayOfShort[i] = (short)(paramArrayOfbyte[m] & 0xFF);
        } else {
          arrayOfShort[i] = 0;
          j--;
        } 
        i++;
      } 
      int k = a(j);
      j = arrayOfShort[0];
      byte b1 = (byte)(j >> 3 & 0x1F);
      i = arrayOfShort[1];
      byte b2 = (byte)((j & 0x7) << 2 | i >> 6 & 0x3);
      byte b3 = (byte)(i >> 1 & 0x1F);
      j = arrayOfShort[2];
      byte b4 = (byte)((i & 0x1) << 4 | j >> 4 & 0xF);
      i = arrayOfShort[3];
      byte b6 = (byte)((j & 0xF) << 1 | i >> 7 & 0x1);
      byte b5 = (byte)(i >> 2 & 0x1F);
      j = arrayOfShort[4];
      byte b7 = (byte)(j >> 5 & 0x7 | (i & 0x3) << 3);
      byte b8 = (byte)(j & 0x1F);
      i = 0;
      while (true) {
        j = 8 - k;
        if (i < j) {
          (new int[8])[0] = b1;
          (new int[8])[1] = b2;
          (new int[8])[2] = b3;
          (new int[8])[3] = b4;
          (new int[8])[4] = b6;
          (new int[8])[5] = b5;
          (new int[8])[6] = b7;
          (new int[8])[7] = b8;
          char c = this.a.charAt((new int[8])[i]);
          j = c;
          if (this.c)
            j = Character.toLowerCase(c); 
          byteArrayOutputStream.write(j);
          i++;
          continue;
        } 
        if (this.b)
          for (i = j; i < 8; i++)
            byteArrayOutputStream.write(61);  
        break;
      } 
    } 
    return new String(byteArrayOutputStream.toByteArray());
  }
  
  public byte[] a(String paramString) {
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    byte[] arrayOfByte1 = paramString.getBytes();
    int i = arrayOfByte1.length;
    byte b;
    for (b = 0; b < i; b++) {
      char c = (char)arrayOfByte1[b];
      if (!Character.isWhitespace(c))
        byteArrayOutputStream.write((byte)Character.toUpperCase(c)); 
    } 
    if (this.b) {
      if (byteArrayOutputStream.size() % 8 != 0)
        return null; 
    } else {
      while (byteArrayOutputStream.size() % 8 != 0)
        byteArrayOutputStream.write(61); 
    } 
    byte[] arrayOfByte2 = byteArrayOutputStream.toByteArray();
    byteArrayOutputStream.reset();
    DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
    b = 0;
    label44: while (true) {
      if (b < arrayOfByte2.length / 8) {
        short[] arrayOfShort = new short[8];
        int j = 0;
        i = 8;
        while (j < 8) {
          byte b1 = arrayOfByte2[b * 8 + j];
          if ((char)b1 == '=')
            break; 
          short s = (short)this.a.indexOf(b1);
          arrayOfShort[j] = s;
          if (s < 0)
            return null; 
          i--;
          j++;
        } 
        j = b(i);
        if (j < 0)
          return null; 
        short s8 = arrayOfShort[0];
        short s4 = arrayOfShort[1];
        short s3 = arrayOfShort[2];
        short s2 = arrayOfShort[3];
        short s1 = arrayOfShort[4];
        short s5 = arrayOfShort[5];
        short s6 = arrayOfShort[6];
        short s7 = arrayOfShort[7];
        i = 0;
        while (true) {
          if (i < j)
            try {
              (new int[5])[0] = s8 << 3 | s4 >> 2;
              (new int[5])[1] = s3 << 1 | (s4 & 0x3) << 6 | s2 >> 4;
              (new int[5])[2] = (s2 & 0xF) << 4 | s1 >> 1 & 0xF;
              (new int[5])[3] = s1 << 7 | s5 << 2 | s6 >> 3;
              (new int[5])[4] = s7 | (s6 & 0x7) << 5;
              dataOutputStream.writeByte((byte)((new int[5])[i] & 0xFF));
              i++;
              continue;
            } catch (IOException iOException) {} 
          b++;
          continue label44;
        } 
        break;
      } 
      return byteArrayOutputStream.toByteArray();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\o\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */