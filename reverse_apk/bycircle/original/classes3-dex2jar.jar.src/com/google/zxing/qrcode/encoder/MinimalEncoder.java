package com.google.zxing.qrcode.encoder;

import com.google.zxing.WriterException;
import com.google.zxing.common.BitArray;
import com.google.zxing.common.ECIEncoderSet;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;
import com.google.zxing.qrcode.decoder.Mode;
import com.google.zxing.qrcode.decoder.Version;
import java.nio.charset.Charset;
import java.util.Iterator;
import java.util.List;

final class MinimalEncoder {
  private final ErrorCorrectionLevel ecLevel;
  
  private final ECIEncoderSet encoders;
  
  private final boolean isGS1;
  
  private final String stringToEncode;
  
  MinimalEncoder(String paramString, Charset paramCharset, boolean paramBoolean, ErrorCorrectionLevel paramErrorCorrectionLevel) {
    this.stringToEncode = paramString;
    this.isGS1 = paramBoolean;
    this.encoders = new ECIEncoderSet(paramString, paramCharset, -1);
    this.ecLevel = paramErrorCorrectionLevel;
  }
  
  static ResultList encode(String paramString, Version paramVersion, Charset paramCharset, boolean paramBoolean, ErrorCorrectionLevel paramErrorCorrectionLevel) throws WriterException {
    return (new MinimalEncoder(paramString, paramCharset, paramBoolean, paramErrorCorrectionLevel)).encode(paramVersion);
  }
  
  static int getCompactedOrdinal(Mode paramMode) {
    if (paramMode == null)
      return 0; 
    int i = null.$SwitchMap$com$google$zxing$qrcode$decoder$Mode[paramMode.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i == 4)
            return 3; 
          throw new IllegalStateException("Illegal mode " + paramMode);
        } 
        return 2;
      } 
      return 1;
    } 
    return 0;
  }
  
  static Version getVersion(VersionSize paramVersionSize) {
    int i = null.$SwitchMap$com$google$zxing$qrcode$encoder$MinimalEncoder$VersionSize[paramVersionSize.ordinal()];
    return (i != 1) ? ((i != 2) ? Version.getVersionForNumber(40) : Version.getVersionForNumber(26)) : Version.getVersionForNumber(9);
  }
  
  static VersionSize getVersionSize(Version paramVersion) {
    VersionSize versionSize;
    if (paramVersion.getVersionNumber() <= 9) {
      versionSize = VersionSize.SMALL;
    } else if (versionSize.getVersionNumber() <= 26) {
      versionSize = VersionSize.MEDIUM;
    } else {
      versionSize = VersionSize.LARGE;
    } 
    return versionSize;
  }
  
  static boolean isAlphanumeric(char paramChar) {
    boolean bool;
    if (Encoder.getAlphanumericCode(paramChar) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static boolean isDoubleByteKanji(char paramChar) {
    return Encoder.isOnlyDoubleByteKanji(String.valueOf(paramChar));
  }
  
  static boolean isNumeric(char paramChar) {
    boolean bool;
    if (paramChar >= '0' && paramChar <= '9') {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void addEdge(Edge[][][] paramArrayOfEdge, int paramInt, Edge paramEdge) {
    Edge[] arrayOfEdge = paramArrayOfEdge[paramInt + paramEdge.characterLength][paramEdge.charsetEncoderIndex];
    paramInt = getCompactedOrdinal(paramEdge.mode);
    Edge edge = arrayOfEdge[paramInt];
    if (edge == null || edge.cachedTotalSize > paramEdge.cachedTotalSize)
      arrayOfEdge[paramInt] = paramEdge; 
  }
  
  void addEdges(Version paramVersion, Edge[][][] paramArrayOfEdge, int paramInt, Edge paramEdge) {
    int j = this.encoders.length();
    int i = this.encoders.getPriorityEncoderIndex();
    if (i >= 0 && this.encoders.canEncode(this.stringToEncode.charAt(paramInt), i)) {
      j = i + 1;
    } else {
      i = 0;
    } 
    while (i < j) {
      if (this.encoders.canEncode(this.stringToEncode.charAt(paramInt), i))
        addEdge(paramArrayOfEdge, paramInt, new Edge(Mode.BYTE, paramInt, i, 1, paramEdge, paramVersion)); 
      i++;
    } 
    if (canEncode(Mode.KANJI, this.stringToEncode.charAt(paramInt)))
      addEdge(paramArrayOfEdge, paramInt, new Edge(Mode.KANJI, paramInt, 0, 1, paramEdge, paramVersion)); 
    j = this.stringToEncode.length();
    if (canEncode(Mode.ALPHANUMERIC, this.stringToEncode.charAt(paramInt))) {
      Mode mode = Mode.ALPHANUMERIC;
      i = paramInt + 1;
      if (i >= j || !canEncode(Mode.ALPHANUMERIC, this.stringToEncode.charAt(i))) {
        i = 1;
      } else {
        i = 2;
      } 
      addEdge(paramArrayOfEdge, paramInt, new Edge(mode, paramInt, 0, i, paramEdge, paramVersion));
    } 
    if (canEncode(Mode.NUMERIC, this.stringToEncode.charAt(paramInt))) {
      Mode mode = Mode.NUMERIC;
      i = paramInt + 1;
      if (i >= j || !canEncode(Mode.NUMERIC, this.stringToEncode.charAt(i))) {
        i = 1;
      } else {
        i = paramInt + 2;
        if (i >= j || !canEncode(Mode.NUMERIC, this.stringToEncode.charAt(i))) {
          i = 2;
        } else {
          i = 3;
        } 
      } 
      addEdge(paramArrayOfEdge, paramInt, new Edge(mode, paramInt, 0, i, paramEdge, paramVersion));
    } 
  }
  
  boolean canEncode(Mode paramMode, char paramChar) {
    int i = null.$SwitchMap$com$google$zxing$qrcode$decoder$Mode[paramMode.ordinal()];
    return (i != 1) ? ((i != 2) ? ((i != 3) ? (!(i != 4)) : isNumeric(paramChar)) : isAlphanumeric(paramChar)) : isDoubleByteKanji(paramChar);
  }
  
  ResultList encode(Version paramVersion) throws WriterException {
    Version[] arrayOfVersion;
    if (paramVersion == null) {
      arrayOfVersion = new Version[3];
      Version version = getVersion(VersionSize.SMALL);
      byte b = 0;
      arrayOfVersion[0] = version;
      arrayOfVersion[1] = getVersion(VersionSize.MEDIUM);
      arrayOfVersion[2] = getVersion(VersionSize.LARGE);
      ResultList[] arrayOfResultList = new ResultList[3];
      arrayOfResultList[0] = encodeSpecificVersion(arrayOfVersion[0]);
      arrayOfResultList[1] = encodeSpecificVersion(arrayOfVersion[1]);
      arrayOfResultList[2] = encodeSpecificVersion(arrayOfVersion[2]);
      int i = Integer.MAX_VALUE;
      byte b1;
      for (b1 = -1; b < 3; b1 = b2) {
        int k = arrayOfResultList[b].getSize();
        int j = i;
        byte b2 = b1;
        if (Encoder.willFit(k, arrayOfVersion[b], this.ecLevel)) {
          j = i;
          b2 = b1;
          if (k < i) {
            b2 = b;
            j = k;
          } 
        } 
        b++;
        i = j;
      } 
      if (b1 >= 0)
        return arrayOfResultList[b1]; 
      throw new WriterException("Data too big for any version");
    } 
    ResultList resultList = encodeSpecificVersion((Version)arrayOfVersion);
    if (Encoder.willFit(resultList.getSize(), getVersion(getVersionSize(resultList.getVersion())), this.ecLevel))
      return resultList; 
    throw new WriterException("Data too big for version" + arrayOfVersion);
  }
  
  ResultList encodeSpecificVersion(Version paramVersion) throws WriterException {
    int m = this.stringToEncode.length();
    int i = this.encoders.length();
    byte b = 1;
    Edge[][][] arrayOfEdge = new Edge[m + 1][i][4];
    addEdges(paramVersion, arrayOfEdge, 0, null);
    while (b <= m) {
      for (i = 0; i < this.encoders.length(); i++) {
        for (byte b2 = 0; b2 < 4; b2++) {
          Edge edge = arrayOfEdge[b][i][b2];
          if (edge != null && b < m)
            addEdges(paramVersion, arrayOfEdge, b, edge); 
        } 
      } 
      b++;
    } 
    byte b1 = -1;
    b = 0;
    int j = Integer.MAX_VALUE;
    int k = -1;
    while (b < this.encoders.length()) {
      i = 0;
      while (i < 4) {
        Edge edge = arrayOfEdge[m][b][i];
        byte b2 = b1;
        int i1 = k;
        int n = j;
        if (edge != null) {
          b2 = b1;
          i1 = k;
          n = j;
          if (edge.cachedTotalSize < j) {
            n = edge.cachedTotalSize;
            b2 = b;
            i1 = i;
          } 
        } 
        i++;
        b1 = b2;
        k = i1;
        j = n;
      } 
      b++;
    } 
    if (b1 >= 0)
      return new ResultList(this, paramVersion, arrayOfEdge[m][b1][k]); 
    throw new WriterException("Internal error: failed to encode \"" + this.stringToEncode + "\"");
  }
  
  private final class Edge {
    private final int cachedTotalSize;
    
    private final int characterLength;
    
    private final int charsetEncoderIndex;
    
    private final int fromPosition;
    
    private final Mode mode;
    
    private final Edge previous;
    
    final MinimalEncoder this$0;
    
    private Edge(MinimalEncoder this$0, Mode param1Mode, int param1Int1, int param1Int2, int param1Int3, Edge param1Edge, Version param1Version) {
      // Byte code:
      //   0: aload_0
      //   1: aload_1
      //   2: putfield this$0 : Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
      //   5: aload_0
      //   6: invokespecial <init> : ()V
      //   9: aload_0
      //   10: aload_2
      //   11: putfield mode : Lcom/google/zxing/qrcode/decoder/Mode;
      //   14: aload_0
      //   15: iload_3
      //   16: putfield fromPosition : I
      //   19: aload_2
      //   20: getstatic com/google/zxing/qrcode/decoder/Mode.BYTE : Lcom/google/zxing/qrcode/decoder/Mode;
      //   23: if_acmpeq -> 44
      //   26: aload #6
      //   28: ifnonnull -> 34
      //   31: goto -> 44
      //   34: aload #6
      //   36: getfield charsetEncoderIndex : I
      //   39: istore #8
      //   41: goto -> 48
      //   44: iload #4
      //   46: istore #8
      //   48: aload_0
      //   49: iload #8
      //   51: putfield charsetEncoderIndex : I
      //   54: aload_0
      //   55: iload #5
      //   57: putfield characterLength : I
      //   60: aload_0
      //   61: aload #6
      //   63: putfield previous : Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
      //   66: iconst_0
      //   67: istore #11
      //   69: aload #6
      //   71: ifnull -> 84
      //   74: aload #6
      //   76: getfield cachedTotalSize : I
      //   79: istore #9
      //   81: goto -> 87
      //   84: iconst_0
      //   85: istore #9
      //   87: aload_2
      //   88: getstatic com/google/zxing/qrcode/decoder/Mode.BYTE : Lcom/google/zxing/qrcode/decoder/Mode;
      //   91: if_acmpne -> 104
      //   94: aload #6
      //   96: ifnonnull -> 104
      //   99: iload #8
      //   101: ifne -> 127
      //   104: iload #11
      //   106: istore #10
      //   108: aload #6
      //   110: ifnull -> 130
      //   113: iload #11
      //   115: istore #10
      //   117: iload #8
      //   119: aload #6
      //   121: getfield charsetEncoderIndex : I
      //   124: if_icmpeq -> 130
      //   127: iconst_1
      //   128: istore #10
      //   130: iconst_4
      //   131: istore #11
      //   133: aload #6
      //   135: ifnull -> 156
      //   138: aload_2
      //   139: aload #6
      //   141: getfield mode : Lcom/google/zxing/qrcode/decoder/Mode;
      //   144: if_acmpne -> 156
      //   147: iload #9
      //   149: istore #8
      //   151: iload #10
      //   153: ifeq -> 169
      //   156: iload #9
      //   158: aload_2
      //   159: aload #7
      //   161: invokevirtual getCharacterCountBits : (Lcom/google/zxing/qrcode/decoder/Version;)I
      //   164: iconst_4
      //   165: iadd
      //   166: iadd
      //   167: istore #8
      //   169: getstatic com/google/zxing/qrcode/encoder/MinimalEncoder$1.$SwitchMap$com$google$zxing$qrcode$decoder$Mode : [I
      //   172: aload_2
      //   173: invokevirtual ordinal : ()I
      //   176: iaload
      //   177: istore #9
      //   179: iload #9
      //   181: iconst_1
      //   182: if_icmpeq -> 314
      //   185: iload #9
      //   187: iconst_2
      //   188: if_icmpeq -> 291
      //   191: iload #9
      //   193: iconst_3
      //   194: if_icmpeq -> 256
      //   197: iload #9
      //   199: iconst_4
      //   200: if_icmpeq -> 209
      //   203: iload #8
      //   205: istore_3
      //   206: goto -> 320
      //   209: iload #8
      //   211: aload_1
      //   212: invokestatic access$600 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Lcom/google/zxing/common/ECIEncoderSet;
      //   215: aload_1
      //   216: invokestatic access$500 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Ljava/lang/String;
      //   219: iload_3
      //   220: iload #5
      //   222: iload_3
      //   223: iadd
      //   224: invokevirtual substring : (II)Ljava/lang/String;
      //   227: iload #4
      //   229: invokevirtual encode : (Ljava/lang/String;I)[B
      //   232: arraylength
      //   233: bipush #8
      //   235: imul
      //   236: iadd
      //   237: istore #4
      //   239: iload #4
      //   241: istore_3
      //   242: iload #10
      //   244: ifeq -> 320
      //   247: iload #4
      //   249: bipush #12
      //   251: iadd
      //   252: istore_3
      //   253: goto -> 320
      //   256: iload #5
      //   258: iconst_1
      //   259: if_icmpne -> 268
      //   262: iload #11
      //   264: istore_3
      //   265: goto -> 283
      //   268: iload #5
      //   270: iconst_2
      //   271: if_icmpne -> 280
      //   274: bipush #7
      //   276: istore_3
      //   277: goto -> 283
      //   280: bipush #10
      //   282: istore_3
      //   283: iload #8
      //   285: iload_3
      //   286: iadd
      //   287: istore_3
      //   288: goto -> 320
      //   291: iload #5
      //   293: iconst_1
      //   294: if_icmpne -> 303
      //   297: bipush #6
      //   299: istore_3
      //   300: goto -> 306
      //   303: bipush #11
      //   305: istore_3
      //   306: iload #8
      //   308: iload_3
      //   309: iadd
      //   310: istore_3
      //   311: goto -> 320
      //   314: iload #8
      //   316: bipush #13
      //   318: iadd
      //   319: istore_3
      //   320: aload_0
      //   321: iload_3
      //   322: putfield cachedTotalSize : I
      //   325: return
    }
  }
  
  final class ResultList {
    private final List<ResultNode> list;
    
    final MinimalEncoder this$0;
    
    private final Version version;
    
    ResultList(MinimalEncoder this$0, Version param1Version, MinimalEncoder.Edge param1Edge) {
      // Byte code:
      //   0: aload_0
      //   1: aload_1
      //   2: putfield this$0 : Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
      //   5: aload_0
      //   6: invokespecial <init> : ()V
      //   9: aload_0
      //   10: new java/util/ArrayList
      //   13: dup
      //   14: invokespecial <init> : ()V
      //   17: putfield list : Ljava/util/List;
      //   20: iconst_0
      //   21: istore #7
      //   23: iconst_0
      //   24: istore #6
      //   26: iconst_0
      //   27: istore #4
      //   29: iconst_1
      //   30: istore #5
      //   32: aload_3
      //   33: ifnull -> 221
      //   36: iload #6
      //   38: aload_3
      //   39: invokestatic access$000 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
      //   42: iadd
      //   43: istore #8
      //   45: aload_3
      //   46: invokestatic access$700 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
      //   49: astore #9
      //   51: aload_3
      //   52: invokestatic access$200 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
      //   55: getstatic com/google/zxing/qrcode/decoder/Mode.BYTE : Lcom/google/zxing/qrcode/decoder/Mode;
      //   58: if_acmpne -> 73
      //   61: aload #9
      //   63: ifnonnull -> 73
      //   66: aload_3
      //   67: invokestatic access$100 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
      //   70: ifne -> 90
      //   73: aload #9
      //   75: ifnull -> 96
      //   78: aload_3
      //   79: invokestatic access$100 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
      //   82: aload #9
      //   84: invokestatic access$100 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
      //   87: if_icmpeq -> 96
      //   90: iconst_1
      //   91: istore #6
      //   93: goto -> 99
      //   96: iconst_0
      //   97: istore #6
      //   99: iload #4
      //   101: istore #5
      //   103: iload #6
      //   105: ifeq -> 111
      //   108: iconst_1
      //   109: istore #5
      //   111: aload #9
      //   113: ifnull -> 137
      //   116: aload #9
      //   118: invokestatic access$200 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
      //   121: aload_3
      //   122: invokestatic access$200 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
      //   125: if_acmpne -> 137
      //   128: iload #8
      //   130: istore #4
      //   132: iload #6
      //   134: ifeq -> 172
      //   137: aload_0
      //   138: getfield list : Ljava/util/List;
      //   141: iconst_0
      //   142: new com/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode
      //   145: dup
      //   146: aload_0
      //   147: aload_3
      //   148: invokestatic access$200 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
      //   151: aload_3
      //   152: invokestatic access$800 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
      //   155: aload_3
      //   156: invokestatic access$100 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
      //   159: iload #8
      //   161: invokespecial <init> : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;Lcom/google/zxing/qrcode/decoder/Mode;III)V
      //   164: invokeinterface add : (ILjava/lang/Object;)V
      //   169: iconst_0
      //   170: istore #4
      //   172: iload #6
      //   174: ifeq -> 207
      //   177: aload_0
      //   178: getfield list : Ljava/util/List;
      //   181: iconst_0
      //   182: new com/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode
      //   185: dup
      //   186: aload_0
      //   187: getstatic com/google/zxing/qrcode/decoder/Mode.ECI : Lcom/google/zxing/qrcode/decoder/Mode;
      //   190: aload_3
      //   191: invokestatic access$800 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
      //   194: aload_3
      //   195: invokestatic access$100 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
      //   198: iconst_0
      //   199: invokespecial <init> : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;Lcom/google/zxing/qrcode/decoder/Mode;III)V
      //   202: invokeinterface add : (ILjava/lang/Object;)V
      //   207: aload #9
      //   209: astore_3
      //   210: iload #4
      //   212: istore #6
      //   214: iload #5
      //   216: istore #4
      //   218: goto -> 29
      //   221: aload_1
      //   222: invokestatic access$900 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Z
      //   225: ifeq -> 348
      //   228: aload_0
      //   229: getfield list : Ljava/util/List;
      //   232: iconst_0
      //   233: invokeinterface get : (I)Ljava/lang/Object;
      //   238: checkcast com/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode
      //   241: astore_3
      //   242: aload_3
      //   243: ifnull -> 285
      //   246: aload_3
      //   247: invokestatic access$1000 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;)Lcom/google/zxing/qrcode/decoder/Mode;
      //   250: getstatic com/google/zxing/qrcode/decoder/Mode.ECI : Lcom/google/zxing/qrcode/decoder/Mode;
      //   253: if_acmpeq -> 285
      //   256: iload #4
      //   258: ifeq -> 285
      //   261: aload_0
      //   262: getfield list : Ljava/util/List;
      //   265: iconst_0
      //   266: new com/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode
      //   269: dup
      //   270: aload_0
      //   271: getstatic com/google/zxing/qrcode/decoder/Mode.ECI : Lcom/google/zxing/qrcode/decoder/Mode;
      //   274: iconst_0
      //   275: iconst_0
      //   276: iconst_0
      //   277: invokespecial <init> : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;Lcom/google/zxing/qrcode/decoder/Mode;III)V
      //   280: invokeinterface add : (ILjava/lang/Object;)V
      //   285: aload_0
      //   286: getfield list : Ljava/util/List;
      //   289: iconst_0
      //   290: invokeinterface get : (I)Ljava/lang/Object;
      //   295: checkcast com/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode
      //   298: astore #9
      //   300: aload_0
      //   301: getfield list : Ljava/util/List;
      //   304: astore_3
      //   305: aload #9
      //   307: invokestatic access$1000 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;)Lcom/google/zxing/qrcode/decoder/Mode;
      //   310: getstatic com/google/zxing/qrcode/decoder/Mode.ECI : Lcom/google/zxing/qrcode/decoder/Mode;
      //   313: if_acmpeq -> 323
      //   316: iload #7
      //   318: istore #4
      //   320: goto -> 326
      //   323: iconst_1
      //   324: istore #4
      //   326: aload_3
      //   327: iload #4
      //   329: new com/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode
      //   332: dup
      //   333: aload_0
      //   334: getstatic com/google/zxing/qrcode/decoder/Mode.FNC1_FIRST_POSITION : Lcom/google/zxing/qrcode/decoder/Mode;
      //   337: iconst_0
      //   338: iconst_0
      //   339: iconst_0
      //   340: invokespecial <init> : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;Lcom/google/zxing/qrcode/decoder/Mode;III)V
      //   343: invokeinterface add : (ILjava/lang/Object;)V
      //   348: aload_2
      //   349: invokevirtual getVersionNumber : ()I
      //   352: istore #6
      //   354: getstatic com/google/zxing/qrcode/encoder/MinimalEncoder$1.$SwitchMap$com$google$zxing$qrcode$encoder$MinimalEncoder$VersionSize : [I
      //   357: aload_2
      //   358: invokestatic getVersionSize : (Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
      //   361: invokevirtual ordinal : ()I
      //   364: iaload
      //   365: istore #4
      //   367: iload #4
      //   369: iconst_1
      //   370: if_icmpeq -> 401
      //   373: iload #4
      //   375: iconst_2
      //   376: if_icmpeq -> 390
      //   379: bipush #27
      //   381: istore #4
      //   383: bipush #40
      //   385: istore #5
      //   387: goto -> 413
      //   390: bipush #10
      //   392: istore #4
      //   394: bipush #26
      //   396: istore #5
      //   398: goto -> 413
      //   401: bipush #9
      //   403: istore #7
      //   405: iload #5
      //   407: istore #4
      //   409: iload #7
      //   411: istore #5
      //   413: aload_0
      //   414: aload_2
      //   415: invokespecial getSize : (Lcom/google/zxing/qrcode/decoder/Version;)I
      //   418: istore #8
      //   420: iload #6
      //   422: istore #7
      //   424: iload #6
      //   426: iload #5
      //   428: if_icmpge -> 458
      //   431: iload #6
      //   433: istore #7
      //   435: iload #8
      //   437: iload #6
      //   439: invokestatic getVersionForNumber : (I)Lcom/google/zxing/qrcode/decoder/Version;
      //   442: aload_1
      //   443: invokestatic access$1100 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
      //   446: invokestatic willFit : (ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
      //   449: ifne -> 458
      //   452: iinc #6, 1
      //   455: goto -> 420
      //   458: iload #7
      //   460: iload #4
      //   462: if_icmple -> 490
      //   465: iload #8
      //   467: iload #7
      //   469: iconst_1
      //   470: isub
      //   471: invokestatic getVersionForNumber : (I)Lcom/google/zxing/qrcode/decoder/Version;
      //   474: aload_1
      //   475: invokestatic access$1100 : (Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
      //   478: invokestatic willFit : (ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
      //   481: ifeq -> 490
      //   484: iinc #7, -1
      //   487: goto -> 458
      //   490: aload_0
      //   491: iload #7
      //   493: invokestatic getVersionForNumber : (I)Lcom/google/zxing/qrcode/decoder/Version;
      //   496: putfield version : Lcom/google/zxing/qrcode/decoder/Version;
      //   499: return
    }
    
    private int getSize(Version param1Version) {
      Iterator<ResultNode> iterator = this.list.iterator();
      int i;
      for (i = 0; iterator.hasNext(); i += ((ResultNode)iterator.next()).getSize(param1Version));
      return i;
    }
    
    void getBits(BitArray param1BitArray) throws WriterException {
      Iterator<ResultNode> iterator = this.list.iterator();
      while (iterator.hasNext())
        ((ResultNode)iterator.next()).getBits(param1BitArray); 
    }
    
    int getSize() {
      return getSize(this.version);
    }
    
    Version getVersion() {
      return this.version;
    }
    
    public String toString() {
      StringBuilder stringBuilder = new StringBuilder();
      Iterator<ResultNode> iterator = this.list.iterator();
      for (ResultNode resultNode = null; iterator.hasNext(); resultNode = resultNode1) {
        ResultNode resultNode1 = iterator.next();
        if (resultNode != null)
          stringBuilder.append(","); 
        stringBuilder.append(resultNode1.toString());
      } 
      return stringBuilder.toString();
    }
    
    final class ResultNode {
      private final int characterLength;
      
      private final int charsetEncoderIndex;
      
      private final int fromPosition;
      
      private final Mode mode;
      
      final MinimalEncoder.ResultList this$1;
      
      ResultNode(Mode param2Mode, int param2Int1, int param2Int2, int param2Int3) {
        this.mode = param2Mode;
        this.fromPosition = param2Int1;
        this.charsetEncoderIndex = param2Int2;
        this.characterLength = param2Int3;
      }
      
      private void getBits(BitArray param2BitArray) throws WriterException {
        param2BitArray.appendBits(this.mode.getBits(), 4);
        if (this.characterLength > 0)
          param2BitArray.appendBits(getCharacterCountIndicator(), this.mode.getCharacterCountBits(MinimalEncoder.ResultList.this.version)); 
        if (this.mode == Mode.ECI) {
          param2BitArray.appendBits(MinimalEncoder.this.encoders.getECIValue(this.charsetEncoderIndex), 8);
        } else if (this.characterLength > 0) {
          String str = MinimalEncoder.this.stringToEncode;
          int i = this.fromPosition;
          Encoder.appendBytes(str.substring(i, this.characterLength + i), this.mode, param2BitArray, MinimalEncoder.this.encoders.getCharset(this.charsetEncoderIndex));
        } 
      }
      
      private int getCharacterCountIndicator() {
        int i;
        if (this.mode == Mode.BYTE) {
          ECIEncoderSet eCIEncoderSet = MinimalEncoder.this.encoders;
          String str = MinimalEncoder.this.stringToEncode;
          i = this.fromPosition;
          i = (eCIEncoderSet.encode(str.substring(i, this.characterLength + i), this.charsetEncoderIndex)).length;
        } else {
          i = this.characterLength;
        } 
        return i;
      }
      
      private int getSize(Version param2Version) {
        int i;
        int k = this.mode.getCharacterCountBits(param2Version);
        int j = k + 4;
        int m = MinimalEncoder.null.$SwitchMap$com$google$zxing$qrcode$decoder$Mode[this.mode.ordinal()];
        if (m != 1) {
          i = 0;
          if (m != 2) {
            if (m != 3) {
              if (m != 4) {
                if (m != 5) {
                  i = j;
                } else {
                  i = k + 12;
                } 
              } else {
                i = getCharacterCountIndicator() * 8;
                i = j + i;
              } 
            } else {
              m = this.characterLength;
              k = j + m / 3 * 10;
              m %= 3;
              if (m == 1) {
                i = 4;
                j = k;
              } else {
                j = k;
                if (m == 2) {
                  i = 7;
                  j = k;
                } 
              } 
              i = j + i;
            } 
          } else {
            m = this.characterLength;
            k = j + m / 2 * 11;
            j = k;
            if (m % 2 == 1) {
              i = 6;
              j = k;
            } 
            i = j + i;
          } 
        } else {
          i = this.characterLength * 13;
          i = j + i;
        } 
        return i;
      }
      
      private String makePrintable(String param2String) {
        StringBuilder stringBuilder = new StringBuilder();
        for (byte b = 0; b < param2String.length(); b++) {
          if (param2String.charAt(b) < ' ' || param2String.charAt(b) > '~') {
            stringBuilder.append('.');
          } else {
            stringBuilder.append(param2String.charAt(b));
          } 
        } 
        return stringBuilder.toString();
      }
      
      public String toString() {
        StringBuilder stringBuilder = new StringBuilder();
        stringBuilder.append(this.mode).append('(');
        if (this.mode == Mode.ECI) {
          stringBuilder.append(MinimalEncoder.this.encoders.getCharset(this.charsetEncoderIndex).displayName());
        } else {
          String str = MinimalEncoder.this.stringToEncode;
          int i = this.fromPosition;
          stringBuilder.append(makePrintable(str.substring(i, this.characterLength + i)));
        } 
        stringBuilder.append(')');
        return stringBuilder.toString();
      }
    }
  }
  
  final class ResultNode {
    private final int characterLength;
    
    private final int charsetEncoderIndex;
    
    private final int fromPosition;
    
    private final Mode mode;
    
    final MinimalEncoder.ResultList this$1;
    
    ResultNode(Mode param1Mode, int param1Int1, int param1Int2, int param1Int3) {
      this.mode = param1Mode;
      this.fromPosition = param1Int1;
      this.charsetEncoderIndex = param1Int2;
      this.characterLength = param1Int3;
    }
    
    private void getBits(BitArray param1BitArray) throws WriterException {
      param1BitArray.appendBits(this.mode.getBits(), 4);
      if (this.characterLength > 0)
        param1BitArray.appendBits(getCharacterCountIndicator(), this.mode.getCharacterCountBits(this.this$1.version)); 
      if (this.mode == Mode.ECI) {
        param1BitArray.appendBits(MinimalEncoder.this.encoders.getECIValue(this.charsetEncoderIndex), 8);
      } else if (this.characterLength > 0) {
        String str = MinimalEncoder.this.stringToEncode;
        int i = this.fromPosition;
        Encoder.appendBytes(str.substring(i, this.characterLength + i), this.mode, param1BitArray, MinimalEncoder.this.encoders.getCharset(this.charsetEncoderIndex));
      } 
    }
    
    private int getCharacterCountIndicator() {
      int i;
      if (this.mode == Mode.BYTE) {
        ECIEncoderSet eCIEncoderSet = MinimalEncoder.this.encoders;
        String str = MinimalEncoder.this.stringToEncode;
        i = this.fromPosition;
        i = (eCIEncoderSet.encode(str.substring(i, this.characterLength + i), this.charsetEncoderIndex)).length;
      } else {
        i = this.characterLength;
      } 
      return i;
    }
    
    private int getSize(Version param1Version) {
      int i;
      int k = this.mode.getCharacterCountBits(param1Version);
      int j = k + 4;
      int m = MinimalEncoder.null.$SwitchMap$com$google$zxing$qrcode$decoder$Mode[this.mode.ordinal()];
      if (m != 1) {
        i = 0;
        if (m != 2) {
          if (m != 3) {
            if (m != 4) {
              if (m != 5) {
                i = j;
              } else {
                i = k + 12;
              } 
            } else {
              i = getCharacterCountIndicator() * 8;
              i = j + i;
            } 
          } else {
            m = this.characterLength;
            k = j + m / 3 * 10;
            m %= 3;
            if (m == 1) {
              i = 4;
              j = k;
            } else {
              j = k;
              if (m == 2) {
                i = 7;
                j = k;
              } 
            } 
            i = j + i;
          } 
        } else {
          m = this.characterLength;
          k = j + m / 2 * 11;
          j = k;
          if (m % 2 == 1) {
            i = 6;
            j = k;
          } 
          i = j + i;
        } 
      } else {
        i = this.characterLength * 13;
        i = j + i;
      } 
      return i;
    }
    
    private String makePrintable(String param1String) {
      StringBuilder stringBuilder = new StringBuilder();
      for (byte b = 0; b < param1String.length(); b++) {
        if (param1String.charAt(b) < ' ' || param1String.charAt(b) > '~') {
          stringBuilder.append('.');
        } else {
          stringBuilder.append(param1String.charAt(b));
        } 
      } 
      return stringBuilder.toString();
    }
    
    public String toString() {
      StringBuilder stringBuilder = new StringBuilder();
      stringBuilder.append(this.mode).append('(');
      if (this.mode == Mode.ECI) {
        stringBuilder.append(MinimalEncoder.this.encoders.getCharset(this.charsetEncoderIndex).displayName());
      } else {
        String str = MinimalEncoder.this.stringToEncode;
        int i = this.fromPosition;
        stringBuilder.append(makePrintable(str.substring(i, this.characterLength + i)));
      } 
      stringBuilder.append(')');
      return stringBuilder.toString();
    }
  }
  
  private enum VersionSize {
    LARGE, MEDIUM, SMALL;
    
    private static final VersionSize[] $VALUES;
    
    private final String description;
    
    static {
      VersionSize versionSize1 = new VersionSize("SMALL", 0, "version 1-9");
      SMALL = versionSize1;
      VersionSize versionSize3 = new VersionSize("MEDIUM", 1, "version 10-26");
      MEDIUM = versionSize3;
      VersionSize versionSize2 = new VersionSize("LARGE", 2, "version 27-40");
      LARGE = versionSize2;
      $VALUES = new VersionSize[] { versionSize1, versionSize3, versionSize2 };
    }
    
    VersionSize(String param1String1) {
      this.description = param1String1;
    }
    
    public String toString() {
      return this.description;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\encoder\MinimalEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */