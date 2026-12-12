package com.google.zxing.aztec.encoder;

import com.google.zxing.common.BitArray;
import java.nio.charset.Charset;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedList;

public final class HighLevelEncoder {
  private static final int[][] CHAR_MAP;
  
  static final int[][] LATCH_TABLE;
  
  static final int MODE_DIGIT = 2;
  
  static final int MODE_LOWER = 1;
  
  static final int MODE_MIXED = 3;
  
  static final String[] MODE_NAMES = new String[] { "UPPER", "LOWER", "DIGIT", "MIXED", "PUNCT" };
  
  static final int MODE_PUNCT = 4;
  
  static final int MODE_UPPER = 0;
  
  static final int[][] SHIFT_TABLE;
  
  private final Charset charset;
  
  private final byte[] text;
  
  static {
    LATCH_TABLE = new int[][] { { 0, 327708, 327710, 327709, 656318 }, { 590318, 0, 327710, 327709, 656318 }, { 262158, 590300, 0, 590301, 932798 }, { 327709, 327708, 656318, 0, 327710 }, { 327711, 656380, 656382, 656381, 0 } };
    int[][] arrayOfInt4 = new int[5][256];
    CHAR_MAP = arrayOfInt4;
    arrayOfInt4[0][32] = 1;
    byte b;
    for (b = 65; b <= 90; b++)
      CHAR_MAP[0][b] = b - 63; 
    CHAR_MAP[1][32] = 1;
    for (b = 97; b <= 122; b++)
      CHAR_MAP[1][b] = b - 95; 
    CHAR_MAP[2][32] = 1;
    for (b = 48; b <= 57; b++)
      CHAR_MAP[2][b] = b - 46; 
    int[] arrayOfInt3 = CHAR_MAP[2];
    arrayOfInt3[44] = 12;
    arrayOfInt3[46] = 13;
    for (b = 0; b < 28; b++) {
      (new int[28])[0] = 0;
      (new int[28])[1] = 32;
      (new int[28])[2] = 1;
      (new int[28])[3] = 2;
      (new int[28])[4] = 3;
      (new int[28])[5] = 4;
      (new int[28])[6] = 5;
      (new int[28])[7] = 6;
      (new int[28])[8] = 7;
      (new int[28])[9] = 8;
      (new int[28])[10] = 9;
      (new int[28])[11] = 10;
      (new int[28])[12] = 11;
      (new int[28])[13] = 12;
      (new int[28])[14] = 13;
      (new int[28])[15] = 27;
      (new int[28])[16] = 28;
      (new int[28])[17] = 29;
      (new int[28])[18] = 30;
      (new int[28])[19] = 31;
      (new int[28])[20] = 64;
      (new int[28])[21] = 92;
      (new int[28])[22] = 94;
      (new int[28])[23] = 95;
      (new int[28])[24] = 96;
      (new int[28])[25] = 124;
      (new int[28])[26] = 126;
      (new int[28])[27] = 127;
      CHAR_MAP[3][(new int[28])[b]] = b;
    } 
    for (b = 0; b < 31; b++) {
      (new int[31])[0] = 0;
      (new int[31])[1] = 13;
      (new int[31])[2] = 0;
      (new int[31])[3] = 0;
      (new int[31])[4] = 0;
      (new int[31])[5] = 0;
      (new int[31])[6] = 33;
      (new int[31])[7] = 39;
      (new int[31])[8] = 35;
      (new int[31])[9] = 36;
      (new int[31])[10] = 37;
      (new int[31])[11] = 38;
      (new int[31])[12] = 39;
      (new int[31])[13] = 40;
      (new int[31])[14] = 41;
      (new int[31])[15] = 42;
      (new int[31])[16] = 43;
      (new int[31])[17] = 44;
      (new int[31])[18] = 45;
      (new int[31])[19] = 46;
      (new int[31])[20] = 47;
      (new int[31])[21] = 58;
      (new int[31])[22] = 59;
      (new int[31])[23] = 60;
      (new int[31])[24] = 61;
      (new int[31])[25] = 62;
      (new int[31])[26] = 63;
      (new int[31])[27] = 91;
      (new int[31])[28] = 93;
      (new int[31])[29] = 123;
      (new int[31])[30] = 125;
      int j = (new int[31])[b];
      if (j > 0)
        CHAR_MAP[4][j] = b; 
    } 
    int[][] arrayOfInt2 = new int[6][6];
    SHIFT_TABLE = arrayOfInt2;
    int i = arrayOfInt2.length;
    for (b = 0; b < i; b++)
      Arrays.fill(arrayOfInt2[b], -1); 
    arrayOfInt2 = SHIFT_TABLE;
    arrayOfInt2[0][4] = 0;
    int[] arrayOfInt5 = arrayOfInt2[1];
    arrayOfInt5[4] = 0;
    arrayOfInt5[0] = 28;
    arrayOfInt2[3][4] = 0;
    int[] arrayOfInt1 = arrayOfInt2[2];
    arrayOfInt1[4] = 0;
    arrayOfInt1[0] = 15;
  }
  
  public HighLevelEncoder(byte[] paramArrayOfbyte) {
    this.text = paramArrayOfbyte;
    this.charset = null;
  }
  
  public HighLevelEncoder(byte[] paramArrayOfbyte, Charset paramCharset) {
    this.text = paramArrayOfbyte;
    this.charset = paramCharset;
  }
  
  private static Collection<State> simplifyStates(Iterable<State> paramIterable) {
    LinkedList<State> linkedList = new LinkedList();
    label16: for (State state : paramIterable) {
      Iterator<State> iterator = linkedList.iterator();
      while (iterator.hasNext()) {
        State state1 = iterator.next();
        if (state1.isBetterThanOrEqualTo(state))
          continue label16; 
        if (state.isBetterThanOrEqualTo(state1))
          iterator.remove(); 
      } 
      linkedList.addFirst(state);
    } 
    return linkedList;
  }
  
  private void updateStateForChar(State paramState, int paramInt, Collection<State> paramCollection) {
    char c = (char)(this.text[paramInt] & 0xFF);
    int i = CHAR_MAP[paramState.getMode()][c];
    byte b = 0;
    if (i > 0) {
      i = 1;
    } else {
      i = 0;
    } 
    for (State state = null; b <= 4; state = state1) {
      int j = CHAR_MAP[b][c];
      State state1 = state;
      if (j > 0) {
        State state2 = state;
        if (state == null)
          state2 = paramState.endBinaryShift(paramInt); 
        if (i == 0 || b == paramState.getMode() || b == 2)
          paramCollection.add(state2.latchAndAppend(b, j)); 
        state1 = state2;
        if (i == 0) {
          state1 = state2;
          if (SHIFT_TABLE[paramState.getMode()][b] >= 0) {
            paramCollection.add(state2.shiftAndAppend(b, j));
            state1 = state2;
          } 
        } 
      } 
      b++;
    } 
    if (paramState.getBinaryShiftByteCount() > 0 || CHAR_MAP[paramState.getMode()][c] == 0)
      paramCollection.add(paramState.addBinaryShiftChar(paramInt)); 
  }
  
  private static void updateStateForPair(State paramState, int paramInt1, int paramInt2, Collection<State> paramCollection) {
    State state = paramState.endBinaryShift(paramInt1);
    paramCollection.add(state.latchAndAppend(4, paramInt2));
    if (paramState.getMode() != 4)
      paramCollection.add(state.shiftAndAppend(4, paramInt2)); 
    if (paramInt2 == 3 || paramInt2 == 4)
      paramCollection.add(state.latchAndAppend(2, 16 - paramInt2).latchAndAppend(2, 1)); 
    if (paramState.getBinaryShiftByteCount() > 0)
      paramCollection.add(paramState.addBinaryShiftChar(paramInt1).addBinaryShiftChar(paramInt1 + 1)); 
  }
  
  private Collection<State> updateStateListForChar(Iterable<State> paramIterable, int paramInt) {
    LinkedList<State> linkedList = new LinkedList();
    Iterator<State> iterator = paramIterable.iterator();
    while (iterator.hasNext())
      updateStateForChar(iterator.next(), paramInt, linkedList); 
    return simplifyStates(linkedList);
  }
  
  private static Collection<State> updateStateListForPair(Iterable<State> paramIterable, int paramInt1, int paramInt2) {
    LinkedList<State> linkedList = new LinkedList();
    Iterator<State> iterator = paramIterable.iterator();
    while (iterator.hasNext())
      updateStateForPair(iterator.next(), paramInt1, paramInt2, linkedList); 
    return simplifyStates(linkedList);
  }
  
  public BitArray encode() {
    // Byte code:
    //   0: getstatic com/google/zxing/aztec/encoder/State.INITIAL_STATE : Lcom/google/zxing/aztec/encoder/State;
    //   3: astore #6
    //   5: aload_0
    //   6: getfield charset : Ljava/nio/charset/Charset;
    //   9: astore #7
    //   11: aload #6
    //   13: astore #5
    //   15: aload #7
    //   17: ifnull -> 74
    //   20: aload #7
    //   22: invokestatic getCharacterSetECI : (Ljava/nio/charset/Charset;)Lcom/google/zxing/common/CharacterSetECI;
    //   25: astore #5
    //   27: aload #5
    //   29: ifnull -> 47
    //   32: aload #6
    //   34: aload #5
    //   36: invokevirtual getValue : ()I
    //   39: invokevirtual appendFLGn : (I)Lcom/google/zxing/aztec/encoder/State;
    //   42: astore #5
    //   44: goto -> 74
    //   47: new java/lang/IllegalArgumentException
    //   50: dup
    //   51: new java/lang/StringBuilder
    //   54: dup
    //   55: ldc 'No ECI code for character set '
    //   57: invokespecial <init> : (Ljava/lang/String;)V
    //   60: aload_0
    //   61: getfield charset : Ljava/nio/charset/Charset;
    //   64: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   67: invokevirtual toString : ()Ljava/lang/String;
    //   70: invokespecial <init> : (Ljava/lang/String;)V
    //   73: athrow
    //   74: aload #5
    //   76: invokestatic singletonList : (Ljava/lang/Object;)Ljava/util/List;
    //   79: astore #5
    //   81: iconst_0
    //   82: istore_2
    //   83: aload_0
    //   84: getfield text : [B
    //   87: astore #6
    //   89: iload_2
    //   90: aload #6
    //   92: arraylength
    //   93: if_icmpge -> 233
    //   96: iload_2
    //   97: iconst_1
    //   98: iadd
    //   99: istore_3
    //   100: iload_3
    //   101: aload #6
    //   103: arraylength
    //   104: if_icmpge -> 115
    //   107: aload #6
    //   109: iload_3
    //   110: baload
    //   111: istore_1
    //   112: goto -> 117
    //   115: iconst_0
    //   116: istore_1
    //   117: aload #6
    //   119: iload_2
    //   120: baload
    //   121: istore #4
    //   123: iload #4
    //   125: bipush #13
    //   127: if_icmpeq -> 189
    //   130: iload #4
    //   132: bipush #44
    //   134: if_icmpeq -> 178
    //   137: iload #4
    //   139: bipush #46
    //   141: if_icmpeq -> 167
    //   144: iload #4
    //   146: bipush #58
    //   148: if_icmpeq -> 156
    //   151: iconst_0
    //   152: istore_1
    //   153: goto -> 197
    //   156: iload_1
    //   157: bipush #32
    //   159: if_icmpne -> 151
    //   162: iconst_5
    //   163: istore_1
    //   164: goto -> 197
    //   167: iload_1
    //   168: bipush #32
    //   170: if_icmpne -> 151
    //   173: iconst_3
    //   174: istore_1
    //   175: goto -> 197
    //   178: iload_1
    //   179: bipush #32
    //   181: if_icmpne -> 151
    //   184: iconst_4
    //   185: istore_1
    //   186: goto -> 197
    //   189: iload_1
    //   190: bipush #10
    //   192: if_icmpne -> 151
    //   195: iconst_2
    //   196: istore_1
    //   197: iload_1
    //   198: ifle -> 215
    //   201: aload #5
    //   203: iload_2
    //   204: iload_1
    //   205: invokestatic updateStateListForPair : (Ljava/lang/Iterable;II)Ljava/util/Collection;
    //   208: astore #5
    //   210: iload_3
    //   211: istore_1
    //   212: goto -> 226
    //   215: aload_0
    //   216: aload #5
    //   218: iload_2
    //   219: invokespecial updateStateListForChar : (Ljava/lang/Iterable;I)Ljava/util/Collection;
    //   222: astore #5
    //   224: iload_2
    //   225: istore_1
    //   226: iload_1
    //   227: iconst_1
    //   228: iadd
    //   229: istore_2
    //   230: goto -> 83
    //   233: aload #5
    //   235: new com/google/zxing/aztec/encoder/HighLevelEncoder$1
    //   238: dup
    //   239: aload_0
    //   240: invokespecial <init> : (Lcom/google/zxing/aztec/encoder/HighLevelEncoder;)V
    //   243: invokestatic min : (Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;
    //   246: checkcast com/google/zxing/aztec/encoder/State
    //   249: aload_0
    //   250: getfield text : [B
    //   253: invokevirtual toBitArray : ([B)Lcom/google/zxing/common/BitArray;
    //   256: areturn
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\encoder\HighLevelEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */