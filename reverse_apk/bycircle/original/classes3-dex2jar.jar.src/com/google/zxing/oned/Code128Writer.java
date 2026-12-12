package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.Map;

public final class Code128Writer extends OneDimensionalCodeWriter {
  private static final int CODE_CODE_A = 101;
  
  private static final int CODE_CODE_B = 100;
  
  private static final int CODE_CODE_C = 99;
  
  private static final int CODE_FNC_1 = 102;
  
  private static final int CODE_FNC_2 = 97;
  
  private static final int CODE_FNC_3 = 96;
  
  private static final int CODE_FNC_4_A = 101;
  
  private static final int CODE_FNC_4_B = 100;
  
  private static final int CODE_START_A = 103;
  
  private static final int CODE_START_B = 104;
  
  private static final int CODE_START_C = 105;
  
  private static final int CODE_STOP = 106;
  
  private static final char ESCAPE_FNC_1 = 'ñ';
  
  private static final char ESCAPE_FNC_2 = 'ò';
  
  private static final char ESCAPE_FNC_3 = 'ó';
  
  private static final char ESCAPE_FNC_4 = 'ô';
  
  private static int check(String paramString, Map<EncodeHintType, ?> paramMap) {
    char c = Character.MIN_VALUE;
    int j = -1;
    int i = j;
    if (paramMap != null) {
      i = j;
      if (paramMap.containsKey(EncodeHintType.FORCE_CODE_SET)) {
        String str = paramMap.get(EncodeHintType.FORCE_CODE_SET).toString();
        str.hashCode();
        switch (str.hashCode()) {
          default:
            i = j;
            break;
          case 67:
            if (!str.equals("C")) {
              i = j;
              break;
            } 
            i = 2;
            break;
          case 66:
            if (!str.equals("B")) {
              i = j;
              break;
            } 
            i = 1;
            break;
          case 65:
            if (!str.equals("A")) {
              i = j;
              break;
            } 
            i = 0;
            break;
        } 
        switch (i) {
          default:
            throw new IllegalArgumentException("Unsupported code set hint: " + str);
          case 2:
            i = 99;
            break;
          case 1:
            i = 100;
            break;
          case 0:
            i = 101;
            break;
        } 
      } 
    } 
    int k = paramString.length();
    for (j = c; j < k; j++) {
      c = paramString.charAt(j);
      switch (c) {
        default:
          if (c <= '')
            break; 
          throw new IllegalArgumentException("Bad character in input: ASCII value=" + c);
        case 'ñ':
        case 'ò':
        case 'ó':
        case 'ô':
          break;
      } 
      switch (i) {
        case 101:
          if (c <= '_' || c > '')
            break; 
          throw new IllegalArgumentException("Bad character in input for forced code set A: ASCII value=" + c);
        case 100:
          if (c >= ' ')
            break; 
          throw new IllegalArgumentException("Bad character in input for forced code set B: ASCII value=" + c);
        case 99:
          if (c >= '0' && (c <= '9' || c > '') && c != 'ò' && c != 'ó' && c != 'ô')
            break; 
          throw new IllegalArgumentException("Bad character in input for forced code set C: ASCII value=" + c);
      } 
    } 
    return i;
  }
  
  private static int chooseCode(CharSequence paramCharSequence, int paramInt1, int paramInt2) {
    CType cType2 = findCType(paramCharSequence, paramInt1);
    if (cType2 == CType.ONE_DIGIT)
      return (paramInt2 == 101) ? 101 : 100; 
    if (cType2 == CType.UNCODABLE) {
      if (paramInt1 < paramCharSequence.length()) {
        paramInt1 = paramCharSequence.charAt(paramInt1);
        if (paramInt1 < 32 || (paramInt2 == 101 && (paramInt1 < 96 || (paramInt1 >= 241 && paramInt1 <= 244))))
          return 101; 
      } 
      return 100;
    } 
    if (paramInt2 == 101 && cType2 == CType.FNC_1)
      return 101; 
    if (paramInt2 == 99)
      return 99; 
    if (paramInt2 == 100) {
      if (cType2 == CType.FNC_1)
        return 100; 
      CType cType = findCType(paramCharSequence, paramInt1 + 2);
      if (cType == CType.UNCODABLE || cType == CType.ONE_DIGIT)
        return 100; 
      if (cType == CType.FNC_1)
        return (findCType(paramCharSequence, paramInt1 + 3) == CType.TWO_DIGITS) ? 99 : 100; 
      paramInt1 += 4;
      while (true) {
        cType = findCType(paramCharSequence, paramInt1);
        if (cType == CType.TWO_DIGITS) {
          paramInt1 += 2;
          continue;
        } 
        return (cType == CType.ONE_DIGIT) ? 100 : 99;
      } 
    } 
    CType cType1 = cType2;
    if (cType2 == CType.FNC_1)
      cType1 = findCType(paramCharSequence, paramInt1 + 1); 
    return (cType1 == CType.TWO_DIGITS) ? 99 : 100;
  }
  
  private static boolean[] encodeFast(String paramString, int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual length : ()I
    //   4: istore #9
    //   6: new java/util/ArrayList
    //   9: dup
    //   10: invokespecial <init> : ()V
    //   13: astore #11
    //   15: iconst_0
    //   16: istore #4
    //   18: iconst_0
    //   19: istore #6
    //   21: iconst_0
    //   22: istore_3
    //   23: iconst_1
    //   24: istore #5
    //   26: iload #4
    //   28: iload #9
    //   30: if_icmpge -> 364
    //   33: iload_1
    //   34: iconst_m1
    //   35: if_icmpne -> 49
    //   38: aload_0
    //   39: iload #4
    //   41: iload_3
    //   42: invokestatic chooseCode : (Ljava/lang/CharSequence;II)I
    //   45: istore_2
    //   46: goto -> 51
    //   49: iload_1
    //   50: istore_2
    //   51: bipush #100
    //   53: istore #8
    //   55: iload_2
    //   56: iload_3
    //   57: if_icmpne -> 267
    //   60: aload_0
    //   61: iload #4
    //   63: invokevirtual charAt : (I)C
    //   66: tableswitch default -> 96, 241 -> 181, 242 -> 171, 243 -> 161, 244 -> 138
    //   96: iload_3
    //   97: bipush #100
    //   99: if_icmpeq -> 241
    //   102: iload_3
    //   103: bipush #101
    //   105: if_icmpeq -> 201
    //   108: iload #4
    //   110: iconst_1
    //   111: iadd
    //   112: istore #7
    //   114: iload #7
    //   116: iload #9
    //   118: if_icmpeq -> 191
    //   121: aload_0
    //   122: iload #4
    //   124: iload #4
    //   126: iconst_2
    //   127: iadd
    //   128: invokevirtual substring : (II)Ljava/lang/String;
    //   131: invokestatic parseInt : (Ljava/lang/String;)I
    //   134: istore_2
    //   135: goto -> 255
    //   138: iload #4
    //   140: istore #7
    //   142: iload #8
    //   144: istore_2
    //   145: iload_3
    //   146: bipush #101
    //   148: if_icmpne -> 255
    //   151: bipush #101
    //   153: istore_2
    //   154: iload #4
    //   156: istore #7
    //   158: goto -> 255
    //   161: bipush #96
    //   163: istore_2
    //   164: iload #4
    //   166: istore #7
    //   168: goto -> 255
    //   171: bipush #97
    //   173: istore_2
    //   174: iload #4
    //   176: istore #7
    //   178: goto -> 255
    //   181: bipush #102
    //   183: istore_2
    //   184: iload #4
    //   186: istore #7
    //   188: goto -> 255
    //   191: new java/lang/IllegalArgumentException
    //   194: dup
    //   195: ldc 'Bad number of characters for digit only encoding.'
    //   197: invokespecial <init> : (Ljava/lang/String;)V
    //   200: athrow
    //   201: aload_0
    //   202: iload #4
    //   204: invokevirtual charAt : (I)C
    //   207: istore #10
    //   209: iload #10
    //   211: bipush #32
    //   213: isub
    //   214: istore #8
    //   216: iload #4
    //   218: istore #7
    //   220: iload #8
    //   222: istore_2
    //   223: iload #8
    //   225: ifge -> 255
    //   228: iload #10
    //   230: bipush #64
    //   232: iadd
    //   233: istore_2
    //   234: iload #4
    //   236: istore #7
    //   238: goto -> 255
    //   241: aload_0
    //   242: iload #4
    //   244: invokevirtual charAt : (I)C
    //   247: bipush #32
    //   249: isub
    //   250: istore_2
    //   251: iload #4
    //   253: istore #7
    //   255: iload #7
    //   257: iconst_1
    //   258: iadd
    //   259: istore #8
    //   261: iload_3
    //   262: istore #7
    //   264: goto -> 312
    //   267: iload_3
    //   268: ifne -> 301
    //   271: iload_2
    //   272: bipush #100
    //   274: if_icmpeq -> 295
    //   277: iload_2
    //   278: bipush #101
    //   280: if_icmpeq -> 289
    //   283: bipush #105
    //   285: istore_3
    //   286: goto -> 298
    //   289: bipush #103
    //   291: istore_3
    //   292: goto -> 298
    //   295: bipush #104
    //   297: istore_3
    //   298: goto -> 303
    //   301: iload_2
    //   302: istore_3
    //   303: iload_2
    //   304: istore #7
    //   306: iload_3
    //   307: istore_2
    //   308: iload #4
    //   310: istore #8
    //   312: aload #11
    //   314: getstatic com/google/zxing/oned/Code128Reader.CODE_PATTERNS : [[I
    //   317: iload_2
    //   318: aaload
    //   319: invokeinterface add : (Ljava/lang/Object;)Z
    //   324: pop
    //   325: iload #6
    //   327: iload_2
    //   328: iload #5
    //   330: imul
    //   331: iadd
    //   332: istore_2
    //   333: iload #8
    //   335: istore #4
    //   337: iload_2
    //   338: istore #6
    //   340: iload #7
    //   342: istore_3
    //   343: iload #8
    //   345: ifeq -> 26
    //   348: iinc #5, 1
    //   351: iload #8
    //   353: istore #4
    //   355: iload_2
    //   356: istore #6
    //   358: iload #7
    //   360: istore_3
    //   361: goto -> 26
    //   364: aload #11
    //   366: iload #6
    //   368: invokestatic produceResult : (Ljava/util/Collection;I)[Z
    //   371: areturn
  }
  
  private static CType findCType(CharSequence paramCharSequence, int paramInt) {
    int i = paramCharSequence.length();
    if (paramInt >= i)
      return CType.UNCODABLE; 
    char c = paramCharSequence.charAt(paramInt);
    if (c == 'ñ')
      return CType.FNC_1; 
    if (c < '0' || c > '9')
      return CType.UNCODABLE; 
    if (++paramInt >= i)
      return CType.ONE_DIGIT; 
    paramInt = paramCharSequence.charAt(paramInt);
    return (paramInt < 48 || paramInt > 57) ? CType.ONE_DIGIT : CType.TWO_DIGITS;
  }
  
  static boolean[] produceResult(Collection<int[]> paramCollection, int paramInt) {
    paramInt %= 103;
    if (paramInt >= 0) {
      paramCollection.add(Code128Reader.CODE_PATTERNS[paramInt]);
      paramCollection.add(Code128Reader.CODE_PATTERNS[106]);
      Iterator<int> iterator2 = paramCollection.iterator();
      boolean bool = false;
      paramInt = 0;
      label19: while (iterator2.hasNext()) {
        int[] arrayOfInt = (int[])iterator2.next();
        int j = arrayOfInt.length;
        byte b = 0;
        int i = paramInt;
        while (true) {
          paramInt = i;
          if (b < j) {
            i += arrayOfInt[b];
            b++;
            continue;
          } 
          continue label19;
        } 
      } 
      boolean[] arrayOfBoolean = new boolean[paramInt];
      Iterator<int> iterator1 = paramCollection.iterator();
      for (paramInt = bool; iterator1.hasNext(); paramInt += appendPattern(arrayOfBoolean, paramInt, (int[])iterator1.next(), true));
      return arrayOfBoolean;
    } 
    throw new IllegalArgumentException("Unable to compute a valid input checksum");
  }
  
  public boolean[] encode(String paramString) {
    return encode(paramString, (Map<EncodeHintType, ?>)null);
  }
  
  public boolean[] encode(String paramString, Map<EncodeHintType, ?> paramMap) {
    boolean[] arrayOfBoolean;
    int i = check(paramString, paramMap);
    if (paramMap != null && paramMap.containsKey(EncodeHintType.CODE128_COMPACT) && Boolean.parseBoolean(paramMap.get(EncodeHintType.CODE128_COMPACT).toString())) {
      arrayOfBoolean = (new MinimalEncoder()).encode(paramString);
    } else {
      arrayOfBoolean = encodeFast((String)arrayOfBoolean, i);
    } 
    return arrayOfBoolean;
  }
  
  protected Collection<BarcodeFormat> getSupportedWriteFormats() {
    return Collections.singleton(BarcodeFormat.CODE_128);
  }
  
  private enum CType {
    FNC_1, ONE_DIGIT, TWO_DIGITS, UNCODABLE;
    
    private static final CType[] $VALUES;
    
    static {
      CType cType2 = new CType("UNCODABLE", 0);
      UNCODABLE = cType2;
      CType cType1 = new CType("ONE_DIGIT", 1);
      ONE_DIGIT = cType1;
      CType cType4 = new CType("TWO_DIGITS", 2);
      TWO_DIGITS = cType4;
      CType cType3 = new CType("FNC_1", 3);
      FNC_1 = cType3;
      $VALUES = new CType[] { cType2, cType1, cType4, cType3 };
    }
  }
  
  private static final class MinimalEncoder {
    static final boolean $assertionsDisabled = false;
    
    static final String A = " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_\000\001\002\003\004\005\006\007\b\t\n\013\f\r\016\017\020\021\022\023\024\025\026\027\030\031\032\033\034\035\036\037ÿ";
    
    static final String B = " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~ÿ";
    
    private static final int CODE_SHIFT = 98;
    
    private int[][] memoizedCost;
    
    private Latch[][] minPath;
    
    private MinimalEncoder() {}
    
    private static void addPattern(Collection<int[]> param1Collection, int param1Int1, int[] param1ArrayOfint1, int[] param1ArrayOfint2, int param1Int2) {
      param1Collection.add(Code128Reader.CODE_PATTERNS[param1Int1]);
      if (param1Int2 != 0)
        param1ArrayOfint2[0] = param1ArrayOfint2[0] + 1; 
      param1ArrayOfint1[0] = param1ArrayOfint1[0] + param1Int1 * param1ArrayOfint2[0];
    }
    
    private boolean canEncode(CharSequence param1CharSequence, Charset param1Charset, int param1Int) {
      char c = param1CharSequence.charAt(param1Int);
      int i = Code128Writer.null.$SwitchMap$com$google$zxing$oned$Code128Writer$MinimalEncoder$Charset[param1Charset.ordinal()];
      boolean bool2 = false;
      null = false;
      boolean bool1 = false;
      if (i != 1) {
        if (i != 2) {
          if (i != 3)
            return false; 
          if (c != 'ñ') {
            param1Int++;
            null = bool1;
            if (param1Int < param1CharSequence.length()) {
              null = bool1;
              if (isDigit(c)) {
                null = bool1;
                if (isDigit(param1CharSequence.charAt(param1Int)))
                  return true; 
              } 
            } 
            return null;
          } 
        } else {
          if (c != 'ñ' && c != 'ò' && c != 'ó' && c != 'ô') {
            null = bool2;
            if (" !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~ÿ".indexOf(c) >= 0)
              null = true; 
            return null;
          } 
          null = true;
        } 
      } else {
        if (c == 'ñ' || c == 'ò' || c == 'ó' || c == 'ô' || " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_\000\001\002\003\004\005\006\007\b\t\n\013\f\r\016\017\020\021\022\023\024\025\026\027\030\031\032\033\034\035\036\037ÿ".indexOf(c) >= 0)
          null = true; 
        return null;
      } 
      return true;
    }
    
    private int encode(CharSequence param1CharSequence, Charset param1Charset, int param1Int) {
      int k;
      int i = this.memoizedCost[param1Charset.ordinal()][param1Int];
      if (i > 0)
        return i; 
      Latch latch1 = Latch.NONE;
      int m = param1Int + 1;
      i = param1CharSequence.length();
      byte b = 0;
      boolean bool = true;
      if (m >= i) {
        k = 1;
      } else {
        k = 0;
      } 
      Charset[] arrayOfCharset = new Charset[2];
      arrayOfCharset[0] = Charset.A;
      arrayOfCharset[1] = Charset.B;
      for (i = Integer.MAX_VALUE; b <= 1; i = n) {
        Latch latch = latch1;
        int n = i;
        if (canEncode(param1CharSequence, arrayOfCharset[b], param1Int)) {
          latch = Latch.NONE;
          Charset charset = arrayOfCharset[b];
          if (param1Charset != charset) {
            latch = Latch.valueOf(charset.toString());
            i1 = 2;
          } else {
            i1 = 1;
          } 
          n = i1;
          if (!k)
            n = i1 + encode(param1CharSequence, arrayOfCharset[b], m); 
          int i1 = i;
          if (n < i) {
            latch1 = latch;
            i1 = n;
          } 
          latch = latch1;
          n = i1;
          if (param1Charset == arrayOfCharset[(b + 1) % 2]) {
            Latch latch3 = Latch.SHIFT;
            if (!k) {
              i = encode(param1CharSequence, param1Charset, m) + 2;
            } else {
              i = 2;
            } 
            latch = latch1;
            n = i1;
            if (i < i1) {
              latch = latch3;
              n = i;
            } 
          } 
        } 
        b++;
        latch1 = latch;
      } 
      Latch latch2 = latch1;
      int j = i;
      if (canEncode(param1CharSequence, Charset.C, param1Int)) {
        Latch latch = Latch.NONE;
        if (param1Charset != Charset.C) {
          latch = Latch.C;
          j = 2;
        } else {
          j = 1;
        } 
        if (param1CharSequence.charAt(param1Int) == 'ñ') {
          n = bool;
        } else {
          n = 2;
        } 
        k = n + param1Int;
        int n = j;
        if (k < param1CharSequence.length())
          n = j + encode(param1CharSequence, Charset.C, k); 
        latch2 = latch1;
        j = i;
        if (n < i) {
          j = n;
          latch2 = latch;
        } 
      } 
      if (j != Integer.MAX_VALUE) {
        this.memoizedCost[param1Charset.ordinal()][param1Int] = j;
        this.minPath[param1Charset.ordinal()][param1Int] = latch2;
        return j;
      } 
      throw new IllegalArgumentException("Bad character in input: ASCII value=" + param1CharSequence.charAt(param1Int));
    }
    
    private boolean[] encode(String param1String) {
      // Byte code:
      //   0: aload_1
      //   1: invokevirtual length : ()I
      //   4: istore_2
      //   5: aload_0
      //   6: iconst_4
      //   7: iload_2
      //   8: multianewarray[[I 2
      //   12: putfield memoizedCost : [[I
      //   15: aload_0
      //   16: iconst_4
      //   17: aload_1
      //   18: invokevirtual length : ()I
      //   21: multianewarray[[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch; 2
      //   25: putfield minPath : [[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
      //   28: aload_0
      //   29: aload_1
      //   30: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.NONE : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   33: iconst_0
      //   34: invokespecial encode : (Ljava/lang/CharSequence;Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;I)I
      //   37: pop
      //   38: new java/util/ArrayList
      //   41: dup
      //   42: invokespecial <init> : ()V
      //   45: astore #7
      //   47: iconst_1
      //   48: newarray int
      //   50: astore #8
      //   52: aload #8
      //   54: iconst_0
      //   55: iconst_0
      //   56: iastore
      //   57: iconst_1
      //   58: newarray int
      //   60: astore #9
      //   62: aload #9
      //   64: iconst_0
      //   65: iconst_1
      //   66: iastore
      //   67: aload_1
      //   68: invokevirtual length : ()I
      //   71: istore #5
      //   73: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.NONE : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   76: astore #6
      //   78: iconst_0
      //   79: istore_3
      //   80: iload_3
      //   81: iload #5
      //   83: if_icmpge -> 492
      //   86: aload_0
      //   87: getfield minPath : [[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
      //   90: aload #6
      //   92: invokevirtual ordinal : ()I
      //   95: aaload
      //   96: iload_3
      //   97: aaload
      //   98: astore #10
      //   100: getstatic com/google/zxing/oned/Code128Writer$1.$SwitchMap$com$google$zxing$oned$Code128Writer$MinimalEncoder$Latch : [I
      //   103: aload #10
      //   105: invokevirtual ordinal : ()I
      //   108: iaload
      //   109: istore_2
      //   110: bipush #100
      //   112: istore #4
      //   114: iload_2
      //   115: iconst_1
      //   116: if_icmpeq -> 216
      //   119: iload_2
      //   120: iconst_2
      //   121: if_icmpeq -> 184
      //   124: iload_2
      //   125: iconst_3
      //   126: if_icmpeq -> 152
      //   129: iload_2
      //   130: iconst_4
      //   131: if_icmpeq -> 137
      //   134: goto -> 245
      //   137: aload #7
      //   139: bipush #98
      //   141: aload #8
      //   143: aload #9
      //   145: iload_3
      //   146: invokestatic addPattern : (Ljava/util/Collection;I[I[II)V
      //   149: goto -> 245
      //   152: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.C : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   155: astore #6
      //   157: iload_3
      //   158: ifne -> 167
      //   161: bipush #105
      //   163: istore_2
      //   164: goto -> 170
      //   167: bipush #99
      //   169: istore_2
      //   170: aload #7
      //   172: iload_2
      //   173: aload #8
      //   175: aload #9
      //   177: iload_3
      //   178: invokestatic addPattern : (Ljava/util/Collection;I[I[II)V
      //   181: goto -> 245
      //   184: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.B : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   187: astore #6
      //   189: iload_3
      //   190: ifne -> 199
      //   193: bipush #104
      //   195: istore_2
      //   196: goto -> 202
      //   199: bipush #100
      //   201: istore_2
      //   202: aload #7
      //   204: iload_2
      //   205: aload #8
      //   207: aload #9
      //   209: iload_3
      //   210: invokestatic addPattern : (Ljava/util/Collection;I[I[II)V
      //   213: goto -> 245
      //   216: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.A : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   219: astore #6
      //   221: iload_3
      //   222: ifne -> 231
      //   225: bipush #103
      //   227: istore_2
      //   228: goto -> 234
      //   231: bipush #101
      //   233: istore_2
      //   234: aload #7
      //   236: iload_2
      //   237: aload #8
      //   239: aload #9
      //   241: iload_3
      //   242: invokestatic addPattern : (Ljava/util/Collection;I[I[II)V
      //   245: aload #6
      //   247: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.C : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   250: if_acmpne -> 315
      //   253: aload_1
      //   254: iload_3
      //   255: invokevirtual charAt : (I)C
      //   258: sipush #241
      //   261: if_icmpne -> 279
      //   264: aload #7
      //   266: bipush #102
      //   268: aload #8
      //   270: aload #9
      //   272: iload_3
      //   273: invokestatic addPattern : (Ljava/util/Collection;I[I[II)V
      //   276: goto -> 486
      //   279: aload #7
      //   281: aload_1
      //   282: iload_3
      //   283: iload_3
      //   284: iconst_2
      //   285: iadd
      //   286: invokevirtual substring : (II)Ljava/lang/String;
      //   289: invokestatic parseInt : (Ljava/lang/String;)I
      //   292: aload #8
      //   294: aload #9
      //   296: iload_3
      //   297: invokestatic addPattern : (Ljava/util/Collection;I[I[II)V
      //   300: iload_3
      //   301: iconst_1
      //   302: iadd
      //   303: istore_2
      //   304: iload_2
      //   305: iload #5
      //   307: if_icmpge -> 486
      //   310: iload_2
      //   311: istore_3
      //   312: goto -> 486
      //   315: aload_1
      //   316: iload_3
      //   317: invokevirtual charAt : (I)C
      //   320: tableswitch default -> 352, 241 -> 420, 242 -> 414, 243 -> 408, 244 -> 364
      //   352: aload_1
      //   353: iload_3
      //   354: invokevirtual charAt : (I)C
      //   357: bipush #32
      //   359: isub
      //   360: istore_2
      //   361: goto -> 423
      //   364: aload #6
      //   366: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.A : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   369: if_acmpne -> 380
      //   372: aload #10
      //   374: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Latch.SHIFT : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
      //   377: if_acmpne -> 402
      //   380: iload #4
      //   382: istore_2
      //   383: aload #6
      //   385: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.B : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   388: if_acmpne -> 423
      //   391: iload #4
      //   393: istore_2
      //   394: aload #10
      //   396: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Latch.SHIFT : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
      //   399: if_acmpne -> 423
      //   402: bipush #101
      //   404: istore_2
      //   405: goto -> 423
      //   408: bipush #96
      //   410: istore_2
      //   411: goto -> 423
      //   414: bipush #97
      //   416: istore_2
      //   417: goto -> 423
      //   420: bipush #102
      //   422: istore_2
      //   423: aload #6
      //   425: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.A : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   428: if_acmpne -> 439
      //   431: aload #10
      //   433: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Latch.SHIFT : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
      //   436: if_acmpne -> 461
      //   439: iload_2
      //   440: istore #4
      //   442: aload #6
      //   444: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Charset.B : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
      //   447: if_acmpne -> 474
      //   450: iload_2
      //   451: istore #4
      //   453: aload #10
      //   455: getstatic com/google/zxing/oned/Code128Writer$MinimalEncoder$Latch.SHIFT : Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
      //   458: if_acmpne -> 474
      //   461: iload_2
      //   462: istore #4
      //   464: iload_2
      //   465: ifge -> 474
      //   468: iload_2
      //   469: bipush #96
      //   471: iadd
      //   472: istore #4
      //   474: aload #7
      //   476: iload #4
      //   478: aload #8
      //   480: aload #9
      //   482: iload_3
      //   483: invokestatic addPattern : (Ljava/util/Collection;I[I[II)V
      //   486: iinc #3, 1
      //   489: goto -> 80
      //   492: aconst_null
      //   493: checkcast [[I
      //   496: astore_1
      //   497: aload_0
      //   498: aconst_null
      //   499: putfield memoizedCost : [[I
      //   502: aconst_null
      //   503: checkcast [[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
      //   506: astore_1
      //   507: aload_0
      //   508: aconst_null
      //   509: putfield minPath : [[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
      //   512: aload #7
      //   514: aload #8
      //   516: iconst_0
      //   517: iaload
      //   518: invokestatic produceResult : (Ljava/util/Collection;I)[Z
      //   521: areturn
    }
    
    private static boolean isDigit(char param1Char) {
      boolean bool;
      if (param1Char >= '0' && param1Char <= '9') {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    private enum Charset {
      A, B, C, NONE;
      
      private static final Charset[] $VALUES;
      
      static {
        Charset charset2 = new Charset("A", 0);
        A = charset2;
        Charset charset3 = new Charset("B", 1);
        B = charset3;
        Charset charset1 = new Charset("C", 2);
        C = charset1;
        Charset charset4 = new Charset("NONE", 3);
        NONE = charset4;
        $VALUES = new Charset[] { charset2, charset3, charset1, charset4 };
      }
    }
    
    private enum Latch {
      A, B, C, NONE, SHIFT;
      
      private static final Latch[] $VALUES;
      
      static {
        Latch latch5 = new Latch("A", 0);
        A = latch5;
        Latch latch1 = new Latch("B", 1);
        B = latch1;
        Latch latch3 = new Latch("C", 2);
        C = latch3;
        Latch latch2 = new Latch("SHIFT", 3);
        SHIFT = latch2;
        Latch latch4 = new Latch("NONE", 4);
        NONE = latch4;
        $VALUES = new Latch[] { latch5, latch1, latch3, latch2, latch4 };
      }
    }
  }
  
  private enum Charset {
    A, B, C, NONE;
    
    private static final Charset[] $VALUES;
    
    static {
      Charset charset2 = new Charset("A", 0);
      A = charset2;
      Charset charset3 = new Charset("B", 1);
      B = charset3;
      Charset charset1 = new Charset("C", 2);
      C = charset1;
      Charset charset4 = new Charset("NONE", 3);
      NONE = charset4;
      $VALUES = new Charset[] { charset2, charset3, charset1, charset4 };
    }
  }
  
  private enum Latch {
    A, B, C, NONE, SHIFT;
    
    private static final Latch[] $VALUES;
    
    static {
      Latch latch5 = new Latch("A", 0);
      A = latch5;
      Latch latch1 = new Latch("B", 1);
      B = latch1;
      Latch latch3 = new Latch("C", 2);
      C = latch3;
      Latch latch2 = new Latch("SHIFT", 3);
      SHIFT = latch2;
      Latch latch4 = new Latch("NONE", 4);
      NONE = latch4;
      $VALUES = new Latch[] { latch5, latch1, latch3, latch2, latch4 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\Code128Writer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */