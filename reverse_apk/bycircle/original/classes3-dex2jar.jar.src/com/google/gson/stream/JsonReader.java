package com.google.gson.stream;

import com.google.gson.Strictness;
import com.google.gson.internal.JsonReaderInternalAccess;
import com.google.gson.internal.TroubleshootingGuide;
import com.google.gson.internal.bind.JsonTreeReader;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.util.Arrays;
import java.util.Objects;

public class JsonReader implements Closeable {
  static final int BUFFER_SIZE = 1024;
  
  private static final long MIN_INCOMPLETE_INTEGER = -922337203685477580L;
  
  private static final int NUMBER_CHAR_DECIMAL = 3;
  
  private static final int NUMBER_CHAR_DIGIT = 2;
  
  private static final int NUMBER_CHAR_EXP_DIGIT = 7;
  
  private static final int NUMBER_CHAR_EXP_E = 5;
  
  private static final int NUMBER_CHAR_EXP_SIGN = 6;
  
  private static final int NUMBER_CHAR_FRACTION_DIGIT = 4;
  
  private static final int NUMBER_CHAR_NONE = 0;
  
  private static final int NUMBER_CHAR_SIGN = 1;
  
  private static final int PEEKED_BEGIN_ARRAY = 3;
  
  private static final int PEEKED_BEGIN_OBJECT = 1;
  
  private static final int PEEKED_BUFFERED = 11;
  
  private static final int PEEKED_DOUBLE_QUOTED = 9;
  
  private static final int PEEKED_DOUBLE_QUOTED_NAME = 13;
  
  private static final int PEEKED_END_ARRAY = 4;
  
  private static final int PEEKED_END_OBJECT = 2;
  
  private static final int PEEKED_EOF = 17;
  
  private static final int PEEKED_FALSE = 6;
  
  private static final int PEEKED_LONG = 15;
  
  private static final int PEEKED_NONE = 0;
  
  private static final int PEEKED_NULL = 7;
  
  private static final int PEEKED_NUMBER = 16;
  
  private static final int PEEKED_SINGLE_QUOTED = 8;
  
  private static final int PEEKED_SINGLE_QUOTED_NAME = 12;
  
  private static final int PEEKED_TRUE = 5;
  
  private static final int PEEKED_UNQUOTED = 10;
  
  private static final int PEEKED_UNQUOTED_NAME = 14;
  
  private final char[] buffer = new char[1024];
  
  private final Reader in;
  
  private int limit = 0;
  
  private int lineNumber = 0;
  
  private int lineStart = 0;
  
  private int[] pathIndices;
  
  private String[] pathNames;
  
  int peeked = 0;
  
  private long peekedLong;
  
  private int peekedNumberLength;
  
  private String peekedString;
  
  private int pos = 0;
  
  private int[] stack;
  
  private int stackSize;
  
  private Strictness strictness = Strictness.LEGACY_STRICT;
  
  static {
    JsonReaderInternalAccess.INSTANCE = new JsonReaderInternalAccess() {
        public void promoteNameToValue(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader instanceof JsonTreeReader) {
            ((JsonTreeReader)param1JsonReader).promoteNameToValue();
            return;
          } 
          int j = param1JsonReader.peeked;
          int i = j;
          if (j == 0)
            i = param1JsonReader.doPeek(); 
          if (i == 13) {
            param1JsonReader.peeked = 9;
          } else if (i == 12) {
            param1JsonReader.peeked = 8;
          } else {
            if (i == 14) {
              param1JsonReader.peeked = 10;
              return;
            } 
            throw param1JsonReader.unexpectedTokenError("a name");
          } 
        }
      };
  }
  
  public JsonReader(Reader paramReader) {
    int[] arrayOfInt = new int[32];
    this.stack = arrayOfInt;
    this.stackSize = 1;
    arrayOfInt[0] = 6;
    this.pathNames = new String[32];
    this.pathIndices = new int[32];
    this.in = Objects.<Reader>requireNonNull(paramReader, "in == null");
  }
  
  private void checkLenient() throws MalformedJsonException {
    if (this.strictness == Strictness.LENIENT)
      return; 
    throw syntaxError("Use JsonReader.setStrictness(Strictness.LENIENT) to accept malformed JSON");
  }
  
  private void consumeNonExecutePrefix() throws IOException {
    nextNonWhitespace(true);
    int i = this.pos;
    this.pos = i - 1;
    if (i + 4 > this.limit && !fillBuffer(5))
      return; 
    i = this.pos;
    char[] arrayOfChar = this.buffer;
    if (arrayOfChar[i] == ')' && arrayOfChar[i + 1] == ']' && arrayOfChar[i + 2] == '}' && arrayOfChar[i + 3] == '\'' && arrayOfChar[i + 4] == '\n')
      this.pos = i + 5; 
  }
  
  private boolean fillBuffer(int paramInt) throws IOException {
    char[] arrayOfChar = this.buffer;
    int j = this.lineStart;
    int i = this.pos;
    this.lineStart = j - i;
    j = this.limit;
    if (j != i) {
      j -= i;
      this.limit = j;
      System.arraycopy(arrayOfChar, i, arrayOfChar, 0, j);
    } else {
      this.limit = 0;
    } 
    this.pos = 0;
    while (true) {
      Reader reader = this.in;
      i = this.limit;
      i = reader.read(arrayOfChar, i, arrayOfChar.length - i);
      if (i != -1) {
        j = this.limit + i;
        this.limit = j;
        i = paramInt;
        if (this.lineNumber == 0) {
          int k = this.lineStart;
          i = paramInt;
          if (k == 0) {
            i = paramInt;
            if (j > 0) {
              i = paramInt;
              if (arrayOfChar[0] == '﻿') {
                this.pos++;
                this.lineStart = k + 1;
                i = paramInt + 1;
              } 
            } 
          } 
        } 
        paramInt = i;
        if (j >= i)
          return true; 
        continue;
      } 
      return false;
    } 
  }
  
  private String getPath(boolean paramBoolean) {
    StringBuilder stringBuilder = new StringBuilder("$");
    byte b = 0;
    while (true) {
      int i = this.stackSize;
      if (b < i) {
        int k;
        String str;
        int j = this.stack[b];
        switch (j) {
          default:
            throw new AssertionError("Unknown scope value: " + j);
          case 3:
          case 4:
          case 5:
            stringBuilder.append('.');
            str = this.pathNames[b];
            if (str != null)
              stringBuilder.append(str); 
            break;
          case 1:
          case 2:
            k = this.pathIndices[b];
            j = k;
            if (paramBoolean) {
              j = k;
              if (k > 0) {
                j = k;
                if (b == i - 1)
                  j = k - 1; 
              } 
            } 
            stringBuilder.append('[').append(j).append(']');
            break;
          case 6:
          case 7:
          case 8:
            break;
        } 
        b++;
        continue;
      } 
      return stringBuilder.toString();
    } 
  }
  
  private boolean isLiteral(char paramChar) throws IOException {
    if (paramChar != '\t' && paramChar != '\n' && paramChar != '\f' && paramChar != '\r' && paramChar != ' ')
      if (paramChar != '#') {
        if (paramChar != ',')
          if (paramChar != '/' && paramChar != '=') {
            if (paramChar != '{' && paramChar != '}' && paramChar != ':')
              if (paramChar != ';') {
                switch (paramChar) {
                  default:
                    return true;
                  case '\\':
                    checkLenient();
                    break;
                  case '[':
                  case ']':
                    break;
                } 
                return false;
              }  
            return false;
          }  
        return false;
      }  
    return false;
  }
  
  private int nextNonWhitespace(boolean paramBoolean) throws IOException {
    char[] arrayOfChar = this.buffer;
    int i = this.pos;
    for (int j = this.limit;; j = k) {
      int m = i;
      int k = j;
      if (i == j) {
        this.pos = i;
        if (!fillBuffer(1)) {
          if (!paramBoolean)
            return -1; 
          throw new EOFException("End of input" + locationString());
        } 
        m = this.pos;
        k = this.limit;
      } 
      i = m + 1;
      j = arrayOfChar[m];
      if (j == 10) {
        this.lineNumber++;
        this.lineStart = i;
      } else if (j != 32 && j != 13 && j != 9) {
        if (j == 47) {
          this.pos = i;
          if (i == k) {
            this.pos = m;
            boolean bool = fillBuffer(2);
            this.pos++;
            if (!bool)
              return j; 
          } 
          checkLenient();
          k = this.pos;
          i = arrayOfChar[k];
          if (i != 42) {
            if (i != 47)
              return j; 
            this.pos = k + 1;
            skipToEndOfLine();
            i = this.pos;
            j = this.limit;
            continue;
          } 
          this.pos = k + 1;
          if (skipTo("*/")) {
            i = this.pos + 2;
            j = this.limit;
            continue;
          } 
          throw syntaxError("Unterminated comment");
        } 
        if (j == 35) {
          this.pos = i;
          checkLenient();
          skipToEndOfLine();
          i = this.pos;
          j = this.limit;
          continue;
        } 
        this.pos = i;
        return j;
      } 
    } 
  }
  
  private String nextQuotedValue(char paramChar) throws IOException {
    char[] arrayOfChar = this.buffer;
    for (StringBuilder stringBuilder = null;; stringBuilder = stringBuilder1) {
      StringBuilder stringBuilder1;
      int i = this.pos;
      int j = this.limit;
      label35: while (true) {
        int k = i;
        while (true) {
          int m = k;
          if (m < j) {
            k = m + 1;
            m = arrayOfChar[m];
            if (this.strictness != Strictness.STRICT || m >= 32) {
              if (m == paramChar) {
                this.pos = k;
                int n = k - i - 1;
                if (stringBuilder == null)
                  return new String(arrayOfChar, i, n); 
                stringBuilder.append(arrayOfChar, i, n);
                return stringBuilder.toString();
              } 
              if (m == 92) {
                this.pos = k;
                k -= i;
                StringBuilder stringBuilder2 = stringBuilder;
                if (stringBuilder == null)
                  stringBuilder2 = new StringBuilder(Math.max(k * 2, 16)); 
                stringBuilder2.append(arrayOfChar, i, k - 1);
                stringBuilder2.append(readEscapeCharacter());
                i = this.pos;
                j = this.limit;
                stringBuilder = stringBuilder2;
                continue label35;
              } 
              if (m == 10) {
                this.lineNumber++;
                this.lineStart = k;
              } 
              continue;
            } 
            throw syntaxError("Unescaped control characters (\\u0000-\\u001F) are not allowed in strict mode");
          } 
          stringBuilder1 = stringBuilder;
          if (stringBuilder == null)
            stringBuilder1 = new StringBuilder(Math.max((m - i) * 2, 16)); 
          stringBuilder1.append(arrayOfChar, i, m - i);
          this.pos = m;
          if (fillBuffer(1))
            break; 
          throw syntaxError("Unterminated string");
        } 
        break;
      } 
    } 
  }
  
  private String nextUnquotedValue() throws IOException {
    byte b;
    StringBuilder stringBuilder1;
    String str;
    StringBuilder stringBuilder2 = null;
    boolean bool = false;
    while (true) {
      b = 0;
      while (true) {
        int i = this.pos;
        if (i + b < this.limit) {
          i = this.buffer[i + b];
          if (i != 9 && i != 10 && i != 12 && i != 13 && i != 32)
            if (i != 35) {
              if (i != 44)
                if (i != 47 && i != 61) {
                  if (i != 123 && i != 125 && i != 58)
                    if (i != 59) {
                      switch (i) {
                        default:
                          b++;
                          continue;
                        case 92:
                          checkLenient();
                          break;
                        case 91:
                        case 93:
                          break;
                      } 
                    } else {
                    
                    }  
                } else {
                
                }  
            } else {
            
            }  
        } else if (b < this.buffer.length) {
          if (fillBuffer(b + 1))
            continue; 
        } else {
          StringBuilder stringBuilder = stringBuilder2;
          if (stringBuilder2 == null)
            stringBuilder = new StringBuilder(Math.max(b, 16)); 
          stringBuilder.append(this.buffer, this.pos, b);
          this.pos += b;
          stringBuilder2 = stringBuilder;
          break;
        } 
        stringBuilder1 = stringBuilder2;
        break;
      } 
      if (!fillBuffer(1)) {
        b = bool;
        break;
      } 
    } 
    if (stringBuilder1 == null) {
      str = new String(this.buffer, this.pos, b);
    } else {
      str = str.append(this.buffer, this.pos, b).toString();
    } 
    this.pos += b;
    return str;
  }
  
  private int peekKeyword() throws IOException {
    boolean bool;
    String str1;
    String str2;
    char c = this.buffer[this.pos];
    if (c == 't' || c == 'T') {
      str1 = "true";
      str2 = "TRUE";
      c = '\005';
    } else if (c == 'f' || c == 'F') {
      str1 = "false";
      str2 = "FALSE";
      c = '\006';
    } else if (c == 'n' || c == 'N') {
      str1 = "null";
      str2 = "NULL";
      c = '\007';
    } else {
      return 0;
    } 
    if (this.strictness != Strictness.STRICT) {
      bool = true;
    } else {
      bool = false;
    } 
    int i = str1.length();
    byte b = 0;
    while (b < i) {
      if (this.pos + b >= this.limit && !fillBuffer(b + 1))
        return 0; 
      char c1 = this.buffer[this.pos + b];
      if (c1 == str1.charAt(b) || (bool && c1 == str2.charAt(b))) {
        b++;
        continue;
      } 
      return 0;
    } 
    if ((this.pos + i < this.limit || fillBuffer(i + 1)) && isLiteral(this.buffer[this.pos + i]))
      return 0; 
    this.pos += i;
    this.peeked = c;
    return c;
  }
  
  private int peekNumber() throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: getfield buffer : [C
    //   4: astore #14
    //   6: aload_0
    //   7: getfield pos : I
    //   10: istore #5
    //   12: aload_0
    //   13: getfield limit : I
    //   16: istore #4
    //   18: iconst_0
    //   19: istore #7
    //   21: iconst_0
    //   22: istore_2
    //   23: iload_2
    //   24: istore #6
    //   26: iconst_1
    //   27: istore_3
    //   28: lconst_0
    //   29: lstore #10
    //   31: iload #5
    //   33: istore #9
    //   35: iload #4
    //   37: istore #8
    //   39: iload #5
    //   41: iload #7
    //   43: iadd
    //   44: iload #4
    //   46: if_icmpne -> 85
    //   49: iload #7
    //   51: aload #14
    //   53: arraylength
    //   54: if_icmpne -> 59
    //   57: iconst_0
    //   58: ireturn
    //   59: aload_0
    //   60: iload #7
    //   62: iconst_1
    //   63: iadd
    //   64: invokespecial fillBuffer : (I)Z
    //   67: ifne -> 73
    //   70: goto -> 304
    //   73: aload_0
    //   74: getfield pos : I
    //   77: istore #9
    //   79: aload_0
    //   80: getfield limit : I
    //   83: istore #8
    //   85: aload #14
    //   87: iload #9
    //   89: iload #7
    //   91: iadd
    //   92: caload
    //   93: istore_1
    //   94: iload_1
    //   95: bipush #43
    //   97: if_icmpeq -> 478
    //   100: iload_1
    //   101: bipush #69
    //   103: if_icmpeq -> 458
    //   106: iload_1
    //   107: bipush #101
    //   109: if_icmpeq -> 458
    //   112: iload_1
    //   113: bipush #45
    //   115: if_icmpeq -> 429
    //   118: iconst_3
    //   119: istore #4
    //   121: iload_1
    //   122: bipush #46
    //   124: if_icmpeq -> 416
    //   127: iload_1
    //   128: bipush #48
    //   130: if_icmplt -> 296
    //   133: iload_1
    //   134: bipush #57
    //   136: if_icmple -> 142
    //   139: goto -> 296
    //   142: iload_2
    //   143: iconst_1
    //   144: if_icmpeq -> 269
    //   147: iload_2
    //   148: ifne -> 154
    //   151: goto -> 269
    //   154: iload_2
    //   155: iconst_2
    //   156: if_icmpne -> 232
    //   159: lload #10
    //   161: lconst_0
    //   162: lcmp
    //   163: ifne -> 168
    //   166: iconst_0
    //   167: ireturn
    //   168: ldc2_w 10
    //   171: lload #10
    //   173: lmul
    //   174: iload_1
    //   175: bipush #48
    //   177: isub
    //   178: i2l
    //   179: lsub
    //   180: lstore #12
    //   182: lload #10
    //   184: ldc2_w -922337203685477580
    //   187: lcmp
    //   188: istore #4
    //   190: iload #4
    //   192: ifgt -> 217
    //   195: iload #4
    //   197: ifne -> 211
    //   200: lload #12
    //   202: lload #10
    //   204: lcmp
    //   205: ifge -> 211
    //   208: goto -> 217
    //   211: iconst_0
    //   212: istore #4
    //   214: goto -> 220
    //   217: iconst_1
    //   218: istore #4
    //   220: iload_3
    //   221: iload #4
    //   223: iand
    //   224: istore #5
    //   226: iload_2
    //   227: istore #4
    //   229: goto -> 283
    //   232: iload_2
    //   233: iconst_3
    //   234: if_icmpne -> 242
    //   237: iconst_4
    //   238: istore_2
    //   239: goto -> 293
    //   242: iload_2
    //   243: iconst_5
    //   244: if_icmpeq -> 263
    //   247: iload_2
    //   248: istore #4
    //   250: iload_3
    //   251: istore #5
    //   253: lload #10
    //   255: lstore #12
    //   257: iload_2
    //   258: bipush #6
    //   260: if_icmpne -> 283
    //   263: bipush #7
    //   265: istore_2
    //   266: goto -> 293
    //   269: iload_1
    //   270: bipush #48
    //   272: isub
    //   273: ineg
    //   274: i2l
    //   275: lstore #12
    //   277: iconst_2
    //   278: istore #4
    //   280: iload_3
    //   281: istore #5
    //   283: lload #12
    //   285: lstore #10
    //   287: iload #5
    //   289: istore_3
    //   290: iload #4
    //   292: istore_2
    //   293: goto -> 490
    //   296: aload_0
    //   297: iload_1
    //   298: invokespecial isLiteral : (C)Z
    //   301: ifne -> 414
    //   304: iload_2
    //   305: iconst_2
    //   306: if_icmpne -> 378
    //   309: iload_3
    //   310: ifeq -> 378
    //   313: lload #10
    //   315: ldc2_w -9223372036854775808
    //   318: lcmp
    //   319: ifne -> 327
    //   322: iload #6
    //   324: ifeq -> 378
    //   327: lload #10
    //   329: lconst_0
    //   330: lcmp
    //   331: ifne -> 339
    //   334: iload #6
    //   336: ifne -> 378
    //   339: iload #6
    //   341: ifeq -> 347
    //   344: goto -> 352
    //   347: lload #10
    //   349: lneg
    //   350: lstore #10
    //   352: aload_0
    //   353: lload #10
    //   355: putfield peekedLong : J
    //   358: aload_0
    //   359: aload_0
    //   360: getfield pos : I
    //   363: iload #7
    //   365: iadd
    //   366: putfield pos : I
    //   369: aload_0
    //   370: bipush #15
    //   372: putfield peeked : I
    //   375: bipush #15
    //   377: ireturn
    //   378: iload_2
    //   379: iconst_2
    //   380: if_icmpeq -> 399
    //   383: iload_2
    //   384: iconst_4
    //   385: if_icmpeq -> 399
    //   388: iload_2
    //   389: bipush #7
    //   391: if_icmpne -> 397
    //   394: goto -> 399
    //   397: iconst_0
    //   398: ireturn
    //   399: aload_0
    //   400: iload #7
    //   402: putfield peekedNumberLength : I
    //   405: aload_0
    //   406: bipush #16
    //   408: putfield peeked : I
    //   411: bipush #16
    //   413: ireturn
    //   414: iconst_0
    //   415: ireturn
    //   416: iload_2
    //   417: iconst_2
    //   418: if_icmpne -> 427
    //   421: iload #4
    //   423: istore_2
    //   424: goto -> 490
    //   427: iconst_0
    //   428: ireturn
    //   429: bipush #6
    //   431: istore #4
    //   433: iload_2
    //   434: ifne -> 445
    //   437: iconst_1
    //   438: istore_2
    //   439: iconst_1
    //   440: istore #6
    //   442: goto -> 490
    //   445: iload_2
    //   446: iconst_5
    //   447: if_icmpne -> 456
    //   450: iload #4
    //   452: istore_2
    //   453: goto -> 490
    //   456: iconst_0
    //   457: ireturn
    //   458: iload_2
    //   459: iconst_2
    //   460: if_icmpeq -> 473
    //   463: iload_2
    //   464: iconst_4
    //   465: if_icmpne -> 471
    //   468: goto -> 473
    //   471: iconst_0
    //   472: ireturn
    //   473: iconst_5
    //   474: istore_2
    //   475: goto -> 490
    //   478: bipush #6
    //   480: istore #4
    //   482: iload_2
    //   483: iconst_5
    //   484: if_icmpne -> 504
    //   487: iload #4
    //   489: istore_2
    //   490: iinc #7, 1
    //   493: iload #9
    //   495: istore #5
    //   497: iload #8
    //   499: istore #4
    //   501: goto -> 31
    //   504: iconst_0
    //   505: ireturn
  }
  
  private void push(int paramInt) {
    int i = this.stackSize;
    int[] arrayOfInt = this.stack;
    if (i == arrayOfInt.length) {
      i *= 2;
      this.stack = Arrays.copyOf(arrayOfInt, i);
      this.pathIndices = Arrays.copyOf(this.pathIndices, i);
      this.pathNames = Arrays.<String>copyOf(this.pathNames, i);
    } 
    arrayOfInt = this.stack;
    i = this.stackSize;
    this.stackSize = i + 1;
    arrayOfInt[i] = paramInt;
  }
  
  private char readEscapeCharacter() throws IOException {
    if (this.pos != this.limit || fillBuffer(1)) {
      char[] arrayOfChar = this.buffer;
      int i = this.pos;
      this.pos = i + 1;
      char c = arrayOfChar[i];
      if (c != '\n') {
        if (c != '"') {
          if (c != '\'') {
            if (c != '/' && c != '\\') {
              if (c != 'b') {
                if (c != 'f') {
                  if (c != 'n') {
                    if (c != 'r') {
                      if (c != 't') {
                        if (c == 'u') {
                          if (i + 5 <= this.limit || fillBuffer(4)) {
                            int k = this.pos;
                            int j = 0;
                            i = k;
                            while (true) {
                              int m = i;
                              if (m < k + 4) {
                                i = this.buffer[m];
                                if (i >= 48 && i <= 57) {
                                  i -= 48;
                                } else if (i >= 97 && i <= 102) {
                                  i -= 87;
                                } else if (i >= 65) {
                                  if (i <= 70) {
                                    i -= 55;
                                  } else {
                                    continue;
                                  } 
                                } else {
                                  throw syntaxError("Malformed Unicode escape \\u".concat(new String(this.buffer, this.pos, 4)));
                                } 
                                j = (j << 4) + i;
                                i = m + 1;
                                continue;
                              } 
                              this.pos += 4;
                              return (char)j;
                            } 
                          } 
                          throw syntaxError("Unterminated escape sequence");
                        } 
                        throw syntaxError("Invalid escape sequence");
                      } 
                      return '\t';
                    } 
                    return '\r';
                  } 
                  return '\n';
                } 
                return '\f';
              } 
              return '\b';
            } 
            return c;
          } 
        } else {
          return c;
        } 
      } else if (this.strictness != Strictness.STRICT) {
        this.lineNumber++;
        this.lineStart = this.pos;
      } else {
        throw syntaxError("Cannot escape a newline character in strict mode");
      } 
      if (this.strictness == Strictness.STRICT)
        throw syntaxError("Invalid escaped character \"'\" in strict mode"); 
      return c;
    } 
    throw syntaxError("Unterminated escape sequence");
  }
  
  private void skipQuotedValue(char paramChar) throws IOException {
    char[] arrayOfChar = this.buffer;
    while (true) {
      int i = this.pos;
      int j = this.limit;
      while (i < j) {
        int k = i + 1;
        i = arrayOfChar[i];
        if (i == paramChar) {
          this.pos = k;
          return;
        } 
        if (i == 92) {
          this.pos = k;
          readEscapeCharacter();
          i = this.pos;
          j = this.limit;
          continue;
        } 
        if (i == 10) {
          this.lineNumber++;
          this.lineStart = k;
        } 
        i = k;
      } 
      this.pos = i;
      if (fillBuffer(1))
        continue; 
      throw syntaxError("Unterminated string");
    } 
  }
  
  private boolean skipTo(String paramString) throws IOException {
    int i = paramString.length();
    label20: while (true) {
      int j = this.pos;
      int k = this.limit;
      byte b = 0;
      if (j + i <= k || fillBuffer(i)) {
        char[] arrayOfChar = this.buffer;
        j = this.pos;
        if (arrayOfChar[j] == '\n') {
          this.lineNumber++;
          this.lineStart = j + 1;
          continue;
        } 
        while (b < i) {
          if (this.buffer[this.pos + b] != paramString.charAt(b)) {
            this.pos++;
            continue label20;
          } 
          b++;
        } 
        return true;
      } 
      return false;
    } 
  }
  
  private void skipToEndOfLine() throws IOException {
    while (this.pos < this.limit || fillBuffer(1)) {
      char[] arrayOfChar = this.buffer;
      int j = this.pos;
      int i = j + 1;
      this.pos = i;
      j = arrayOfChar[j];
      if (j == 10) {
        this.lineNumber++;
        this.lineStart = i;
        break;
      } 
      if (j == 13)
        break; 
    } 
  }
  
  private void skipUnquotedValue() throws IOException {
    do {
      byte b = 0;
      while (true) {
        int i = this.pos;
        if (i + b < this.limit) {
          i = this.buffer[i + b];
          if (i != 9 && i != 10 && i != 12 && i != 13 && i != 32)
            if (i != 35) {
              if (i != 44)
                if (i != 47 && i != 61) {
                  if (i != 123 && i != 125 && i != 58)
                    if (i != 59) {
                      switch (i) {
                        default:
                          b++;
                          continue;
                        case 92:
                          checkLenient();
                          break;
                        case 91:
                        case 93:
                          break;
                      } 
                    } else {
                    
                    }  
                } else {
                
                }  
            } else {
            
            }  
          this.pos += b;
          return;
        } 
        this.pos = i + b;
        break;
      } 
    } while (fillBuffer(1));
  }
  
  private MalformedJsonException syntaxError(String paramString) throws MalformedJsonException {
    throw new MalformedJsonException(paramString + locationString() + "\nSee " + TroubleshootingGuide.createUrl("malformed-json"));
  }
  
  private IllegalStateException unexpectedTokenError(String paramString) throws IOException {
    String str;
    if (peek() == JsonToken.NULL) {
      str = "adapter-not-null-safe";
    } else {
      str = "unexpected-json-structure";
    } 
    return new IllegalStateException("Expected " + paramString + " but was " + peek() + locationString() + "\nSee " + TroubleshootingGuide.createUrl(str));
  }
  
  public void beginArray() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 3) {
      push(1);
      this.pathIndices[this.stackSize - 1] = 0;
      this.peeked = 0;
      return;
    } 
    throw unexpectedTokenError("BEGIN_ARRAY");
  }
  
  public void beginObject() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 1) {
      push(3);
      this.peeked = 0;
      return;
    } 
    throw unexpectedTokenError("BEGIN_OBJECT");
  }
  
  public void close() throws IOException {
    this.peeked = 0;
    this.stack[0] = 8;
    this.stackSize = 1;
    this.in.close();
  }
  
  int doPeek() throws IOException {
    int[] arrayOfInt = this.stack;
    int j = this.stackSize;
    int i = arrayOfInt[j - 1];
    if (i == 1) {
      arrayOfInt[j - 1] = 2;
    } else if (i == 2) {
      j = nextNonWhitespace(true);
      if (j != 44) {
        if (j != 59) {
          if (j == 93) {
            this.peeked = 4;
            return 4;
          } 
          throw syntaxError("Unterminated array");
        } 
        checkLenient();
      } 
    } else {
      if (i == 3 || i == 5) {
        arrayOfInt[j - 1] = 4;
        if (i == 5) {
          j = nextNonWhitespace(true);
          if (j != 44) {
            if (j != 59) {
              if (j == 125) {
                this.peeked = 2;
                return 2;
              } 
              throw syntaxError("Unterminated object");
            } 
            checkLenient();
          } 
        } 
        j = nextNonWhitespace(true);
        if (j != 34) {
          if (j != 39) {
            if (j != 125) {
              checkLenient();
              this.pos--;
              if (isLiteral((char)j)) {
                this.peeked = 14;
                return 14;
              } 
              throw syntaxError("Expected name");
            } 
            if (i != 5) {
              this.peeked = 2;
              return 2;
            } 
            throw syntaxError("Expected name");
          } 
          checkLenient();
          this.peeked = 12;
          return 12;
        } 
        this.peeked = 13;
        return 13;
      } 
      if (i == 4) {
        arrayOfInt[j - 1] = 5;
        j = nextNonWhitespace(true);
        if (j != 58)
          if (j == 61) {
            checkLenient();
            if (this.pos < this.limit || fillBuffer(1)) {
              char[] arrayOfChar = this.buffer;
              j = this.pos;
              if (arrayOfChar[j] == '>')
                this.pos = j + 1; 
            } 
          } else {
            throw syntaxError("Expected ':'");
          }  
      } else if (i == 6) {
        if (this.strictness == Strictness.LENIENT)
          consumeNonExecutePrefix(); 
        this.stack[this.stackSize - 1] = 7;
      } else if (i == 7) {
        if (nextNonWhitespace(false) == -1) {
          this.peeked = 17;
          return 17;
        } 
        checkLenient();
        this.pos--;
      } else if (i == 8) {
        throw new IllegalStateException("JsonReader is closed");
      } 
    } 
    j = nextNonWhitespace(true);
    if (j != 34) {
      if (j != 39) {
        if (j != 44 && j != 59)
          if (j != 91) {
            if (j != 93) {
              if (j != 123) {
                this.pos--;
                i = peekKeyword();
                if (i != 0)
                  return i; 
                i = peekNumber();
                if (i != 0)
                  return i; 
                if (isLiteral(this.buffer[this.pos])) {
                  checkLenient();
                  this.peeked = 10;
                  return 10;
                } 
                throw syntaxError("Expected value");
              } 
              this.peeked = 1;
              return 1;
            } 
            if (i == 1) {
              this.peeked = 4;
              return 4;
            } 
          } else {
            this.peeked = 3;
            return 3;
          }  
        if (i == 1 || i == 2) {
          checkLenient();
          this.pos--;
          this.peeked = 7;
          return 7;
        } 
        throw syntaxError("Unexpected value");
      } 
      checkLenient();
      this.peeked = 8;
      return 8;
    } 
    this.peeked = 9;
    return 9;
  }
  
  public void endArray() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 4) {
      i = this.stackSize;
      this.stackSize = i - 1;
      int[] arrayOfInt = this.pathIndices;
      i -= 2;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      this.peeked = 0;
      return;
    } 
    throw unexpectedTokenError("END_ARRAY");
  }
  
  public void endObject() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 2) {
      j = this.stackSize;
      i = j - 1;
      this.stackSize = i;
      this.pathNames[i] = null;
      int[] arrayOfInt = this.pathIndices;
      i = j - 2;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      this.peeked = 0;
      return;
    } 
    throw unexpectedTokenError("END_OBJECT");
  }
  
  public String getPath() {
    return getPath(false);
  }
  
  public String getPreviousPath() {
    return getPath(true);
  }
  
  public final Strictness getStrictness() {
    return this.strictness;
  }
  
  public boolean hasNext() throws IOException {
    boolean bool;
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i != 2 && i != 4 && i != 17) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final boolean isLenient() {
    boolean bool;
    if (this.strictness == Strictness.LENIENT) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  String locationString() {
    int j = this.lineNumber;
    int i = this.pos;
    int k = this.lineStart;
    return " at line " + (j + 1) + " column " + (i - k + 1) + " path " + getPath();
  }
  
  public boolean nextBoolean() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 5) {
      this.peeked = 0;
      int[] arrayOfInt = this.pathIndices;
      i = this.stackSize - 1;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      return true;
    } 
    if (i == 6) {
      this.peeked = 0;
      int[] arrayOfInt = this.pathIndices;
      i = this.stackSize - 1;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      return false;
    } 
    throw unexpectedTokenError("a boolean");
  }
  
  public double nextDouble() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 15) {
      this.peeked = 0;
      int[] arrayOfInt = this.pathIndices;
      i = this.stackSize - 1;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      return this.peekedLong;
    } 
    if (i == 16) {
      this.peekedString = new String(this.buffer, this.pos, this.peekedNumberLength);
      this.pos += this.peekedNumberLength;
    } else if (i == 8 || i == 9) {
      byte b;
      if (i == 8) {
        b = 39;
      } else {
        b = 34;
      } 
      this.peekedString = nextQuotedValue(b);
    } else if (i == 10) {
      this.peekedString = nextUnquotedValue();
    } else if (i != 11) {
      throw unexpectedTokenError("a double");
    } 
    this.peeked = 11;
    double d = Double.parseDouble(this.peekedString);
    if (this.strictness == Strictness.LENIENT || (!Double.isNaN(d) && !Double.isInfinite(d))) {
      this.peekedString = null;
      this.peeked = 0;
      int[] arrayOfInt = this.pathIndices;
      i = this.stackSize - 1;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      return d;
    } 
    throw syntaxError("JSON forbids NaN and infinities: " + d);
  }
  
  public int nextInt() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 15) {
      long l = this.peekedLong;
      i = (int)l;
      if (l == i) {
        this.peeked = 0;
        int[] arrayOfInt = this.pathIndices;
        j = this.stackSize - 1;
        arrayOfInt[j] = arrayOfInt[j] + 1;
        return i;
      } 
      throw new NumberFormatException("Expected an int but was " + this.peekedLong + locationString());
    } 
    if (i == 16) {
      this.peekedString = new String(this.buffer, this.pos, this.peekedNumberLength);
      this.pos += this.peekedNumberLength;
    } else if (i == 8 || i == 9 || i == 10) {
      if (i == 10) {
        this.peekedString = nextUnquotedValue();
      } else {
        byte b;
        if (i == 8) {
          b = 39;
        } else {
          b = 34;
        } 
        this.peekedString = nextQuotedValue(b);
      } 
      try {
        i = Integer.parseInt(this.peekedString);
        this.peeked = 0;
        int[] arrayOfInt = this.pathIndices;
        j = this.stackSize - 1;
        arrayOfInt[j] = arrayOfInt[j] + 1;
        return i;
      } catch (NumberFormatException numberFormatException) {}
    } else {
      throw unexpectedTokenError("an int");
    } 
    this.peeked = 11;
    double d = Double.parseDouble(this.peekedString);
    j = (int)d;
    if (j == d) {
      this.peekedString = null;
      this.peeked = 0;
      int[] arrayOfInt = this.pathIndices;
      i = this.stackSize - 1;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      return j;
    } 
    throw new NumberFormatException("Expected an int but was " + this.peekedString + locationString());
  }
  
  public long nextLong() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 15) {
      this.peeked = 0;
      int[] arrayOfInt = this.pathIndices;
      i = this.stackSize - 1;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      return this.peekedLong;
    } 
    if (i == 16) {
      this.peekedString = new String(this.buffer, this.pos, this.peekedNumberLength);
      this.pos += this.peekedNumberLength;
    } else if (i == 8 || i == 9 || i == 10) {
      if (i == 10) {
        this.peekedString = nextUnquotedValue();
      } else {
        byte b;
        if (i == 8) {
          b = 39;
        } else {
          b = 34;
        } 
        this.peekedString = nextQuotedValue(b);
      } 
      try {
        long l1 = Long.parseLong(this.peekedString);
        this.peeked = 0;
        int[] arrayOfInt = this.pathIndices;
        i = this.stackSize - 1;
        arrayOfInt[i] = arrayOfInt[i] + 1;
        return l1;
      } catch (NumberFormatException numberFormatException) {}
    } else {
      throw unexpectedTokenError("a long");
    } 
    this.peeked = 11;
    double d = Double.parseDouble(this.peekedString);
    long l = (long)d;
    if (l == d) {
      this.peekedString = null;
      this.peeked = 0;
      int[] arrayOfInt = this.pathIndices;
      i = this.stackSize - 1;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      return l;
    } 
    throw new NumberFormatException("Expected a long but was " + this.peekedString + locationString());
  }
  
  public String nextName() throws IOException {
    String str;
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 14) {
      str = nextUnquotedValue();
    } else if (i == 12) {
      str = nextQuotedValue('\'');
    } else {
      if (i == 13) {
        str = nextQuotedValue('"');
        this.peeked = 0;
        this.pathNames[this.stackSize - 1] = str;
        return str;
      } 
      throw unexpectedTokenError("a name");
    } 
    this.peeked = 0;
    this.pathNames[this.stackSize - 1] = str;
    return str;
  }
  
  public void nextNull() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 7) {
      this.peeked = 0;
      int[] arrayOfInt = this.pathIndices;
      i = this.stackSize - 1;
      arrayOfInt[i] = arrayOfInt[i] + 1;
      return;
    } 
    throw unexpectedTokenError("null");
  }
  
  public String nextString() throws IOException {
    String str;
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    if (i == 10) {
      str = nextUnquotedValue();
    } else if (i == 8) {
      str = nextQuotedValue('\'');
    } else if (i == 9) {
      str = nextQuotedValue('"');
    } else if (i == 11) {
      str = this.peekedString;
      this.peekedString = null;
    } else if (i == 15) {
      str = Long.toString(this.peekedLong);
    } else {
      if (i == 16) {
        str = new String(this.buffer, this.pos, this.peekedNumberLength);
        this.pos += this.peekedNumberLength;
        this.peeked = 0;
        int[] arrayOfInt1 = this.pathIndices;
        i = this.stackSize - 1;
        arrayOfInt1[i] = arrayOfInt1[i] + 1;
        return str;
      } 
      throw unexpectedTokenError("a string");
    } 
    this.peeked = 0;
    int[] arrayOfInt = this.pathIndices;
    i = this.stackSize - 1;
    arrayOfInt[i] = arrayOfInt[i] + 1;
    return str;
  }
  
  public JsonToken peek() throws IOException {
    int j = this.peeked;
    int i = j;
    if (j == 0)
      i = doPeek(); 
    switch (i) {
      default:
        throw new AssertionError();
      case 17:
        return JsonToken.END_DOCUMENT;
      case 15:
      case 16:
        return JsonToken.NUMBER;
      case 12:
      case 13:
      case 14:
        return JsonToken.NAME;
      case 8:
      case 9:
      case 10:
      case 11:
        return JsonToken.STRING;
      case 7:
        return JsonToken.NULL;
      case 5:
      case 6:
        return JsonToken.BOOLEAN;
      case 4:
        return JsonToken.END_ARRAY;
      case 3:
        return JsonToken.BEGIN_ARRAY;
      case 2:
        return JsonToken.END_OBJECT;
      case 1:
        break;
    } 
    return JsonToken.BEGIN_OBJECT;
  }
  
  @Deprecated
  public final void setLenient(boolean paramBoolean) {
    Strictness strictness;
    if (paramBoolean) {
      strictness = Strictness.LENIENT;
    } else {
      strictness = Strictness.LEGACY_STRICT;
    } 
    setStrictness(strictness);
  }
  
  public final void setStrictness(Strictness paramStrictness) {
    Objects.requireNonNull(paramStrictness);
    this.strictness = paramStrictness;
  }
  
  public void skipValue() throws IOException {
    int i = 0;
    while (true) {
      int k = this.peeked;
      int j = k;
      if (k == 0)
        j = doPeek(); 
      switch (j) {
        default:
          j = i;
          break;
        case 17:
          return;
        case 16:
          this.pos += this.peekedNumberLength;
          j = i;
          break;
        case 14:
          skipUnquotedValue();
          j = i;
          if (!i) {
            this.pathNames[this.stackSize - 1] = "<skipped>";
            j = i;
          } 
          break;
        case 13:
          skipQuotedValue('"');
          j = i;
          if (!i) {
            this.pathNames[this.stackSize - 1] = "<skipped>";
            j = i;
          } 
          break;
        case 12:
          skipQuotedValue('\'');
          j = i;
          if (!i) {
            this.pathNames[this.stackSize - 1] = "<skipped>";
            j = i;
          } 
          break;
        case 10:
          skipUnquotedValue();
          j = i;
          break;
        case 9:
          skipQuotedValue('"');
          j = i;
          break;
        case 8:
          skipQuotedValue('\'');
          j = i;
          break;
        case 4:
          this.stackSize--;
          j = i - 1;
          break;
        case 3:
          push(1);
          j = i + 1;
          break;
        case 2:
          if (i == 0)
            this.pathNames[this.stackSize - 1] = null; 
          this.stackSize--;
          j = i - 1;
          break;
        case 1:
          push(3);
          j = i + 1;
          break;
      } 
      this.peeked = 0;
      i = j;
      if (j <= 0) {
        int[] arrayOfInt = this.pathIndices;
        j = this.stackSize - 1;
        arrayOfInt[j] = arrayOfInt[j] + 1;
        return;
      } 
    } 
  }
  
  public String toString() {
    return getClass().getSimpleName() + locationString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\stream\JsonReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */