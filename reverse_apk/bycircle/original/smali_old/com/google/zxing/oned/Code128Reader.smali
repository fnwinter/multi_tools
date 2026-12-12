.class public final Lcom/google/zxing/oned/Code128Reader;
.super Lcom/google/zxing/oned/OneDReader;
.source "Code128Reader.java"

.field private final static CODE_CODE_A:I = 101

.field private final static CODE_CODE_B:I = 100

.field private final static CODE_CODE_C:I = 99

.field private final static CODE_FNC_1:I = 102

.field private final static CODE_FNC_2:I = 97

.field private final static CODE_FNC_3:I = 96

.field private final static CODE_FNC_4_A:I = 101

.field private final static CODE_FNC_4_B:I = 100

.field final static CODE_PATTERNS:[[I

.field private final static CODE_SHIFT:I = 98

.field private final static CODE_START_A:I = 103

.field private final static CODE_START_B:I = 104

.field private final static CODE_START_C:I = 105

.field private final static CODE_STOP:I = 106

.field private final static MAX_AVG_VARIANCE:F = 0.25F

.field private final static MAX_INDIVIDUAL_VARIANCE:F = 0.7F

.method static constructor <clinit>()V
  .registers 109
    const/4 v0, 6
  .line 40
    new-array v2, v0, [I
    move-object v1, v2
    fill-array-data v2, :L0
    new-array v3, v0, [I
    move-object v2, v3
    fill-array-data v3, :L1
    new-array v4, v0, [I
    move-object v3, v4
    fill-array-data v4, :L2
    new-array v5, v0, [I
    move-object v4, v5
    fill-array-data v5, :L3
    new-array v6, v0, [I
    move-object v5, v6
    fill-array-data v6, :L4
    new-array v7, v0, [I
    move-object v6, v7
    fill-array-data v7, :L5
    new-array v8, v0, [I
    move-object v7, v8
    fill-array-data v8, :L6
    new-array v9, v0, [I
    move-object v8, v9
    fill-array-data v9, :L7
    new-array v10, v0, [I
    move-object v9, v10
    fill-array-data v10, :L8
    new-array v11, v0, [I
    move-object v10, v11
    fill-array-data v11, :L9
    new-array v12, v0, [I
    move-object v11, v12
    fill-array-data v12, :L10
    new-array v13, v0, [I
    move-object v12, v13
    fill-array-data v13, :L11
    new-array v14, v0, [I
    move-object v13, v14
    fill-array-data v14, :L12
    new-array v15, v0, [I
    move-object v14, v15
    fill-array-data v15, :L13
    new-array v15, v0, [I
    move-object/from16 v16, v15
    fill-array-data v16, :L14
    move-object/from16 v108, v1
    new-array v1, v0, [I
    move-object/from16 v16, v1
    fill-array-data v1, :L15
    new-array v1, v0, [I
    move-object/from16 v17, v1
    fill-array-data v1, :L16
    new-array v1, v0, [I
    move-object/from16 v18, v1
    fill-array-data v1, :L17
    new-array v1, v0, [I
    move-object/from16 v19, v1
    fill-array-data v1, :L18
    new-array v1, v0, [I
    move-object/from16 v20, v1
    fill-array-data v1, :L19
    new-array v1, v0, [I
    move-object/from16 v21, v1
    fill-array-data v1, :L20
    new-array v1, v0, [I
    move-object/from16 v22, v1
    fill-array-data v1, :L21
    new-array v1, v0, [I
    move-object/from16 v23, v1
    fill-array-data v1, :L22
    new-array v1, v0, [I
    move-object/from16 v24, v1
    fill-array-data v1, :L23
    new-array v1, v0, [I
    move-object/from16 v25, v1
    fill-array-data v1, :L24
    new-array v1, v0, [I
    move-object/from16 v26, v1
    fill-array-data v1, :L25
    new-array v1, v0, [I
    move-object/from16 v27, v1
    fill-array-data v1, :L26
    new-array v1, v0, [I
    move-object/from16 v28, v1
    fill-array-data v1, :L27
    new-array v1, v0, [I
    move-object/from16 v29, v1
    fill-array-data v1, :L28
    new-array v1, v0, [I
    move-object/from16 v30, v1
    fill-array-data v1, :L29
    new-array v1, v0, [I
    move-object/from16 v31, v1
    fill-array-data v1, :L30
    new-array v1, v0, [I
    move-object/from16 v32, v1
    fill-array-data v1, :L31
    new-array v1, v0, [I
    move-object/from16 v33, v1
    fill-array-data v1, :L32
    new-array v1, v0, [I
    move-object/from16 v34, v1
    fill-array-data v1, :L33
    new-array v1, v0, [I
    move-object/from16 v35, v1
    fill-array-data v1, :L34
    new-array v1, v0, [I
    move-object/from16 v36, v1
    fill-array-data v1, :L35
    new-array v1, v0, [I
    move-object/from16 v37, v1
    fill-array-data v1, :L36
    new-array v1, v0, [I
    move-object/from16 v38, v1
    fill-array-data v1, :L37
    new-array v1, v0, [I
    move-object/from16 v39, v1
    fill-array-data v1, :L38
    new-array v1, v0, [I
    move-object/from16 v40, v1
    fill-array-data v1, :L39
    new-array v1, v0, [I
    move-object/from16 v41, v1
    fill-array-data v1, :L40
    new-array v1, v0, [I
    move-object/from16 v42, v1
    fill-array-data v1, :L41
    new-array v1, v0, [I
    move-object/from16 v43, v1
    fill-array-data v1, :L42
    new-array v1, v0, [I
    move-object/from16 v44, v1
    fill-array-data v1, :L43
    new-array v1, v0, [I
    move-object/from16 v45, v1
    fill-array-data v1, :L44
    new-array v1, v0, [I
    move-object/from16 v46, v1
    fill-array-data v1, :L45
    new-array v1, v0, [I
    move-object/from16 v47, v1
    fill-array-data v1, :L46
    new-array v1, v0, [I
    move-object/from16 v48, v1
    fill-array-data v1, :L47
    new-array v1, v0, [I
    move-object/from16 v49, v1
    fill-array-data v1, :L48
    new-array v1, v0, [I
    move-object/from16 v50, v1
    fill-array-data v1, :L49
    new-array v1, v0, [I
    move-object/from16 v51, v1
    fill-array-data v1, :L50
    new-array v1, v0, [I
    move-object/from16 v52, v1
    fill-array-data v1, :L51
    new-array v1, v0, [I
    move-object/from16 v53, v1
    fill-array-data v1, :L52
    new-array v1, v0, [I
    move-object/from16 v54, v1
    fill-array-data v1, :L53
    new-array v1, v0, [I
    move-object/from16 v55, v1
    fill-array-data v1, :L54
    new-array v1, v0, [I
    move-object/from16 v56, v1
    fill-array-data v1, :L55
    new-array v1, v0, [I
    move-object/from16 v57, v1
    fill-array-data v1, :L56
    new-array v1, v0, [I
    move-object/from16 v58, v1
    fill-array-data v1, :L57
    new-array v1, v0, [I
    move-object/from16 v59, v1
    fill-array-data v1, :L58
    new-array v1, v0, [I
    move-object/from16 v60, v1
    fill-array-data v1, :L59
    new-array v1, v0, [I
    move-object/from16 v61, v1
    fill-array-data v1, :L60
    new-array v1, v0, [I
    move-object/from16 v62, v1
    fill-array-data v1, :L61
    new-array v1, v0, [I
    move-object/from16 v63, v1
    fill-array-data v1, :L62
    new-array v1, v0, [I
    move-object/from16 v64, v1
    fill-array-data v1, :L63
    new-array v1, v0, [I
    move-object/from16 v65, v1
    fill-array-data v1, :L64
    new-array v1, v0, [I
    move-object/from16 v66, v1
    fill-array-data v1, :L65
    new-array v1, v0, [I
    move-object/from16 v67, v1
    fill-array-data v1, :L66
    new-array v1, v0, [I
    move-object/from16 v68, v1
    fill-array-data v1, :L67
    new-array v1, v0, [I
    move-object/from16 v69, v1
    fill-array-data v1, :L68
    new-array v1, v0, [I
    move-object/from16 v70, v1
    fill-array-data v1, :L69
    new-array v1, v0, [I
    move-object/from16 v71, v1
    fill-array-data v1, :L70
    new-array v1, v0, [I
    move-object/from16 v72, v1
    fill-array-data v1, :L71
    new-array v1, v0, [I
    move-object/from16 v73, v1
    fill-array-data v1, :L72
    new-array v1, v0, [I
    move-object/from16 v74, v1
    fill-array-data v1, :L73
    new-array v1, v0, [I
    move-object/from16 v75, v1
    fill-array-data v1, :L74
    new-array v1, v0, [I
    move-object/from16 v76, v1
    fill-array-data v1, :L75
    new-array v1, v0, [I
    move-object/from16 v77, v1
    fill-array-data v1, :L76
    new-array v1, v0, [I
    move-object/from16 v78, v1
    fill-array-data v1, :L77
    new-array v1, v0, [I
    move-object/from16 v79, v1
    fill-array-data v1, :L78
    new-array v1, v0, [I
    move-object/from16 v80, v1
    fill-array-data v1, :L79
    new-array v1, v0, [I
    move-object/from16 v81, v1
    fill-array-data v1, :L80
    new-array v1, v0, [I
    move-object/from16 v82, v1
    fill-array-data v1, :L81
    new-array v1, v0, [I
    move-object/from16 v83, v1
    fill-array-data v1, :L82
    new-array v1, v0, [I
    move-object/from16 v84, v1
    fill-array-data v1, :L83
    new-array v1, v0, [I
    move-object/from16 v85, v1
    fill-array-data v1, :L84
    new-array v1, v0, [I
    move-object/from16 v86, v1
    fill-array-data v1, :L85
    new-array v1, v0, [I
    move-object/from16 v87, v1
    fill-array-data v1, :L86
    new-array v1, v0, [I
    move-object/from16 v88, v1
    fill-array-data v1, :L87
    new-array v1, v0, [I
    move-object/from16 v89, v1
    fill-array-data v1, :L88
    new-array v1, v0, [I
    move-object/from16 v90, v1
    fill-array-data v1, :L89
    new-array v1, v0, [I
    move-object/from16 v91, v1
    fill-array-data v1, :L90
    new-array v1, v0, [I
    move-object/from16 v92, v1
    fill-array-data v1, :L91
    new-array v1, v0, [I
    move-object/from16 v93, v1
    fill-array-data v1, :L92
    new-array v1, v0, [I
    move-object/from16 v94, v1
    fill-array-data v1, :L93
    new-array v1, v0, [I
    move-object/from16 v95, v1
    fill-array-data v1, :L94
    new-array v1, v0, [I
    move-object/from16 v96, v1
    fill-array-data v1, :L95
    new-array v1, v0, [I
    move-object/from16 v97, v1
    fill-array-data v1, :L96
    new-array v1, v0, [I
    move-object/from16 v98, v1
    fill-array-data v1, :L97
    new-array v1, v0, [I
    move-object/from16 v99, v1
    fill-array-data v1, :L98
    new-array v1, v0, [I
    move-object/from16 v100, v1
    fill-array-data v1, :L99
    new-array v1, v0, [I
    move-object/from16 v101, v1
    fill-array-data v1, :L100
    new-array v1, v0, [I
    move-object/from16 v102, v1
    fill-array-data v1, :L101
    new-array v1, v0, [I
    move-object/from16 v103, v1
    fill-array-data v1, :L102
    new-array v1, v0, [I
    move-object/from16 v104, v1
    fill-array-data v1, :L103
    new-array v1, v0, [I
    move-object/from16 v105, v1
    fill-array-data v1, :L104
    new-array v0, v0, [I
    move-object/from16 v106, v0
    fill-array-data v0, :L105
    const/4 v0, 7
    new-array v0, v0, [I
    move-object/from16 v107, v0
    fill-array-data v0, :L106
    move-object/from16 v1, v108
    filled-new-array/range { v1 .. v107 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/Code128Reader;->CODE_PATTERNS:[[I
    return-void
  :L0
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L1
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L2
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L3
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L4
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L5
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L6
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L7
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L8
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L9
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L10
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L11
  .array-data 4
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L12
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L13
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L14
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L15
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L16
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L17
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L18
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L19
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L20
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L21
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L22
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L23
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L24
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L25
  .array-data 4
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L26
  .array-data 4
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L27
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L28
  .array-data 4
    3t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L29
  .array-data 4
    3t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L30
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L31
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L32
  .array-data 4
    2t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L33
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L34
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L35
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L36
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L37
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L38
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L39
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L40
  .array-data 4
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L41
  .array-data 4
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L42
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L43
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L44
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L45
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L46
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L47
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L48
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L49
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L50
  .array-data 4
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L51
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L52
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L53
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L54
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L55
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L56
  .array-data 4
    3t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L57
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L58
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L59
  .array-data 4
    3t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L60
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L61
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L62
  .array-data 4
    4t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L63
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
  .end array-data
  :L64
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L65
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
  .end array-data
  :L66
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L67
  .array-data 4
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L68
  .array-data 4
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L69
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
  .end array-data
  :L70
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L71
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
  .end array-data
  :L72
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L73
  .array-data 4
    1t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L74
  .array-data 4
    1t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L75
  .array-data 4
    2t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L76
  .array-data 4
    2t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
  .end array-data
  :L77
  .array-data 4
    4t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L78
  .array-data 4
    2t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L79
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L80
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L81
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L82
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L83
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L84
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L85
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L86
  .array-data 4
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L87
  .array-data 4
    4t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L88
  .array-data 4
    4t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L89
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L90
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L91
  .array-data 4
    4t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L92
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L93
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L94
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L95
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L96
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L97
  .array-data 4
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L98
  .array-data 4
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L99
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L100
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L101
  .array-data 4
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L102
  .array-data 4
    4t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L103
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L104
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    4t 0t 0t 0t
  .end array-data
  :L105
  .array-data 4
    2t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L106
  .array-data 4
    2t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 1
  .line 38
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDReader;-><init>()V
    return-void
.end method

.method private static decodeCode(Lcom/google/zxing/common/BitArray;[II)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 6
  .line 217
    invoke-static { p0, p2, p1 }, Lcom/google/zxing/oned/Code128Reader;->recordPattern(Lcom/google/zxing/common/BitArray;I[I)V
    const/high16 p0, 16000
    const/4 p2, -1
    const/4 v0, 0
  :L0
  .line 220
    sget-object v1, Lcom/google/zxing/oned/Code128Reader;->CODE_PATTERNS:[[I
    array-length v2, v1
    if-ge v0, v2, :L2
  .line 221
    aget-object v1, v1, v0
    const v2, 1060320051
  .line 222
    invoke-static { p1, v1, v2 }, Lcom/google/zxing/oned/Code128Reader;->patternMatchVariance([I[IF)F
    move-result v1
    cmpg-float v2, v1, p0
    if-gez v2, :L1
    move p2, v0
    move p0, v1
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    if-ltz p2, :L3
    return p2
  :L3
  .line 232
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private static findStartPattern(Lcom/google/zxing/common/BitArray;)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 14
  .line 171
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    const/4 v1, 0
  .line 172
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result v2
    const/4 v3, 6
  .line 175
    new-array v3, v3, [I
    move v5, v1
    move v6, v5
    move v4, v2
  :L0
    if-ge v2, v0, :L9
  .line 181
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v7
    const/4 v8, 1
    if-eq v7, v5, :L1
  .line 182
    aget v7, v3, v6
    add-int/2addr v7, v8
    aput v7, v3, v6
    goto :L8
  :L1
    const/4 v7, 5
    if-ne v6, v7, :L6
    const/4 v7, -1
    const/high16 v9, 16000
    const/16 v10, 103
  :L2
    const/16 v11, 105
    if-gt v10, v11, :L4
  .line 188
    sget-object v11, Lcom/google/zxing/oned/Code128Reader;->CODE_PATTERNS:[[I
    aget-object v11, v11, v10
    const v12, 1060320051
    invoke-static { v3, v11, v12 }, Lcom/google/zxing/oned/Code128Reader;->patternMatchVariance([I[IF)F
    move-result v11
    cmpg-float v12, v11, v9
    if-gez v12, :L3
    move v7, v10
    move v9, v11
  :L3
    add-int/lit8 v10, v10, 1
    goto :L2
  :L4
    const/4 v9, 2
    if-ltz v7, :L5
    sub-int v10, v2, v4
  .line 196
    div-int/2addr v10, v9
    sub-int v10, v4, v10
  .line 197
    invoke-static { v1, v10 }, Ljava/lang/Math;->max(II)I
    move-result v10
    invoke-virtual { p0, v10, v4, v1 }, Lcom/google/zxing/common/BitArray;->isRange(IIZ)Z
    move-result v10
    if-eqz v10, :L5
  .line 198
    filled-new-array { v4, v2, v7 }, [I
    move-result-object p0
    return-object p0
  :L5
  .line 200
    aget v7, v3, v1
    aget v10, v3, v8
    add-int/2addr v7, v10
    add-int/2addr v4, v7
    add-int/lit8 v7, v6, -1
  .line 201
    invoke-static { v3, v9, v3, v1, v7 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 202
    aput v1, v3, v7
  .line 203
    aput v1, v3, v6
    add-int/lit8 v6, v6, -1
    goto :L7
  :L6
    add-int/lit8 v6, v6, 1
  :L7
  .line 208
    aput v8, v3, v6
    xor-int/lit8 v5, v5, 1
  :L8
    add-int/lit8 v2, v2, 1
    goto :L0
  :L9
  .line 212
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method public decodeRow(ILcom/google/zxing/common/BitArray;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/google/zxing/common/BitArray;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 29
    move-object/from16 v0, p2
    move-object/from16 v1, p3
    const/4 v2, 1
    const/4 v3, 0
    if-eqz v1, :L0
  .line 240
    sget-object v4, Lcom/google/zxing/DecodeHintType;->ASSUME_GS1:Lcom/google/zxing/DecodeHintType;
    invoke-interface { v1, v4 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    move v1, v2
    goto :L1
  :L0
    move v1, v3
  :L1
  .line 244
    invoke-static/range { p2 .. p2 }, Lcom/google/zxing/oned/Code128Reader;->findStartPattern(Lcom/google/zxing/common/BitArray;)[I
    move-result-object v4
    const/4 v5, 2
  .line 245
    aget v6, v4, v5
  .line 247
    new-instance v7, Ljava/util/ArrayList;
    const/16 v8, 20
    invoke-direct { v7, v8 }, Ljava/util/ArrayList;-><init>(I)V
    int-to-byte v9, v6
  .line 248
    invoke-static { v9 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v9
    invoke-interface { v7, v9 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    packed-switch v6, :L73
  .line 262
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v0
    throw v0
  :L2
    const/16 v12, 99
    goto :L5
  :L3
    const/16 v12, 100
    goto :L5
  :L4
    const/16 v12, 101
  :L5
  .line 268
    new-instance v13, Ljava/lang/StringBuilder;
    invoke-direct { v13, v8 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 270
    aget v8, v4, v3
  .line 271
    aget v14, v4, v2
    const/4 v15, 6
  .line 272
    new-array v9, v15, [I
    move/from16 v21, v2
    move v5, v3
    move/from16 v16, v5
    move/from16 v17, v16
    move/from16 v18, v17
    move/from16 v19, v18
    move/from16 v20, v19
    move/from16 v22, v20
    move/from16 v24, v12
    move v12, v8
    move v8, v14
    move/from16 v14, v24
  :L6
    if-nez v16, :L65
  .line 291
    invoke-static { v0, v9, v8 }, Lcom/google/zxing/oned/Code128Reader;->decodeCode(Lcom/google/zxing/common/BitArray;[II)I
    move-result v12
    int-to-byte v11, v12
  .line 293
    invoke-static { v11 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v11
    invoke-interface { v7, v11 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/16 v11, 106
    if-eq v12, v11, :L7
    move/from16 v21, v2
  :L7
    if-eq v12, v11, :L8
    add-int/lit8 v19, v19, 1
    mul-int v20, v19, v12
    add-int v6, v6, v20
  :L8
    move/from16 v20, v8
    const/4 v10, 0
  :L9
    if-ge v10, v15, :L10
  .line 308
    aget v23, v9, v10
    add-int v20, v20, v23
    add-int/lit8 v10, v10, 1
    goto :L9
  :L10
    packed-switch v12, :L74
    const/16 v10, 96
  .line 320
    const-string v15, "]C1"
    packed-switch v14, :L75
    const/16 v2, 100
    goto/16 :L61
  :L11
  .line 317
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v0
    throw v0
  :L12
    const/16 v2, 64
    if-ge v12, v2, :L14
    if-ne v3, v5, :L13
    add-int/lit8 v2, v12, 32
    int-to-char v2, v2
  .line 325
    invoke-virtual { v13, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L30
  :L13
    add-int/lit16 v2, v12, 160
    int-to-char v2, v2
  .line 327
    invoke-virtual { v13, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L30
  :L14
    if-ge v12, v10, :L16
    if-ne v3, v5, :L15
    add-int/lit8 v2, v12, -64
    int-to-char v2, v2
  .line 332
    invoke-virtual { v13, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L30
  :L15
    add-int/lit8 v2, v12, 64
    int-to-char v2, v2
  .line 334
    invoke-virtual { v13, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L30
  :L16
    if-eq v12, v11, :L17
    const/16 v21, 0
  :L17
    if-eq v12, v11, :L48
    packed-switch v12, :L76
  :L18
    goto :L33
  :L19
  .line 345
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-nez v2, :L20
    const/16 v22, 1
    goto :L21
  :L20
  .line 347
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    const/4 v10, 1
    if-ne v2, v10, :L21
    const/16 v22, 2
  :L21
    if-eqz v1, :L33
  .line 351
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-nez v2, :L22
  .line 354
    invoke-virtual { v13, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L18
  :L22
    const/16 v2, 29
  .line 357
    invoke-virtual { v13, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L18
  :L23
    if-nez v5, :L24
    if-eqz v3, :L24
    goto :L40
  :L24
    if-eqz v5, :L43
    if-eqz v3, :L43
    goto :L42
  :L25
    const/4 v2, 0
    goto :L27
  :L26
    const/4 v2, 1
  :L27
    const/16 v14, 100
    goto/16 :L49
  :L28
    if-ge v12, v10, :L31
    if-ne v3, v5, :L29
    add-int/lit8 v2, v12, 32
    int-to-char v2, v2
  .line 397
    invoke-virtual { v13, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L30
  :L29
    add-int/lit16 v2, v12, 160
    int-to-char v2, v2
  .line 399
    invoke-virtual { v13, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L30
    const/16 v2, 100
    const/4 v3, 0
    goto/16 :L61
  :L31
    if-eq v12, v11, :L32
    const/16 v21, 0
  :L32
    if-eq v12, v11, :L48
    packed-switch v12, :L77
  :L33
    const/4 v2, 0
    goto :L49
  :L34
  .line 408
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-nez v2, :L35
    const/16 v22, 1
    goto :L36
  :L35
  .line 410
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    const/4 v10, 1
    if-ne v2, v10, :L36
    const/16 v22, 2
  :L36
    if-eqz v1, :L33
  .line 414
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-nez v2, :L37
  .line 417
    invoke-virtual { v13, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L33
  :L37
    const/16 v2, 29
  .line 420
    invoke-virtual { v13, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L33
  :L38
    const/4 v2, 0
    goto :L46
  :L39
    if-nez v5, :L41
    if-eqz v3, :L41
  :L40
    const/4 v2, 0
    const/4 v3, 0
    const/4 v5, 1
    goto :L49
  :L41
    if-eqz v5, :L43
    if-eqz v3, :L43
  :L42
    const/4 v2, 0
    const/4 v3, 0
    const/4 v5, 0
    goto :L49
  :L43
    const/4 v2, 0
    const/4 v3, 1
    goto :L49
  :L44
    const/4 v2, 0
    const/16 v14, 99
    goto :L49
  :L45
    const/4 v2, 1
  :L46
    const/16 v14, 101
    goto :L49
  :L47
    const/4 v2, 0
    const/16 v22, 4
    goto :L49
  :L48
    const/4 v2, 0
    const/16 v16, 1
  :L49
    move v10, v2
    const/16 v2, 100
    goto :L62
  :L50
    const/16 v2, 100
    if-ge v12, v2, :L52
    const/16 v10, 10
    if-ge v12, v10, :L51
    const/16 v10, 48
  .line 460
    invoke-virtual { v13, v10 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L51
  .line 462
    invoke-virtual { v13, v12 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    goto :L61
  :L52
    if-eq v12, v11, :L53
    const/16 v21, 0
  :L53
    if-eq v12, v11, :L60
    packed-switch v12, :L78
    goto :L61
  :L54
  .line 469
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v10
    if-nez v10, :L55
    const/16 v22, 1
    goto :L56
  :L55
  .line 471
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v10
    const/4 v11, 1
    if-ne v10, v11, :L56
    const/16 v22, 2
  :L56
    if-eqz v1, :L61
  .line 475
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v10
    if-nez v10, :L57
  .line 478
    invoke-virtual { v13, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L61
  :L57
    const/16 v10, 29
  .line 481
    invoke-virtual { v13, v10 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L61
  :L58
    const/4 v10, 0
    const/16 v14, 101
    goto :L62
  :L59
    move v14, v2
    goto :L61
  :L60
    const/4 v10, 0
    const/16 v16, 1
    goto :L62
  :L61
    const/4 v10, 0
  :L62
    const/16 v11, 101
    if-eqz v17, :L64
    if-ne v14, v11, :L63
    move v14, v2
    goto :L64
  :L63
    move v14, v11
  :L64
    move/from16 v17, v10
    const/4 v2, 1
    const/4 v15, 6
    move/from16 v24, v12
    move v12, v8
    move/from16 v8, v20
    move/from16 v20, v18
    move/from16 v18, v24
    goto/16 :L6
  :L65
    sub-int v1, v8, v12
  .line 511
    invoke-virtual { v0, v8 }, Lcom/google/zxing/common/BitArray;->getNextUnset(I)I
    move-result v2
  .line 513
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v3
    sub-int v5, v2, v12
    const/4 v8, 2
    div-int/2addr v5, v8
    add-int/2addr v5, v2
    invoke-static { v3, v5 }, Ljava/lang/Math;->min(II)I
    move-result v3
    const/4 v5, 0
  .line 512
    invoke-virtual { v0, v2, v3, v5 }, Lcom/google/zxing/common/BitArray;->isRange(IIZ)Z
    move-result v0
    if-eqz v0, :L72
    move/from16 v3, v20
    mul-int v19, v19, v3
    sub-int v6, v6, v19
  .line 521
    rem-int/lit8 v6, v6, 103
    if-ne v6, v3, :L71
  .line 526
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-eqz v0, :L70
    if-lez v0, :L67
    if-eqz v21, :L67
    const/16 v2, 99
    if-ne v14, v2, :L66
    add-int/lit8 v2, v0, -2
  .line 536
    invoke-virtual { v13, v2, v0 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
    goto :L67
  :L66
    add-int/lit8 v2, v0, -1
  .line 538
    invoke-virtual { v13, v2, v0 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
  :L67
    const/4 v0, 1
  .line 542
    aget v2, v4, v0
    const/4 v0, 0
    aget v3, v4, v0
    add-int/2addr v2, v3
    int-to-float v0, v2
    const/high16 v2, 16384
    div-float/2addr v0, v2
    int-to-float v3, v12
    int-to-float v1, v1
    div-float/2addr v1, v2
    add-float/2addr v3, v1
  .line 545
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v1
  .line 546
    new-array v2, v1, [B
    const/4 v5, 0
  :L68
    if-ge v5, v1, :L69
  .line 548
    invoke-interface { v7, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Byte;
    invoke-virtual { v4 }, Ljava/lang/Byte;->byteValue()B
    move-result v4
    aput-byte v4, v2, v5
    add-int/lit8 v5, v5, 1
    goto :L68
  :L69
  .line 550
    new-instance v1, Lcom/google/zxing/Result;
  .line 551
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/4 v5, 2
    new-array v5, v5, [Lcom/google/zxing/ResultPoint;
    new-instance v6, Lcom/google/zxing/ResultPoint;
    move/from16 v7, p1
    int-to-float v7, v7
    invoke-direct { v6, v0, v7 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    const/4 v0, 0
    aput-object v6, v5, v0
    new-instance v0, Lcom/google/zxing/ResultPoint;
    invoke-direct { v0, v3, v7 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    const/4 v3, 1
    aput-object v0, v5, v3
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    invoke-direct { v1, v4, v2, v5, v0 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 557
    sget-object v0, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "]C"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    move/from16 v3, v22
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object v1
  :L70
  .line 529
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L71
  .line 522
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object v0
    throw v0
  :L72
  .line 515
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L73
  .packed-switch 103
    :L4
    :L3
    :L2
  .end packed-switch
  :L74
  .packed-switch 103
    :L11
    :L11
    :L11
  .end packed-switch
  :L75
  .packed-switch 99
    :L50
    :L28
    :L12
  .end packed-switch
  :L76
  .packed-switch 97
    :L47
    :L26
    :L44
    :L25
    :L23
    :L19
  .end packed-switch
  :L77
  .packed-switch 97
    :L47
    :L45
    :L44
    :L39
    :L38
    :L34
  .end packed-switch
  :L78
  .packed-switch 100
    :L59
    :L58
    :L54
  .end packed-switch
.end method
