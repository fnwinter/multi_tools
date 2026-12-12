package com.google.zxing.aztec.encoder;

import com.google.zxing.common.BitArray;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;

final class State {
  static final State INITIAL_STATE = new State(Token.EMPTY, 0, 0, 0);
  
  private final int binaryShiftByteCount;
  
  private final int binaryShiftCost;
  
  private final int bitCount;
  
  private final int mode;
  
  private final Token token;
  
  private State(Token paramToken, int paramInt1, int paramInt2, int paramInt3) {
    this.token = paramToken;
    this.mode = paramInt1;
    this.binaryShiftByteCount = paramInt2;
    this.bitCount = paramInt3;
    this.binaryShiftCost = calculateBinaryShiftCost(paramInt2);
  }
  
  private static int calculateBinaryShiftCost(int paramInt) {
    return (paramInt > 62) ? 21 : ((paramInt > 31) ? 20 : ((paramInt > 0) ? 10 : 0));
  }
  
  State addBinaryShiftChar(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: getfield token : Lcom/google/zxing/aztec/encoder/Token;
    //   4: astore #7
    //   6: aload_0
    //   7: getfield mode : I
    //   10: istore #5
    //   12: aload_0
    //   13: getfield bitCount : I
    //   16: istore_2
    //   17: iload #5
    //   19: iconst_4
    //   20: if_icmpeq -> 39
    //   23: aload #7
    //   25: astore #6
    //   27: iload #5
    //   29: istore #4
    //   31: iload_2
    //   32: istore_3
    //   33: iload #5
    //   35: iconst_2
    //   36: if_icmpne -> 75
    //   39: getstatic com/google/zxing/aztec/encoder/HighLevelEncoder.LATCH_TABLE : [[I
    //   42: iload #5
    //   44: aaload
    //   45: iconst_0
    //   46: iaload
    //   47: istore #4
    //   49: iload #4
    //   51: bipush #16
    //   53: ishr
    //   54: istore_3
    //   55: aload #7
    //   57: ldc 65535
    //   59: iload #4
    //   61: iand
    //   62: iload_3
    //   63: invokevirtual add : (II)Lcom/google/zxing/aztec/encoder/Token;
    //   66: astore #6
    //   68: iload_2
    //   69: iload_3
    //   70: iadd
    //   71: istore_3
    //   72: iconst_0
    //   73: istore #4
    //   75: aload_0
    //   76: getfield binaryShiftByteCount : I
    //   79: istore #5
    //   81: iload #5
    //   83: ifeq -> 115
    //   86: iload #5
    //   88: bipush #31
    //   90: if_icmpne -> 96
    //   93: goto -> 115
    //   96: iload #5
    //   98: bipush #62
    //   100: if_icmpne -> 109
    //   103: bipush #9
    //   105: istore_2
    //   106: goto -> 118
    //   109: bipush #8
    //   111: istore_2
    //   112: goto -> 118
    //   115: bipush #18
    //   117: istore_2
    //   118: new com/google/zxing/aztec/encoder/State
    //   121: dup
    //   122: aload #6
    //   124: iload #4
    //   126: iload #5
    //   128: iconst_1
    //   129: iadd
    //   130: iload_3
    //   131: iload_2
    //   132: iadd
    //   133: invokespecial <init> : (Lcom/google/zxing/aztec/encoder/Token;III)V
    //   136: astore #7
    //   138: aload #7
    //   140: astore #6
    //   142: aload #7
    //   144: getfield binaryShiftByteCount : I
    //   147: sipush #2078
    //   150: if_icmpne -> 163
    //   153: aload #7
    //   155: iload_1
    //   156: iconst_1
    //   157: iadd
    //   158: invokevirtual endBinaryShift : (I)Lcom/google/zxing/aztec/encoder/State;
    //   161: astore #6
    //   163: aload #6
    //   165: areturn
  }
  
  State appendFLGn(int paramInt) {
    Token token = (shiftAndAppend(4, 0)).token;
    int i = 3;
    if (paramInt < 0) {
      token = token.add(0, 3);
      paramInt = i;
    } else {
      if (paramInt <= 999999) {
        byte[] arrayOfByte = Integer.toString(paramInt).getBytes(StandardCharsets.ISO_8859_1);
        token = token.add(arrayOfByte.length, 3);
        i = arrayOfByte.length;
        for (paramInt = 0; paramInt < i; paramInt++)
          token = token.add(arrayOfByte[paramInt] - 46, 4); 
        paramInt = 3 + arrayOfByte.length * 4;
        return new State(token, this.mode, 0, this.bitCount + paramInt);
      } 
      throw new IllegalArgumentException("ECI code must be between 0 and 999999");
    } 
    return new State(token, this.mode, 0, this.bitCount + paramInt);
  }
  
  State endBinaryShift(int paramInt) {
    int i = this.binaryShiftByteCount;
    return (i == 0) ? this : new State(this.token.addBinaryShift(paramInt - i, i), this.mode, 0, this.bitCount);
  }
  
  int getBinaryShiftByteCount() {
    return this.binaryShiftByteCount;
  }
  
  int getBitCount() {
    return this.bitCount;
  }
  
  int getMode() {
    return this.mode;
  }
  
  Token getToken() {
    return this.token;
  }
  
  boolean isBetterThanOrEqualTo(State paramState) {
    int i;
    boolean bool;
    int j = this.bitCount + (HighLevelEncoder.LATCH_TABLE[this.mode][paramState.mode] >> 16);
    int m = this.binaryShiftByteCount;
    int k = paramState.binaryShiftByteCount;
    if (m < k) {
      i = j + paramState.binaryShiftCost - this.binaryShiftCost;
    } else {
      i = j;
      if (m > k) {
        i = j;
        if (k > 0)
          i = j + 10; 
      } 
    } 
    if (i <= paramState.bitCount) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  State latchAndAppend(int paramInt1, int paramInt2) {
    int j = this.bitCount;
    Token token2 = this.token;
    int i = j;
    Token token1 = token2;
    if (paramInt1 != this.mode) {
      i = HighLevelEncoder.LATCH_TABLE[this.mode][paramInt1];
      int k = i >> 16;
      token1 = token2.add(0xFFFF & i, k);
      i = j + k;
    } 
    if (paramInt1 == 2) {
      j = 4;
    } else {
      j = 5;
    } 
    return new State(token1.add(paramInt2, j), paramInt1, 0, i + j);
  }
  
  State shiftAndAppend(int paramInt1, int paramInt2) {
    byte b;
    Token token = this.token;
    if (this.mode == 2) {
      b = 4;
    } else {
      b = 5;
    } 
    return new State(token.add(HighLevelEncoder.SHIFT_TABLE[this.mode][paramInt1], b).add(paramInt2, 5), this.mode, 0, this.bitCount + b + 5);
  }
  
  BitArray toBitArray(byte[] paramArrayOfbyte) {
    ArrayList<Token> arrayList = new ArrayList();
    for (Token token = (endBinaryShift(paramArrayOfbyte.length)).token; token != null; token = token.getPrevious())
      arrayList.add(token); 
    BitArray bitArray = new BitArray();
    for (int i = arrayList.size() - 1; i >= 0; i--)
      ((Token)arrayList.get(i)).appendTo(bitArray, paramArrayOfbyte); 
    return bitArray;
  }
  
  public String toString() {
    return String.format("%s bits=%d bytes=%d", new Object[] { HighLevelEncoder.MODE_NAMES[this.mode], Integer.valueOf(this.bitCount), Integer.valueOf(this.binaryShiftByteCount) });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\encoder\State.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */