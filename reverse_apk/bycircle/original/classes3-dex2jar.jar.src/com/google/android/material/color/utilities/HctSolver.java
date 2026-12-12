package com.google.android.material.color.utilities;

public class HctSolver {
  static final double[] CRITICAL_PLANES;
  
  static final double[][] LINRGB_FROM_SCALED_DISCOUNT;
  
  static final double[][] SCALED_DISCOUNT_FROM_LINRGB;
  
  static final double[] Y_FROM_LINRGB;
  
  static {
    double[] arrayOfDouble = { 1.0146692491640572E-4D, 5.364214359186694E-4D, 0.0032979401770712076D };
    SCALED_DISCOUNT_FROM_LINRGB = new double[][] { { 0.001200833568784504D, 0.002389694492170889D, 2.795742885861124E-4D }, { 5.891086651375999E-4D, 0.0029785502573438758D, 3.270666104008398E-4D }, arrayOfDouble };
    LINRGB_FROM_SCALED_DISCOUNT = new double[][] { { 1373.2198709594231D, -1100.4251190754821D, -7.278681089101213D }, { -271.815969077903D, 559.6580465940733D, -32.46047482791194D }, { 1.9622899599665666D, -57.173814538844006D, 308.7233197812385D } };
    Y_FROM_LINRGB = new double[] { 0.2126D, 0.7152D, 0.0722D };
    CRITICAL_PLANES = new double[] { 
        0.015176349177441876D, 0.045529047532325624D, 0.07588174588720938D, 0.10623444424209313D, 0.13658714259697685D, 0.16693984095186062D, 0.19729253930674434D, 0.2276452376616281D, 0.2579979360165119D, 0.28835063437139563D, 
        0.3188300904430532D, 0.350925934958123D, 0.3848314933096426D, 0.42057480301049466D, 0.458183274052838D, 0.4976837250274023D, 0.5391024159806381D, 0.5824650784040898D, 0.6277969426914107D, 0.6751227633498623D, 
        0.7244668422128921D, 0.775853049866786D, 0.829304845476233D, 0.8848452951698498D, 0.942497089126609D, 1.0022825574869039D, 1.0642236851973577D, 1.1283421258858297D, 1.1946592148522128D, 1.2631959812511864D, 
        1.3339731595349034D, 1.407011200216447D, 1.4823302800086415D, 1.5599503113873272D, 1.6398909516233677D, 1.7221716113234105D, 1.8068114625156377D, 1.8938294463134073D, 1.9832442801866852D, 2.075074464868551D, 
        2.1693382909216234D, 2.2660538449872063D, 2.36523901573795D, 2.4669114995532007D, 2.5710888059345764D, 2.6777882626779785D, 2.7870270208169257D, 2.898822059350997D, 3.0131901897720907D, 3.1301480604002863D, 
        3.2497121605402226D, 3.3718988244681087D, 3.4967242352587946D, 3.624204428461639D, 3.754355295633311D, 3.887192587735158D, 4.022731918402185D, 4.160988767090289D, 4.301978482107941D, 4.445716283538092D, 
        4.592217266055746D, 4.741496401646282D, 4.893568542229298D, 5.048448422192488D, 5.20615066083972D, 5.3666897647573375D, 5.5300801301023865D, 5.696336044816294D, 5.865471690767354D, 6.037501145825082D, 
        6.212438385869475D, 6.390297286737924D, 6.571091626112461D, 6.7548350853498045D, 6.941541251256611D, 7.131223617812143D, 7.323895587840543D, 7.5195704746346665D, 7.7182615035334345D, 7.919981813454504D, 
        8.124744458384042D, 8.332562408825165D, 8.543448553206703D, 8.757415699253682D, 8.974476575321063D, 9.194643831691977D, 9.417930041841839D, 9.644347703669503D, 9.873909240696694D, 10.106627003236781D, 
        10.342513269534024D, 10.58158024687427D, 10.8238400726681D, 11.069304815507364D, 11.317986476196008D, 11.569896988756009D, 11.825048221409341D, 12.083451977536606D, 12.345119996613247D, 12.610063955123938D, 
        12.878295467455942D, 13.149826086772048D, 13.42466730586372D, 13.702830557985108D, 13.984327217668513D, 14.269168601521828D, 14.55736596900856D, 14.848930523210871D, 15.143873411576273D, 15.44220572664832D, 
        15.743938506781891D, 16.04908273684337D, 16.35764934889634D, 16.66964922287304D, 16.985093187232053D, 17.30399201960269D, 17.62635644741625D, 17.95219714852476D, 18.281524751807332D, 18.614349837764564D, 
        18.95068293910138D, 19.290534541298456D, 19.633915083172692D, 19.98083495742689D, 20.331304511189067D, 20.685334046541502D, 21.042933821039977D, 21.404114048223256D, 21.76888489811322D, 22.137256497705877D, 
        22.50923893145328D, 22.884842241736916D, 23.264076429332462D, 23.6469514538663D, 24.033477234264016D, 24.42366364919083D, 24.817520537484558D, 25.21505769858089D, 25.61628489293138D, 26.021211842414342D, 
        26.429848230738664D, 26.842203703840827D, 27.258287870275353D, 27.678110301598522D, 28.10168053274597D, 28.529008062403893D, 28.96010235337422D, 29.39497283293396D, 29.83362889318845D, 30.276079891419332D, 
        30.722335150426627D, 31.172403958865512D, 31.62629557157785D, 32.08401920991837D, 32.54558406207592D, 33.010999283389665D, 33.4802739966603D, 33.953417292456834D, 34.430438229418264D, 34.911345834551085D, 
        35.39614910352207D, 35.88485700094671D, 36.37747846067349D, 36.87402238606382D, 37.37449765026789D, 37.87891309649659D, 38.38727753828926D, 38.89959975977785D, 39.41588851594697D, 39.93615253289054D, 
        40.460400508064545D, 40.98864111053629D, 41.520882981230194D, 42.05713473317016D, 42.597404951718396D, 43.141702194811224D, 43.6900349931913D, 44.24241185063697D, 44.798841244188324D, 45.35933162437017D, 
        45.92389141541209D, 46.49252901546552D, 47.065252796817916D, 47.64207110610409D, 48.22299226451468D, 48.808024568002054D, 49.3971762874833D, 49.9904556690408D, 50.587870934119984D, 51.189430279724725D, 
        51.79514187861014D, 52.40501387947288D, 53.0190544071392D, 53.637271562750364D, 54.259673423945976D, 54.88626804504493D, 55.517063457223934D, 56.15206766869424D, 56.79128866487574D, 57.43473440856916D, 
        58.08241284012621D, 58.734331877617365D, 59.39049941699807D, 60.05092333227251D, 60.715611475655585D, 61.38457167773311D, 62.057811747619894D, 62.7353394731159D, 63.417162620860914D, 64.10328893648692D, 
        64.79372614476921D, 65.48848194977529D, 66.18756403501224D, 66.89098006357258D, 67.59873767827808D, 68.31084450182222D, 69.02730813691093D, 69.74813616640164D, 70.47333615344107D, 71.20291564160104D, 
        71.93688215501312D, 72.67524319850172D, 73.41800625771542D, 74.16517879925733D, 74.9167682708136D, 75.67278210128072D, 76.43322770089146D, 77.1981124613393D, 77.96744375590167D, 78.74122893956174D, 
        79.51947534912904D, 80.30219030335869D, 81.08938110306934D, 81.88105503125999D, 82.67721935322541D, 83.4778813166706D, 84.28304815182372D, 85.09272707154808D, 85.90692527145302D, 86.72564993000343D, 
        87.54890820862819D, 88.3767072518277D, 89.2090541872801D, 90.04595612594655D, 90.88742016217518D, 91.73345337380438D, 92.58406282226491D, 93.43925555268066D, 94.29903859396902D, 95.16341895893969D, 
        96.03240364439274D, 96.9059996312159D, 97.78421388448044D, 98.6670533535366D, 99.55452497210776D };
  }
  
  static boolean areInCyclicOrder(double paramDouble1, double paramDouble2, double paramDouble3) {
    boolean bool;
    if (sanitizeRadians(paramDouble2 - paramDouble1) < sanitizeRadians(paramDouble3 - paramDouble1)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static double[] bisectToLimit(double paramDouble1, double paramDouble2) {
    double[][] arrayOfDouble = bisectToSegment(paramDouble1, paramDouble2);
    double[] arrayOfDouble1 = arrayOfDouble[0];
    paramDouble1 = hueOf(arrayOfDouble1);
    double[] arrayOfDouble2 = arrayOfDouble[1];
    byte b = 0;
    while (b < 3) {
      double d2 = arrayOfDouble1[b];
      double d3 = arrayOfDouble2[b];
      double[] arrayOfDouble4 = arrayOfDouble2;
      double[] arrayOfDouble3 = arrayOfDouble1;
      double d1 = paramDouble1;
      if (d2 != d3) {
        if (d2 < d3) {
          j = criticalPlaneBelow(trueDelinearized(d2));
          i = criticalPlaneAbove(trueDelinearized(arrayOfDouble2[b]));
        } else {
          j = criticalPlaneAbove(trueDelinearized(d2));
          i = criticalPlaneBelow(trueDelinearized(arrayOfDouble2[b]));
        } 
        int m = 0;
        int k = j;
        int j = i;
        int i = m;
        while (true) {
          arrayOfDouble4 = arrayOfDouble2;
          arrayOfDouble3 = arrayOfDouble1;
          d1 = paramDouble1;
          if (i < 8) {
            if (Math.abs(j - k) <= 1) {
              arrayOfDouble4 = arrayOfDouble2;
              arrayOfDouble3 = arrayOfDouble1;
              d1 = paramDouble1;
              break;
            } 
            m = (int)Math.floor((k + j) / 2.0D);
            arrayOfDouble3 = setCoordinate(arrayOfDouble1, CRITICAL_PLANES[m], arrayOfDouble2, b);
            d1 = hueOf(arrayOfDouble3);
            if (areInCyclicOrder(paramDouble1, paramDouble2, d1)) {
              arrayOfDouble2 = arrayOfDouble3;
              j = m;
            } else {
              arrayOfDouble1 = arrayOfDouble3;
              paramDouble1 = d1;
              k = m;
            } 
            i++;
            continue;
          } 
          break;
        } 
      } 
      b++;
      arrayOfDouble2 = arrayOfDouble4;
      arrayOfDouble1 = arrayOfDouble3;
      paramDouble1 = d1;
    } 
    return midpoint(arrayOfDouble1, arrayOfDouble2);
  }
  
  static double[][] bisectToSegment(double paramDouble1, double paramDouble2) {
    // Byte code:
    //   0: iconst_3
    //   1: newarray double
    //   3: astore #22
    //   5: aload #22
    //   7: iconst_0
    //   8: ldc2_w -1.0
    //   11: dastore
    //   12: aload #22
    //   14: iconst_1
    //   15: ldc2_w -1.0
    //   18: dastore
    //   19: aload #22
    //   21: iconst_2
    //   22: ldc2_w -1.0
    //   25: dastore
    //   26: aload #22
    //   28: astore #21
    //   30: iconst_0
    //   31: istore #16
    //   33: iconst_0
    //   34: istore #15
    //   36: dconst_0
    //   37: dstore #12
    //   39: dconst_0
    //   40: dstore #10
    //   42: iconst_1
    //   43: istore #14
    //   45: iload #16
    //   47: bipush #12
    //   49: if_icmpge -> 249
    //   52: dload_0
    //   53: iload #16
    //   55: invokestatic nthVertex : (DI)[D
    //   58: astore #20
    //   60: aload #20
    //   62: iconst_0
    //   63: daload
    //   64: dconst_0
    //   65: dcmpg
    //   66: ifge -> 92
    //   69: aload #22
    //   71: astore #18
    //   73: aload #21
    //   75: astore #19
    //   77: iload #15
    //   79: istore #17
    //   81: dload #12
    //   83: dstore #4
    //   85: dload #10
    //   87: dstore #6
    //   89: goto -> 223
    //   92: aload #20
    //   94: invokestatic hueOf : ([D)D
    //   97: dstore #8
    //   99: iload #15
    //   101: ifne -> 126
    //   104: iconst_1
    //   105: istore #17
    //   107: aload #20
    //   109: astore #18
    //   111: aload #18
    //   113: astore #19
    //   115: dload #8
    //   117: dstore #4
    //   119: dload #4
    //   121: dstore #6
    //   123: goto -> 223
    //   126: iload #14
    //   128: ifne -> 163
    //   131: aload #22
    //   133: astore #18
    //   135: aload #21
    //   137: astore #19
    //   139: iload #15
    //   141: istore #17
    //   143: dload #12
    //   145: dstore #4
    //   147: dload #10
    //   149: dstore #6
    //   151: dload #12
    //   153: dload #8
    //   155: dload #10
    //   157: invokestatic areInCyclicOrder : (DDD)Z
    //   160: ifeq -> 223
    //   163: dload #12
    //   165: dload_2
    //   166: dload #8
    //   168: invokestatic areInCyclicOrder : (DDD)Z
    //   171: ifeq -> 200
    //   174: iconst_0
    //   175: istore #14
    //   177: aload #20
    //   179: astore #19
    //   181: dload #8
    //   183: dstore #6
    //   185: aload #22
    //   187: astore #18
    //   189: iload #15
    //   191: istore #17
    //   193: dload #12
    //   195: dstore #4
    //   197: goto -> 223
    //   200: iconst_0
    //   201: istore #14
    //   203: aload #20
    //   205: astore #18
    //   207: dload #8
    //   209: dstore #4
    //   211: dload #10
    //   213: dstore #6
    //   215: iload #15
    //   217: istore #17
    //   219: aload #21
    //   221: astore #19
    //   223: iinc #16, 1
    //   226: aload #18
    //   228: astore #22
    //   230: aload #19
    //   232: astore #21
    //   234: iload #17
    //   236: istore #15
    //   238: dload #4
    //   240: dstore #12
    //   242: dload #6
    //   244: dstore #10
    //   246: goto -> 45
    //   249: iconst_2
    //   250: anewarray [D
    //   253: dup
    //   254: iconst_0
    //   255: aload #22
    //   257: aastore
    //   258: dup
    //   259: iconst_1
    //   260: aload #21
    //   262: aastore
    //   263: areturn
  }
  
  static double chromaticAdaptation(double paramDouble) {
    double d = Math.pow(Math.abs(paramDouble), 0.42D);
    return MathUtils.signum(paramDouble) * 400.0D * d / (d + 27.13D);
  }
  
  static int criticalPlaneAbove(double paramDouble) {
    return (int)Math.ceil(paramDouble - 0.5D);
  }
  
  static int criticalPlaneBelow(double paramDouble) {
    return (int)Math.floor(paramDouble - 0.5D);
  }
  
  static int findResultByJ(double paramDouble1, double paramDouble2, double paramDouble3) {
    double d1 = Math.sqrt(paramDouble3) * 11.0D;
    ViewingConditions viewingConditions = ViewingConditions.DEFAULT;
    double d2 = 1.0D / Math.pow(1.64D - Math.pow(0.29D, viewingConditions.getN()), 0.73D);
    double d5 = Math.cos(paramDouble1 + 2.0D);
    double d6 = viewingConditions.getNc();
    double d3 = viewingConditions.getNcb();
    double d4 = Math.sin(paramDouble1);
    double d7 = Math.cos(paramDouble1);
    byte b = 0;
    paramDouble1 = d2;
    while (b < 5) {
      double d8 = d1 / 100.0D;
      if (paramDouble2 == 0.0D || d1 == 0.0D) {
        d2 = 0.0D;
      } else {
        d2 = paramDouble2 / Math.sqrt(d8);
      } 
      d2 = Math.pow(d2 * paramDouble1, 1.1111111111111112D);
      d8 = viewingConditions.getAw() * Math.pow(d8, 1.0D / viewingConditions.getC() / viewingConditions.getZ()) / viewingConditions.getNbb();
      double d9 = (0.305D + d8) * 23.0D * d2 / (23.0D * (d5 + 3.8D) * 0.25D * 3846.153846153846D * d6 * d3 + d2 * 11.0D * d7 + d2 * 108.0D * d4);
      d2 = d9 * d7;
      d9 *= d4;
      double d11 = d8 * 460.0D;
      double d10 = (451.0D * d2 + d11 + 288.0D * d9) / 1403.0D;
      d8 = (d11 - 891.0D * d2 - 261.0D * d9) / 1403.0D;
      d2 = (d11 - d2 * 220.0D - d9 * 6300.0D) / 1403.0D;
      d9 = inverseChromaticAdaptation(d10);
      d8 = inverseChromaticAdaptation(d8);
      d2 = inverseChromaticAdaptation(d2);
      double[][] arrayOfDouble1 = LINRGB_FROM_SCALED_DISCOUNT;
      double[] arrayOfDouble = MathUtils.matrixMultiply(new double[] { d9, d8, d2 }, arrayOfDouble1);
      d2 = arrayOfDouble[0];
      if (d2 >= 0.0D) {
        d9 = arrayOfDouble[1];
        if (d9 >= 0.0D) {
          d8 = arrayOfDouble[2];
          if (d8 < 0.0D)
            break; 
          double[] arrayOfDouble2 = Y_FROM_LINRGB;
          d2 = arrayOfDouble2[0] * d2 + arrayOfDouble2[1] * d9 + arrayOfDouble2[2] * d8;
          if (d2 <= 0.0D)
            return 0; 
          if (b != 4) {
            d8 = d2 - paramDouble3;
            if (Math.abs(d8) >= 0.002D) {
              d1 -= d8 * d1 / d2 * 2.0D;
              b++;
              continue;
            } 
          } 
          if (arrayOfDouble[0] > 100.01D || arrayOfDouble[1] > 100.01D || arrayOfDouble[2] > 100.01D)
            break; 
          return ColorUtils.argbFromLinrgb(arrayOfDouble);
        } 
      } 
    } 
    return 0;
  }
  
  static double hueOf(double[] paramArrayOfdouble) {
    paramArrayOfdouble = MathUtils.matrixMultiply(paramArrayOfdouble, SCALED_DISCOUNT_FROM_LINRGB);
    double d3 = chromaticAdaptation(paramArrayOfdouble[0]);
    double d4 = chromaticAdaptation(paramArrayOfdouble[1]);
    double d1 = chromaticAdaptation(paramArrayOfdouble[2]);
    double d2 = (d3 * 11.0D + -12.0D * d4 + d1) / 11.0D;
    return Math.atan2((d3 + d4 - d1 * 2.0D) / 9.0D, d2);
  }
  
  static double intercept(double paramDouble1, double paramDouble2, double paramDouble3) {
    return (paramDouble2 - paramDouble1) / (paramDouble3 - paramDouble1);
  }
  
  static double inverseChromaticAdaptation(double paramDouble) {
    double d = Math.abs(paramDouble);
    d = Math.max(0.0D, 27.13D * d / (400.0D - d));
    return MathUtils.signum(paramDouble) * Math.pow(d, 2.380952380952381D);
  }
  
  static boolean isBounded(double paramDouble) {
    boolean bool;
    if (0.0D <= paramDouble && paramDouble <= 100.0D) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static double[] lerpPoint(double[] paramArrayOfdouble1, double paramDouble, double[] paramArrayOfdouble2) {
    double d2 = paramArrayOfdouble1[0];
    double d4 = paramArrayOfdouble2[0];
    double d1 = paramArrayOfdouble1[1];
    double d3 = paramArrayOfdouble2[1];
    double d5 = paramArrayOfdouble1[2];
    return new double[] { d2 + (d4 - d2) * paramDouble, d1 + (d3 - d1) * paramDouble, d5 + (paramArrayOfdouble2[2] - d5) * paramDouble };
  }
  
  static double[] midpoint(double[] paramArrayOfdouble1, double[] paramArrayOfdouble2) {
    return new double[] { (paramArrayOfdouble1[0] + paramArrayOfdouble2[0]) / 2.0D, (paramArrayOfdouble1[1] + paramArrayOfdouble2[1]) / 2.0D, (paramArrayOfdouble1[2] + paramArrayOfdouble2[2]) / 2.0D };
  }
  
  static double[] nthVertex(double paramDouble, int paramInt) {
    double d1;
    double[] arrayOfDouble = Y_FROM_LINRGB;
    double d4 = arrayOfDouble[0];
    double d3 = arrayOfDouble[1];
    double d5 = arrayOfDouble[2];
    double d2 = 0.0D;
    if (paramInt % 4 <= 1) {
      d1 = 0.0D;
    } else {
      d1 = 100.0D;
    } 
    if (paramInt % 2 != 0)
      d2 = 100.0D; 
    if (paramInt < 4) {
      paramDouble = (paramDouble - d3 * d1 - d5 * d2) / d4;
      return isBounded(paramDouble) ? new double[] { paramDouble, d1, d2 } : new double[] { -1.0D, -1.0D, -1.0D };
    } 
    if (paramInt < 8) {
      paramDouble = (paramDouble - d4 * d2 - d5 * d1) / d3;
      return isBounded(paramDouble) ? new double[] { d2, paramDouble, d1 } : new double[] { -1.0D, -1.0D, -1.0D };
    } 
    paramDouble = (paramDouble - d4 * d1 - d3 * d2) / d5;
    return isBounded(paramDouble) ? new double[] { d1, d2, paramDouble } : new double[] { -1.0D, -1.0D, -1.0D };
  }
  
  static double sanitizeRadians(double paramDouble) {
    return (paramDouble + 25.132741228718345D) % 6.283185307179586D;
  }
  
  static double[] setCoordinate(double[] paramArrayOfdouble1, double paramDouble, double[] paramArrayOfdouble2, int paramInt) {
    return lerpPoint(paramArrayOfdouble1, intercept(paramArrayOfdouble1[paramInt], paramDouble, paramArrayOfdouble2[paramInt]), paramArrayOfdouble2);
  }
  
  public static Cam16 solveToCam(double paramDouble1, double paramDouble2, double paramDouble3) {
    return Cam16.fromInt(solveToInt(paramDouble1, paramDouble2, paramDouble3));
  }
  
  public static int solveToInt(double paramDouble1, double paramDouble2, double paramDouble3) {
    if (paramDouble2 < 1.0E-4D || paramDouble3 < 1.0E-4D || paramDouble3 > 99.9999D)
      return ColorUtils.argbFromLstar(paramDouble3); 
    paramDouble1 = MathUtils.sanitizeDegreesDouble(paramDouble1) / 180.0D * Math.PI;
    paramDouble3 = ColorUtils.yFromLstar(paramDouble3);
    int i = findResultByJ(paramDouble1, paramDouble2, paramDouble3);
    return (i != 0) ? i : ColorUtils.argbFromLinrgb(bisectToLimit(paramDouble3, paramDouble1));
  }
  
  static double trueDelinearized(double paramDouble) {
    paramDouble /= 100.0D;
    if (paramDouble <= 0.0031308D) {
      paramDouble *= 12.92D;
    } else {
      paramDouble = Math.pow(paramDouble, 0.4166666666666667D) * 1.055D - 0.055D;
    } 
    return paramDouble * 255.0D;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\HctSolver.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */