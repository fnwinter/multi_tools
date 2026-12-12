package com.google.zxing.datamatrix.encoder;

import com.google.zxing.common.MinimalECIInput;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

public final class MinimalEncoder {
  static final char[] C40_SHIFT2_CHARS = new char[] { 
      '!', '"', '#', '$', '%', '&', '\'', '(', ')', '*', 
      '+', ',', '-', '.', '/', ':', ';', '<', '=', '>', 
      '?', '@', '[', '\\', ']', '^', '_' };
  
  static void addEdge(Edge[][] paramArrayOfEdge, Edge paramEdge) {
    int i = paramEdge.fromPosition + paramEdge.characterLength;
    if (paramArrayOfEdge[i][paramEdge.getEndMode().ordinal()] == null || (paramArrayOfEdge[i][paramEdge.getEndMode().ordinal()]).cachedTotalSize > paramEdge.cachedTotalSize)
      paramArrayOfEdge[i][paramEdge.getEndMode().ordinal()] = paramEdge; 
  }
  
  static void addEdges(Input paramInput, Edge[][] paramArrayOfEdge, int paramInt, Edge paramEdge) {
    if (paramInput.isECI(paramInt)) {
      addEdge(paramArrayOfEdge, new Edge(paramInput, Mode.ASCII, paramInt, 1, paramEdge));
      return;
    } 
    char c = paramInput.charAt(paramInt);
    if (paramEdge == null || paramEdge.getEndMode() != Mode.EDF) {
      if (HighLevelEncoder.isDigit(c) && paramInput.haveNCharacters(paramInt, 2) && HighLevelEncoder.isDigit(paramInput.charAt(paramInt + 1))) {
        addEdge(paramArrayOfEdge, new Edge(paramInput, Mode.ASCII, paramInt, 2, paramEdge));
      } else {
        addEdge(paramArrayOfEdge, new Edge(paramInput, Mode.ASCII, paramInt, 1, paramEdge));
      } 
      Mode mode2 = Mode.C40;
      Mode mode1 = Mode.TEXT;
      for (byte b1 = 0; b1 < 2; b1++) {
        boolean bool;
        (new Mode[2])[0] = mode2;
        (new Mode[2])[1] = mode1;
        Mode mode = (new Mode[2])[b1];
        int[] arrayOfInt = new int[1];
        if (mode == Mode.C40) {
          bool = true;
        } else {
          bool = false;
        } 
        if (getNumberOfC40Words(paramInput, paramInt, bool, arrayOfInt) > 0)
          addEdge(paramArrayOfEdge, new Edge(paramInput, mode, paramInt, arrayOfInt[0], paramEdge)); 
      } 
      if (paramInput.haveNCharacters(paramInt, 3) && HighLevelEncoder.isNativeX12(paramInput.charAt(paramInt)) && HighLevelEncoder.isNativeX12(paramInput.charAt(paramInt + 1)) && HighLevelEncoder.isNativeX12(paramInput.charAt(paramInt + 2)))
        addEdge(paramArrayOfEdge, new Edge(paramInput, Mode.X12, paramInt, 3, paramEdge)); 
      addEdge(paramArrayOfEdge, new Edge(paramInput, Mode.B256, paramInt, 1, paramEdge));
    } 
    byte b = 0;
    while (b < 3) {
      int i = paramInt + b;
      if (paramInput.haveNCharacters(i, 1) && HighLevelEncoder.isNativeEDIFACT(paramInput.charAt(i))) {
        Mode mode = Mode.EDF;
        addEdge(paramArrayOfEdge, new Edge(paramInput, mode, paramInt, ++b, paramEdge));
      } 
    } 
    if (b == 3 && paramInput.haveNCharacters(paramInt, 4) && HighLevelEncoder.isNativeEDIFACT(paramInput.charAt(paramInt + 3)))
      addEdge(paramArrayOfEdge, new Edge(paramInput, Mode.EDF, paramInt, 4, paramEdge)); 
  }
  
  static byte[] encode(String paramString, Charset paramCharset, int paramInt1, SymbolShapeHint paramSymbolShapeHint, int paramInt2) {
    return encodeMinimally(new Input(paramString, paramCharset, paramInt1, paramSymbolShapeHint, paramInt2)).getBytes();
  }
  
  public static String encodeHighLevel(String paramString) {
    return encodeHighLevel(paramString, null, -1, SymbolShapeHint.FORCE_NONE);
  }
  
  public static String encodeHighLevel(String paramString, Charset paramCharset, int paramInt, SymbolShapeHint paramSymbolShapeHint) {
    boolean bool;
    if (paramString.startsWith("[)>\03605\035") && paramString.endsWith("\036\004")) {
      paramString = paramString.substring("[)>\03605\035".length(), paramString.length() - 2);
      bool = true;
    } else if (paramString.startsWith("[)>\03606\035") && paramString.endsWith("\036\004")) {
      paramString = paramString.substring("[)>\03606\035".length(), paramString.length() - 2);
      bool = true;
    } else {
      bool = false;
    } 
    return new String(encode(paramString, paramCharset, paramInt, paramSymbolShapeHint, bool), StandardCharsets.ISO_8859_1);
  }
  
  static Result encodeMinimally(Input paramInput) {
    int n = paramInput.length();
    int m = 0;
    Edge[][] arrayOfEdge = new Edge[n + 1][6];
    addEdges(paramInput, arrayOfEdge, 0, null);
    int i;
    for (i = 1; i <= n; i++) {
      byte b;
      for (b = 0; b < 6; b++) {
        Edge edge = arrayOfEdge[i][b];
        if (edge != null && i < n)
          addEdges(paramInput, arrayOfEdge, i, edge); 
      } 
      for (b = 0; b < 6; b++)
        arrayOfEdge[i - 1][b] = null; 
    } 
    int j = -1;
    int k = Integer.MAX_VALUE;
    i = m;
    m = j;
    while (i < 6) {
      Edge edge = arrayOfEdge[n][i];
      int i2 = m;
      int i1 = k;
      if (edge != null) {
        if (i >= 1 && i <= 3) {
          j = edge.cachedTotalSize + 1;
        } else {
          j = edge.cachedTotalSize;
        } 
        i2 = m;
        i1 = k;
        if (j < k) {
          i2 = i;
          i1 = j;
        } 
      } 
      i++;
      m = i2;
      k = i1;
    } 
    if (m >= 0)
      return new Result(arrayOfEdge[n][m]); 
    throw new IllegalStateException("Failed to encode \"" + paramInput + "\"");
  }
  
  static int getNumberOfC40Words(Input paramInput, int paramInt, boolean paramBoolean, int[] paramArrayOfint) {
    int i = paramInt;
    byte b = 0;
    while (i < paramInput.length()) {
      if (paramInput.isECI(i)) {
        paramArrayOfint[0] = 0;
        return 0;
      } 
      char c = paramInput.charAt(i);
      if ((paramBoolean && HighLevelEncoder.isNativeC40(c)) || (!paramBoolean && HighLevelEncoder.isNativeText(c))) {
        b++;
      } else if (!isExtendedASCII(c, paramInput.getFNC1Character())) {
        b += 2;
      } else {
        int j = c & 0xFF;
        if (j >= 128 && ((paramBoolean && HighLevelEncoder.isNativeC40((char)(j - 128))) || (!paramBoolean && HighLevelEncoder.isNativeText((char)(j - 128))))) {
          b += 3;
        } else {
          b += 4;
        } 
      } 
      if (b % 3 == 0 || ((b - 2) % 3 == 0 && i + 1 == paramInput.length())) {
        paramArrayOfint[0] = i - paramInt + 1;
        return (int)Math.ceil(b / 3.0D);
      } 
      i++;
    } 
    paramArrayOfint[0] = 0;
    return 0;
  }
  
  static boolean isExtendedASCII(char paramChar, int paramInt) {
    boolean bool;
    if (paramChar != paramInt && paramChar >= '' && paramChar <= 'ÿ') {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static boolean isInC40Shift1Set(char paramChar) {
    boolean bool;
    if (paramChar <= '\037') {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static boolean isInC40Shift2Set(char paramChar, int paramInt) {
    char[] arrayOfChar = C40_SHIFT2_CHARS;
    int i = arrayOfChar.length;
    boolean bool = false;
    for (byte b = 0; b < i; b++) {
      if (arrayOfChar[b] == paramChar)
        return true; 
    } 
    if (paramChar == paramInt)
      bool = true; 
    return bool;
  }
  
  private static boolean isInTextShift1Set(char paramChar) {
    return isInC40Shift1Set(paramChar);
  }
  
  private static boolean isInTextShift2Set(char paramChar, int paramInt) {
    return isInC40Shift2Set(paramChar, paramInt);
  }
  
  private static final class Edge {
    static final boolean $assertionsDisabled = false;
    
    private static final int[] allCodewordCapacities = new int[] { 
        3, 5, 8, 10, 12, 16, 18, 22, 30, 32, 
        36, 44, 49, 62, 86, 114, 144, 174, 204, 280, 
        368, 456, 576, 696, 816, 1050, 1304, 1558 };
    
    private static final int[] rectangularCodewordCapacities = new int[] { 5, 10, 16, 33, 32, 49 };
    
    private static final int[] squareCodewordCapacities = new int[] { 
        3, 5, 8, 12, 18, 22, 30, 36, 44, 62, 
        86, 114, 144, 174, 204, 280, 368, 456, 576, 696, 
        816, 1050, 1304, 1558 };
    
    private final int cachedTotalSize;
    
    private final int characterLength;
    
    private final int fromPosition;
    
    private final MinimalEncoder.Input input;
    
    private final MinimalEncoder.Mode mode;
    
    private final Edge previous;
    
    static {
    
    }
    
    private Edge(MinimalEncoder.Input param1Input, MinimalEncoder.Mode param1Mode, int param1Int1, int param1Int2, Edge param1Edge) {
      this.input = param1Input;
      this.mode = param1Mode;
      this.fromPosition = param1Int1;
      this.characterLength = param1Int2;
      this.previous = param1Edge;
      boolean bool = false;
      if (param1Edge != null) {
        param1Int2 = param1Edge.cachedTotalSize;
      } else {
        param1Int2 = 0;
      } 
      MinimalEncoder.Mode mode = getPreviousMode();
      switch (param1Mode) {
        default:
          param1Int1 = param1Int2;
          break;
        case null:
          if (mode == MinimalEncoder.Mode.ASCII || mode == MinimalEncoder.Mode.B256) {
            param1Int1 = param1Int2 + 4;
            break;
          } 
          if (mode == MinimalEncoder.Mode.C40 || mode == MinimalEncoder.Mode.TEXT || mode == MinimalEncoder.Mode.X12) {
            param1Int1 = param1Int2 + 5;
            break;
          } 
          param1Int1 = param1Int2 + 3;
          break;
        case null:
        case null:
        case null:
          if (param1Mode == MinimalEncoder.Mode.X12) {
            param1Int2 += 2;
          } else {
            int[] arrayOfInt = new int[1];
            if (param1Mode == MinimalEncoder.Mode.C40)
              bool = true; 
            param1Int2 += MinimalEncoder.getNumberOfC40Words(param1Input, param1Int1, bool, arrayOfInt) * 2;
          } 
          param1Int1 = param1Int2;
          if (mode != MinimalEncoder.Mode.ASCII)
            if (mode == MinimalEncoder.Mode.B256) {
              param1Int1 = param1Int2;
            } else {
              param1Int1 = param1Int2;
              if (mode != param1Mode) {
                param1Int1 = param1Int2;
                if (mode != MinimalEncoder.Mode.C40) {
                  param1Int1 = param1Int2;
                  if (mode != MinimalEncoder.Mode.TEXT) {
                    param1Int1 = param1Int2;
                    if (mode == MinimalEncoder.Mode.X12) {
                      param1Int1 = param1Int2;
                    } else {
                      break;
                    } 
                  } 
                } 
              } else {
                break;
              } 
              param1Int1 += 2;
            }  
          param1Int1++;
          break;
        case null:
          if (mode != MinimalEncoder.Mode.B256 || getB256Size() == 250) {
            param1Int2 += 2;
          } else {
            param1Int2++;
          } 
          if (mode == MinimalEncoder.Mode.ASCII) {
            param1Int1 = param1Int2;
          } else {
            param1Int1 = param1Int2;
            if (mode != MinimalEncoder.Mode.C40) {
              param1Int1 = param1Int2;
              if (mode != MinimalEncoder.Mode.TEXT) {
                param1Int1 = param1Int2;
                if (mode == MinimalEncoder.Mode.X12) {
                  param1Int1 = param1Int2;
                } else {
                  break;
                } 
              } 
            } 
            param1Int1 += 2;
          } 
          param1Int1++;
          break;
        case null:
          if (param1Input.isECI(param1Int1) || MinimalEncoder.isExtendedASCII(param1Input.charAt(param1Int1), param1Input.getFNC1Character())) {
            param1Int2 += 2;
          } else {
            param1Int2++;
          } 
          param1Int1 = param1Int2;
          if (mode != MinimalEncoder.Mode.C40) {
            param1Int1 = param1Int2;
            if (mode != MinimalEncoder.Mode.TEXT) {
              param1Int1 = param1Int2;
              if (mode == MinimalEncoder.Mode.X12) {
                param1Int1 = param1Int2;
              } else {
                break;
              } 
            } 
          } 
          param1Int1++;
          break;
      } 
      this.cachedTotalSize = param1Int1;
    }
    
    static byte[] getBytes(int param1Int) {
      return new byte[] { (byte)param1Int };
    }
    
    static byte[] getBytes(int param1Int1, int param1Int2) {
      return new byte[] { (byte)param1Int1, (byte)param1Int2 };
    }
    
    private static int getC40Value(boolean param1Boolean, int param1Int1, char param1Char, int param1Int2) {
      if (param1Char == param1Int2)
        return 27; 
      if (param1Boolean) {
        if (param1Char <= '\037') {
          param1Int1 = param1Char;
        } else if (param1Char == ' ') {
          param1Int1 = 3;
        } else if (param1Char <= '/') {
          param1Int1 = param1Char - 33;
        } else if (param1Char <= '9') {
          param1Int1 = param1Char - 44;
        } else if (param1Char <= '@') {
          param1Int1 = param1Char - 43;
        } else if (param1Char <= 'Z') {
          param1Int1 = param1Char - 51;
        } else if (param1Char <= '_') {
          param1Int1 = param1Char - 69;
        } else {
          param1Int1 = param1Char;
          if (param1Char <= '')
            param1Int1 = param1Char - 96; 
        } 
        return param1Int1;
      } 
      if (param1Char == '\000')
        return 0; 
      if (param1Int1 == 0 && param1Char <= '\003') {
        param1Int1 = param1Char - 1;
      } else if (param1Int1 == 1 && param1Char <= '\037') {
        param1Int1 = param1Char;
      } else if (param1Char == ' ') {
        param1Int1 = 3;
      } else if (param1Char >= '!' && param1Char <= '/') {
        param1Int1 = param1Char - 33;
      } else if (param1Char >= '0' && param1Char <= '9') {
        param1Int1 = param1Char - 44;
      } else if (param1Char >= ':' && param1Char <= '@') {
        param1Int1 = param1Char - 43;
      } else if (param1Char >= 'A' && param1Char <= 'Z') {
        param1Int1 = param1Char - 64;
      } else if (param1Char >= '[' && param1Char <= '_') {
        param1Int1 = param1Char - 69;
      } else {
        if (param1Char == '`')
          return 0; 
        if (param1Char >= 'a' && param1Char <= 'z') {
          param1Int1 = param1Char - 83;
        } else {
          param1Int1 = param1Char;
          if (param1Char >= '{') {
            param1Int1 = param1Char;
            if (param1Char <= '')
              param1Int1 = param1Char - 96; 
          } 
        } 
      } 
      return param1Int1;
    }
    
    static int getShiftValue(char param1Char, boolean param1Boolean, int param1Int) {
      if ((param1Boolean && MinimalEncoder.isInC40Shift1Set(param1Char)) || (!param1Boolean && MinimalEncoder.isInTextShift1Set(param1Char))) {
        param1Int = 0;
      } else if ((param1Boolean && MinimalEncoder.isInC40Shift2Set(param1Char, param1Int)) || (!param1Boolean && MinimalEncoder.isInTextShift2Set(param1Char, param1Int))) {
        param1Int = 1;
      } else {
        param1Int = 2;
      } 
      return param1Int;
    }
    
    private static int getX12Value(char param1Char) {
      int i;
      if (param1Char == '\r') {
        i = 0;
      } else if (param1Char == '*') {
        i = 1;
      } else if (param1Char == '>') {
        i = 2;
      } else if (param1Char == ' ') {
        i = 3;
      } else if (param1Char >= '0' && param1Char <= '9') {
        i = param1Char - 44;
      } else {
        i = param1Char;
        if (param1Char >= 'A') {
          i = param1Char;
          if (param1Char <= 'Z')
            i = param1Char - 51; 
        } 
      } 
      return i;
    }
    
    static void setC40Word(byte[] param1ArrayOfbyte, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
      param1Int2 = (param1Int2 & 0xFF) * 1600 + (param1Int3 & 0xFF) * 40 + (param1Int4 & 0xFF) + 1;
      param1ArrayOfbyte[param1Int1] = (byte)(param1Int2 / 256);
      param1ArrayOfbyte[param1Int1 + 1] = (byte)(param1Int2 % 256);
    }
    
    int getB256Size() {
      byte b = 0;
      for (Edge edge = this; edge != null && edge.mode == MinimalEncoder.Mode.B256 && b <= 'ú'; edge = edge.previous)
        b++; 
      return b;
    }
    
    byte[] getC40Words(boolean param1Boolean, int param1Int) {
      ArrayList<Byte> arrayList = new ArrayList();
      boolean bool = false;
      byte b;
      for (b = 0; b < this.characterLength; b++) {
        char c = this.input.charAt(this.fromPosition + b);
        if ((param1Boolean && HighLevelEncoder.isNativeC40(c)) || (!param1Boolean && HighLevelEncoder.isNativeText(c))) {
          arrayList.add(Byte.valueOf((byte)getC40Value(param1Boolean, 0, c, param1Int)));
        } else if (!MinimalEncoder.isExtendedASCII(c, param1Int)) {
          int i = getShiftValue(c, param1Boolean, param1Int);
          arrayList.add(Byte.valueOf((byte)i));
          arrayList.add(Byte.valueOf((byte)getC40Value(param1Boolean, i, c, param1Int)));
        } else {
          c = (char)((c & 0xFF) - 128);
          if ((param1Boolean && HighLevelEncoder.isNativeC40(c)) || (!param1Boolean && HighLevelEncoder.isNativeText(c))) {
            arrayList.add(Byte.valueOf((byte)1));
            arrayList.add(Byte.valueOf((byte)30));
            arrayList.add(Byte.valueOf((byte)getC40Value(param1Boolean, 0, c, param1Int)));
          } else {
            arrayList.add(Byte.valueOf((byte)1));
            arrayList.add(Byte.valueOf((byte)30));
            int i = getShiftValue(c, param1Boolean, param1Int);
            arrayList.add(Byte.valueOf((byte)i));
            arrayList.add(Byte.valueOf((byte)getC40Value(param1Boolean, i, c, param1Int)));
          } 
        } 
      } 
      if (arrayList.size() % 3 != 0)
        arrayList.add(Byte.valueOf((byte)0)); 
      byte[] arrayOfByte = new byte[arrayList.size() / 3 * 2];
      param1Int = 0;
      for (b = bool; b < arrayList.size(); b += 3) {
        setC40Word(arrayOfByte, param1Int, ((Byte)arrayList.get(b)).byteValue() & 0xFF, ((Byte)arrayList.get(b + 1)).byteValue() & 0xFF, ((Byte)arrayList.get(b + 2)).byteValue() & 0xFF);
        param1Int += 2;
      } 
      return arrayOfByte;
    }
    
    int getCodewordsRemaining(int param1Int) {
      return getMinSymbolSize(param1Int) - param1Int;
    }
    
    byte[] getDataBytes() {
      switch (this.mode) {
        default:
          return new byte[0];
        case null:
          return getEDFBytes();
        case null:
          return getX12Words();
        case null:
          return getC40Words(false, this.input.getFNC1Character());
        case null:
          return getC40Words(true, this.input.getFNC1Character());
        case null:
          return getBytes(this.input.charAt(this.fromPosition));
        case null:
          break;
      } 
      return this.input.isECI(this.fromPosition) ? getBytes(241, this.input.getECIValue(this.fromPosition) + 1) : (MinimalEncoder.isExtendedASCII(this.input.charAt(this.fromPosition), this.input.getFNC1Character()) ? getBytes(235, this.input.charAt(this.fromPosition) - 127) : ((this.characterLength == 2) ? getBytes((this.input.charAt(this.fromPosition) - 48) * 10 + this.input.charAt(this.fromPosition + 1) + 82) : (this.input.isFNC1(this.fromPosition) ? getBytes(232) : getBytes(this.input.charAt(this.fromPosition) + 1))));
    }
    
    byte[] getEDFBytes() {
      int k = (int)Math.ceil(this.characterLength / 4.0D);
      byte[] arrayOfByte = new byte[k * 3];
      int i = this.fromPosition;
      int j = Math.min(this.characterLength + i - 1, this.input.length() - 1);
      for (byte b = 0; b < k; b += 3) {
        int[] arrayOfInt = new int[4];
        int m;
        for (m = 0; m < 4; m++) {
          if (i <= j) {
            arrayOfInt[m] = this.input.charAt(i) & 0x3F;
            i++;
          } else {
            boolean bool;
            if (i == j + 1) {
              bool = true;
            } else {
              bool = false;
            } 
            arrayOfInt[m] = bool;
          } 
        } 
        m = arrayOfInt[0] << 18 | arrayOfInt[1] << 12 | arrayOfInt[2] << 6 | arrayOfInt[3];
        arrayOfByte[b] = (byte)(m >> 16 & 0xFF);
        arrayOfByte[b + 1] = (byte)(m >> 8 & 0xFF);
        arrayOfByte[b + 2] = (byte)(m & 0xFF);
      } 
      return arrayOfByte;
    }
    
    MinimalEncoder.Mode getEndMode() {
      if (this.mode == MinimalEncoder.Mode.EDF) {
        if (this.characterLength < 4)
          return MinimalEncoder.Mode.ASCII; 
        int i = getLastASCII();
        if (i > 0 && getCodewordsRemaining(this.cachedTotalSize + i) <= 2 - i)
          return MinimalEncoder.Mode.ASCII; 
      } 
      if (this.mode == MinimalEncoder.Mode.C40 || this.mode == MinimalEncoder.Mode.TEXT || this.mode == MinimalEncoder.Mode.X12) {
        if (this.fromPosition + this.characterLength >= this.input.length() && getCodewordsRemaining(this.cachedTotalSize) == 0)
          return MinimalEncoder.Mode.ASCII; 
        if (getLastASCII() == 1 && getCodewordsRemaining(this.cachedTotalSize + 1) == 0)
          return MinimalEncoder.Mode.ASCII; 
      } 
      return this.mode;
    }
    
    int getLastASCII() {
      int k = this.input.length();
      int i = this.fromPosition + this.characterLength;
      int j = k - i;
      if (j <= 4 && i < k) {
        if (j == 1)
          return MinimalEncoder.isExtendedASCII(this.input.charAt(i), this.input.getFNC1Character()) ? 0 : 1; 
        if (j == 2) {
          if (!MinimalEncoder.isExtendedASCII(this.input.charAt(i), this.input.getFNC1Character())) {
            MinimalEncoder.Input input = this.input;
            j = i + 1;
            if (!MinimalEncoder.isExtendedASCII(input.charAt(j), this.input.getFNC1Character()))
              return (HighLevelEncoder.isDigit(this.input.charAt(i)) && HighLevelEncoder.isDigit(this.input.charAt(j))) ? 1 : 2; 
          } 
          return 0;
        } 
        if (j == 3)
          return (HighLevelEncoder.isDigit(this.input.charAt(i)) && HighLevelEncoder.isDigit(this.input.charAt(i + 1)) && !MinimalEncoder.isExtendedASCII(this.input.charAt(i + 2), this.input.getFNC1Character())) ? 2 : ((HighLevelEncoder.isDigit(this.input.charAt(i + 1)) && HighLevelEncoder.isDigit(this.input.charAt(i + 2)) && !MinimalEncoder.isExtendedASCII(this.input.charAt(i), this.input.getFNC1Character())) ? 2 : 0); 
        if (HighLevelEncoder.isDigit(this.input.charAt(i)) && HighLevelEncoder.isDigit(this.input.charAt(i + 1)) && HighLevelEncoder.isDigit(this.input.charAt(i + 2)) && HighLevelEncoder.isDigit(this.input.charAt(i + 3)))
          return 2; 
      } 
      return 0;
    }
    
    byte[] getLatchBytes() {
      int i;
      switch (getPreviousMode()) {
        case null:
        case null:
        case null:
          if (this.mode != getPreviousMode()) {
            switch (this.mode) {
              default:
                break;
              case null:
                return getBytes(254, 240);
              case null:
                return getBytes(254, 238);
              case null:
                return getBytes(254, 239);
              case null:
                return getBytes(254, 230);
              case null:
                return getBytes(254, 231);
              case null:
                break;
            } 
            return getBytes(254);
          } 
          break;
        case null:
        case null:
          i = MinimalEncoder.null.$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode[this.mode.ordinal()];
          if (i != 2) {
            if (i != 3) {
              if (i != 4) {
                if (i != 5) {
                  if (i != 6)
                    break; 
                  return getBytes(240);
                } 
                return getBytes(238);
              } 
              return getBytes(239);
            } 
            return getBytes(230);
          } 
          return getBytes(231);
      } 
      return new byte[0];
    }
    
    int getMinSymbolSize(int param1Int) {
      int i = MinimalEncoder.null.$SwitchMap$com$google$zxing$datamatrix$encoder$SymbolShapeHint[this.input.getShapeHint().ordinal()];
      int j = 0;
      if (i != 1) {
        if (i == 2)
          for (int m : rectangularCodewordCapacities) {
            if (m >= param1Int)
              return m; 
          }  
      } else {
        for (int m : squareCodewordCapacities) {
          if (m >= param1Int)
            return m; 
        } 
      } 
      int[] arrayOfInt = allCodewordCapacities;
      int k = arrayOfInt.length;
      for (i = j; i < k; i++) {
        j = arrayOfInt[i];
        if (j >= param1Int)
          return j; 
      } 
      arrayOfInt = allCodewordCapacities;
      return arrayOfInt[arrayOfInt.length - 1];
    }
    
    MinimalEncoder.Mode getMode() {
      return this.mode;
    }
    
    MinimalEncoder.Mode getPreviousMode() {
      MinimalEncoder.Mode mode;
      Edge edge = this.previous;
      if (edge == null) {
        mode = MinimalEncoder.Mode.ASCII;
      } else {
        mode = mode.getEndMode();
      } 
      return mode;
    }
    
    MinimalEncoder.Mode getPreviousStartMode() {
      MinimalEncoder.Mode mode;
      Edge edge = this.previous;
      if (edge == null) {
        mode = MinimalEncoder.Mode.ASCII;
      } else {
        mode = ((Edge)mode).mode;
      } 
      return mode;
    }
    
    byte[] getX12Words() {
      int i = this.characterLength / 3 * 2;
      byte[] arrayOfByte = new byte[i];
      for (byte b = 0; b < i; b += 2) {
        MinimalEncoder.Input input = this.input;
        int j = this.fromPosition;
        int k = b / 2 * 3;
        setC40Word(arrayOfByte, b, getX12Value(input.charAt(j + k)), getX12Value(this.input.charAt(this.fromPosition + k + 1)), getX12Value(this.input.charAt(this.fromPosition + k + 2)));
      } 
      return arrayOfByte;
    }
  }
  
  private static final class Input extends MinimalECIInput {
    private final int macroId;
    
    private final SymbolShapeHint shape;
    
    private Input(String param1String, Charset param1Charset, int param1Int1, SymbolShapeHint param1SymbolShapeHint, int param1Int2) {
      super(param1String, param1Charset, param1Int1);
      this.shape = param1SymbolShapeHint;
      this.macroId = param1Int2;
    }
    
    private int getMacroId() {
      return this.macroId;
    }
    
    private SymbolShapeHint getShapeHint() {
      return this.shape;
    }
  }
  
  enum Mode {
    ASCII, B256, C40, EDF, TEXT, X12;
    
    private static final Mode[] $VALUES;
    
    static {
      Mode mode3 = new Mode("ASCII", 0);
      ASCII = mode3;
      Mode mode4 = new Mode("C40", 1);
      C40 = mode4;
      Mode mode6 = new Mode("TEXT", 2);
      TEXT = mode6;
      Mode mode2 = new Mode("X12", 3);
      X12 = mode2;
      Mode mode5 = new Mode("EDF", 4);
      EDF = mode5;
      Mode mode1 = new Mode("B256", 5);
      B256 = mode1;
      $VALUES = new Mode[] { mode3, mode4, mode6, mode2, mode5, mode1 };
    }
  }
  
  private static final class Result {
    private final byte[] bytes;
    
    Result(MinimalEncoder.Edge param1Edge) {
      // Byte code:
      //   0: aload_0
      //   1: invokespecial <init> : ()V
      //   4: aload_1
      //   5: invokestatic access$1000 : (Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
      //   8: astore #8
      //   10: new java/util/ArrayList
      //   13: dup
      //   14: invokespecial <init> : ()V
      //   17: astore #6
      //   19: new java/util/ArrayList
      //   22: dup
      //   23: invokespecial <init> : ()V
      //   26: astore #9
      //   28: new java/util/ArrayList
      //   31: dup
      //   32: invokespecial <init> : ()V
      //   35: astore #7
      //   37: aload_1
      //   38: invokestatic access$1100 : (Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   41: astore #10
      //   43: getstatic com/google/zxing/datamatrix/encoder/MinimalEncoder$Mode.C40 : Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   46: astore #5
      //   48: iconst_0
      //   49: istore_3
      //   50: aload #10
      //   52: aload #5
      //   54: if_acmpeq -> 77
      //   57: aload_1
      //   58: invokestatic access$1100 : (Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   61: getstatic com/google/zxing/datamatrix/encoder/MinimalEncoder$Mode.TEXT : Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   64: if_acmpeq -> 77
      //   67: aload_1
      //   68: invokestatic access$1100 : (Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   71: getstatic com/google/zxing/datamatrix/encoder/MinimalEncoder$Mode.X12 : Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   74: if_acmpne -> 102
      //   77: aload_1
      //   78: invokevirtual getEndMode : ()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   81: getstatic com/google/zxing/datamatrix/encoder/MinimalEncoder$Mode.ASCII : Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   84: if_acmpeq -> 102
      //   87: sipush #254
      //   90: invokestatic getBytes : (I)[B
      //   93: aload #6
      //   95: invokestatic prepend : ([BLjava/util/List;)I
      //   98: istore_2
      //   99: goto -> 104
      //   102: iconst_0
      //   103: istore_2
      //   104: aload_1
      //   105: astore #5
      //   107: aload #5
      //   109: ifnull -> 289
      //   112: iload_2
      //   113: aload #5
      //   115: invokevirtual getDataBytes : ()[B
      //   118: aload #6
      //   120: invokestatic prepend : ([BLjava/util/List;)I
      //   123: iadd
      //   124: istore #4
      //   126: aload #5
      //   128: invokestatic access$1200 : (Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
      //   131: ifnull -> 150
      //   134: iload #4
      //   136: istore_2
      //   137: aload #5
      //   139: invokevirtual getPreviousStartMode : ()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   142: aload #5
      //   144: invokevirtual getMode : ()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   147: if_acmpeq -> 279
      //   150: aload #5
      //   152: invokevirtual getMode : ()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   155: getstatic com/google/zxing/datamatrix/encoder/MinimalEncoder$Mode.B256 : Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
      //   158: if_acmpne -> 266
      //   161: iload #4
      //   163: sipush #249
      //   166: if_icmpgt -> 191
      //   169: aload #6
      //   171: iconst_0
      //   172: iload #4
      //   174: i2b
      //   175: invokestatic valueOf : (B)Ljava/lang/Byte;
      //   178: invokeinterface add : (ILjava/lang/Object;)V
      //   183: iload #4
      //   185: iconst_1
      //   186: iadd
      //   187: istore_2
      //   188: goto -> 236
      //   191: aload #6
      //   193: iconst_0
      //   194: iload #4
      //   196: sipush #250
      //   199: irem
      //   200: i2b
      //   201: invokestatic valueOf : (B)Ljava/lang/Byte;
      //   204: invokeinterface add : (ILjava/lang/Object;)V
      //   209: aload #6
      //   211: iconst_0
      //   212: iload #4
      //   214: sipush #250
      //   217: idiv
      //   218: sipush #249
      //   221: iadd
      //   222: i2b
      //   223: invokestatic valueOf : (B)Ljava/lang/Byte;
      //   226: invokeinterface add : (ILjava/lang/Object;)V
      //   231: iload #4
      //   233: iconst_2
      //   234: iadd
      //   235: istore_2
      //   236: aload #9
      //   238: aload #6
      //   240: invokeinterface size : ()I
      //   245: invokestatic valueOf : (I)Ljava/lang/Integer;
      //   248: invokeinterface add : (Ljava/lang/Object;)Z
      //   253: pop
      //   254: aload #7
      //   256: iload_2
      //   257: invokestatic valueOf : (I)Ljava/lang/Integer;
      //   260: invokeinterface add : (Ljava/lang/Object;)Z
      //   265: pop
      //   266: aload #5
      //   268: invokevirtual getLatchBytes : ()[B
      //   271: aload #6
      //   273: invokestatic prepend : ([BLjava/util/List;)I
      //   276: pop
      //   277: iconst_0
      //   278: istore_2
      //   279: aload #5
      //   281: invokestatic access$1200 : (Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
      //   284: astore #5
      //   286: goto -> 107
      //   289: aload #8
      //   291: invokestatic access$1300 : (Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;)I
      //   294: iconst_5
      //   295: if_icmpne -> 313
      //   298: sipush #236
      //   301: invokestatic getBytes : (I)[B
      //   304: aload #6
      //   306: invokestatic prepend : ([BLjava/util/List;)I
      //   309: pop
      //   310: goto -> 335
      //   313: aload #8
      //   315: invokestatic access$1300 : (Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;)I
      //   318: bipush #6
      //   320: if_icmpne -> 335
      //   323: sipush #237
      //   326: invokestatic getBytes : (I)[B
      //   329: aload #6
      //   331: invokestatic prepend : ([BLjava/util/List;)I
      //   334: pop
      //   335: aload #8
      //   337: invokevirtual getFNC1Character : ()I
      //   340: ifle -> 355
      //   343: sipush #232
      //   346: invokestatic getBytes : (I)[B
      //   349: aload #6
      //   351: invokestatic prepend : ([BLjava/util/List;)I
      //   354: pop
      //   355: iconst_0
      //   356: istore_2
      //   357: iload_2
      //   358: aload #9
      //   360: invokeinterface size : ()I
      //   365: if_icmpge -> 415
      //   368: aload #6
      //   370: aload #6
      //   372: invokeinterface size : ()I
      //   377: aload #9
      //   379: iload_2
      //   380: invokeinterface get : (I)Ljava/lang/Object;
      //   385: checkcast java/lang/Integer
      //   388: invokevirtual intValue : ()I
      //   391: isub
      //   392: aload #7
      //   394: iload_2
      //   395: invokeinterface get : (I)Ljava/lang/Object;
      //   400: checkcast java/lang/Integer
      //   403: invokevirtual intValue : ()I
      //   406: invokestatic applyRandomPattern : (Ljava/util/List;II)V
      //   409: iinc #2, 1
      //   412: goto -> 357
      //   415: aload_1
      //   416: aload #6
      //   418: invokeinterface size : ()I
      //   423: invokevirtual getMinSymbolSize : (I)I
      //   426: istore_2
      //   427: aload #6
      //   429: invokeinterface size : ()I
      //   434: iload_2
      //   435: if_icmpge -> 451
      //   438: aload #6
      //   440: bipush #-127
      //   442: invokestatic valueOf : (B)Ljava/lang/Byte;
      //   445: invokeinterface add : (Ljava/lang/Object;)Z
      //   450: pop
      //   451: aload #6
      //   453: invokeinterface size : ()I
      //   458: iload_2
      //   459: if_icmpge -> 489
      //   462: aload #6
      //   464: aload #6
      //   466: invokeinterface size : ()I
      //   471: iconst_1
      //   472: iadd
      //   473: invokestatic randomize253State : (I)I
      //   476: i2b
      //   477: invokestatic valueOf : (B)Ljava/lang/Byte;
      //   480: invokeinterface add : (Ljava/lang/Object;)Z
      //   485: pop
      //   486: goto -> 451
      //   489: aload_0
      //   490: aload #6
      //   492: invokeinterface size : ()I
      //   497: newarray byte
      //   499: putfield bytes : [B
      //   502: iload_3
      //   503: istore_2
      //   504: aload_0
      //   505: getfield bytes : [B
      //   508: astore_1
      //   509: iload_2
      //   510: aload_1
      //   511: arraylength
      //   512: if_icmpge -> 538
      //   515: aload_1
      //   516: iload_2
      //   517: aload #6
      //   519: iload_2
      //   520: invokeinterface get : (I)Ljava/lang/Object;
      //   525: checkcast java/lang/Byte
      //   528: invokevirtual byteValue : ()B
      //   531: bastore
      //   532: iinc #2, 1
      //   535: goto -> 504
      //   538: return
    }
    
    static void applyRandomPattern(List<Byte> param1List, int param1Int1, int param1Int2) {
      for (byte b = 0; b < param1Int2; b++) {
        int j = param1Int1 + b;
        int i = (((Byte)param1List.get(j)).byteValue() & 0xFF) + (j + 1) * 149 % 255 + 1;
        if (i > 255)
          i -= 256; 
        param1List.set(j, Byte.valueOf((byte)i));
      } 
    }
    
    static int prepend(byte[] param1ArrayOfbyte, List<Byte> param1List) {
      for (int i = param1ArrayOfbyte.length - 1; i >= 0; i--)
        param1List.add(0, Byte.valueOf(param1ArrayOfbyte[i])); 
      return param1ArrayOfbyte.length;
    }
    
    private static int randomize253State(int param1Int) {
      int i = param1Int * 149 % 253;
      param1Int = i + 130;
      if (param1Int > 254)
        param1Int = i - 124; 
      return param1Int;
    }
    
    public byte[] getBytes() {
      return this.bytes;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\MinimalEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */