package org.p017jf.smali;

import androidx.collection.SieveCacheKt;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Stack;
import kotlinx.coroutines.internal.LockFreeTaskQueueCore;
import org.antlr.runtime.BaseRecognizer;
import org.antlr.runtime.BitSet;
import org.antlr.runtime.CommonToken;
import org.antlr.runtime.DFA;
import org.antlr.runtime.EarlyExitException;
import org.antlr.runtime.FailedPredicateException;
import org.antlr.runtime.IntStream;
import org.antlr.runtime.MismatchedSetException;
import org.antlr.runtime.NoViableAltException;
import org.antlr.runtime.Parser;
import org.antlr.runtime.ParserRuleReturnScope;
import org.antlr.runtime.RecognitionException;
import org.antlr.runtime.RecognizerSharedState;
import org.antlr.runtime.Token;
import org.antlr.runtime.TokenStream;
import org.antlr.runtime.debug.Profiler;
import org.antlr.runtime.tree.CommonTree;
import org.antlr.runtime.tree.CommonTreeAdaptor;
import org.antlr.runtime.tree.RewriteRuleSubtreeStream;
import org.antlr.runtime.tree.RewriteRuleTokenStream;
import org.antlr.runtime.tree.TreeAdaptor;
import org.p017jf.dexlib2.Opcodes;

/* loaded from: classes3.dex */
public class smaliParser extends Parser {
    public static final int ACCESS_SPEC = 4;
    public static final int ANNOTATION_DIRECTIVE = 5;
    public static final int ANNOTATION_VISIBILITY = 6;
    public static final int ARRAY_DATA_DIRECTIVE = 7;
    public static final int ARRAY_TYPE_PREFIX = 8;
    public static final int ARROW = 9;

    /* renamed from: AT */
    public static final int f414AT = 10;
    public static final int BOOL_LITERAL = 11;
    public static final int BYTE_LITERAL = 12;
    public static final int CATCHALL_DIRECTIVE = 13;
    public static final int CATCH_DIRECTIVE = 14;
    public static final int CHAR_LITERAL = 15;
    public static final int CLASS_DESCRIPTOR = 16;
    public static final int CLASS_DIRECTIVE = 17;
    public static final int CLOSE_BRACE = 18;
    public static final int CLOSE_PAREN = 19;
    public static final int COLON = 20;
    public static final int COMMA = 21;
    static final String DFA31_eofS = "4\uffff";
    static final String DFA31_eotS = "4\uffff";
    static final short[][] DFA31_transition;
    static final String[] DFA31_transitionS;
    static final short[] DFA41_accept;
    static final String DFA41_acceptS = "4\uffff\u0001\u0001\u0002\uffff\u0001\u0002\u0001\u0003";
    static final short[] DFA41_eof;
    static final String DFA41_eofS = "9\uffff";
    static final short[] DFA41_eot;
    static final String DFA41_eotS = "9\uffff";
    static final char[] DFA41_max;
    static final String DFA41_maxS = "\u0001×\u0001Ò\u0001Ê\u000bÅ\u0001È%Å\u0001\uffff\u0001×\u0001\t\u0002\uffff";
    static final char[] DFA41_min;
    static final String DFA41_minS = "\u0001\u0004\u0001\u0005\u0001\u00101\u0014\u0001\uffff\u0001\u0004\u0001\t\u0002\uffff";
    static final short[] DFA41_special;
    static final String DFA41_specialS = "9\uffff}>";
    static final short[][] DFA41_transition;
    static final String[] DFA41_transitionS;
    static final short[] DFA43_accept;
    static final String DFA43_acceptS = "\u0001\uffff\u0001\u0002E\uffff\u0001\u0001";
    static final short[] DFA43_eof;
    static final String DFA43_eofS = "H\uffff";
    static final short[] DFA43_eot;
    static final String DFA43_eotS = "H\uffff";
    static final char[] DFA43_max;
    static final String DFA43_maxS = "\u0001ÒE\uffff\u0001\u0000\u0001\uffff";
    static final char[] DFA43_min;
    static final String DFA43_minS = "\u0001\u0005E\uffff\u0001\u0000\u0001\uffff";
    static final short[] DFA43_special;
    static final String DFA43_specialS = "F\uffff\u0001\u0000\u0001\uffff}>";
    static final short[][] DFA43_transition;
    static final String[] DFA43_transitionS;
    public static final int DOTDOT = 22;
    public static final int DOUBLE_LITERAL = 23;
    public static final int DOUBLE_LITERAL_OR_ID = 24;
    public static final int END_ANNOTATION_DIRECTIVE = 25;
    public static final int END_ARRAY_DATA_DIRECTIVE = 26;
    public static final int END_FIELD_DIRECTIVE = 27;
    public static final int END_LOCAL_DIRECTIVE = 28;
    public static final int END_METHOD_DIRECTIVE = 29;
    public static final int END_PACKED_SWITCH_DIRECTIVE = 30;
    public static final int END_PARAMETER_DIRECTIVE = 31;
    public static final int END_SPARSE_SWITCH_DIRECTIVE = 32;
    public static final int END_SUBANNOTATION_DIRECTIVE = 33;
    public static final int ENUM_DIRECTIVE = 34;
    public static final int EOF = -1;
    public static final int EPILOGUE_DIRECTIVE = 35;
    public static final int EQUAL = 36;
    public static final int ERROR_CHANNEL = 100;
    public static final int FIELD_DIRECTIVE = 37;
    public static final int FIELD_OFFSET = 38;
    public static final int FLOAT_LITERAL = 39;
    public static final int FLOAT_LITERAL_OR_ID = 40;
    public static final BitSet FOLLOW_ACCESS_SPEC_in_access_list1381;
    public static final BitSet FOLLOW_ACCESS_SPEC_in_simple_name1895;
    public static final BitSet FOLLOW_ANNOTATION_DIRECTIVE_in_annotation2963;
    public static final BitSet FOLLOW_ANNOTATION_VISIBILITY_in_annotation2965;
    public static final BitSet FOLLOW_ANNOTATION_VISIBILITY_in_simple_name2037;
    public static final BitSet FOLLOW_ARRAY_DATA_DIRECTIVE_in_insn_array_data_directive6222;
    public static final BitSet FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor2495;
    public static final BitSet FOLLOW_ARROW_in_field_reference3336;
    public static final BitSet FOLLOW_ARROW_in_insn_sparse_switch_directive6391;
    public static final BitSet FOLLOW_ARROW_in_method_reference3306;
    public static final BitSet FOLLOW_ARROW_in_type_field_method_literal3076;
    public static final BitSet FOLLOW_AT_in_call_site_reference3185;
    public static final BitSet FOLLOW_AT_in_method_handle_reference3233;
    public static final BitSet FOLLOW_AT_in_method_handle_reference3249;
    public static final BitSet FOLLOW_AT_in_method_handle_reference3265;
    public static final BitSet FOLLOW_BOOL_LITERAL_in_fixed_32bit_literal2832;
    public static final BitSet FOLLOW_BOOL_LITERAL_in_fixed_literal2884;
    public static final BitSet FOLLOW_BOOL_LITERAL_in_literal2695;
    public static final BitSet FOLLOW_BOOL_LITERAL_in_simple_name1972;
    public static final BitSet FOLLOW_BYTE_LITERAL_in_fixed_32bit_literal2814;
    public static final BitSet FOLLOW_BYTE_LITERAL_in_fixed_literal2860;
    public static final BitSet FOLLOW_BYTE_LITERAL_in_integral_literal2786;
    public static final BitSet FOLLOW_BYTE_LITERAL_in_literal2665;
    public static final BitSet FOLLOW_CATCHALL_DIRECTIVE_in_catchall_directive3548;
    public static final BitSet FOLLOW_CATCH_DIRECTIVE_in_catch_directive3496;
    public static final BitSet FOLLOW_CHAR_LITERAL_in_fixed_32bit_literal2826;
    public static final BitSet FOLLOW_CHAR_LITERAL_in_fixed_literal2878;
    public static final BitSet FOLLOW_CHAR_LITERAL_in_integral_literal2780;
    public static final BitSet FOLLOW_CHAR_LITERAL_in_literal2683;
    public static final BitSet FOLLOW_CLASS_DESCRIPTOR_in_annotation2967;
    public static final BitSet FOLLOW_CLASS_DESCRIPTOR_in_class_spec1300;
    public static final BitSet FOLLOW_CLASS_DESCRIPTOR_in_implements_spec1341;
    public static final BitSet FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor2547;
    public static final BitSet FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor2563;
    public static final BitSet FOLLOW_CLASS_DESCRIPTOR_in_subannotation3011;
    public static final BitSet FOLLOW_CLASS_DESCRIPTOR_in_super_spec1320;
    public static final BitSet FOLLOW_CLASS_DESCRIPTOR_in_type_descriptor2525;
    public static final BitSet FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference3478;
    public static final BitSet FOLLOW_CLASS_DIRECTIVE_in_class_spec1296;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_array_literal2910;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_catch_directive3512;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_catchall_directive3562;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format35c_call_site5656;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format35c_method5698;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format35c_method_odex5782;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format35c_type5740;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format35mi_method5813;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format35ms_method5844;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format3rc_call_site5880;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format3rc_method5922;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format3rc_method_odex5964;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format3rc_type5995;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format3rmi_method6037;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format3rms_method6068;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format45cc_method6099;
    public static final BitSet FOLLOW_CLOSE_BRACE_in_insn_format4rcc_method6147;
    public static final BitSet FOLLOW_CLOSE_PAREN_in_call_site_reference3183;
    public static final BitSet FOLLOW_CLOSE_PAREN_in_method_prototype2430;
    public static final BitSet FOLLOW_COLON_in_field1455;
    public static final BitSet FOLLOW_COLON_in_field_reference3342;
    public static final BitSet FOLLOW_COLON_in_label3365;
    public static final BitSet FOLLOW_COLON_in_label_ref3386;
    public static final BitSet FOLLOW_COLON_in_local_directive3797;
    public static final BitSet FOLLOW_COLON_in_type_field_method_literal3090;
    public static final BitSet FOLLOW_COMMA_in_array_literal2900;
    public static final BitSet FOLLOW_COMMA_in_call_site_reference3172;
    public static final BitSet FOLLOW_COMMA_in_call_site_reference3177;
    public static final BitSet FOLLOW_COMMA_in_insn_format11n4488;
    public static final BitSet FOLLOW_COMMA_in_insn_format12x4558;
    public static final BitSet FOLLOW_COMMA_in_insn_format20bc4596;
    public static final BitSet FOLLOW_COMMA_in_insn_format21c_field4671;
    public static final BitSet FOLLOW_COMMA_in_insn_format21c_field_odex4709;
    public static final BitSet FOLLOW_COMMA_in_insn_format21c_method_handle4753;
    public static final BitSet FOLLOW_COMMA_in_insn_format21c_method_type4805;
    public static final BitSet FOLLOW_COMMA_in_insn_format21c_string4855;
    public static final BitSet FOLLOW_COMMA_in_insn_format21c_type4893;
    public static final BitSet FOLLOW_COMMA_in_insn_format21ih4931;
    public static final BitSet FOLLOW_COMMA_in_insn_format21lh4969;
    public static final BitSet FOLLOW_COMMA_in_insn_format21s5007;
    public static final BitSet FOLLOW_COMMA_in_insn_format21t5045;
    public static final BitSet FOLLOW_COMMA_in_insn_format22b5083;
    public static final BitSet FOLLOW_COMMA_in_insn_format22b5087;
    public static final BitSet FOLLOW_COMMA_in_insn_format22c_field5127;
    public static final BitSet FOLLOW_COMMA_in_insn_format22c_field5131;
    public static final BitSet FOLLOW_COMMA_in_insn_format22c_field_odex5171;
    public static final BitSet FOLLOW_COMMA_in_insn_format22c_field_odex5175;
    public static final BitSet FOLLOW_COMMA_in_insn_format22c_type5221;
    public static final BitSet FOLLOW_COMMA_in_insn_format22c_type5225;
    public static final BitSet FOLLOW_COMMA_in_insn_format22cs_field5265;
    public static final BitSet FOLLOW_COMMA_in_insn_format22cs_field5269;
    public static final BitSet FOLLOW_COMMA_in_insn_format22s5296;
    public static final BitSet FOLLOW_COMMA_in_insn_format22s5300;
    public static final BitSet FOLLOW_COMMA_in_insn_format22t5340;
    public static final BitSet FOLLOW_COMMA_in_insn_format22t5344;
    public static final BitSet FOLLOW_COMMA_in_insn_format22x5384;
    public static final BitSet FOLLOW_COMMA_in_insn_format23x5422;
    public static final BitSet FOLLOW_COMMA_in_insn_format23x5426;
    public static final BitSet FOLLOW_COMMA_in_insn_format31c5498;
    public static final BitSet FOLLOW_COMMA_in_insn_format31i5535;
    public static final BitSet FOLLOW_COMMA_in_insn_format31t5573;
    public static final BitSet FOLLOW_COMMA_in_insn_format32x5611;
    public static final BitSet FOLLOW_COMMA_in_insn_format35c_call_site5658;
    public static final BitSet FOLLOW_COMMA_in_insn_format35c_method5700;
    public static final BitSet FOLLOW_COMMA_in_insn_format35c_method_odex5784;
    public static final BitSet FOLLOW_COMMA_in_insn_format35c_type5742;
    public static final BitSet FOLLOW_COMMA_in_insn_format35mi_method5815;
    public static final BitSet FOLLOW_COMMA_in_insn_format35ms_method5846;
    public static final BitSet FOLLOW_COMMA_in_insn_format3rc_call_site5882;
    public static final BitSet FOLLOW_COMMA_in_insn_format3rc_method5924;
    public static final BitSet FOLLOW_COMMA_in_insn_format3rc_method_odex5966;
    public static final BitSet FOLLOW_COMMA_in_insn_format3rc_type5997;
    public static final BitSet FOLLOW_COMMA_in_insn_format3rmi_method6039;
    public static final BitSet FOLLOW_COMMA_in_insn_format3rms_method6070;
    public static final BitSet FOLLOW_COMMA_in_insn_format45cc_method6101;
    public static final BitSet FOLLOW_COMMA_in_insn_format45cc_method6105;
    public static final BitSet FOLLOW_COMMA_in_insn_format4rcc_method6149;
    public static final BitSet FOLLOW_COMMA_in_insn_format4rcc_method6153;
    public static final BitSet FOLLOW_COMMA_in_insn_format51l6193;
    public static final BitSet FOLLOW_COMMA_in_local_directive3785;
    public static final BitSet FOLLOW_COMMA_in_local_directive3838;
    public static final BitSet FOLLOW_COMMA_in_parameter_directive3610;
    public static final BitSet FOLLOW_COMMA_in_register_list3405;
    public static final BitSet FOLLOW_DOTDOT_in_catch_directive3506;
    public static final BitSet FOLLOW_DOTDOT_in_catchall_directive3556;
    public static final BitSet FOLLOW_DOTDOT_in_register_range3445;
    public static final BitSet FOLLOW_DOUBLE_LITERAL_OR_ID_in_double_literal2626;
    public static final BitSet FOLLOW_DOUBLE_LITERAL_OR_ID_in_simple_name1961;
    public static final BitSet FOLLOW_DOUBLE_LITERAL_in_double_literal2637;
    public static final BitSet FOLLOW_END_ANNOTATION_DIRECTIVE_in_annotation2976;
    public static final BitSet FOLLOW_END_ARRAY_DATA_DIRECTIVE_in_insn_array_data_directive6243;
    public static final BitSet FOLLOW_END_FIELD_DIRECTIVE_in_field1489;
    public static final BitSet FOLLOW_END_LOCAL_DIRECTIVE_in_end_local_directive3884;
    public static final BitSet FOLLOW_END_METHOD_DIRECTIVE_in_method1614;

    /* renamed from: FOLLOW_END_PACKED_SWITCH_DIRECTIVE_in_insn_packed_switch_directive6308 */
    public static final BitSet f415xf8c31dc5;
    public static final BitSet FOLLOW_END_PARAMETER_DIRECTIVE_in_parameter_directive3636;

    /* renamed from: FOLLOW_END_SPARSE_SWITCH_DIRECTIVE_in_insn_sparse_switch_directive6401 */
    public static final BitSet f416xbf6ab82f;
    public static final BitSet FOLLOW_END_SUBANNOTATION_DIRECTIVE_in_subannotation3016;
    public static final BitSet FOLLOW_ENUM_DIRECTIVE_in_enum_literal3043;
    public static final BitSet FOLLOW_EOF_in_smali_file1209;
    public static final BitSet FOLLOW_EPILOGUE_DIRECTIVE_in_epilogue_directive3955;
    public static final BitSet FOLLOW_EQUAL_in_annotation_element2936;
    public static final BitSet FOLLOW_EQUAL_in_field1460;
    public static final BitSet FOLLOW_FIELD_DIRECTIVE_in_field1449;
    public static final BitSet FOLLOW_FIELD_OFFSET_in_insn_format22cs_field5271;
    public static final BitSet FOLLOW_FLOAT_LITERAL_OR_ID_in_float_literal2605;
    public static final BitSet FOLLOW_FLOAT_LITERAL_OR_ID_in_simple_name1950;
    public static final BitSet FOLLOW_FLOAT_LITERAL_in_float_literal2616;
    public static final BitSet FOLLOW_HIDDENAPI_RESTRICTION_in_simple_name1906;
    public static final BitSet FOLLOW_IMPLEMENTS_DIRECTIVE_in_implements_spec1339;
    public static final BitSet FOLLOW_INLINE_INDEX_in_insn_format35mi_method5817;
    public static final BitSet FOLLOW_INLINE_INDEX_in_insn_format3rmi_method6041;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t4403;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT10t_in_simple_name2060;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT10x_ODEX_in_insn_format10x_odex4463;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT10x_ODEX_in_simple_name2082;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x4435;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT10x_in_simple_name2071;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n4484;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x4522;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT11x_in_simple_name2093;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT12x_OR_ID_in_instruction_format12x4009;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT12x_OR_ID_in_simple_name2104;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT12x_in_instruction_format12x4003;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc4592;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t4635;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT21c_FIELD_ODEX_in_insn_format21c_field_odex4705 */
    public static final BitSet f417x696f81cd;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21c_FIELD_ODEX_in_simple_name2126;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21c_FIELD_in_insn_format21c_field4667;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21c_FIELD_in_simple_name2115;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle4749 */
    public static final BitSet f418x8b67cd6d;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_simple_name2137;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type4801 */
    public static final BitSet f419xcbb28bce;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_simple_name2148;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string4851;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_simple_name2159;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type4889;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_simple_name2170;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih4927;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh4965;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s5003;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t5041;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT21t_in_simple_name2181;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b5079;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT22c_FIELD_ODEX_in_insn_format22c_field_odex5167 */
    public static final BitSet f420x73914c02;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22c_FIELD_ODEX_in_simple_name2203;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22c_FIELD_in_insn_format22c_field5123;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22c_FIELD_in_simple_name2192;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type5217;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_simple_name2214;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22cs_FIELD_in_insn_format22cs_field5261;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22cs_FIELD_in_simple_name2225;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22s_OR_ID_in_instruction_format22s4030;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22s_OR_ID_in_simple_name2236;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22s_in_instruction_format22s4024;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t5336;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22t_in_simple_name2247;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x5380;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x5418;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT23x_in_simple_name2258;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t5462;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c5494;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT31i_OR_ID_in_instruction_format31i4051;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT31i_OR_ID_in_simple_name2269;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT31i_in_instruction_format31i4045;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t5569;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT31t_in_simple_name2280;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x5607;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_insn_format35c_call_site5650 */
    public static final BitSet f421x5962a41f;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_simple_name2291;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT35c_METHOD_ODEX_in_insn_format35c_method_odex5776 */
    public static final BitSet f422x425422a0;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT35c_METHOD_ODEX_in_simple_name2313;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE_in_instruction_format35c_method4074 */
    public static final BitSet f423x303f2be0;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE_in_method_handle_reference3263 */
    public static final BitSet f424xbdd8a04e;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE_in_simple_name2324 */
    public static final BitSet f425x8f35779b;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_instruction_format35c_method4068 */
    public static final BitSet f426x1c3a5c15;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_simple_name2302;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type5734;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_simple_name2335;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT35mi_METHOD_in_insn_format35mi_method5807 */
    public static final BitSet f427xb940873d;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT35mi_METHOD_in_simple_name2346;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT35ms_METHOD_in_insn_format35ms_method5838 */
    public static final BitSet f428xd36b1b87;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT35ms_METHOD_in_simple_name2357;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site5874 */
    public static final BitSet f429x8b79a5a9;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_ODEX_in_insn_format3rc_method_odex5958 */
    public static final BitSet f430xde5f9d6c;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method5916;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type5989;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT3rmi_METHOD_in_insn_format3rmi_method6031 */
    public static final BitSet f431x4d3c4df1;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT3rms_METHOD_in_insn_format3rms_method6062 */
    public static final BitSet f432x6766e23b;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_insn_format45cc_method6093 */
    public static final BitSet f433xfe7afe61;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_simple_name2368;

    /* renamed from: FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_insn_format4rcc_method6141 */
    public static final BitSet f434x9276718b;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_simple_name2379;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l6189;
    public static final BitSet FOLLOW_INSTRUCTION_FORMAT51l_in_simple_name2390;
    public static final BitSet FOLLOW_LINE_DIRECTIVE_in_line_directive3755;
    public static final BitSet FOLLOW_LOCALS_DIRECTIVE_in_registers_directive1840;
    public static final BitSet FOLLOW_LOCAL_DIRECTIVE_in_local_directive3780;
    public static final BitSet FOLLOW_LONG_LITERAL_in_fixed_32bit_literal2796;
    public static final BitSet FOLLOW_LONG_LITERAL_in_fixed_literal2848;
    public static final BitSet FOLLOW_LONG_LITERAL_in_integral_literal2762;
    public static final BitSet FOLLOW_LONG_LITERAL_in_literal2647;
    public static final BitSet FOLLOW_MEMBER_NAME_in_member_name2411;
    public static final BitSet FOLLOW_METHOD_DIRECTIVE_in_method1600;
    public static final BitSet FOLLOW_METHOD_HANDLE_TYPE_FIELD_in_method_handle_reference3231;
    public static final BitSet FOLLOW_METHOD_HANDLE_TYPE_FIELD_in_simple_name2048;
    public static final BitSet FOLLOW_METHOD_HANDLE_TYPE_METHOD_in_method_handle_reference3247;
    public static final BitSet FOLLOW_METHOD_HANDLE_TYPE_METHOD_in_simple_name2054;
    public static final BitSet FOLLOW_NEGATIVE_INTEGER_LITERAL_in_integer_literal2590;
    public static final BitSet FOLLOW_NEGATIVE_INTEGER_LITERAL_in_simple_name1939;
    public static final BitSet FOLLOW_NULL_LITERAL_in_literal2701;
    public static final BitSet FOLLOW_NULL_LITERAL_in_local_directive3788;
    public static final BitSet FOLLOW_NULL_LITERAL_in_simple_name1983;
    public static final BitSet FOLLOW_OPEN_BRACE_in_array_literal2894;
    public static final BitSet FOLLOW_OPEN_BRACE_in_catch_directive3500;
    public static final BitSet FOLLOW_OPEN_BRACE_in_catchall_directive3550;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format35c_call_site5652;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format35c_method5694;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format35c_method_odex5778;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format35c_type5736;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format35mi_method5809;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format35ms_method5840;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format3rc_call_site5876;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format3rc_method5918;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format3rc_method_odex5960;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format3rc_type5991;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format3rmi_method6033;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format3rms_method6064;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format45cc_method6095;
    public static final BitSet FOLLOW_OPEN_BRACE_in_insn_format4rcc_method6143;
    public static final BitSet FOLLOW_OPEN_PAREN_in_call_site_reference3168;
    public static final BitSet FOLLOW_OPEN_PAREN_in_method_prototype2426;

    /* renamed from: FOLLOW_PACKED_SWITCH_DIRECTIVE_in_insn_packed_switch_directive6289 */
    public static final BitSet f435xce30e181;
    public static final BitSet FOLLOW_PARAMETER_DIRECTIVE_in_parameter_directive3605;
    public static final BitSet FOLLOW_PARAM_LIST_OR_ID_PRIMITIVE_TYPE_in_param_list_or_id1876;

    /* renamed from: FOLLOW_PARAM_LIST_OR_ID_PRIMITIVE_TYPE_in_param_list_or_id_primitive_type2462 */
    public static final BitSet f436x6b13af31;
    public static final BitSet FOLLOW_POSITIVE_INTEGER_LITERAL_in_integer_literal2579;
    public static final BitSet FOLLOW_POSITIVE_INTEGER_LITERAL_in_simple_name1928;
    public static final BitSet FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor2541;
    public static final BitSet FOLLOW_PRIMITIVE_TYPE_in_simple_name2015;
    public static final BitSet FOLLOW_PRIMITIVE_TYPE_in_type_descriptor2519;
    public static final BitSet FOLLOW_PRIMITIVE_TYPE_in_type_field_method_literal3150;
    public static final BitSet FOLLOW_PROLOGUE_DIRECTIVE_in_prologue_directive3934;
    public static final BitSet FOLLOW_REGISTERS_DIRECTIVE_in_registers_directive1816;
    public static final BitSet FOLLOW_REGISTER_in_end_local_directive3886;
    public static final BitSet FOLLOW_REGISTER_in_insn_format11n4486;
    public static final BitSet FOLLOW_REGISTER_in_insn_format11x4524;
    public static final BitSet FOLLOW_REGISTER_in_insn_format12x4556;
    public static final BitSet FOLLOW_REGISTER_in_insn_format12x4560;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21c_field4669;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21c_field_odex4707;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21c_method_handle4751;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21c_method_type4803;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21c_string4853;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21c_type4891;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21ih4929;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21lh4967;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21s5005;
    public static final BitSet FOLLOW_REGISTER_in_insn_format21t5043;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22b5081;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22b5085;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22c_field5125;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22c_field5129;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22c_field_odex5169;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22c_field_odex5173;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22c_type5219;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22c_type5223;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22cs_field5263;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22cs_field5267;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22s5294;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22s5298;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22t5338;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22t5342;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22x5382;
    public static final BitSet FOLLOW_REGISTER_in_insn_format22x5386;
    public static final BitSet FOLLOW_REGISTER_in_insn_format23x5420;
    public static final BitSet FOLLOW_REGISTER_in_insn_format23x5424;
    public static final BitSet FOLLOW_REGISTER_in_insn_format23x5428;
    public static final BitSet FOLLOW_REGISTER_in_insn_format31c5496;
    public static final BitSet FOLLOW_REGISTER_in_insn_format31i5533;
    public static final BitSet FOLLOW_REGISTER_in_insn_format31t5571;
    public static final BitSet FOLLOW_REGISTER_in_insn_format32x5609;
    public static final BitSet FOLLOW_REGISTER_in_insn_format32x5613;
    public static final BitSet FOLLOW_REGISTER_in_insn_format51l6191;
    public static final BitSet FOLLOW_REGISTER_in_local_directive3782;
    public static final BitSet FOLLOW_REGISTER_in_parameter_directive3607;
    public static final BitSet FOLLOW_REGISTER_in_register_list3402;
    public static final BitSet FOLLOW_REGISTER_in_register_list3407;
    public static final BitSet FOLLOW_REGISTER_in_register_range3442;
    public static final BitSet FOLLOW_REGISTER_in_register_range3449;
    public static final BitSet FOLLOW_REGISTER_in_restart_local_directive3911;
    public static final BitSet FOLLOW_REGISTER_in_simple_name1994;
    public static final BitSet FOLLOW_RESTART_LOCAL_DIRECTIVE_in_restart_local_directive3909;
    public static final BitSet FOLLOW_SHORT_LITERAL_in_fixed_32bit_literal2808;
    public static final BitSet FOLLOW_SHORT_LITERAL_in_fixed_literal2854;
    public static final BitSet FOLLOW_SHORT_LITERAL_in_integral_literal2774;
    public static final BitSet FOLLOW_SHORT_LITERAL_in_literal2659;
    public static final BitSet FOLLOW_SIMPLE_NAME_in_simple_name1889;
    public static final BitSet FOLLOW_SOURCE_DIRECTIVE_in_source_directive3976;
    public static final BitSet FOLLOW_SOURCE_DIRECTIVE_in_source_spec1360;

    /* renamed from: FOLLOW_SPARSE_SWITCH_DIRECTIVE_in_insn_sparse_switch_directive6382 */
    public static final BitSet f437x94d87beb;
    public static final BitSet FOLLOW_STRING_LITERAL_in_call_site_reference3170;
    public static final BitSet FOLLOW_STRING_LITERAL_in_insn_format21c_string4857;
    public static final BitSet FOLLOW_STRING_LITERAL_in_insn_format31c5500;
    public static final BitSet FOLLOW_STRING_LITERAL_in_literal2689;
    public static final BitSet FOLLOW_STRING_LITERAL_in_local_directive3794;
    public static final BitSet FOLLOW_STRING_LITERAL_in_local_directive3842;
    public static final BitSet FOLLOW_STRING_LITERAL_in_parameter_directive3612;
    public static final BitSet FOLLOW_STRING_LITERAL_in_source_directive3978;
    public static final BitSet FOLLOW_STRING_LITERAL_in_source_spec1362;
    public static final BitSet FOLLOW_SUBANNOTATION_DIRECTIVE_in_subannotation3009;
    public static final BitSet FOLLOW_SUPER_DIRECTIVE_in_super_spec1318;
    public static final BitSet FOLLOW_VERIFICATION_ERROR_TYPE_in_insn_format20bc4594;
    public static final BitSet FOLLOW_VERIFICATION_ERROR_TYPE_in_simple_name1917;
    public static final BitSet FOLLOW_VOID_TYPE_in_local_directive3800;
    public static final BitSet FOLLOW_VOID_TYPE_in_simple_name2026;
    public static final BitSet FOLLOW_VOID_TYPE_in_type_descriptor2513;
    public static final BitSet FOLLOW_VOID_TYPE_in_type_field_method_literal3156;
    public static final BitSet FOLLOW_VTABLE_INDEX_in_insn_format35ms_method5848;
    public static final BitSet FOLLOW_VTABLE_INDEX_in_insn_format3rms_method6072;
    public static final BitSet FOLLOW_access_list_in_class_spec1298;
    public static final BitSet FOLLOW_access_or_restriction_in_access_or_restriction_list1416;
    public static final BitSet FOLLOW_access_or_restriction_list_in_field1451;
    public static final BitSet FOLLOW_access_or_restriction_list_in_method1602;
    public static final BitSet FOLLOW_annotation_element_in_annotation2973;
    public static final BitSet FOLLOW_annotation_element_in_subannotation3013;
    public static final BitSet FOLLOW_annotation_in_field1475;
    public static final BitSet FOLLOW_annotation_in_parameter_directive3623;
    public static final BitSet FOLLOW_annotation_in_smali_file1198;
    public static final BitSet FOLLOW_annotation_in_statements_and_directives1699;
    public static final BitSet FOLLOW_array_descriptor_in_nonvoid_type_descriptor2553;
    public static final BitSet FOLLOW_array_descriptor_in_reference_type_descriptor2569;
    public static final BitSet FOLLOW_array_descriptor_in_type_descriptor2531;
    public static final BitSet FOLLOW_array_literal_in_literal2707;
    public static final BitSet FOLLOW_call_site_reference_in_insn_format35c_call_site5660;
    public static final BitSet FOLLOW_call_site_reference_in_insn_format3rc_call_site5884;
    public static final BitSet FOLLOW_catch_directive_in_statements_and_directives1675;
    public static final BitSet FOLLOW_catchall_directive_in_statements_and_directives1683;
    public static final BitSet FOLLOW_class_spec_in_smali_file1150;
    public static final BitSet FOLLOW_debug_directive_in_ordered_method_item1796;
    public static final BitSet FOLLOW_double_literal_in_fixed_literal2872;
    public static final BitSet FOLLOW_double_literal_in_literal2677;
    public static final BitSet FOLLOW_end_local_directive_in_debug_directive3721;
    public static final BitSet FOLLOW_enum_literal_in_literal2725;
    public static final BitSet FOLLOW_epilogue_directive_in_debug_directive3739;
    public static final BitSet FOLLOW_field_in_smali_file1192;
    public static final BitSet FOLLOW_field_reference_in_enum_literal3045;
    public static final BitSet FOLLOW_field_reference_in_insn_format21c_field4673;
    public static final BitSet FOLLOW_field_reference_in_insn_format21c_field_odex4711;
    public static final BitSet FOLLOW_field_reference_in_insn_format22c_field5133;
    public static final BitSet FOLLOW_field_reference_in_insn_format22c_field_odex5177;
    public static final BitSet FOLLOW_field_reference_in_method_handle_reference3235;
    public static final BitSet FOLLOW_field_reference_in_verification_error_reference3482;
    public static final BitSet FOLLOW_fixed_32bit_literal_in_insn_format21ih4933;
    public static final BitSet FOLLOW_fixed_32bit_literal_in_insn_format21lh4971;
    public static final BitSet FOLLOW_fixed_32bit_literal_in_insn_format31i5537;
    public static final BitSet FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive6295;
    public static final BitSet FOLLOW_fixed_32bit_literal_in_insn_sparse_switch_directive6389;
    public static final BitSet FOLLOW_fixed_literal_in_insn_array_data_directive6240;
    public static final BitSet FOLLOW_fixed_literal_in_insn_format51l6195;
    public static final BitSet FOLLOW_float_literal_in_fixed_32bit_literal2820;
    public static final BitSet FOLLOW_float_literal_in_fixed_literal2866;
    public static final BitSet FOLLOW_float_literal_in_literal2671;
    public static final BitSet FOLLOW_implements_spec_in_smali_file1169;
    public static final BitSet FOLLOW_insn_array_data_directive_in_instruction4371;
    public static final BitSet FOLLOW_insn_format10t_in_instruction4089;
    public static final BitSet FOLLOW_insn_format10x_in_instruction4095;
    public static final BitSet FOLLOW_insn_format10x_odex_in_instruction4101;
    public static final BitSet FOLLOW_insn_format11n_in_instruction4107;
    public static final BitSet FOLLOW_insn_format11x_in_instruction4113;
    public static final BitSet FOLLOW_insn_format12x_in_instruction4119;
    public static final BitSet FOLLOW_insn_format20bc_in_instruction4125;
    public static final BitSet FOLLOW_insn_format20t_in_instruction4131;
    public static final BitSet FOLLOW_insn_format21c_field_in_instruction4137;
    public static final BitSet FOLLOW_insn_format21c_field_odex_in_instruction4143;
    public static final BitSet FOLLOW_insn_format21c_method_handle_in_instruction4149;
    public static final BitSet FOLLOW_insn_format21c_method_type_in_instruction4155;
    public static final BitSet FOLLOW_insn_format21c_string_in_instruction4161;
    public static final BitSet FOLLOW_insn_format21c_type_in_instruction4167;
    public static final BitSet FOLLOW_insn_format21ih_in_instruction4173;
    public static final BitSet FOLLOW_insn_format21lh_in_instruction4179;
    public static final BitSet FOLLOW_insn_format21s_in_instruction4185;
    public static final BitSet FOLLOW_insn_format21t_in_instruction4191;
    public static final BitSet FOLLOW_insn_format22b_in_instruction4197;
    public static final BitSet FOLLOW_insn_format22c_field_in_instruction4203;
    public static final BitSet FOLLOW_insn_format22c_field_odex_in_instruction4209;
    public static final BitSet FOLLOW_insn_format22c_type_in_instruction4215;
    public static final BitSet FOLLOW_insn_format22cs_field_in_instruction4221;
    public static final BitSet FOLLOW_insn_format22s_in_instruction4227;
    public static final BitSet FOLLOW_insn_format22t_in_instruction4233;
    public static final BitSet FOLLOW_insn_format22x_in_instruction4239;
    public static final BitSet FOLLOW_insn_format23x_in_instruction4245;
    public static final BitSet FOLLOW_insn_format30t_in_instruction4251;
    public static final BitSet FOLLOW_insn_format31c_in_instruction4257;
    public static final BitSet FOLLOW_insn_format31i_in_instruction4263;
    public static final BitSet FOLLOW_insn_format31t_in_instruction4269;
    public static final BitSet FOLLOW_insn_format32x_in_instruction4275;
    public static final BitSet FOLLOW_insn_format35c_call_site_in_instruction4281;
    public static final BitSet FOLLOW_insn_format35c_method_in_instruction4287;
    public static final BitSet FOLLOW_insn_format35c_method_odex_in_instruction4299;
    public static final BitSet FOLLOW_insn_format35c_type_in_instruction4293;
    public static final BitSet FOLLOW_insn_format35mi_method_in_instruction4305;
    public static final BitSet FOLLOW_insn_format35ms_method_in_instruction4311;
    public static final BitSet FOLLOW_insn_format3rc_call_site_in_instruction4317;
    public static final BitSet FOLLOW_insn_format3rc_method_in_instruction4323;
    public static final BitSet FOLLOW_insn_format3rc_method_odex_in_instruction4329;
    public static final BitSet FOLLOW_insn_format3rc_type_in_instruction4335;
    public static final BitSet FOLLOW_insn_format3rmi_method_in_instruction4341;
    public static final BitSet FOLLOW_insn_format3rms_method_in_instruction4347;
    public static final BitSet FOLLOW_insn_format45cc_method_in_instruction4353;
    public static final BitSet FOLLOW_insn_format4rcc_method_in_instruction4359;
    public static final BitSet FOLLOW_insn_format51l_in_instruction4365;
    public static final BitSet FOLLOW_insn_packed_switch_directive_in_instruction4377;
    public static final BitSet FOLLOW_insn_sparse_switch_directive_in_instruction4383;
    public static final BitSet FOLLOW_instruction_format12x_in_insn_format12x4554;
    public static final BitSet FOLLOW_instruction_format22s_in_insn_format22s5292;
    public static final BitSet FOLLOW_instruction_format31i_in_insn_format31i5531;
    public static final BitSet FOLLOW_instruction_format35c_method_in_insn_format35c_method5692;
    public static final BitSet FOLLOW_instruction_in_ordered_method_item1790;
    public static final BitSet FOLLOW_integer_literal_in_fixed_32bit_literal2802;
    public static final BitSet FOLLOW_integer_literal_in_fixed_literal2842;
    public static final BitSet FOLLOW_integer_literal_in_integral_literal2768;
    public static final BitSet FOLLOW_integer_literal_in_literal2653;
    public static final BitSet FOLLOW_integer_literal_in_parsed_integer_literal2750;
    public static final BitSet FOLLOW_integral_literal_in_insn_format11n4490;
    public static final BitSet FOLLOW_integral_literal_in_insn_format21s5009;
    public static final BitSet FOLLOW_integral_literal_in_insn_format22b5089;
    public static final BitSet FOLLOW_integral_literal_in_insn_format22s5302;
    public static final BitSet FOLLOW_integral_literal_in_line_directive3757;
    public static final BitSet FOLLOW_integral_literal_in_registers_directive1820;
    public static final BitSet FOLLOW_integral_literal_in_registers_directive1844;
    public static final BitSet FOLLOW_label_in_ordered_method_item1784;
    public static final BitSet FOLLOW_label_ref_in_catch_directive3504;
    public static final BitSet FOLLOW_label_ref_in_catch_directive3510;
    public static final BitSet FOLLOW_label_ref_in_catch_directive3516;
    public static final BitSet FOLLOW_label_ref_in_catchall_directive3554;
    public static final BitSet FOLLOW_label_ref_in_catchall_directive3560;
    public static final BitSet FOLLOW_label_ref_in_catchall_directive3566;
    public static final BitSet FOLLOW_label_ref_in_insn_format10t4405;
    public static final BitSet FOLLOW_label_ref_in_insn_format20t4637;
    public static final BitSet FOLLOW_label_ref_in_insn_format21t5047;
    public static final BitSet FOLLOW_label_ref_in_insn_format22t5346;
    public static final BitSet FOLLOW_label_ref_in_insn_format30t5464;
    public static final BitSet FOLLOW_label_ref_in_insn_format31t5575;
    public static final BitSet FOLLOW_label_ref_in_insn_packed_switch_directive6301;
    public static final BitSet FOLLOW_label_ref_in_insn_sparse_switch_directive6393;
    public static final BitSet FOLLOW_line_directive_in_debug_directive3709;
    public static final BitSet FOLLOW_literal_in_annotation_element2938;
    public static final BitSet FOLLOW_literal_in_array_literal2897;
    public static final BitSet FOLLOW_literal_in_array_literal2902;
    public static final BitSet FOLLOW_literal_in_call_site_reference3179;
    public static final BitSet FOLLOW_literal_in_field1462;
    public static final BitSet FOLLOW_local_directive_in_debug_directive3715;
    public static final BitSet FOLLOW_member_name_in_field1453;
    public static final BitSet FOLLOW_member_name_in_field_reference3340;
    public static final BitSet FOLLOW_member_name_in_method1604;
    public static final BitSet FOLLOW_member_name_in_method_reference3310;
    public static final BitSet FOLLOW_member_name_in_type_field_method_literal3088;
    public static final BitSet FOLLOW_member_name_in_type_field_method_literal3115;
    public static final BitSet FOLLOW_method_handle_literal_in_literal2731;

    /* renamed from: FOLLOW_method_handle_reference_in_insn_format21c_method_handle4755 */
    public static final BitSet f438xd17c1e37;
    public static final BitSet FOLLOW_method_handle_reference_in_method_handle_literal3283;
    public static final BitSet FOLLOW_method_in_smali_file1186;
    public static final BitSet FOLLOW_method_prototype_in_call_site_reference3174;
    public static final BitSet FOLLOW_method_prototype_in_insn_format21c_method_type4807;
    public static final BitSet FOLLOW_method_prototype_in_insn_format45cc_method6107;
    public static final BitSet FOLLOW_method_prototype_in_insn_format4rcc_method6155;
    public static final BitSet FOLLOW_method_prototype_in_literal2737;
    public static final BitSet FOLLOW_method_prototype_in_method1606;
    public static final BitSet FOLLOW_method_prototype_in_method_reference3312;
    public static final BitSet FOLLOW_method_prototype_in_type_field_method_literal3117;
    public static final BitSet FOLLOW_method_reference_in_call_site_reference3187;
    public static final BitSet FOLLOW_method_reference_in_insn_format35c_method5702;
    public static final BitSet FOLLOW_method_reference_in_insn_format35c_method_odex5786;
    public static final BitSet FOLLOW_method_reference_in_insn_format3rc_method5926;
    public static final BitSet FOLLOW_method_reference_in_insn_format3rc_method_odex5968;
    public static final BitSet FOLLOW_method_reference_in_insn_format45cc_method6103;
    public static final BitSet FOLLOW_method_reference_in_insn_format4rcc_method6151;
    public static final BitSet FOLLOW_method_reference_in_method_handle_reference3251;
    public static final BitSet FOLLOW_method_reference_in_method_handle_reference3267;
    public static final BitSet FOLLOW_method_reference_in_verification_error_reference3486;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_catch_directive3498;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_field1457;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_field_reference3344;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type4895;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type5227;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type5744;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type5999;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_local_directive3804;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_param_list2484;
    public static final BitSet FOLLOW_nonvoid_type_descriptor_in_type_field_method_literal3092;
    public static final BitSet FOLLOW_ordered_method_item_in_statements_and_directives1659;
    public static final BitSet FOLLOW_param_list_in_method_prototype2428;
    public static final BitSet FOLLOW_param_list_or_id_in_simple_name2005;
    public static final BitSet FOLLOW_param_list_or_id_primitive_type_in_param_list2477;
    public static final BitSet FOLLOW_parameter_directive_in_statements_and_directives1691;
    public static final BitSet FOLLOW_parsed_integer_literal_in_insn_array_data_directive6228;
    public static final BitSet FOLLOW_prologue_directive_in_debug_directive3733;
    public static final BitSet FOLLOW_reference_type_descriptor_in_field_reference3334;
    public static final BitSet FOLLOW_reference_type_descriptor_in_method_reference3304;

    /* renamed from: FOLLOW_reference_type_descriptor_in_type_field_method_literal3065 */
    public static final BitSet f439xef26b8ea;

    /* renamed from: FOLLOW_reference_type_descriptor_in_type_field_method_literal3074 */
    public static final BitSet f440xef26b908;
    public static final BitSet FOLLOW_register_list_in_insn_format35c_call_site5654;
    public static final BitSet FOLLOW_register_list_in_insn_format35c_method5696;
    public static final BitSet FOLLOW_register_list_in_insn_format35c_method_odex5780;
    public static final BitSet FOLLOW_register_list_in_insn_format35c_type5738;
    public static final BitSet FOLLOW_register_list_in_insn_format35mi_method5811;
    public static final BitSet FOLLOW_register_list_in_insn_format35ms_method5842;
    public static final BitSet FOLLOW_register_list_in_insn_format3rc_method_odex5962;
    public static final BitSet FOLLOW_register_list_in_insn_format45cc_method6097;
    public static final BitSet FOLLOW_register_range_in_insn_format3rc_call_site5878;
    public static final BitSet FOLLOW_register_range_in_insn_format3rc_method5920;
    public static final BitSet FOLLOW_register_range_in_insn_format3rc_type5993;
    public static final BitSet FOLLOW_register_range_in_insn_format3rmi_method6035;
    public static final BitSet FOLLOW_register_range_in_insn_format3rms_method6066;
    public static final BitSet FOLLOW_register_range_in_insn_format4rcc_method6145;
    public static final BitSet FOLLOW_registers_directive_in_statements_and_directives1667;
    public static final BitSet FOLLOW_restart_local_directive_in_debug_directive3727;
    public static final BitSet FOLLOW_set_in_array_descriptor2497;
    public static final BitSet FOLLOW_simple_name_in_annotation_element2934;
    public static final BitSet FOLLOW_simple_name_in_call_site_reference3166;
    public static final BitSet FOLLOW_simple_name_in_label3367;
    public static final BitSet FOLLOW_simple_name_in_label_ref3388;
    public static final BitSet FOLLOW_simple_name_in_member_name2405;
    public static final BitSet FOLLOW_source_directive_in_debug_directive3745;
    public static final BitSet FOLLOW_source_spec_in_smali_file1178;
    public static final BitSet FOLLOW_statements_and_directives_in_method1608;
    public static final BitSet FOLLOW_subannotation_in_literal2713;
    public static final BitSet FOLLOW_super_spec_in_smali_file1161;
    public static final BitSet FOLLOW_type_descriptor_in_method_prototype2432;
    public static final BitSet FOLLOW_type_field_method_literal_in_literal2719;
    public static final BitSet FOLLOW_verification_error_reference_in_insn_format20bc4598;
    public static final int HIDDENAPI_RESTRICTION = 41;
    public static final int IMPLEMENTS_DIRECTIVE = 42;
    public static final int INLINE_INDEX = 43;
    public static final int INSTRUCTION_FORMAT10t = 44;
    public static final int INSTRUCTION_FORMAT10x = 45;
    public static final int INSTRUCTION_FORMAT10x_ODEX = 46;
    public static final int INSTRUCTION_FORMAT11n = 47;
    public static final int INSTRUCTION_FORMAT11x = 48;
    public static final int INSTRUCTION_FORMAT12x = 49;
    public static final int INSTRUCTION_FORMAT12x_OR_ID = 50;
    public static final int INSTRUCTION_FORMAT20bc = 51;
    public static final int INSTRUCTION_FORMAT20t = 52;
    public static final int INSTRUCTION_FORMAT21c_FIELD = 53;
    public static final int INSTRUCTION_FORMAT21c_FIELD_ODEX = 54;
    public static final int INSTRUCTION_FORMAT21c_METHOD_HANDLE = 55;
    public static final int INSTRUCTION_FORMAT21c_METHOD_TYPE = 56;
    public static final int INSTRUCTION_FORMAT21c_STRING = 57;
    public static final int INSTRUCTION_FORMAT21c_TYPE = 58;
    public static final int INSTRUCTION_FORMAT21ih = 59;
    public static final int INSTRUCTION_FORMAT21lh = 60;
    public static final int INSTRUCTION_FORMAT21s = 61;
    public static final int INSTRUCTION_FORMAT21t = 62;
    public static final int INSTRUCTION_FORMAT22b = 63;
    public static final int INSTRUCTION_FORMAT22c_FIELD = 64;
    public static final int INSTRUCTION_FORMAT22c_FIELD_ODEX = 65;
    public static final int INSTRUCTION_FORMAT22c_TYPE = 66;
    public static final int INSTRUCTION_FORMAT22cs_FIELD = 67;
    public static final int INSTRUCTION_FORMAT22s = 68;
    public static final int INSTRUCTION_FORMAT22s_OR_ID = 69;
    public static final int INSTRUCTION_FORMAT22t = 70;
    public static final int INSTRUCTION_FORMAT22x = 71;
    public static final int INSTRUCTION_FORMAT23x = 72;
    public static final int INSTRUCTION_FORMAT30t = 73;
    public static final int INSTRUCTION_FORMAT31c = 74;
    public static final int INSTRUCTION_FORMAT31i = 75;
    public static final int INSTRUCTION_FORMAT31i_OR_ID = 76;
    public static final int INSTRUCTION_FORMAT31t = 77;
    public static final int INSTRUCTION_FORMAT32x = 78;
    public static final int INSTRUCTION_FORMAT35c_CALL_SITE = 79;
    public static final int INSTRUCTION_FORMAT35c_METHOD = 80;
    public static final int INSTRUCTION_FORMAT35c_METHOD_ODEX = 81;
    public static final int INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE = 82;
    public static final int INSTRUCTION_FORMAT35c_TYPE = 83;
    public static final int INSTRUCTION_FORMAT35mi_METHOD = 84;
    public static final int INSTRUCTION_FORMAT35ms_METHOD = 85;
    public static final int INSTRUCTION_FORMAT3rc_CALL_SITE = 86;
    public static final int INSTRUCTION_FORMAT3rc_METHOD = 87;
    public static final int INSTRUCTION_FORMAT3rc_METHOD_ODEX = 88;
    public static final int INSTRUCTION_FORMAT3rc_TYPE = 89;
    public static final int INSTRUCTION_FORMAT3rmi_METHOD = 90;
    public static final int INSTRUCTION_FORMAT3rms_METHOD = 91;
    public static final int INSTRUCTION_FORMAT45cc_METHOD = 92;
    public static final int INSTRUCTION_FORMAT4rcc_METHOD = 93;
    public static final int INSTRUCTION_FORMAT51l = 94;
    public static final int INTEGER_LITERAL = 95;
    public static final int INVALID_TOKEN = 96;
    public static final int I_ACCESS_LIST = 97;
    public static final int I_ACCESS_OR_RESTRICTION_LIST = 98;
    public static final int I_ANNOTATION = 99;
    public static final int I_ANNOTATIONS = 100;
    public static final int I_ANNOTATION_ELEMENT = 101;
    public static final int I_ARRAY_ELEMENTS = 102;
    public static final int I_ARRAY_ELEMENT_SIZE = 103;
    public static final int I_CALL_SITE_EXTRA_ARGUMENTS = 104;
    public static final int I_CALL_SITE_REFERENCE = 105;
    public static final int I_CATCH = 106;
    public static final int I_CATCHALL = 107;
    public static final int I_CATCHES = 108;
    public static final int I_CLASS_DEF = 109;
    public static final int I_ENCODED_ARRAY = 110;
    public static final int I_ENCODED_ENUM = 111;
    public static final int I_ENCODED_FIELD = 112;
    public static final int I_ENCODED_METHOD = 113;
    public static final int I_ENCODED_METHOD_HANDLE = 114;
    public static final int I_END_LOCAL = 115;
    public static final int I_EPILOGUE = 116;
    public static final int I_FIELD = 117;
    public static final int I_FIELDS = 118;
    public static final int I_FIELD_INITIAL_VALUE = 119;
    public static final int I_FIELD_TYPE = 120;
    public static final int I_IMPLEMENTS = 121;
    public static final int I_LABEL = 122;
    public static final int I_LINE = 123;
    public static final int I_LOCAL = 124;
    public static final int I_LOCALS = 125;
    public static final int I_METHOD = 126;
    public static final int I_METHODS = 127;
    public static final int I_METHOD_PROTOTYPE = 128;
    public static final int I_METHOD_RETURN_TYPE = 129;
    public static final int I_ORDERED_METHOD_ITEMS = 130;
    public static final int I_PACKED_SWITCH_ELEMENTS = 131;
    public static final int I_PACKED_SWITCH_START_KEY = 132;
    public static final int I_PARAMETER = 133;
    public static final int I_PARAMETERS = 134;
    public static final int I_PARAMETER_NOT_SPECIFIED = 135;
    public static final int I_PROLOGUE = 136;
    public static final int I_REGISTERS = 137;
    public static final int I_REGISTER_LIST = 138;
    public static final int I_REGISTER_RANGE = 139;
    public static final int I_RESTART_LOCAL = 140;
    public static final int I_SOURCE = 141;
    public static final int I_SPARSE_SWITCH_ELEMENTS = 142;
    public static final int I_STATEMENT_ARRAY_DATA = 143;
    public static final int I_STATEMENT_FORMAT10t = 144;
    public static final int I_STATEMENT_FORMAT10x = 145;
    public static final int I_STATEMENT_FORMAT11n = 146;
    public static final int I_STATEMENT_FORMAT11x = 147;
    public static final int I_STATEMENT_FORMAT12x = 148;
    public static final int I_STATEMENT_FORMAT20bc = 149;
    public static final int I_STATEMENT_FORMAT20t = 150;
    public static final int I_STATEMENT_FORMAT21c_FIELD = 151;
    public static final int I_STATEMENT_FORMAT21c_METHOD_HANDLE = 152;
    public static final int I_STATEMENT_FORMAT21c_METHOD_TYPE = 153;
    public static final int I_STATEMENT_FORMAT21c_STRING = 154;
    public static final int I_STATEMENT_FORMAT21c_TYPE = 155;
    public static final int I_STATEMENT_FORMAT21ih = 156;
    public static final int I_STATEMENT_FORMAT21lh = 157;
    public static final int I_STATEMENT_FORMAT21s = 158;
    public static final int I_STATEMENT_FORMAT21t = 159;
    public static final int I_STATEMENT_FORMAT22b = 160;
    public static final int I_STATEMENT_FORMAT22c_FIELD = 161;
    public static final int I_STATEMENT_FORMAT22c_TYPE = 162;
    public static final int I_STATEMENT_FORMAT22s = 163;
    public static final int I_STATEMENT_FORMAT22t = 164;
    public static final int I_STATEMENT_FORMAT22x = 165;
    public static final int I_STATEMENT_FORMAT23x = 166;
    public static final int I_STATEMENT_FORMAT30t = 167;
    public static final int I_STATEMENT_FORMAT31c = 168;
    public static final int I_STATEMENT_FORMAT31i = 169;
    public static final int I_STATEMENT_FORMAT31t = 170;
    public static final int I_STATEMENT_FORMAT32x = 171;
    public static final int I_STATEMENT_FORMAT35c_CALL_SITE = 172;
    public static final int I_STATEMENT_FORMAT35c_METHOD = 173;
    public static final int I_STATEMENT_FORMAT35c_TYPE = 174;
    public static final int I_STATEMENT_FORMAT3rc_CALL_SITE = 175;
    public static final int I_STATEMENT_FORMAT3rc_METHOD = 176;
    public static final int I_STATEMENT_FORMAT3rc_TYPE = 177;
    public static final int I_STATEMENT_FORMAT45cc_METHOD = 178;
    public static final int I_STATEMENT_FORMAT4rcc_METHOD = 179;
    public static final int I_STATEMENT_FORMAT51l = 180;
    public static final int I_STATEMENT_PACKED_SWITCH = 181;
    public static final int I_STATEMENT_SPARSE_SWITCH = 182;
    public static final int I_SUBANNOTATION = 183;
    public static final int I_SUPER = 184;
    public static final int LINE_COMMENT = 185;
    public static final int LINE_DIRECTIVE = 186;
    public static final int LOCALS_DIRECTIVE = 187;
    public static final int LOCAL_DIRECTIVE = 188;
    public static final int LONG_LITERAL = 189;
    public static final int MEMBER_NAME = 190;
    public static final int METHOD_DIRECTIVE = 191;
    public static final int METHOD_HANDLE_TYPE_FIELD = 192;
    public static final int METHOD_HANDLE_TYPE_METHOD = 193;
    public static final int NEGATIVE_INTEGER_LITERAL = 194;
    public static final int NULL_LITERAL = 195;
    public static final int OPEN_BRACE = 196;
    public static final int OPEN_PAREN = 197;
    public static final int PACKED_SWITCH_DIRECTIVE = 198;
    public static final int PARAMETER_DIRECTIVE = 199;
    public static final int PARAM_LIST_OR_ID_PRIMITIVE_TYPE = 200;
    public static final int POSITIVE_INTEGER_LITERAL = 201;
    public static final int PRIMITIVE_TYPE = 202;
    public static final int PROLOGUE_DIRECTIVE = 203;
    public static final int REGISTER = 204;
    public static final int REGISTERS_DIRECTIVE = 205;
    public static final int RESTART_LOCAL_DIRECTIVE = 206;
    public static final int SHORT_LITERAL = 207;
    public static final int SIMPLE_NAME = 208;
    public static final int SOURCE_DIRECTIVE = 209;
    public static final int SPARSE_SWITCH_DIRECTIVE = 210;
    public static final int STRING_LITERAL = 211;
    public static final int SUBANNOTATION_DIRECTIVE = 212;
    public static final int SUPER_DIRECTIVE = 213;
    public static final int VERIFICATION_ERROR_TYPE = 214;
    public static final int VOID_TYPE = 215;
    public static final int VTABLE_INDEX = 216;
    public static final int WHITE_SPACE = 217;
    protected TreeAdaptor adaptor;
    private boolean allowOdex;
    private int apiLevel;
    protected DFA31 dfa31;
    protected DFA41 dfa41;
    protected DFA43 dfa43;
    private Opcodes opcodes;
    protected Stack<smali_file_scope> smali_file_stack;
    protected Stack<statements_and_directives_scope> statements_and_directives_stack;
    private boolean verboseErrors;
    public static final String[] tokenNames = {"<invalid>", "<EOR>", "<DOWN>", "<UP>", "ACCESS_SPEC", "ANNOTATION_DIRECTIVE", "ANNOTATION_VISIBILITY", "ARRAY_DATA_DIRECTIVE", "ARRAY_TYPE_PREFIX", "ARROW", "AT", "BOOL_LITERAL", "BYTE_LITERAL", "CATCHALL_DIRECTIVE", "CATCH_DIRECTIVE", "CHAR_LITERAL", "CLASS_DESCRIPTOR", "CLASS_DIRECTIVE", "CLOSE_BRACE", "CLOSE_PAREN", "COLON", "COMMA", "DOTDOT", "DOUBLE_LITERAL", "DOUBLE_LITERAL_OR_ID", "END_ANNOTATION_DIRECTIVE", "END_ARRAY_DATA_DIRECTIVE", "END_FIELD_DIRECTIVE", "END_LOCAL_DIRECTIVE", "END_METHOD_DIRECTIVE", "END_PACKED_SWITCH_DIRECTIVE", "END_PARAMETER_DIRECTIVE", "END_SPARSE_SWITCH_DIRECTIVE", "END_SUBANNOTATION_DIRECTIVE", "ENUM_DIRECTIVE", "EPILOGUE_DIRECTIVE", "EQUAL", "FIELD_DIRECTIVE", "FIELD_OFFSET", "FLOAT_LITERAL", "FLOAT_LITERAL_OR_ID", "HIDDENAPI_RESTRICTION", "IMPLEMENTS_DIRECTIVE", "INLINE_INDEX", "INSTRUCTION_FORMAT10t", "INSTRUCTION_FORMAT10x", "INSTRUCTION_FORMAT10x_ODEX", "INSTRUCTION_FORMAT11n", "INSTRUCTION_FORMAT11x", "INSTRUCTION_FORMAT12x", "INSTRUCTION_FORMAT12x_OR_ID", "INSTRUCTION_FORMAT20bc", "INSTRUCTION_FORMAT20t", "INSTRUCTION_FORMAT21c_FIELD", "INSTRUCTION_FORMAT21c_FIELD_ODEX", "INSTRUCTION_FORMAT21c_METHOD_HANDLE", "INSTRUCTION_FORMAT21c_METHOD_TYPE", "INSTRUCTION_FORMAT21c_STRING", "INSTRUCTION_FORMAT21c_TYPE", "INSTRUCTION_FORMAT21ih", "INSTRUCTION_FORMAT21lh", "INSTRUCTION_FORMAT21s", "INSTRUCTION_FORMAT21t", "INSTRUCTION_FORMAT22b", "INSTRUCTION_FORMAT22c_FIELD", "INSTRUCTION_FORMAT22c_FIELD_ODEX", "INSTRUCTION_FORMAT22c_TYPE", "INSTRUCTION_FORMAT22cs_FIELD", "INSTRUCTION_FORMAT22s", "INSTRUCTION_FORMAT22s_OR_ID", "INSTRUCTION_FORMAT22t", "INSTRUCTION_FORMAT22x", "INSTRUCTION_FORMAT23x", "INSTRUCTION_FORMAT30t", "INSTRUCTION_FORMAT31c", "INSTRUCTION_FORMAT31i", "INSTRUCTION_FORMAT31i_OR_ID", "INSTRUCTION_FORMAT31t", "INSTRUCTION_FORMAT32x", "INSTRUCTION_FORMAT35c_CALL_SITE", "INSTRUCTION_FORMAT35c_METHOD", "INSTRUCTION_FORMAT35c_METHOD_ODEX", "INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE", "INSTRUCTION_FORMAT35c_TYPE", "INSTRUCTION_FORMAT35mi_METHOD", "INSTRUCTION_FORMAT35ms_METHOD", "INSTRUCTION_FORMAT3rc_CALL_SITE", "INSTRUCTION_FORMAT3rc_METHOD", "INSTRUCTION_FORMAT3rc_METHOD_ODEX", "INSTRUCTION_FORMAT3rc_TYPE", "INSTRUCTION_FORMAT3rmi_METHOD", "INSTRUCTION_FORMAT3rms_METHOD", "INSTRUCTION_FORMAT45cc_METHOD", "INSTRUCTION_FORMAT4rcc_METHOD", "INSTRUCTION_FORMAT51l", "INTEGER_LITERAL", "INVALID_TOKEN", "I_ACCESS_LIST", "I_ACCESS_OR_RESTRICTION_LIST", "I_ANNOTATION", "I_ANNOTATIONS", "I_ANNOTATION_ELEMENT", "I_ARRAY_ELEMENTS", "I_ARRAY_ELEMENT_SIZE", "I_CALL_SITE_EXTRA_ARGUMENTS", "I_CALL_SITE_REFERENCE", "I_CATCH", "I_CATCHALL", "I_CATCHES", "I_CLASS_DEF", "I_ENCODED_ARRAY", "I_ENCODED_ENUM", "I_ENCODED_FIELD", "I_ENCODED_METHOD", "I_ENCODED_METHOD_HANDLE", "I_END_LOCAL", "I_EPILOGUE", "I_FIELD", "I_FIELDS", "I_FIELD_INITIAL_VALUE", "I_FIELD_TYPE", "I_IMPLEMENTS", "I_LABEL", "I_LINE", "I_LOCAL", "I_LOCALS", "I_METHOD", "I_METHODS", "I_METHOD_PROTOTYPE", "I_METHOD_RETURN_TYPE", "I_ORDERED_METHOD_ITEMS", "I_PACKED_SWITCH_ELEMENTS", "I_PACKED_SWITCH_START_KEY", "I_PARAMETER", "I_PARAMETERS", "I_PARAMETER_NOT_SPECIFIED", "I_PROLOGUE", "I_REGISTERS", "I_REGISTER_LIST", "I_REGISTER_RANGE", "I_RESTART_LOCAL", "I_SOURCE", "I_SPARSE_SWITCH_ELEMENTS", "I_STATEMENT_ARRAY_DATA", "I_STATEMENT_FORMAT10t", "I_STATEMENT_FORMAT10x", "I_STATEMENT_FORMAT11n", "I_STATEMENT_FORMAT11x", "I_STATEMENT_FORMAT12x", "I_STATEMENT_FORMAT20bc", "I_STATEMENT_FORMAT20t", "I_STATEMENT_FORMAT21c_FIELD", "I_STATEMENT_FORMAT21c_METHOD_HANDLE", "I_STATEMENT_FORMAT21c_METHOD_TYPE", "I_STATEMENT_FORMAT21c_STRING", "I_STATEMENT_FORMAT21c_TYPE", "I_STATEMENT_FORMAT21ih", "I_STATEMENT_FORMAT21lh", "I_STATEMENT_FORMAT21s", "I_STATEMENT_FORMAT21t", "I_STATEMENT_FORMAT22b", "I_STATEMENT_FORMAT22c_FIELD", "I_STATEMENT_FORMAT22c_TYPE", "I_STATEMENT_FORMAT22s", "I_STATEMENT_FORMAT22t", "I_STATEMENT_FORMAT22x", "I_STATEMENT_FORMAT23x", "I_STATEMENT_FORMAT30t", "I_STATEMENT_FORMAT31c", "I_STATEMENT_FORMAT31i", "I_STATEMENT_FORMAT31t", "I_STATEMENT_FORMAT32x", "I_STATEMENT_FORMAT35c_CALL_SITE", "I_STATEMENT_FORMAT35c_METHOD", "I_STATEMENT_FORMAT35c_TYPE", "I_STATEMENT_FORMAT3rc_CALL_SITE", "I_STATEMENT_FORMAT3rc_METHOD", "I_STATEMENT_FORMAT3rc_TYPE", "I_STATEMENT_FORMAT45cc_METHOD", "I_STATEMENT_FORMAT4rcc_METHOD", "I_STATEMENT_FORMAT51l", "I_STATEMENT_PACKED_SWITCH", "I_STATEMENT_SPARSE_SWITCH", "I_SUBANNOTATION", "I_SUPER", "LINE_COMMENT", "LINE_DIRECTIVE", "LOCALS_DIRECTIVE", "LOCAL_DIRECTIVE", "LONG_LITERAL", "MEMBER_NAME", "METHOD_DIRECTIVE", "METHOD_HANDLE_TYPE_FIELD", "METHOD_HANDLE_TYPE_METHOD", "NEGATIVE_INTEGER_LITERAL", "NULL_LITERAL", "OPEN_BRACE", "OPEN_PAREN", "PACKED_SWITCH_DIRECTIVE", "PARAMETER_DIRECTIVE", "PARAM_LIST_OR_ID_PRIMITIVE_TYPE", "POSITIVE_INTEGER_LITERAL", "PRIMITIVE_TYPE", "PROLOGUE_DIRECTIVE", "REGISTER", "REGISTERS_DIRECTIVE", "RESTART_LOCAL_DIRECTIVE", "SHORT_LITERAL", "SIMPLE_NAME", "SOURCE_DIRECTIVE", "SPARSE_SWITCH_DIRECTIVE", "STRING_LITERAL", "SUBANNOTATION_DIRECTIVE", "SUPER_DIRECTIVE", "VERIFICATION_ERROR_TYPE", "VOID_TYPE", "VTABLE_INDEX", "WHITE_SPACE"};
    static final short[] DFA31_eot = DFA.unpackEncodedString("4\uffff");
    static final short[] DFA31_eof = DFA.unpackEncodedString("4\uffff");
    static final String DFA31_minS = "\u0001\u00041\u0014\u0002\uffff";
    static final char[] DFA31_min = DFA.unpackEncodedStringToUnsignedChars(DFA31_minS);
    static final String DFA31_maxS = "\u0001×\u000bÅ\u0001È%Å\u0002\uffff";
    static final char[] DFA31_max = DFA.unpackEncodedStringToUnsignedChars(DFA31_maxS);
    static final String DFA31_acceptS = "2\uffff\u0001\u0001\u0001\u0002";
    static final short[] DFA31_accept = DFA.unpackEncodedString(DFA31_acceptS);
    static final String DFA31_specialS = "4\uffff}>";
    static final short[] DFA31_special = DFA.unpackEncodedString(DFA31_specialS);

    static {
        String[] strArr = {"\u0001\u0002\u0001\uffff\u0001\u000f\u0004\uffff\u0001\t\f\uffff\u0001\b\u000f\uffff\u0001\u0007\u0001\u0003\u0002\uffff\u0001\u0012\u0001\u0013\u0001\u0014\u0001\uffff\u0001\u0015\u0001\uffff\u0001\u0016\u0002\uffff\u0001\u0017\u0001\u0018\u0001\u0019\u0001\u001a\u0001\u001b\u0001\u001c\u0003\uffff\u0001\u001d\u0001\uffff\u0001\u001e\u0001\u001f\u0001 \u0001!\u0001\uffff\u0001\"\u0001#\u0001\uffff\u0001$\u0003\uffff\u0001%\u0001&\u0001\uffff\u0001'\u0001(\u0001)\u0001*\u0001+\u0001,\u0001-\u0006\uffff\u0001.\u0001/\u00010_\uffff\u00011\u0001\uffff\u0001\u0010\u0001\u0011\u0001\u0006\u0001\n\u0004\uffff\u0001\f\u0001\u0005\u0001\r\u0001\uffff\u0001\u000b\u0003\uffff\u0001\u0001\u0005\uffff\u0001\u0004\u0001\u000e", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013\u0002\uffff\u0001\f", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "\u00012°\uffff\u00013", "", ""};
        DFA31_transitionS = strArr;
        int length = strArr.length;
        DFA31_transition = new short[length][];
        for (int i = 0; i < length; i++) {
            DFA31_transition[i] = DFA.unpackEncodedString(DFA31_transitionS[i]);
        }
        String[] strArr2 = {"\u0001\u0004\u0001\uffff\u0001\u0011\u0001\uffff\u0001\u0002\u0002\uffff\u0001\u000b\u0004\uffff\u0001\u0001\u0007\uffff\u0001\n\u000f\uffff\u0001\t\u0001\u0005\u0002\uffff\u0001\u0014\u0001\u0015\u0001\u0016\u0001\uffff\u0001\u0017\u0001\uffff\u0001\u0018\u0002\uffff\u0001\u0019\u0001\u001a\u0001\u001b\u0001\u001c\u0001\u001d\u0001\u001e\u0003\uffff\u0001\u001f\u0001\uffff\u0001 \u0001!\u0001\"\u0001#\u0001\uffff\u0001$\u0001%\u0001\uffff\u0001&\u0003\uffff\u0001'\u0001(\u0001\uffff\u0001)\u0001*\u0001+\u0001,\u0001-\u0001.\u0001/\u0006\uffff\u00010\u00011\u00012_\uffff\u00013\u0001\uffff\u0001\u0012\u0001\u0013\u0001\b\u0001\f\u0004\uffff\u0001\u000e\u0001\u0007\u0001\u000f\u0001\uffff\u0001\r\u0003\uffff\u0001\u0003\u0005\uffff\u0001\u0006\u0001\u0010", "\u00014\u0001\uffff\u00014\u0001\uffff\u00015\u0003\uffff\u00024\u0005\uffff\u00014\u0007\uffff\u00024\u0005\uffff\u00014\b\uffff34[\uffff\u00034\t\uffff\u00024\u0003\uffff\u00014\u0001\uffff\u00024\u0002\uffff\u00024", "\u00016¹\uffff\u00016", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018\u0002\uffff\u0001\u000e", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "\u00017°\uffff\u00018", "", "\u0001\u0004\u0001\uffff\u0001\u0011\u0004\uffff\u0001\u000b\f\uffff\u0001\n\u000f\uffff\u0001\t\u0001\u0005\u0002\uffff\u0001\u0014\u0001\u0015\u0001\u0016\u0001\uffff\u0001\u0017\u0001\uffff\u0001\u0018\u0002\uffff\u0001\u0019\u0001\u001a\u0001\u001b\u0001\u001c\u0001\u001d\u0001\u001e\u0003\uffff\u0001\u001f\u0001\uffff\u0001 \u0001!\u0001\"\u0001#\u0001\uffff\u0001$\u0001%\u0001\uffff\u0001&\u0003\uffff\u0001'\u0001(\u0001\uffff\u0001)\u0001*\u0001+\u0001,\u0001-\u0001.\u0001/\u0006\uffff\u00010\u00011\u00012_\uffff\u00013\u0001\uffff\u0001\u0012\u0001\u0013\u0001\b\u0001\f\u0004\uffff\u0001\u000e\u0001\u0007\u0001\u000f\u0001\uffff\u0001\r\u0003\uffff\u0001\u0003\u0005\uffff\u0001\u0006\u0001\u0010", "\u00015", "", ""};
        DFA41_transitionS = strArr2;
        DFA41_eot = DFA.unpackEncodedString("9\uffff");
        DFA41_eof = DFA.unpackEncodedString("9\uffff");
        DFA41_min = DFA.unpackEncodedStringToUnsignedChars(DFA41_minS);
        DFA41_max = DFA.unpackEncodedStringToUnsignedChars(DFA41_maxS);
        DFA41_accept = DFA.unpackEncodedString(DFA41_acceptS);
        DFA41_special = DFA.unpackEncodedString(DFA41_specialS);
        int length2 = strArr2.length;
        DFA41_transition = new short[length2][];
        for (int i2 = 0; i2 < length2; i2++) {
            DFA41_transition[i2] = DFA.unpackEncodedString(DFA41_transitionS[i2]);
        }
        String[] strArr3 = {"\u0001F\u0001\uffff\u0001\u0001\u0005\uffff\u0002\u0001\u0005\uffff\u0001\u0001\u0007\uffff\u0002\u0001\u0001\uffff\u0001\u0001\u0003\uffff\u0001\u0001\b\uffff3\u0001[\uffff\u0003\u0001\t\uffff\u0002\u0001\u0003\uffff\u0001\u0001\u0001\uffff\u0002\u0001\u0002\uffff\u0002\u0001", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "\u0001\uffff", ""};
        DFA43_transitionS = strArr3;
        DFA43_eot = DFA.unpackEncodedString("H\uffff");
        DFA43_eof = DFA.unpackEncodedString("H\uffff");
        DFA43_min = DFA.unpackEncodedStringToUnsignedChars(DFA43_minS);
        DFA43_max = DFA.unpackEncodedStringToUnsignedChars(DFA43_maxS);
        DFA43_accept = DFA.unpackEncodedString(DFA43_acceptS);
        DFA43_special = DFA.unpackEncodedString(DFA43_specialS);
        int length3 = strArr3.length;
        DFA43_transition = new short[length3][];
        for (int i3 = 0; i3 < length3; i3++) {
            DFA43_transition[i3] = DFA.unpackEncodedString(DFA43_transitionS[i3]);
        }
        FOLLOW_class_spec_in_smali_file1150 = new BitSet(new long[]{4535485595680L, 0, Long.MIN_VALUE, 2228224});
        FOLLOW_super_spec_in_smali_file1161 = new BitSet(new long[]{4535485595680L, 0, Long.MIN_VALUE, 2228224});
        FOLLOW_implements_spec_in_smali_file1169 = new BitSet(new long[]{4535485595680L, 0, Long.MIN_VALUE, 2228224});
        FOLLOW_source_spec_in_smali_file1178 = new BitSet(new long[]{4535485595680L, 0, Long.MIN_VALUE, 2228224});
        FOLLOW_method_in_smali_file1186 = new BitSet(new long[]{4535485595680L, 0, Long.MIN_VALUE, 2228224});
        FOLLOW_field_in_smali_file1192 = new BitSet(new long[]{4535485595680L, 0, Long.MIN_VALUE, 2228224});
        FOLLOW_annotation_in_smali_file1198 = new BitSet(new long[]{4535485595680L, 0, Long.MIN_VALUE, 2228224});
        FOLLOW_EOF_in_smali_file1209 = new BitSet(new long[]{2});
        FOLLOW_CLASS_DIRECTIVE_in_class_spec1296 = new BitSet(new long[]{65552});
        FOLLOW_access_list_in_class_spec1298 = new BitSet(new long[]{65536});
        FOLLOW_CLASS_DESCRIPTOR_in_class_spec1300 = new BitSet(new long[]{2});
        FOLLOW_SUPER_DIRECTIVE_in_super_spec1318 = new BitSet(new long[]{65536});
        FOLLOW_CLASS_DESCRIPTOR_in_super_spec1320 = new BitSet(new long[]{2});
        FOLLOW_IMPLEMENTS_DIRECTIVE_in_implements_spec1339 = new BitSet(new long[]{65536});
        FOLLOW_CLASS_DESCRIPTOR_in_implements_spec1341 = new BitSet(new long[]{2});
        FOLLOW_SOURCE_DIRECTIVE_in_source_spec1360 = new BitSet(new long[]{0, 0, 0, 524288});
        FOLLOW_STRING_LITERAL_in_source_spec1362 = new BitSet(new long[]{2});
        FOLLOW_ACCESS_SPEC_in_access_list1381 = new BitSet(new long[]{18});
        FOLLOW_access_or_restriction_in_access_or_restriction_list1416 = new BitSet(new long[]{2199023255570L});
        FOLLOW_FIELD_DIRECTIVE_in_field1449 = new BitSet(new long[]{5180673390213597264L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_access_or_restriction_list_in_field1451 = new BitSet(new long[]{5180673390213597264L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_member_name_in_field1453 = new BitSet(new long[]{1048576});
        FOLLOW_COLON_in_field1455 = new BitSet(new long[]{65792, 0, 0, 1024});
        FOLLOW_nonvoid_type_descriptor_in_field1457 = new BitSet(new long[]{68853694498L});
        FOLLOW_EQUAL_in_field1460 = new BitSet(new long[]{5180673957157771600L, 1883222383, 6917529027641081856L, 14260031});
        FOLLOW_literal_in_field1462 = new BitSet(new long[]{134217762});
        FOLLOW_annotation_in_field1475 = new BitSet(new long[]{134217762});
        FOLLOW_END_FIELD_DIRECTIVE_in_field1489 = new BitSet(new long[]{2});
        FOLLOW_METHOD_DIRECTIVE_in_method1600 = new BitSet(new long[]{5180673390213597264L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_access_or_restriction_list_in_method1602 = new BitSet(new long[]{5180673390213597264L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_member_name_in_method1604 = new BitSet(new long[]{0, 0, 0, 32});
        FOLLOW_method_prototype_in_method1606 = new BitSet(new long[]{-17557019926368L, SieveCacheKt.NodeLinkMask, 2017612633061982208L, 420032});
        FOLLOW_statements_and_directives_in_method1608 = new BitSet(new long[]{536870912});
        FOLLOW_END_METHOD_DIRECTIVE_in_method1614 = new BitSet(new long[]{2});
        FOLLOW_ordered_method_item_in_statements_and_directives1659 = new BitSet(new long[]{-17557556797278L, SieveCacheKt.NodeLinkMask, 2017612633061982208L, 420032});
        FOLLOW_registers_directive_in_statements_and_directives1667 = new BitSet(new long[]{-17557556797278L, SieveCacheKt.NodeLinkMask, 2017612633061982208L, 420032});
        FOLLOW_catch_directive_in_statements_and_directives1675 = new BitSet(new long[]{-17557556797278L, SieveCacheKt.NodeLinkMask, 2017612633061982208L, 420032});
        FOLLOW_catchall_directive_in_statements_and_directives1683 = new BitSet(new long[]{-17557556797278L, SieveCacheKt.NodeLinkMask, 2017612633061982208L, 420032});
        FOLLOW_parameter_directive_in_statements_and_directives1691 = new BitSet(new long[]{-17557556797278L, SieveCacheKt.NodeLinkMask, 2017612633061982208L, 420032});
        FOLLOW_annotation_in_statements_and_directives1699 = new BitSet(new long[]{-17557556797278L, SieveCacheKt.NodeLinkMask, 2017612633061982208L, 420032});
        FOLLOW_label_in_ordered_method_item1784 = new BitSet(new long[]{2});
        FOLLOW_instruction_in_ordered_method_item1790 = new BitSet(new long[]{2});
        FOLLOW_debug_directive_in_ordered_method_item1796 = new BitSet(new long[]{2});
        FOLLOW_REGISTERS_DIRECTIVE_in_registers_directive1816 = new BitSet(new long[]{36864, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_integral_literal_in_registers_directive1820 = new BitSet(new long[]{2});
        FOLLOW_LOCALS_DIRECTIVE_in_registers_directive1840 = new BitSet(new long[]{36864, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_integral_literal_in_registers_directive1844 = new BitSet(new long[]{2});
        FOLLOW_PARAM_LIST_OR_ID_PRIMITIVE_TYPE_in_param_list_or_id1876 = new BitSet(new long[]{2, 0, 0, 256});
        FOLLOW_SIMPLE_NAME_in_simple_name1889 = new BitSet(new long[]{2});
        FOLLOW_ACCESS_SPEC_in_simple_name1895 = new BitSet(new long[]{2});
        FOLLOW_HIDDENAPI_RESTRICTION_in_simple_name1906 = new BitSet(new long[]{2});
        FOLLOW_VERIFICATION_ERROR_TYPE_in_simple_name1917 = new BitSet(new long[]{2});
        FOLLOW_POSITIVE_INTEGER_LITERAL_in_simple_name1928 = new BitSet(new long[]{2});
        FOLLOW_NEGATIVE_INTEGER_LITERAL_in_simple_name1939 = new BitSet(new long[]{2});
        FOLLOW_FLOAT_LITERAL_OR_ID_in_simple_name1950 = new BitSet(new long[]{2});
        FOLLOW_DOUBLE_LITERAL_OR_ID_in_simple_name1961 = new BitSet(new long[]{2});
        FOLLOW_BOOL_LITERAL_in_simple_name1972 = new BitSet(new long[]{2});
        FOLLOW_NULL_LITERAL_in_simple_name1983 = new BitSet(new long[]{2});
        FOLLOW_REGISTER_in_simple_name1994 = new BitSet(new long[]{2});
        FOLLOW_param_list_or_id_in_simple_name2005 = new BitSet(new long[]{2});
        FOLLOW_PRIMITIVE_TYPE_in_simple_name2015 = new BitSet(new long[]{2});
        FOLLOW_VOID_TYPE_in_simple_name2026 = new BitSet(new long[]{2});
        FOLLOW_ANNOTATION_VISIBILITY_in_simple_name2037 = new BitSet(new long[]{2});
        FOLLOW_METHOD_HANDLE_TYPE_FIELD_in_simple_name2048 = new BitSet(new long[]{2});
        FOLLOW_METHOD_HANDLE_TYPE_METHOD_in_simple_name2054 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT10t_in_simple_name2060 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT10x_in_simple_name2071 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT10x_ODEX_in_simple_name2082 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT11x_in_simple_name2093 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT12x_OR_ID_in_simple_name2104 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21c_FIELD_in_simple_name2115 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21c_FIELD_ODEX_in_simple_name2126 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_simple_name2137 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_simple_name2148 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_simple_name2159 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_simple_name2170 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21t_in_simple_name2181 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22c_FIELD_in_simple_name2192 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22c_FIELD_ODEX_in_simple_name2203 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_simple_name2214 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22cs_FIELD_in_simple_name2225 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22s_OR_ID_in_simple_name2236 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22t_in_simple_name2247 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT23x_in_simple_name2258 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT31i_OR_ID_in_simple_name2269 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT31t_in_simple_name2280 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_simple_name2291 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_simple_name2302 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT35c_METHOD_ODEX_in_simple_name2313 = new BitSet(new long[]{2});
        f425x8f35779b = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_simple_name2335 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT35mi_METHOD_in_simple_name2346 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT35ms_METHOD_in_simple_name2357 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_simple_name2368 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_simple_name2379 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT51l_in_simple_name2390 = new BitSet(new long[]{2});
        FOLLOW_simple_name_in_member_name2405 = new BitSet(new long[]{2});
        FOLLOW_MEMBER_NAME_in_member_name2411 = new BitSet(new long[]{2});
        FOLLOW_OPEN_PAREN_in_method_prototype2426 = new BitSet(new long[]{590080, 0, 0, 1280});
        FOLLOW_param_list_in_method_prototype2428 = new BitSet(new long[]{524288});
        FOLLOW_CLOSE_PAREN_in_method_prototype2430 = new BitSet(new long[]{65792, 0, 0, 8389632});
        FOLLOW_type_descriptor_in_method_prototype2432 = new BitSet(new long[]{2});
        f436x6b13af31 = new BitSet(new long[]{2});
        FOLLOW_param_list_or_id_primitive_type_in_param_list2477 = new BitSet(new long[]{2, 0, 0, 256});
        FOLLOW_nonvoid_type_descriptor_in_param_list2484 = new BitSet(new long[]{65794, 0, 0, 1024});
        FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor2495 = new BitSet(new long[]{65536, 0, 0, 1024});
        FOLLOW_set_in_array_descriptor2497 = new BitSet(new long[]{2});
        FOLLOW_VOID_TYPE_in_type_descriptor2513 = new BitSet(new long[]{2});
        FOLLOW_PRIMITIVE_TYPE_in_type_descriptor2519 = new BitSet(new long[]{2});
        FOLLOW_CLASS_DESCRIPTOR_in_type_descriptor2525 = new BitSet(new long[]{2});
        FOLLOW_array_descriptor_in_type_descriptor2531 = new BitSet(new long[]{2});
        FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor2541 = new BitSet(new long[]{2});
        FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor2547 = new BitSet(new long[]{2});
        FOLLOW_array_descriptor_in_nonvoid_type_descriptor2553 = new BitSet(new long[]{2});
        FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor2563 = new BitSet(new long[]{2});
        FOLLOW_array_descriptor_in_reference_type_descriptor2569 = new BitSet(new long[]{2});
        FOLLOW_POSITIVE_INTEGER_LITERAL_in_integer_literal2579 = new BitSet(new long[]{2});
        FOLLOW_NEGATIVE_INTEGER_LITERAL_in_integer_literal2590 = new BitSet(new long[]{2});
        FOLLOW_FLOAT_LITERAL_OR_ID_in_float_literal2605 = new BitSet(new long[]{2});
        FOLLOW_FLOAT_LITERAL_in_float_literal2616 = new BitSet(new long[]{2});
        FOLLOW_DOUBLE_LITERAL_OR_ID_in_double_literal2626 = new BitSet(new long[]{2});
        FOLLOW_DOUBLE_LITERAL_in_double_literal2637 = new BitSet(new long[]{2});
        FOLLOW_LONG_LITERAL_in_literal2647 = new BitSet(new long[]{2});
        FOLLOW_integer_literal_in_literal2653 = new BitSet(new long[]{2});
        FOLLOW_SHORT_LITERAL_in_literal2659 = new BitSet(new long[]{2});
        FOLLOW_BYTE_LITERAL_in_literal2665 = new BitSet(new long[]{2});
        FOLLOW_float_literal_in_literal2671 = new BitSet(new long[]{2});
        FOLLOW_double_literal_in_literal2677 = new BitSet(new long[]{2});
        FOLLOW_CHAR_LITERAL_in_literal2683 = new BitSet(new long[]{2});
        FOLLOW_STRING_LITERAL_in_literal2689 = new BitSet(new long[]{2});
        FOLLOW_BOOL_LITERAL_in_literal2695 = new BitSet(new long[]{2});
        FOLLOW_NULL_LITERAL_in_literal2701 = new BitSet(new long[]{2});
        FOLLOW_array_literal_in_literal2707 = new BitSet(new long[]{2});
        FOLLOW_subannotation_in_literal2713 = new BitSet(new long[]{2});
        FOLLOW_type_field_method_literal_in_literal2719 = new BitSet(new long[]{2});
        FOLLOW_enum_literal_in_literal2725 = new BitSet(new long[]{2});
        FOLLOW_method_handle_literal_in_literal2731 = new BitSet(new long[]{2});
        FOLLOW_method_prototype_in_literal2737 = new BitSet(new long[]{2});
        FOLLOW_integer_literal_in_parsed_integer_literal2750 = new BitSet(new long[]{2});
        FOLLOW_LONG_LITERAL_in_integral_literal2762 = new BitSet(new long[]{2});
        FOLLOW_integer_literal_in_integral_literal2768 = new BitSet(new long[]{2});
        FOLLOW_SHORT_LITERAL_in_integral_literal2774 = new BitSet(new long[]{2});
        FOLLOW_CHAR_LITERAL_in_integral_literal2780 = new BitSet(new long[]{2});
        FOLLOW_BYTE_LITERAL_in_integral_literal2786 = new BitSet(new long[]{2});
        FOLLOW_LONG_LITERAL_in_fixed_32bit_literal2796 = new BitSet(new long[]{2});
        FOLLOW_integer_literal_in_fixed_32bit_literal2802 = new BitSet(new long[]{2});
        FOLLOW_SHORT_LITERAL_in_fixed_32bit_literal2808 = new BitSet(new long[]{2});
        FOLLOW_BYTE_LITERAL_in_fixed_32bit_literal2814 = new BitSet(new long[]{2});
        FOLLOW_float_literal_in_fixed_32bit_literal2820 = new BitSet(new long[]{2});
        FOLLOW_CHAR_LITERAL_in_fixed_32bit_literal2826 = new BitSet(new long[]{2});
        FOLLOW_BOOL_LITERAL_in_fixed_32bit_literal2832 = new BitSet(new long[]{2});
        FOLLOW_integer_literal_in_fixed_literal2842 = new BitSet(new long[]{2});
        FOLLOW_LONG_LITERAL_in_fixed_literal2848 = new BitSet(new long[]{2});
        FOLLOW_SHORT_LITERAL_in_fixed_literal2854 = new BitSet(new long[]{2});
        FOLLOW_BYTE_LITERAL_in_fixed_literal2860 = new BitSet(new long[]{2});
        FOLLOW_float_literal_in_fixed_literal2866 = new BitSet(new long[]{2});
        FOLLOW_double_literal_in_fixed_literal2872 = new BitSet(new long[]{2});
        FOLLOW_CHAR_LITERAL_in_fixed_literal2878 = new BitSet(new long[]{2});
        FOLLOW_BOOL_LITERAL_in_fixed_literal2884 = new BitSet(new long[]{2});
        FOLLOW_OPEN_BRACE_in_array_literal2894 = new BitSet(new long[]{5180673957158033744L, 1883222383, 6917529027641081856L, 14260031});
        FOLLOW_literal_in_array_literal2897 = new BitSet(new long[]{2359296});
        FOLLOW_COMMA_in_array_literal2900 = new BitSet(new long[]{5180673957157771600L, 1883222383, 6917529027641081856L, 14260031});
        FOLLOW_literal_in_array_literal2902 = new BitSet(new long[]{2359296});
        FOLLOW_CLOSE_BRACE_in_array_literal2910 = new BitSet(new long[]{2});
        FOLLOW_simple_name_in_annotation_element2934 = new BitSet(new long[]{68719476736L});
        FOLLOW_EQUAL_in_annotation_element2936 = new BitSet(new long[]{5180673957157771600L, 1883222383, 6917529027641081856L, 14260031});
        FOLLOW_literal_in_annotation_element2938 = new BitSet(new long[]{2});
        FOLLOW_ANNOTATION_DIRECTIVE_in_annotation2963 = new BitSet(new long[]{64});
        FOLLOW_ANNOTATION_VISIBILITY_in_annotation2965 = new BitSet(new long[]{65536});
        FOLLOW_CLASS_DESCRIPTOR_in_annotation2967 = new BitSet(new long[]{5180673390247151696L, 1883222383, 0, 12654351});
        FOLLOW_annotation_element_in_annotation2973 = new BitSet(new long[]{5180673390247151696L, 1883222383, 0, 12654351});
        FOLLOW_END_ANNOTATION_DIRECTIVE_in_annotation2976 = new BitSet(new long[]{2});
        FOLLOW_SUBANNOTATION_DIRECTIVE_in_subannotation3009 = new BitSet(new long[]{65536});
        FOLLOW_CLASS_DESCRIPTOR_in_subannotation3011 = new BitSet(new long[]{5180673398803531856L, 1883222383, 0, 12654351});
        FOLLOW_annotation_element_in_subannotation3013 = new BitSet(new long[]{5180673398803531856L, 1883222383, 0, 12654351});
        FOLLOW_END_SUBANNOTATION_DIRECTIVE_in_subannotation3016 = new BitSet(new long[]{2});
        FOLLOW_ENUM_DIRECTIVE_in_enum_literal3043 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_field_reference_in_enum_literal3045 = new BitSet(new long[]{2});
        f439xef26b8ea = new BitSet(new long[]{2});
        f440xef26b908 = new BitSet(new long[]{512});
        FOLLOW_ARROW_in_type_field_method_literal3076 = new BitSet(new long[]{5180673390213597264L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_member_name_in_type_field_method_literal3088 = new BitSet(new long[]{1048576});
        FOLLOW_COLON_in_type_field_method_literal3090 = new BitSet(new long[]{65792, 0, 0, 1024});
        FOLLOW_nonvoid_type_descriptor_in_type_field_method_literal3092 = new BitSet(new long[]{2});
        FOLLOW_member_name_in_type_field_method_literal3115 = new BitSet(new long[]{0, 0, 0, 32});
        FOLLOW_method_prototype_in_type_field_method_literal3117 = new BitSet(new long[]{2});
        FOLLOW_PRIMITIVE_TYPE_in_type_field_method_literal3150 = new BitSet(new long[]{2});
        FOLLOW_VOID_TYPE_in_type_field_method_literal3156 = new BitSet(new long[]{2});
        FOLLOW_simple_name_in_call_site_reference3166 = new BitSet(new long[]{0, 0, 0, 32});
        FOLLOW_OPEN_PAREN_in_call_site_reference3168 = new BitSet(new long[]{0, 0, 0, 524288});
        FOLLOW_STRING_LITERAL_in_call_site_reference3170 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_call_site_reference3172 = new BitSet(new long[]{0, 0, 0, 32});
        FOLLOW_method_prototype_in_call_site_reference3174 = new BitSet(new long[]{2621440});
        FOLLOW_COMMA_in_call_site_reference3177 = new BitSet(new long[]{5180673957157771600L, 1883222383, 6917529027641081856L, 14260031});
        FOLLOW_literal_in_call_site_reference3179 = new BitSet(new long[]{2621440});
        FOLLOW_CLOSE_PAREN_in_call_site_reference3183 = new BitSet(new long[]{1024});
        FOLLOW_AT_in_call_site_reference3185 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_method_reference_in_call_site_reference3187 = new BitSet(new long[]{2});
        FOLLOW_METHOD_HANDLE_TYPE_FIELD_in_method_handle_reference3231 = new BitSet(new long[]{1024});
        FOLLOW_AT_in_method_handle_reference3233 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_field_reference_in_method_handle_reference3235 = new BitSet(new long[]{2});
        FOLLOW_METHOD_HANDLE_TYPE_METHOD_in_method_handle_reference3247 = new BitSet(new long[]{1024});
        FOLLOW_AT_in_method_handle_reference3249 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_method_reference_in_method_handle_reference3251 = new BitSet(new long[]{2});
        f424xbdd8a04e = new BitSet(new long[]{1024});
        FOLLOW_AT_in_method_handle_reference3265 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_method_reference_in_method_handle_reference3267 = new BitSet(new long[]{2});
        FOLLOW_method_handle_reference_in_method_handle_literal3283 = new BitSet(new long[]{2});
        FOLLOW_reference_type_descriptor_in_method_reference3304 = new BitSet(new long[]{512});
        FOLLOW_ARROW_in_method_reference3306 = new BitSet(new long[]{5180673390213597264L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_member_name_in_method_reference3310 = new BitSet(new long[]{0, 0, 0, 32});
        FOLLOW_method_prototype_in_method_reference3312 = new BitSet(new long[]{2});
        FOLLOW_reference_type_descriptor_in_field_reference3334 = new BitSet(new long[]{512});
        FOLLOW_ARROW_in_field_reference3336 = new BitSet(new long[]{5180673390213597264L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_member_name_in_field_reference3340 = new BitSet(new long[]{1048576});
        FOLLOW_COLON_in_field_reference3342 = new BitSet(new long[]{65792, 0, 0, 1024});
        FOLLOW_nonvoid_type_descriptor_in_field_reference3344 = new BitSet(new long[]{2});
        FOLLOW_COLON_in_label3365 = new BitSet(new long[]{5180673390213597264L, 1883222383, 0, 12654351});
        FOLLOW_simple_name_in_label3367 = new BitSet(new long[]{2});
        FOLLOW_COLON_in_label_ref3386 = new BitSet(new long[]{5180673390213597264L, 1883222383, 0, 12654351});
        FOLLOW_simple_name_in_label_ref3388 = new BitSet(new long[]{2});
        FOLLOW_REGISTER_in_register_list3402 = new BitSet(new long[]{2097154});
        FOLLOW_COMMA_in_register_list3405 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_register_list3407 = new BitSet(new long[]{2097154});
        FOLLOW_REGISTER_in_register_range3442 = new BitSet(new long[]{4194306});
        FOLLOW_DOTDOT_in_register_range3445 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_register_range3449 = new BitSet(new long[]{2});
        FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference3478 = new BitSet(new long[]{2});
        FOLLOW_field_reference_in_verification_error_reference3482 = new BitSet(new long[]{2});
        FOLLOW_method_reference_in_verification_error_reference3486 = new BitSet(new long[]{2});
        FOLLOW_CATCH_DIRECTIVE_in_catch_directive3496 = new BitSet(new long[]{65792, 0, 0, 1024});
        FOLLOW_nonvoid_type_descriptor_in_catch_directive3498 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_catch_directive3500 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_catch_directive3504 = new BitSet(new long[]{4194304});
        FOLLOW_DOTDOT_in_catch_directive3506 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_catch_directive3510 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_catch_directive3512 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_catch_directive3516 = new BitSet(new long[]{2});
        FOLLOW_CATCHALL_DIRECTIVE_in_catchall_directive3548 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_catchall_directive3550 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_catchall_directive3554 = new BitSet(new long[]{4194304});
        FOLLOW_DOTDOT_in_catchall_directive3556 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_catchall_directive3560 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_catchall_directive3562 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_catchall_directive3566 = new BitSet(new long[]{2});
        FOLLOW_PARAMETER_DIRECTIVE_in_parameter_directive3605 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_parameter_directive3607 = new BitSet(new long[]{2149580834L});
        FOLLOW_COMMA_in_parameter_directive3610 = new BitSet(new long[]{0, 0, 0, 524288});
        FOLLOW_STRING_LITERAL_in_parameter_directive3612 = new BitSet(new long[]{2147483682L});
        FOLLOW_annotation_in_parameter_directive3623 = new BitSet(new long[]{2147483682L});
        FOLLOW_END_PARAMETER_DIRECTIVE_in_parameter_directive3636 = new BitSet(new long[]{2});
        FOLLOW_line_directive_in_debug_directive3709 = new BitSet(new long[]{2});
        FOLLOW_local_directive_in_debug_directive3715 = new BitSet(new long[]{2});
        FOLLOW_end_local_directive_in_debug_directive3721 = new BitSet(new long[]{2});
        FOLLOW_restart_local_directive_in_debug_directive3727 = new BitSet(new long[]{2});
        FOLLOW_prologue_directive_in_debug_directive3733 = new BitSet(new long[]{2});
        FOLLOW_epilogue_directive_in_debug_directive3739 = new BitSet(new long[]{2});
        FOLLOW_source_directive_in_debug_directive3745 = new BitSet(new long[]{2});
        FOLLOW_LINE_DIRECTIVE_in_line_directive3755 = new BitSet(new long[]{36864, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_integral_literal_in_line_directive3757 = new BitSet(new long[]{2});
        FOLLOW_LOCAL_DIRECTIVE_in_local_directive3780 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_local_directive3782 = new BitSet(new long[]{2097154});
        FOLLOW_COMMA_in_local_directive3785 = new BitSet(new long[]{0, 0, 0, 524296});
        FOLLOW_NULL_LITERAL_in_local_directive3788 = new BitSet(new long[]{1048576});
        FOLLOW_STRING_LITERAL_in_local_directive3794 = new BitSet(new long[]{1048576});
        FOLLOW_COLON_in_local_directive3797 = new BitSet(new long[]{65792, 0, 0, 8389632});
        FOLLOW_VOID_TYPE_in_local_directive3800 = new BitSet(new long[]{2097154});
        FOLLOW_nonvoid_type_descriptor_in_local_directive3804 = new BitSet(new long[]{2097154});
        FOLLOW_COMMA_in_local_directive3838 = new BitSet(new long[]{0, 0, 0, 524288});
        FOLLOW_STRING_LITERAL_in_local_directive3842 = new BitSet(new long[]{2});
        FOLLOW_END_LOCAL_DIRECTIVE_in_end_local_directive3884 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_end_local_directive3886 = new BitSet(new long[]{2});
        FOLLOW_RESTART_LOCAL_DIRECTIVE_in_restart_local_directive3909 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_restart_local_directive3911 = new BitSet(new long[]{2});
        FOLLOW_PROLOGUE_DIRECTIVE_in_prologue_directive3934 = new BitSet(new long[]{2});
        FOLLOW_EPILOGUE_DIRECTIVE_in_epilogue_directive3955 = new BitSet(new long[]{2});
        FOLLOW_SOURCE_DIRECTIVE_in_source_directive3976 = new BitSet(new long[]{2, 0, 0, 524288});
        FOLLOW_STRING_LITERAL_in_source_directive3978 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT12x_in_instruction_format12x4003 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT12x_OR_ID_in_instruction_format12x4009 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22s_in_instruction_format22s4024 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22s_OR_ID_in_instruction_format22s4030 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT31i_in_instruction_format31i4045 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT31i_OR_ID_in_instruction_format31i4051 = new BitSet(new long[]{2});
        f426x1c3a5c15 = new BitSet(new long[]{2});
        f423x303f2be0 = new BitSet(new long[]{2});
        FOLLOW_insn_format10t_in_instruction4089 = new BitSet(new long[]{2});
        FOLLOW_insn_format10x_in_instruction4095 = new BitSet(new long[]{2});
        FOLLOW_insn_format10x_odex_in_instruction4101 = new BitSet(new long[]{2});
        FOLLOW_insn_format11n_in_instruction4107 = new BitSet(new long[]{2});
        FOLLOW_insn_format11x_in_instruction4113 = new BitSet(new long[]{2});
        FOLLOW_insn_format12x_in_instruction4119 = new BitSet(new long[]{2});
        FOLLOW_insn_format20bc_in_instruction4125 = new BitSet(new long[]{2});
        FOLLOW_insn_format20t_in_instruction4131 = new BitSet(new long[]{2});
        FOLLOW_insn_format21c_field_in_instruction4137 = new BitSet(new long[]{2});
        FOLLOW_insn_format21c_field_odex_in_instruction4143 = new BitSet(new long[]{2});
        FOLLOW_insn_format21c_method_handle_in_instruction4149 = new BitSet(new long[]{2});
        FOLLOW_insn_format21c_method_type_in_instruction4155 = new BitSet(new long[]{2});
        FOLLOW_insn_format21c_string_in_instruction4161 = new BitSet(new long[]{2});
        FOLLOW_insn_format21c_type_in_instruction4167 = new BitSet(new long[]{2});
        FOLLOW_insn_format21ih_in_instruction4173 = new BitSet(new long[]{2});
        FOLLOW_insn_format21lh_in_instruction4179 = new BitSet(new long[]{2});
        FOLLOW_insn_format21s_in_instruction4185 = new BitSet(new long[]{2});
        FOLLOW_insn_format21t_in_instruction4191 = new BitSet(new long[]{2});
        FOLLOW_insn_format22b_in_instruction4197 = new BitSet(new long[]{2});
        FOLLOW_insn_format22c_field_in_instruction4203 = new BitSet(new long[]{2});
        FOLLOW_insn_format22c_field_odex_in_instruction4209 = new BitSet(new long[]{2});
        FOLLOW_insn_format22c_type_in_instruction4215 = new BitSet(new long[]{2});
        FOLLOW_insn_format22cs_field_in_instruction4221 = new BitSet(new long[]{2});
        FOLLOW_insn_format22s_in_instruction4227 = new BitSet(new long[]{2});
        FOLLOW_insn_format22t_in_instruction4233 = new BitSet(new long[]{2});
        FOLLOW_insn_format22x_in_instruction4239 = new BitSet(new long[]{2});
        FOLLOW_insn_format23x_in_instruction4245 = new BitSet(new long[]{2});
        FOLLOW_insn_format30t_in_instruction4251 = new BitSet(new long[]{2});
        FOLLOW_insn_format31c_in_instruction4257 = new BitSet(new long[]{2});
        FOLLOW_insn_format31i_in_instruction4263 = new BitSet(new long[]{2});
        FOLLOW_insn_format31t_in_instruction4269 = new BitSet(new long[]{2});
        FOLLOW_insn_format32x_in_instruction4275 = new BitSet(new long[]{2});
        FOLLOW_insn_format35c_call_site_in_instruction4281 = new BitSet(new long[]{2});
        FOLLOW_insn_format35c_method_in_instruction4287 = new BitSet(new long[]{2});
        FOLLOW_insn_format35c_type_in_instruction4293 = new BitSet(new long[]{2});
        FOLLOW_insn_format35c_method_odex_in_instruction4299 = new BitSet(new long[]{2});
        FOLLOW_insn_format35mi_method_in_instruction4305 = new BitSet(new long[]{2});
        FOLLOW_insn_format35ms_method_in_instruction4311 = new BitSet(new long[]{2});
        FOLLOW_insn_format3rc_call_site_in_instruction4317 = new BitSet(new long[]{2});
        FOLLOW_insn_format3rc_method_in_instruction4323 = new BitSet(new long[]{2});
        FOLLOW_insn_format3rc_method_odex_in_instruction4329 = new BitSet(new long[]{2});
        FOLLOW_insn_format3rc_type_in_instruction4335 = new BitSet(new long[]{2});
        FOLLOW_insn_format3rmi_method_in_instruction4341 = new BitSet(new long[]{2});
        FOLLOW_insn_format3rms_method_in_instruction4347 = new BitSet(new long[]{2});
        FOLLOW_insn_format45cc_method_in_instruction4353 = new BitSet(new long[]{2});
        FOLLOW_insn_format4rcc_method_in_instruction4359 = new BitSet(new long[]{2});
        FOLLOW_insn_format51l_in_instruction4365 = new BitSet(new long[]{2});
        FOLLOW_insn_array_data_directive_in_instruction4371 = new BitSet(new long[]{2});
        FOLLOW_insn_packed_switch_directive_in_instruction4377 = new BitSet(new long[]{2});
        FOLLOW_insn_sparse_switch_directive_in_instruction4383 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t4403 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_insn_format10t4405 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x4435 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT10x_ODEX_in_insn_format10x_odex4463 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n4484 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format11n4486 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format11n4488 = new BitSet(new long[]{36864, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_integral_literal_in_insn_format11n4490 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x4522 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format11x4524 = new BitSet(new long[]{2});
        FOLLOW_instruction_format12x_in_insn_format12x4554 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format12x4556 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format12x4558 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format12x4560 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc4592 = new BitSet(new long[]{0, 0, 0, 4194304});
        FOLLOW_VERIFICATION_ERROR_TYPE_in_insn_format20bc4594 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format20bc4596 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_verification_error_reference_in_insn_format20bc4598 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t4635 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_insn_format20t4637 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21c_FIELD_in_insn_format21c_field4667 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21c_field4669 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21c_field4671 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_field_reference_in_insn_format21c_field4673 = new BitSet(new long[]{2});
        f417x696f81cd = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21c_field_odex4707 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21c_field_odex4709 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_field_reference_in_insn_format21c_field_odex4711 = new BitSet(new long[]{2});
        f418x8b67cd6d = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21c_method_handle4751 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21c_method_handle4753 = new BitSet(new long[]{0, 262144, 0, 3});
        f438xd17c1e37 = new BitSet(new long[]{2});
        f419xcbb28bce = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21c_method_type4803 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21c_method_type4805 = new BitSet(new long[]{0, 0, 0, 32});
        FOLLOW_method_prototype_in_insn_format21c_method_type4807 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string4851 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21c_string4853 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21c_string4855 = new BitSet(new long[]{0, 0, 0, 524288});
        FOLLOW_STRING_LITERAL_in_insn_format21c_string4857 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type4889 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21c_type4891 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21c_type4893 = new BitSet(new long[]{65792, 0, 0, 1024});
        FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type4895 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih4927 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21ih4929 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21ih4931 = new BitSet(new long[]{1649267480576L, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_fixed_32bit_literal_in_insn_format21ih4933 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh4965 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21lh4967 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21lh4969 = new BitSet(new long[]{1649267480576L, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_fixed_32bit_literal_in_insn_format21lh4971 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s5003 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21s5005 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21s5007 = new BitSet(new long[]{36864, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_integral_literal_in_insn_format21s5009 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t5041 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format21t5043 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format21t5045 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_insn_format21t5047 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b5079 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22b5081 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22b5083 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22b5085 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22b5087 = new BitSet(new long[]{36864, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_integral_literal_in_insn_format22b5089 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22c_FIELD_in_insn_format22c_field5123 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22c_field5125 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22c_field5127 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22c_field5129 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22c_field5131 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_field_reference_in_insn_format22c_field5133 = new BitSet(new long[]{2});
        f420x73914c02 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22c_field_odex5169 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22c_field_odex5171 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22c_field_odex5173 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22c_field_odex5175 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_field_reference_in_insn_format22c_field_odex5177 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type5217 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22c_type5219 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22c_type5221 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22c_type5223 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22c_type5225 = new BitSet(new long[]{65792, 0, 0, 1024});
        FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type5227 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22cs_FIELD_in_insn_format22cs_field5261 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22cs_field5263 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22cs_field5265 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22cs_field5267 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22cs_field5269 = new BitSet(new long[]{274877906944L});
        FOLLOW_FIELD_OFFSET_in_insn_format22cs_field5271 = new BitSet(new long[]{2});
        FOLLOW_instruction_format22s_in_insn_format22s5292 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22s5294 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22s5296 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22s5298 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22s5300 = new BitSet(new long[]{36864, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_integral_literal_in_insn_format22s5302 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t5336 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22t5338 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22t5340 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22t5342 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22t5344 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_insn_format22t5346 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x5380 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22x5382 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format22x5384 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format22x5386 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x5418 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format23x5420 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format23x5422 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format23x5424 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format23x5426 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format23x5428 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t5462 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_insn_format30t5464 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c5494 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format31c5496 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format31c5498 = new BitSet(new long[]{0, 0, 0, 524288});
        FOLLOW_STRING_LITERAL_in_insn_format31c5500 = new BitSet(new long[]{2});
        FOLLOW_instruction_format31i_in_insn_format31i5531 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format31i5533 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format31i5535 = new BitSet(new long[]{1649267480576L, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_fixed_32bit_literal_in_insn_format31i5537 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t5569 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format31t5571 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format31t5573 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_insn_format31t5575 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x5607 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format32x5609 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format32x5611 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format32x5613 = new BitSet(new long[]{2});
        f421x5962a41f = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format35c_call_site5652 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_list_in_insn_format35c_call_site5654 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format35c_call_site5656 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format35c_call_site5658 = new BitSet(new long[]{5180673390213597264L, 1883222383, 0, 12654351});
        FOLLOW_call_site_reference_in_insn_format35c_call_site5660 = new BitSet(new long[]{2});
        FOLLOW_instruction_format35c_method_in_insn_format35c_method5692 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format35c_method5694 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_list_in_insn_format35c_method5696 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format35c_method5698 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format35c_method5700 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_method_reference_in_insn_format35c_method5702 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type5734 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format35c_type5736 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_list_in_insn_format35c_type5738 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format35c_type5740 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format35c_type5742 = new BitSet(new long[]{65792, 0, 0, 1024});
        FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type5744 = new BitSet(new long[]{2});
        f422x425422a0 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format35c_method_odex5778 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_list_in_insn_format35c_method_odex5780 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format35c_method_odex5782 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format35c_method_odex5784 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_method_reference_in_insn_format35c_method_odex5786 = new BitSet(new long[]{2});
        f427xb940873d = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format35mi_method5809 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_list_in_insn_format35mi_method5811 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format35mi_method5813 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format35mi_method5815 = new BitSet(new long[]{8796093022208L});
        FOLLOW_INLINE_INDEX_in_insn_format35mi_method5817 = new BitSet(new long[]{2});
        f428xd36b1b87 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format35ms_method5840 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_list_in_insn_format35ms_method5842 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format35ms_method5844 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format35ms_method5846 = new BitSet(new long[]{0, 0, 0, 16777216});
        FOLLOW_VTABLE_INDEX_in_insn_format35ms_method5848 = new BitSet(new long[]{2});
        f429x8b79a5a9 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format3rc_call_site5876 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_range_in_insn_format3rc_call_site5878 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format3rc_call_site5880 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format3rc_call_site5882 = new BitSet(new long[]{5180673390213597264L, 1883222383, 0, 12654351});
        FOLLOW_call_site_reference_in_insn_format3rc_call_site5884 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method5916 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format3rc_method5918 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_range_in_insn_format3rc_method5920 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format3rc_method5922 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format3rc_method5924 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_method_reference_in_insn_format3rc_method5926 = new BitSet(new long[]{2});
        f430xde5f9d6c = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format3rc_method_odex5960 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_list_in_insn_format3rc_method_odex5962 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format3rc_method_odex5964 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format3rc_method_odex5966 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_method_reference_in_insn_format3rc_method_odex5968 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type5989 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format3rc_type5991 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_range_in_insn_format3rc_type5993 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format3rc_type5995 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format3rc_type5997 = new BitSet(new long[]{65792, 0, 0, 1024});
        FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type5999 = new BitSet(new long[]{2});
        f431x4d3c4df1 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format3rmi_method6033 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_range_in_insn_format3rmi_method6035 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format3rmi_method6037 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format3rmi_method6039 = new BitSet(new long[]{8796093022208L});
        FOLLOW_INLINE_INDEX_in_insn_format3rmi_method6041 = new BitSet(new long[]{2});
        f432x6766e23b = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format3rms_method6064 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_range_in_insn_format3rms_method6066 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format3rms_method6068 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format3rms_method6070 = new BitSet(new long[]{0, 0, 0, 16777216});
        FOLLOW_VTABLE_INDEX_in_insn_format3rms_method6072 = new BitSet(new long[]{2});
        f433xfe7afe61 = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format45cc_method6095 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_list_in_insn_format45cc_method6097 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format45cc_method6099 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format45cc_method6101 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_method_reference_in_insn_format45cc_method6103 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format45cc_method6105 = new BitSet(new long[]{0, 0, 0, 32});
        FOLLOW_method_prototype_in_insn_format45cc_method6107 = new BitSet(new long[]{2});
        f434x9276718b = new BitSet(new long[]{0, 0, 0, 16});
        FOLLOW_OPEN_BRACE_in_insn_format4rcc_method6143 = new BitSet(new long[]{262144, 0, 0, 4096});
        FOLLOW_register_range_in_insn_format4rcc_method6145 = new BitSet(new long[]{262144});
        FOLLOW_CLOSE_BRACE_in_insn_format4rcc_method6147 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format4rcc_method6149 = new BitSet(new long[]{5180673390213663056L, 1883222383, SieveCacheKt.NodeVisitedBit, 12654351});
        FOLLOW_method_reference_in_insn_format4rcc_method6151 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format4rcc_method6153 = new BitSet(new long[]{0, 0, 0, 32});
        FOLLOW_method_prototype_in_insn_format4rcc_method6155 = new BitSet(new long[]{2});
        FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l6189 = new BitSet(new long[]{0, 0, 0, 4096});
        FOLLOW_REGISTER_in_insn_format51l6191 = new BitSet(new long[]{2097152});
        FOLLOW_COMMA_in_insn_format51l6193 = new BitSet(new long[]{1649292646400L, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_fixed_literal_in_insn_format51l6195 = new BitSet(new long[]{2});
        FOLLOW_ARRAY_DATA_DIRECTIVE_in_insn_array_data_directive6222 = new BitSet(new long[]{0, 0, 0, 516});
        FOLLOW_parsed_integer_literal_in_insn_array_data_directive6228 = new BitSet(new long[]{1649359755264L, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_fixed_literal_in_insn_array_data_directive6240 = new BitSet(new long[]{1649359755264L, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_END_ARRAY_DATA_DIRECTIVE_in_insn_array_data_directive6243 = new BitSet(new long[]{2});
        f435xce30e181 = new BitSet(new long[]{1649267480576L, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive6295 = new BitSet(new long[]{1074790400});
        FOLLOW_label_ref_in_insn_packed_switch_directive6301 = new BitSet(new long[]{1074790400});
        f415xf8c31dc5 = new BitSet(new long[]{2});
        f437x94d87beb = new BitSet(new long[]{1653562447872L, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        FOLLOW_fixed_32bit_literal_in_insn_sparse_switch_directive6389 = new BitSet(new long[]{512});
        FOLLOW_ARROW_in_insn_sparse_switch_directive6391 = new BitSet(new long[]{1048576});
        FOLLOW_label_ref_in_insn_sparse_switch_directive6393 = new BitSet(new long[]{1653562447872L, 0, LockFreeTaskQueueCore.CLOSED_MASK, 33284});
        f416xbf6ab82f = new BitSet(new long[]{2});
    }

    public Parser[] getDelegates() {
        return new Parser[0];
    }

    public smaliParser(TokenStream tokenStream) {
        this(tokenStream, new RecognizerSharedState());
    }

    public smaliParser(TokenStream tokenStream, RecognizerSharedState recognizerSharedState) {
        super(tokenStream, recognizerSharedState);
        this.adaptor = new CommonTreeAdaptor();
        this.verboseErrors = false;
        this.allowOdex = false;
        this.apiLevel = 15;
        this.opcodes = Opcodes.forApi(15);
        this.smali_file_stack = new Stack<>();
        this.statements_and_directives_stack = new Stack<>();
        this.dfa31 = new DFA31(this);
        this.dfa41 = new DFA41(this);
        this.dfa43 = new DFA43(this);
    }

    public void setTreeAdaptor(TreeAdaptor treeAdaptor) {
        this.adaptor = treeAdaptor;
    }

    public TreeAdaptor getTreeAdaptor() {
        return this.adaptor;
    }

    @Override // org.antlr.runtime.BaseRecognizer
    public String[] getTokenNames() {
        return tokenNames;
    }

    @Override // org.antlr.runtime.BaseRecognizer
    public String getGrammarFileName() {
        return "smaliParser.g";
    }

    public void setVerboseErrors(boolean z) {
        this.verboseErrors = z;
    }

    public void setAllowOdex(boolean z) {
        this.allowOdex = z;
    }

    public void setApiLevel(int i) {
        this.opcodes = Opcodes.forApi(i);
        this.apiLevel = i;
    }

    @Override // org.antlr.runtime.BaseRecognizer
    public String getErrorMessage(RecognitionException recognitionException, String[] strArr) {
        String errorMessage;
        if (this.verboseErrors) {
            List<String> ruleInvocationStack = getRuleInvocationStack(recognitionException, getClass().getName());
            if (recognitionException instanceof NoViableAltException) {
                NoViableAltException noViableAltException = (NoViableAltException) recognitionException;
                errorMessage = " no viable alt; token=" + getTokenErrorDisplay(recognitionException.token) + " (decision=" + noViableAltException.decisionNumber + " state " + noViableAltException.stateNumber + ") decision=<<" + noViableAltException.grammarDecisionDescription + ">>";
            } else {
                errorMessage = super.getErrorMessage(recognitionException, strArr);
            }
            return ruleInvocationStack + " " + errorMessage;
        }
        return super.getErrorMessage(recognitionException, strArr);
    }

    @Override // org.antlr.runtime.BaseRecognizer
    public String getTokenErrorDisplay(Token token) {
        String str;
        String str2;
        if (!this.verboseErrors) {
            String text = token.getText();
            if (text == null) {
                if (token.getType() == -1) {
                    text = "<EOF>";
                } else {
                    text = "<" + tokenNames[token.getType()] + ">";
                }
            }
            return "'" + text.replaceAll("\n", "\\\\n").replaceAll("\r", "\\\\r").replaceAll(Profiler.DATA_SEP, "\\\\t") + "'";
        }
        CommonToken commonToken = (CommonToken) token;
        if (token.getChannel() <= 0) {
            str = "";
        } else {
            str = ",channel=" + token.getChannel();
        }
        String text2 = token.getText();
        if (text2 != null) {
            str2 = text2.replaceAll("\n", "\\\\n").replaceAll("\r", "\\\\r").replaceAll(Profiler.DATA_SEP, "\\\\t");
        } else {
            str2 = "<no text>";
        }
        return "[@" + token.getTokenIndex() + "," + commonToken.getStartIndex() + ":" + commonToken.getStopIndex() + "='" + str2 + "',<" + tokenNames[token.getType()] + ">" + str + "," + token.getLine() + ":" + token.getCharPositionInLine() + "]";
    }

    @Override // org.antlr.runtime.BaseRecognizer
    public String getErrorHeader(RecognitionException recognitionException) {
        return getSourceName() + "[" + recognitionException.line + "," + recognitionException.charPositionInLine + "]";
    }

    private CommonTree buildTree(int i, String str, List<CommonTree> list) {
        CommonTree commonTree = new CommonTree(new CommonToken(i, str));
        Iterator<CommonTree> it = list.iterator();
        while (it.hasNext()) {
            commonTree.addChild(it.next());
        }
        return commonTree;
    }

    private CommonToken getParamListSubToken(CommonToken commonToken, String str, int i) {
        CommonToken commonToken2 = new CommonToken(commonToken);
        commonToken2.setStartIndex(commonToken.getStartIndex() + i);
        char charAt = str.charAt(i);
        if (charAt != 'F') {
            if (charAt == 'L') {
                int i2 = i;
                while (true) {
                    int i3 = i2 + 1;
                    if (str.charAt(i3) == ';') {
                        commonToken2.setType(16);
                        commonToken2.setText(str.substring(i, i2 + 2));
                        commonToken2.setStopIndex(commonToken.getStartIndex() + i3);
                        return commonToken2;
                    }
                    i2 = i3;
                }
            } else if (charAt != 'S' && charAt != 'I' && charAt != 'J' && charAt != 'Z') {
                if (charAt == '[') {
                    int i4 = i;
                    do {
                        i4++;
                    } while (str.charAt(i4) == '[');
                    commonToken2.setType(8);
                    commonToken2.setText(str.substring(i, i4));
                    commonToken2.setStopIndex((commonToken.getStartIndex() + i4) - 1);
                    return commonToken2;
                }
                switch (charAt) {
                    case 'B':
                    case 'C':
                    case 'D':
                        break;
                    default:
                        throw new RuntimeException(String.format("Invalid character '%c' in param list \"%s\" at position %d", Character.valueOf(str.charAt(i)), str, Integer.valueOf(i)));
                }
            }
        }
        commonToken2.setType(202);
        commonToken2.setText(str.substring(i, i + 1));
        commonToken2.setStopIndex(commonToken.getStartIndex() + i);
        return commonToken2;
    }

    private CommonTree parseParamList(CommonToken commonToken) {
        String text = commonToken.getText();
        CommonTree commonTree = new CommonTree();
        commonToken.getStartIndex();
        int i = 0;
        while (i < text.length()) {
            CommonToken paramListSubToken = getParamListSubToken(commonToken, text, i);
            commonTree.addChild(new CommonTree(paramListSubToken));
            i += paramListSubToken.getText().length();
        }
        if (commonTree.getChildCount() == 0) {
            return null;
        }
        return commonTree;
    }

    private void throwOdexedInstructionException(IntStream intStream, String str) throws OdexedInstructionException {
        throw new OdexedInstructionException(intStream, str);
    }

    protected static class smali_file_scope {
        List<CommonTree> classAnnotations;
        boolean hasClassSpec;
        boolean hasSourceSpec;
        boolean hasSuperSpec;

        protected smali_file_scope() {
        }
    }

    public static class smali_file_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final smali_file_return smali_file() throws RecognitionException {
        this.smali_file_stack.push(new smali_file_scope());
        smali_file_return smali_file_returnVar = new smali_file_return();
        smali_file_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token EOF");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule class_spec");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule annotation");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule method");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream4 = new RewriteRuleSubtreeStream(this.adaptor, "rule field");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream5 = new RewriteRuleSubtreeStream(this.adaptor, "rule super_spec");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream6 = new RewriteRuleSubtreeStream(this.adaptor, "rule implements_spec");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream7 = new RewriteRuleSubtreeStream(this.adaptor, "rule source_spec");
        smali_file_scope peek = this.smali_file_stack.peek();
        smali_file_scope peek2 = this.smali_file_stack.peek();
        this.smali_file_stack.peek().hasSourceSpec = false;
        peek2.hasSuperSpec = false;
        peek.hasClassSpec = false;
        this.smali_file_stack.peek().classAnnotations = new ArrayList();
        int i = 0;
        class_spec_return class_spec_returnVar = null;
        while (true) {
            try {
                try {
                    int LA = this.input.mo252LA(1);
                    if (LA != 17 || this.smali_file_stack.peek().hasClassSpec) {
                        if (LA != 213 || this.smali_file_stack.peek().hasSuperSpec) {
                            if (LA != 42) {
                                if (LA != 209 || this.smali_file_stack.peek().hasSourceSpec) {
                                    if (LA == 191) {
                                        pushFollow(FOLLOW_method_in_smali_file1186);
                                        method_return method = method();
                                        this.state._fsp--;
                                        rewriteRuleSubtreeStream3.add(method.getTree());
                                    } else if (LA == 37) {
                                        pushFollow(FOLLOW_field_in_smali_file1192);
                                        field_return field = field();
                                        this.state._fsp--;
                                        rewriteRuleSubtreeStream4.add(field.getTree());
                                    } else if (LA == 5) {
                                        pushFollow(FOLLOW_annotation_in_smali_file1198);
                                        annotation_return annotation = annotation();
                                        this.state._fsp--;
                                        rewriteRuleSubtreeStream2.add(annotation.getTree());
                                        this.smali_file_stack.peek().classAnnotations.add(annotation != null ? (CommonTree) annotation.getTree() : null);
                                    } else {
                                        if (i < 1) {
                                            throw new EarlyExitException(1, this.input);
                                        }
                                        rewriteRuleTokenStream.add((Token) match(this.input, -1, FOLLOW_EOF_in_smali_file1209));
                                        if (!this.smali_file_stack.peek().hasClassSpec) {
                                            throw new SemanticException(this.input, "The file must contain a .class directive", new Object[0]);
                                        }
                                        if (!this.smali_file_stack.peek().hasSuperSpec) {
                                            if (!(class_spec_returnVar != null ? class_spec_returnVar.className : null).equals("Ljava/lang/Object;")) {
                                                throw new SemanticException(this.input, "The file must contain a .super directive", new Object[0]);
                                            }
                                        }
                                        smali_file_returnVar.tree = null;
                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", smali_file_returnVar.getTree());
                                        CommonTree commonTree = (CommonTree) this.adaptor.nil();
                                        CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor = this.adaptor;
                                        CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(109, "I_CLASS_DEF"), commonTree2);
                                        this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
                                        if (rewriteRuleSubtreeStream5.hasNext()) {
                                            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream5.nextTree());
                                        }
                                        rewriteRuleSubtreeStream5.reset();
                                        while (rewriteRuleSubtreeStream6.hasNext()) {
                                            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream6.nextTree());
                                        }
                                        rewriteRuleSubtreeStream6.reset();
                                        if (rewriteRuleSubtreeStream7.hasNext()) {
                                            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream7.nextTree());
                                        }
                                        rewriteRuleSubtreeStream7.reset();
                                        CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor2 = this.adaptor;
                                        CommonTree commonTree5 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(127, "I_METHODS"), commonTree4);
                                        while (rewriteRuleSubtreeStream3.hasNext()) {
                                            this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream3.nextTree());
                                        }
                                        rewriteRuleSubtreeStream3.reset();
                                        this.adaptor.addChild(commonTree3, commonTree5);
                                        CommonTree commonTree6 = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor3 = this.adaptor;
                                        CommonTree commonTree7 = (CommonTree) treeAdaptor3.becomeRoot((CommonTree) treeAdaptor3.create(118, "I_FIELDS"), commonTree6);
                                        while (rewriteRuleSubtreeStream4.hasNext()) {
                                            this.adaptor.addChild(commonTree7, rewriteRuleSubtreeStream4.nextTree());
                                        }
                                        rewriteRuleSubtreeStream4.reset();
                                        this.adaptor.addChild(commonTree3, commonTree7);
                                        this.adaptor.addChild(commonTree3, buildTree(100, "I_ANNOTATIONS", this.smali_file_stack.peek().classAnnotations));
                                        this.adaptor.addChild(commonTree, commonTree3);
                                        smali_file_returnVar.tree = commonTree;
                                        smali_file_returnVar.stop = this.input.mo260LT(-1);
                                        smali_file_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                                        this.adaptor.setTokenBoundaries(smali_file_returnVar.tree, smali_file_returnVar.start, smali_file_returnVar.stop);
                                    }
                                } else {
                                    if (this.smali_file_stack.peek().hasSourceSpec) {
                                        throw new FailedPredicateException(this.input, "smali_file", "!$smali_file::hasSourceSpec");
                                    }
                                    pushFollow(FOLLOW_source_spec_in_smali_file1178);
                                    source_spec_return source_spec = source_spec();
                                    this.state._fsp--;
                                    rewriteRuleSubtreeStream7.add(source_spec.getTree());
                                    this.smali_file_stack.peek().hasSourceSpec = true;
                                }
                            } else {
                                pushFollow(FOLLOW_implements_spec_in_smali_file1169);
                                implements_spec_return implements_spec = implements_spec();
                                this.state._fsp--;
                                rewriteRuleSubtreeStream6.add(implements_spec.getTree());
                            }
                        } else {
                            if (this.smali_file_stack.peek().hasSuperSpec) {
                                throw new FailedPredicateException(this.input, "smali_file", "!$smali_file::hasSuperSpec");
                            }
                            pushFollow(FOLLOW_super_spec_in_smali_file1161);
                            super_spec_return super_spec = super_spec();
                            this.state._fsp--;
                            rewriteRuleSubtreeStream5.add(super_spec.getTree());
                            this.smali_file_stack.peek().hasSuperSpec = true;
                        }
                    } else {
                        if (this.smali_file_stack.peek().hasClassSpec) {
                            throw new FailedPredicateException(this.input, "smali_file", "!$smali_file::hasClassSpec");
                        }
                        pushFollow(FOLLOW_class_spec_in_smali_file1150);
                        class_spec_returnVar = class_spec();
                        this.state._fsp--;
                        rewriteRuleSubtreeStream.add(class_spec_returnVar.getTree());
                        this.smali_file_stack.peek().hasClassSpec = true;
                    }
                    i++;
                } catch (RecognitionException e) {
                    reportError(e);
                    recover(this.input, e);
                    smali_file_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, smali_file_returnVar.start, this.input.mo260LT(-1), e);
                }
            } finally {
                this.smali_file_stack.pop();
            }
        }
        return smali_file_returnVar;
    }

    public static class class_spec_return extends ParserRuleReturnScope {
        public String className;
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final class_spec_return class_spec() throws RecognitionException {
        class_spec_return class_spec_returnVar = new class_spec_return();
        class_spec_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token CLASS_DESCRIPTOR");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token CLASS_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule access_list");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 17, FOLLOW_CLASS_DIRECTIVE_in_class_spec1296));
            pushFollow(FOLLOW_access_list_in_class_spec1298);
            access_list_return access_list = access_list();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(access_list.getTree());
            Token token = (Token) match(this.input, 16, FOLLOW_CLASS_DESCRIPTOR_in_class_spec1300);
            rewriteRuleTokenStream.add(token);
            class_spec_returnVar.className = token != null ? token.getText() : null;
            class_spec_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", class_spec_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            this.adaptor.addChild(commonTree, rewriteRuleTokenStream.nextNode());
            this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream.nextTree());
            class_spec_returnVar.tree = commonTree;
            class_spec_returnVar.stop = this.input.mo260LT(-1);
            class_spec_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(class_spec_returnVar.tree, class_spec_returnVar.start, class_spec_returnVar.stop);
            return class_spec_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            class_spec_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, class_spec_returnVar.start, this.input.mo260LT(-1), e);
            return class_spec_returnVar;
        }
    }

    public static class super_spec_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final super_spec_return super_spec() throws RecognitionException {
        super_spec_return super_spec_returnVar = new super_spec_return();
        super_spec_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token CLASS_DESCRIPTOR");
        try {
            new RewriteRuleTokenStream(this.adaptor, "token SUPER_DIRECTIVE").add((Token) match(this.input, 213, FOLLOW_SUPER_DIRECTIVE_in_super_spec1318));
            rewriteRuleTokenStream.add((Token) match(this.input, 16, FOLLOW_CLASS_DESCRIPTOR_in_super_spec1320));
            super_spec_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", super_spec_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(184, super_spec_returnVar.start, "I_SUPER"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            super_spec_returnVar.tree = commonTree;
            super_spec_returnVar.stop = this.input.mo260LT(-1);
            super_spec_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(super_spec_returnVar.tree, super_spec_returnVar.start, super_spec_returnVar.stop);
            return super_spec_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            super_spec_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, super_spec_returnVar.start, this.input.mo260LT(-1), e);
            return super_spec_returnVar;
        }
    }

    public static class implements_spec_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final implements_spec_return implements_spec() throws RecognitionException {
        implements_spec_return implements_spec_returnVar = new implements_spec_return();
        implements_spec_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token IMPLEMENTS_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token CLASS_DESCRIPTOR");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 42, FOLLOW_IMPLEMENTS_DIRECTIVE_in_implements_spec1339));
            rewriteRuleTokenStream2.add((Token) match(this.input, 16, FOLLOW_CLASS_DESCRIPTOR_in_implements_spec1341));
            implements_spec_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", implements_spec_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(121, implements_spec_returnVar.start, "I_IMPLEMENTS"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            implements_spec_returnVar.tree = commonTree;
            implements_spec_returnVar.stop = this.input.mo260LT(-1);
            implements_spec_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(implements_spec_returnVar.tree, implements_spec_returnVar.start, implements_spec_returnVar.stop);
            return implements_spec_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            implements_spec_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, implements_spec_returnVar.start, this.input.mo260LT(-1), e);
            return implements_spec_returnVar;
        }
    }

    public static class source_spec_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final source_spec_return source_spec() throws RecognitionException {
        source_spec_return source_spec_returnVar = new source_spec_return();
        source_spec_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token SOURCE_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token STRING_LITERAL");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 209, FOLLOW_SOURCE_DIRECTIVE_in_source_spec1360));
            rewriteRuleTokenStream2.add((Token) match(this.input, 211, FOLLOW_STRING_LITERAL_in_source_spec1362));
            source_spec_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", source_spec_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(141, source_spec_returnVar.start, "I_SOURCE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            source_spec_returnVar.tree = commonTree;
            source_spec_returnVar.stop = this.input.mo260LT(-1);
            source_spec_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(source_spec_returnVar.tree, source_spec_returnVar.start, source_spec_returnVar.stop);
            return source_spec_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            source_spec_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, source_spec_returnVar.start, this.input.mo260LT(-1), e);
            return source_spec_returnVar;
        }
    }

    public static class access_list_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final access_list_return access_list() throws RecognitionException {
        access_list_return access_list_returnVar = new access_list_return();
        access_list_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token ACCESS_SPEC");
        while (this.input.mo252LA(1) == 4) {
            try {
                rewriteRuleTokenStream.add((Token) match(this.input, 4, FOLLOW_ACCESS_SPEC_in_access_list1381));
            } catch (RecognitionException e) {
                reportError(e);
                recover(this.input, e);
                access_list_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, access_list_returnVar.start, this.input.mo260LT(-1), e);
                return access_list_returnVar;
            }
        }
        access_list_returnVar.tree = null;
        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", access_list_returnVar.getTree());
        CommonTree commonTree = (CommonTree) this.adaptor.nil();
        CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
        TreeAdaptor treeAdaptor = this.adaptor;
        CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(97, access_list_returnVar.start, "I_ACCESS_LIST"), commonTree2);
        while (rewriteRuleTokenStream.hasNext()) {
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream.nextNode());
        }
        rewriteRuleTokenStream.reset();
        this.adaptor.addChild(commonTree, commonTree3);
        access_list_returnVar.tree = commonTree;
        access_list_returnVar.stop = this.input.mo260LT(-1);
        access_list_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
        this.adaptor.setTokenBoundaries(access_list_returnVar.tree, access_list_returnVar.start, access_list_returnVar.stop);
        return access_list_returnVar;
    }

    public static class access_or_restriction_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final access_or_restriction_return access_or_restriction() throws RecognitionException {
        access_or_restriction_return access_or_restriction_returnVar = new access_or_restriction_return();
        access_or_restriction_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            Token mo260LT = this.input.mo260LT(1);
            if (this.input.mo252LA(1) == 4 || this.input.mo252LA(1) == 41) {
                this.input.consume();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(mo260LT));
                this.state.errorRecovery = false;
                access_or_restriction_returnVar.stop = this.input.mo260LT(-1);
                access_or_restriction_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                this.adaptor.setTokenBoundaries(access_or_restriction_returnVar.tree, access_or_restriction_returnVar.start, access_or_restriction_returnVar.stop);
                return access_or_restriction_returnVar;
            }
            throw new MismatchedSetException(null, this.input);
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            access_or_restriction_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, access_or_restriction_returnVar.start, this.input.mo260LT(-1), e);
            return access_or_restriction_returnVar;
        }
    }

    public static class access_or_restriction_list_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final access_or_restriction_list_return access_or_restriction_list() throws RecognitionException {
        int LA;
        int LA2;
        access_or_restriction_list_return access_or_restriction_list_returnVar = new access_or_restriction_list_return();
        int i = 1;
        access_or_restriction_list_returnVar.start = this.input.mo260LT(1);
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule access_or_restriction");
        while (true) {
            try {
                int LA3 = this.input.mo252LA(i);
                int i2 = i;
                if (LA3 != 4 ? LA3 != 41 || ((LA = this.input.mo252LA(2)) != 4 && LA != 6 && LA != 11 && LA != 24 && ((LA < 40 || LA > 41) && ((LA < 44 || LA > 46) && LA != 48 && LA != 50 && ((LA < 53 || LA > 58) && LA != 62 && ((LA < 64 || LA > 67) && ((LA < 69 || LA > 70) && LA != 72 && ((LA < 76 || LA > 77) && ((LA < 79 || LA > 85) && ((LA < 92 || LA > 94) && LA != 190 && ((LA < 192 || LA > 195) && ((LA < 200 || LA > 202) && LA != 204 && LA != 208 && (LA < 214 || LA > 215)))))))))))) : (LA2 = this.input.mo252LA(2)) != 4 && LA2 != 6 && LA2 != 11 && LA2 != 24 && ((LA2 < 40 || LA2 > 41) && ((LA2 < 44 || LA2 > 46) && LA2 != 48 && LA2 != 50 && ((LA2 < 53 || LA2 > 58) && LA2 != 62 && ((LA2 < 64 || LA2 > 67) && ((LA2 < 69 || LA2 > 70) && LA2 != 72 && ((LA2 < 76 || LA2 > 77) && ((LA2 < 79 || LA2 > 85) && ((LA2 < 92 || LA2 > 94) && LA2 != 190 && ((LA2 < 192 || LA2 > 195) && ((LA2 < 200 || LA2 > 202) && LA2 != 204 && LA2 != 208 && (LA2 < 214 || LA2 > 215)))))))))))) {
                    break;
                }
                pushFollow(FOLLOW_access_or_restriction_in_access_or_restriction_list1416);
                access_or_restriction_return access_or_restriction = access_or_restriction();
                RecognizerSharedState recognizerSharedState = this.state;
                recognizerSharedState._fsp--;
                rewriteRuleSubtreeStream.add(access_or_restriction.getTree());
                i = i2;
            } catch (RecognitionException e) {
                reportError(e);
                recover(this.input, e);
                access_or_restriction_list_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, access_or_restriction_list_returnVar.start, this.input.mo260LT(-1), e);
                return access_or_restriction_list_returnVar;
            }
        }
        access_or_restriction_list_returnVar.tree = null;
        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", access_or_restriction_list_returnVar.getTree());
        CommonTree commonTree = (CommonTree) this.adaptor.nil();
        CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
        TreeAdaptor treeAdaptor = this.adaptor;
        CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(98, access_or_restriction_list_returnVar.start, "I_ACCESS_AND_RESTRICTION_LIST"), commonTree2);
        while (rewriteRuleSubtreeStream.hasNext()) {
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
        }
        rewriteRuleSubtreeStream.reset();
        this.adaptor.addChild(commonTree, commonTree3);
        access_or_restriction_list_returnVar.tree = commonTree;
        access_or_restriction_list_returnVar.stop = this.input.mo260LT(-1);
        access_or_restriction_list_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
        this.adaptor.setTokenBoundaries(access_or_restriction_list_returnVar.tree, access_or_restriction_list_returnVar.start, access_or_restriction_list_returnVar.stop);
        return access_or_restriction_list_returnVar;
    }

    public static class field_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final field_return field() throws RecognitionException {
        CommonTree commonTree;
        field_return field_returnVar = new field_return();
        field_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token END_FIELD_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token EQUAL");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token FIELD_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token COLON");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule annotation");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule access_or_restriction_list");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule nonvoid_type_descriptor");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream4 = new RewriteRuleSubtreeStream(this.adaptor, "rule member_name");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream5 = new RewriteRuleSubtreeStream(this.adaptor, "rule literal");
        ArrayList arrayList = new ArrayList();
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 37, FOLLOW_FIELD_DIRECTIVE_in_field1449));
            pushFollow(FOLLOW_access_or_restriction_list_in_field1451);
            access_or_restriction_list_return access_or_restriction_list = access_or_restriction_list();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(access_or_restriction_list.getTree());
            pushFollow(FOLLOW_member_name_in_field1453);
            member_name_return member_name = member_name();
            this.state._fsp--;
            rewriteRuleSubtreeStream4.add(member_name.getTree());
            rewriteRuleTokenStream4.add((Token) match(this.input, 20, FOLLOW_COLON_in_field1455));
            pushFollow(FOLLOW_nonvoid_type_descriptor_in_field1457);
            nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
            this.state._fsp--;
            rewriteRuleSubtreeStream3.add(nonvoid_type_descriptor.getTree());
            if (this.input.mo252LA(1) == 36) {
                rewriteRuleTokenStream2.add((Token) match(this.input, 36, FOLLOW_EQUAL_in_field1460));
                pushFollow(FOLLOW_literal_in_field1462);
                literal_return literal = literal();
                this.state._fsp--;
                rewriteRuleSubtreeStream5.add(literal.getTree());
            }
            while (this.input.mo252LA(1) == 5) {
                this.input.mo252LA(2);
                if (this.input.mo252LA(1) != 5) {
                    break;
                }
                if (this.input.mo252LA(1) != 5) {
                    throw new FailedPredicateException(this.input, "field", "input.LA(1) == ANNOTATION_DIRECTIVE");
                }
                pushFollow(FOLLOW_annotation_in_field1475);
                annotation_return annotation = annotation();
                this.state._fsp--;
                rewriteRuleSubtreeStream.add(annotation.getTree());
                arrayList.add(annotation != null ? (CommonTree) annotation.getTree() : null);
            }
            int LA = this.input.mo252LA(1);
            if (LA == 27) {
                rewriteRuleTokenStream.add((Token) match(this.input, 27, FOLLOW_END_FIELD_DIRECTIVE_in_field1489));
                field_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", field_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(117, field_returnVar.start, "I_FIELD"), commonTree2);
                this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream4.nextTree());
                this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
                CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor2 = this.adaptor;
                CommonTree commonTree5 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(120, "I_FIELD_TYPE"), commonTree4);
                this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream3.nextTree());
                this.adaptor.addChild(commonTree3, commonTree5);
                if (rewriteRuleSubtreeStream5.hasNext()) {
                    CommonTree commonTree6 = (CommonTree) this.adaptor.nil();
                    TreeAdaptor treeAdaptor3 = this.adaptor;
                    CommonTree commonTree7 = (CommonTree) treeAdaptor3.becomeRoot((CommonTree) treeAdaptor3.create(119, "I_FIELD_INITIAL_VALUE"), commonTree6);
                    this.adaptor.addChild(commonTree7, rewriteRuleSubtreeStream5.nextTree());
                    this.adaptor.addChild(commonTree3, commonTree7);
                }
                rewriteRuleSubtreeStream5.reset();
                CommonTree commonTree8 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor4 = this.adaptor;
                CommonTree commonTree9 = (CommonTree) treeAdaptor4.becomeRoot((CommonTree) treeAdaptor4.create(100, "I_ANNOTATIONS"), commonTree8);
                while (rewriteRuleSubtreeStream.hasNext()) {
                    this.adaptor.addChild(commonTree9, rewriteRuleSubtreeStream.nextTree());
                }
                rewriteRuleSubtreeStream.reset();
                this.adaptor.addChild(commonTree3, commonTree9);
                this.adaptor.addChild(commonTree, commonTree3);
                field_returnVar.tree = commonTree;
            } else {
                if (LA != -1 && LA != 5 && LA != 17 && LA != 37 && LA != 42 && LA != 191 && LA != 209 && LA != 213) {
                    throw new NoViableAltException("", 6, 0, this.input);
                }
                this.smali_file_stack.peek().classAnnotations.addAll(arrayList);
                field_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", field_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                CommonTree commonTree10 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor5 = this.adaptor;
                CommonTree commonTree11 = (CommonTree) treeAdaptor5.becomeRoot((CommonTree) treeAdaptor5.create(117, field_returnVar.start, "I_FIELD"), commonTree10);
                this.adaptor.addChild(commonTree11, rewriteRuleSubtreeStream4.nextTree());
                this.adaptor.addChild(commonTree11, rewriteRuleSubtreeStream2.nextTree());
                CommonTree commonTree12 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor6 = this.adaptor;
                CommonTree commonTree13 = (CommonTree) treeAdaptor6.becomeRoot((CommonTree) treeAdaptor6.create(120, "I_FIELD_TYPE"), commonTree12);
                this.adaptor.addChild(commonTree13, rewriteRuleSubtreeStream3.nextTree());
                this.adaptor.addChild(commonTree11, commonTree13);
                if (rewriteRuleSubtreeStream5.hasNext()) {
                    CommonTree commonTree14 = (CommonTree) this.adaptor.nil();
                    TreeAdaptor treeAdaptor7 = this.adaptor;
                    CommonTree commonTree15 = (CommonTree) treeAdaptor7.becomeRoot((CommonTree) treeAdaptor7.create(119, "I_FIELD_INITIAL_VALUE"), commonTree14);
                    this.adaptor.addChild(commonTree15, rewriteRuleSubtreeStream5.nextTree());
                    this.adaptor.addChild(commonTree11, commonTree15);
                }
                rewriteRuleSubtreeStream5.reset();
                CommonTree commonTree16 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor8 = this.adaptor;
                this.adaptor.addChild(commonTree11, (CommonTree) treeAdaptor8.becomeRoot((CommonTree) treeAdaptor8.create(100, "I_ANNOTATIONS"), commonTree16));
                this.adaptor.addChild(commonTree, commonTree11);
                field_returnVar.tree = commonTree;
            }
            field_returnVar.stop = this.input.mo260LT(-1);
            field_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(field_returnVar.tree, field_returnVar.start, field_returnVar.stop);
            return field_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            field_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, field_returnVar.start, this.input.mo260LT(-1), e);
            return field_returnVar;
        }
    }

    public static class method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final method_return method() throws RecognitionException {
        method_return method_returnVar = new method_return();
        method_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token END_METHOD_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token METHOD_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule access_or_restriction_list");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule method_prototype");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule member_name");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream4 = new RewriteRuleSubtreeStream(this.adaptor, "rule statements_and_directives");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 191, FOLLOW_METHOD_DIRECTIVE_in_method1600));
            pushFollow(FOLLOW_access_or_restriction_list_in_method1602);
            access_or_restriction_list_return access_or_restriction_list = access_or_restriction_list();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(access_or_restriction_list.getTree());
            pushFollow(FOLLOW_member_name_in_method1604);
            member_name_return member_name = member_name();
            this.state._fsp--;
            rewriteRuleSubtreeStream3.add(member_name.getTree());
            pushFollow(FOLLOW_method_prototype_in_method1606);
            method_prototype_return method_prototype = method_prototype();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(method_prototype.getTree());
            pushFollow(FOLLOW_statements_and_directives_in_method1608);
            statements_and_directives_return statements_and_directives = statements_and_directives();
            this.state._fsp--;
            rewriteRuleSubtreeStream4.add(statements_and_directives.getTree());
            rewriteRuleTokenStream.add((Token) match(this.input, 29, FOLLOW_END_METHOD_DIRECTIVE_in_method1614));
            method_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", method_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(126, method_returnVar.start, "I_METHOD"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream3.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream4.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            method_returnVar.tree = commonTree;
            method_returnVar.stop = this.input.mo260LT(-1);
            method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(method_returnVar.tree, method_returnVar.start, method_returnVar.stop);
            return method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, method_returnVar.start, this.input.mo260LT(-1), e);
            return method_returnVar;
        }
    }

    protected static class statements_and_directives_scope {
        boolean hasRegistersDirective;
        List<CommonTree> methodAnnotations;

        protected statements_and_directives_scope() {
        }
    }

    public static class statements_and_directives_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:52:0x00a6. Please report as an issue. */
    /* JADX WARN: Failed to find 'out' block for switch in B:53:0x00a9. Please report as an issue. */
    public final statements_and_directives_return statements_and_directives() throws RecognitionException {
        this.statements_and_directives_stack.push(new statements_and_directives_scope());
        statements_and_directives_return statements_and_directives_returnVar = new statements_and_directives_return();
        statements_and_directives_returnVar.start = this.input.mo260LT(1);
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule annotation");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule catchall_directive");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule registers_directive");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream4 = new RewriteRuleSubtreeStream(this.adaptor, "rule catch_directive");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream5 = new RewriteRuleSubtreeStream(this.adaptor, "rule ordered_method_item");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream6 = new RewriteRuleSubtreeStream(this.adaptor, "rule parameter_directive");
        try {
            try {
                this.statements_and_directives_stack.peek().hasRegistersDirective = false;
                this.statements_and_directives_stack.peek().methodAnnotations = new ArrayList();
            } catch (RecognitionException e) {
                reportError(e);
                recover(this.input, e);
                statements_and_directives_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, statements_and_directives_returnVar.start, this.input.mo260LT(-1), e);
            }
            while (true) {
                int LA = this.input.mo252LA(1);
                if (LA != 5) {
                    if (LA != 7 && LA != 20 && LA != 28 && LA != 35 && LA != 203) {
                        if (LA == 13) {
                            pushFollow(FOLLOW_catchall_directive_in_statements_and_directives1683);
                            catchall_directive_return catchall_directive = catchall_directive();
                            this.state._fsp--;
                            rewriteRuleSubtreeStream2.add(catchall_directive.getTree());
                        } else if (LA == 14) {
                            pushFollow(FOLLOW_catch_directive_in_statements_and_directives1675);
                            catch_directive_return catch_directive = catch_directive();
                            this.state._fsp--;
                            rewriteRuleSubtreeStream4.add(catch_directive.getTree());
                        } else if (LA != 198) {
                            if (LA != 199) {
                                if (LA != 205) {
                                    if (LA != 206 && LA != 209 && LA != 210) {
                                        switch (LA) {
                                        }
                                        switch (LA) {
                                        }
                                        statements_and_directives_returnVar.tree = null;
                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", statements_and_directives_returnVar.getTree());
                                        CommonTree commonTree = (CommonTree) this.adaptor.nil();
                                        if (rewriteRuleSubtreeStream3.hasNext()) {
                                            this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream3.nextTree());
                                        }
                                        rewriteRuleSubtreeStream3.reset();
                                        CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor = this.adaptor;
                                        CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(130, "I_ORDERED_METHOD_ITEMS"), commonTree2);
                                        while (rewriteRuleSubtreeStream5.hasNext()) {
                                            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream5.nextTree());
                                        }
                                        rewriteRuleSubtreeStream5.reset();
                                        this.adaptor.addChild(commonTree, commonTree3);
                                        CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor2 = this.adaptor;
                                        CommonTree commonTree5 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(108, "I_CATCHES"), commonTree4);
                                        while (rewriteRuleSubtreeStream4.hasNext()) {
                                            this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream4.nextTree());
                                        }
                                        rewriteRuleSubtreeStream4.reset();
                                        while (rewriteRuleSubtreeStream2.hasNext()) {
                                            this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream2.nextTree());
                                        }
                                        rewriteRuleSubtreeStream2.reset();
                                        this.adaptor.addChild(commonTree, commonTree5);
                                        CommonTree commonTree6 = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor3 = this.adaptor;
                                        CommonTree commonTree7 = (CommonTree) treeAdaptor3.becomeRoot((CommonTree) treeAdaptor3.create(134, "I_PARAMETERS"), commonTree6);
                                        while (rewriteRuleSubtreeStream6.hasNext()) {
                                            this.adaptor.addChild(commonTree7, rewriteRuleSubtreeStream6.nextTree());
                                        }
                                        rewriteRuleSubtreeStream6.reset();
                                        this.adaptor.addChild(commonTree, commonTree7);
                                        this.adaptor.addChild(commonTree, buildTree(100, "I_ANNOTATIONS", this.statements_and_directives_stack.peek().methodAnnotations));
                                        statements_and_directives_returnVar.tree = commonTree;
                                        statements_and_directives_returnVar.stop = this.input.mo260LT(-1);
                                        statements_and_directives_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                                        this.adaptor.setTokenBoundaries(statements_and_directives_returnVar.tree, statements_and_directives_returnVar.start, statements_and_directives_returnVar.stop);
                                        return statements_and_directives_returnVar;
                                    }
                                }
                                pushFollow(FOLLOW_registers_directive_in_statements_and_directives1667);
                                registers_directive_return registers_directive = registers_directive();
                                this.state._fsp--;
                                rewriteRuleSubtreeStream3.add(registers_directive.getTree());
                            } else {
                                pushFollow(FOLLOW_parameter_directive_in_statements_and_directives1691);
                                parameter_directive_return parameter_directive = parameter_directive();
                                this.state._fsp--;
                                rewriteRuleSubtreeStream6.add(parameter_directive.getTree());
                            }
                        }
                    }
                    pushFollow(FOLLOW_ordered_method_item_in_statements_and_directives1659);
                    ordered_method_item_return ordered_method_item = ordered_method_item();
                    this.state._fsp--;
                    rewriteRuleSubtreeStream5.add(ordered_method_item.getTree());
                } else {
                    pushFollow(FOLLOW_annotation_in_statements_and_directives1699);
                    annotation_return annotation = annotation();
                    this.state._fsp--;
                    rewriteRuleSubtreeStream.add(annotation.getTree());
                    this.statements_and_directives_stack.peek().methodAnnotations.add(annotation != null ? (CommonTree) annotation.getTree() : null);
                }
            }
        } finally {
            this.statements_and_directives_stack.pop();
        }
    }

    public static class ordered_method_item_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final ordered_method_item_return ordered_method_item() throws RecognitionException {
        CommonTree commonTree;
        ordered_method_item_return ordered_method_item_returnVar = new ordered_method_item_return();
        ordered_method_item_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            if (LA != 7) {
                if (LA == 20) {
                    commonTree = (CommonTree) this.adaptor.nil();
                    pushFollow(FOLLOW_label_in_ordered_method_item1784);
                    label_return label = label();
                    this.state._fsp--;
                    this.adaptor.addChild(commonTree, label.getTree());
                } else {
                    if (LA != 28 && LA != 35 && LA != 186 && LA != 188) {
                        if (LA != 198) {
                            if (LA != 203 && LA != 206 && LA != 209) {
                                if (LA != 210) {
                                    switch (LA) {
                                        case 44:
                                        case 45:
                                        case 46:
                                        case 47:
                                        case 48:
                                        case 49:
                                        case 50:
                                        case 51:
                                        case 52:
                                        case 53:
                                        case 54:
                                        case 55:
                                        case 56:
                                        case 57:
                                        case 58:
                                        case 59:
                                        case 60:
                                        case 61:
                                        case 62:
                                        case 63:
                                        case 64:
                                        case 65:
                                        case 66:
                                        case 67:
                                        case 68:
                                        case 69:
                                        case 70:
                                        case 71:
                                        case 72:
                                        case 73:
                                        case 74:
                                        case 75:
                                        case 76:
                                        case 77:
                                        case 78:
                                        case 79:
                                        case 80:
                                        case 81:
                                        case 82:
                                        case 83:
                                        case 84:
                                        case 85:
                                        case 86:
                                        case 87:
                                        case 88:
                                        case 89:
                                        case 90:
                                        case 91:
                                        case 92:
                                        case 93:
                                        case 94:
                                            break;
                                        default:
                                            throw new NoViableAltException("", 8, 0, this.input);
                                    }
                                }
                            }
                        }
                    }
                    commonTree = (CommonTree) this.adaptor.nil();
                    pushFollow(FOLLOW_debug_directive_in_ordered_method_item1796);
                    debug_directive_return debug_directive = debug_directive();
                    this.state._fsp--;
                    this.adaptor.addChild(commonTree, debug_directive.getTree());
                }
                ordered_method_item_returnVar.stop = this.input.mo260LT(-1);
                ordered_method_item_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                this.adaptor.setTokenBoundaries(ordered_method_item_returnVar.tree, ordered_method_item_returnVar.start, ordered_method_item_returnVar.stop);
                return ordered_method_item_returnVar;
            }
            commonTree = (CommonTree) this.adaptor.nil();
            pushFollow(FOLLOW_instruction_in_ordered_method_item1790);
            instruction_return instruction = instruction();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, instruction.getTree());
            ordered_method_item_returnVar.stop = this.input.mo260LT(-1);
            ordered_method_item_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(ordered_method_item_returnVar.tree, ordered_method_item_returnVar.start, ordered_method_item_returnVar.stop);
            return ordered_method_item_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            ordered_method_item_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, ordered_method_item_returnVar.start, this.input.mo260LT(-1), e);
            return ordered_method_item_returnVar;
        }
    }

    public static class registers_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final registers_directive_return registers_directive() throws RecognitionException {
        CommonTree commonTree;
        Token token;
        registers_directive_return registers_directive_returnVar = new registers_directive_return();
        registers_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token LOCALS_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTERS_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule integral_literal");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 205) {
                token = (Token) match(this.input, 205, FOLLOW_REGISTERS_DIRECTIVE_in_registers_directive1816);
                rewriteRuleTokenStream2.add(token);
                pushFollow(FOLLOW_integral_literal_in_registers_directive1820);
                integral_literal_return integral_literal = integral_literal();
                this.state._fsp--;
                rewriteRuleSubtreeStream.add(integral_literal.getTree());
                registers_directive_returnVar.tree = null;
                RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule regCount", integral_literal != null ? integral_literal.getTree() : null);
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", registers_directive_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(137, token, "I_REGISTERS"), commonTree2);
                this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
                this.adaptor.addChild(commonTree, commonTree3);
                registers_directive_returnVar.tree = commonTree;
            } else {
                if (LA != 187) {
                    throw new NoViableAltException("", 9, 0, this.input);
                }
                Token token2 = (Token) match(this.input, 187, FOLLOW_LOCALS_DIRECTIVE_in_registers_directive1840);
                rewriteRuleTokenStream.add(token2);
                pushFollow(FOLLOW_integral_literal_in_registers_directive1844);
                integral_literal_return integral_literal2 = integral_literal();
                this.state._fsp--;
                rewriteRuleSubtreeStream.add(integral_literal2.getTree());
                registers_directive_returnVar.tree = null;
                RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule regCount2", integral_literal2 != null ? integral_literal2.getTree() : null);
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", registers_directive_returnVar.getTree());
                CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
                CommonTree commonTree5 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor2 = this.adaptor;
                CommonTree commonTree6 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(125, token2, "I_LOCALS"), commonTree5);
                this.adaptor.addChild(commonTree6, rewriteRuleSubtreeStream3.nextTree());
                this.adaptor.addChild(commonTree4, commonTree6);
                registers_directive_returnVar.tree = commonTree4;
                commonTree = commonTree4;
                token = token2;
            }
            if (this.statements_and_directives_stack.peek().hasRegistersDirective) {
                throw new SemanticException(this.input, token, "There can only be a single .registers or .locals directive in a method", new Object[0]);
            }
            this.statements_and_directives_stack.peek().hasRegistersDirective = true;
            registers_directive_returnVar.stop = this.input.mo260LT(-1);
            registers_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(registers_directive_returnVar.tree, registers_directive_returnVar.start, registers_directive_returnVar.stop);
            return registers_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            registers_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, registers_directive_returnVar.start, this.input.mo260LT(-1), e);
            return registers_directive_returnVar;
        }
    }

    public static class param_list_or_id_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final param_list_or_id_return param_list_or_id() throws RecognitionException {
        param_list_or_id_return param_list_or_id_returnVar = new param_list_or_id_return();
        param_list_or_id_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            int i = 0;
            while (this.input.mo252LA(1) == 200) {
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 200, FOLLOW_PARAM_LIST_OR_ID_PRIMITIVE_TYPE_in_param_list_or_id1876)));
                i++;
            }
            if (i < 1) {
                throw new EarlyExitException(10, this.input);
            }
            param_list_or_id_returnVar.stop = this.input.mo260LT(-1);
            param_list_or_id_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(param_list_or_id_returnVar.tree, param_list_or_id_returnVar.start, param_list_or_id_returnVar.stop);
            return param_list_or_id_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            param_list_or_id_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, param_list_or_id_returnVar.start, this.input.mo260LT(-1), e);
            return param_list_or_id_returnVar;
        }
    }

    public static class simple_name_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final simple_name_return simple_name() throws RecognitionException {
        CommonTree commonTree;
        simple_name_return simple_name_returnVar = new simple_name_return();
        simple_name_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token HIDDENAPI_RESTRICTION");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token ANNOTATION_VISIBILITY");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream5 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22t");
        RewriteRuleTokenStream rewriteRuleTokenStream6 = new RewriteRuleTokenStream(this.adaptor, "token VOID_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream7 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT10t");
        RewriteRuleTokenStream rewriteRuleTokenStream8 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35mi_METHOD");
        RewriteRuleTokenStream rewriteRuleTokenStream9 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22s_OR_ID");
        RewriteRuleTokenStream rewriteRuleTokenStream10 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22cs_FIELD");
        RewriteRuleTokenStream rewriteRuleTokenStream11 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT12x_OR_ID");
        RewriteRuleTokenStream rewriteRuleTokenStream12 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35ms_METHOD");
        RewriteRuleTokenStream rewriteRuleTokenStream13 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35c_METHOD");
        RewriteRuleTokenStream rewriteRuleTokenStream14 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT45cc_METHOD");
        RewriteRuleTokenStream rewriteRuleTokenStream15 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35c_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream16 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT10x");
        RewriteRuleTokenStream rewriteRuleTokenStream17 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_METHOD_HANDLE");
        RewriteRuleTokenStream rewriteRuleTokenStream18 = new RewriteRuleTokenStream(this.adaptor, "token FLOAT_LITERAL_OR_ID");
        RewriteRuleTokenStream rewriteRuleTokenStream19 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22c_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream20 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_STRING");
        RewriteRuleTokenStream rewriteRuleTokenStream21 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35c_METHOD_ODEX");
        RewriteRuleTokenStream rewriteRuleTokenStream22 = new RewriteRuleTokenStream(this.adaptor, "token NEGATIVE_INTEGER_LITERAL");
        RewriteRuleTokenStream rewriteRuleTokenStream23 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream24 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22c_FIELD_ODEX");
        RewriteRuleTokenStream rewriteRuleTokenStream25 = new RewriteRuleTokenStream(this.adaptor, "token DOUBLE_LITERAL_OR_ID");
        RewriteRuleTokenStream rewriteRuleTokenStream26 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT31i_OR_ID");
        RewriteRuleTokenStream rewriteRuleTokenStream27 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21t");
        RewriteRuleTokenStream rewriteRuleTokenStream28 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT31t");
        RewriteRuleTokenStream rewriteRuleTokenStream29 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT23x");
        RewriteRuleTokenStream rewriteRuleTokenStream30 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35c_CALL_SITE");
        RewriteRuleTokenStream rewriteRuleTokenStream31 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT51l");
        RewriteRuleTokenStream rewriteRuleTokenStream32 = new RewriteRuleTokenStream(this.adaptor, "token POSITIVE_INTEGER_LITERAL");
        RewriteRuleTokenStream rewriteRuleTokenStream33 = new RewriteRuleTokenStream(this.adaptor, "token BOOL_LITERAL");
        RewriteRuleTokenStream rewriteRuleTokenStream34 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT10x_ODEX");
        RewriteRuleTokenStream rewriteRuleTokenStream35 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_FIELD");
        RewriteRuleTokenStream rewriteRuleTokenStream36 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22c_FIELD");
        RewriteRuleTokenStream rewriteRuleTokenStream37 = new RewriteRuleTokenStream(this.adaptor, "token VERIFICATION_ERROR_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream38 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT11x");
        RewriteRuleTokenStream rewriteRuleTokenStream39 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_METHOD_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream40 = new RewriteRuleTokenStream(this.adaptor, "token ACCESS_SPEC");
        RewriteRuleTokenStream rewriteRuleTokenStream41 = new RewriteRuleTokenStream(this.adaptor, "token NULL_LITERAL");
        RewriteRuleTokenStream rewriteRuleTokenStream42 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT4rcc_METHOD");
        RewriteRuleTokenStream rewriteRuleTokenStream43 = new RewriteRuleTokenStream(this.adaptor, "token PRIMITIVE_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream44 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_FIELD_ODEX");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule param_list_or_id");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 4) {
                Token token = (Token) match(this.input, 4, FOLLOW_ACCESS_SPEC_in_simple_name1895);
                rewriteRuleTokenStream40.add(token);
                simple_name_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(208, token));
                simple_name_returnVar.tree = commonTree;
            } else {
                if (LA != 6) {
                    if (LA == 40) {
                        Token token2 = (Token) match(this.input, 40, FOLLOW_FLOAT_LITERAL_OR_ID_in_simple_name1950);
                        rewriteRuleTokenStream18.add(token2);
                        simple_name_returnVar.tree = null;
                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                        commonTree = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor2 = this.adaptor;
                        treeAdaptor2.addChild(commonTree, (CommonTree) treeAdaptor2.create(208, token2));
                        simple_name_returnVar.tree = commonTree;
                    } else if (LA == 41) {
                        Token token3 = (Token) match(this.input, 41, FOLLOW_HIDDENAPI_RESTRICTION_in_simple_name1906);
                        rewriteRuleTokenStream.add(token3);
                        simple_name_returnVar.tree = null;
                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                        CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor3 = this.adaptor;
                        treeAdaptor3.addChild(commonTree2, (CommonTree) treeAdaptor3.create(208, token3));
                        simple_name_returnVar.tree = commonTree2;
                        commonTree = commonTree2;
                    } else if (LA == 69) {
                        Token token4 = (Token) match(this.input, 69, FOLLOW_INSTRUCTION_FORMAT22s_OR_ID_in_simple_name2236);
                        rewriteRuleTokenStream9.add(token4);
                        simple_name_returnVar.tree = null;
                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                        commonTree = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor4 = this.adaptor;
                        treeAdaptor4.addChild(commonTree, (CommonTree) treeAdaptor4.create(208, token4));
                        simple_name_returnVar.tree = commonTree;
                    } else if (LA == 70) {
                        Token token5 = (Token) match(this.input, 70, FOLLOW_INSTRUCTION_FORMAT22t_in_simple_name2247);
                        rewriteRuleTokenStream5.add(token5);
                        simple_name_returnVar.tree = null;
                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                        commonTree = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor5 = this.adaptor;
                        treeAdaptor5.addChild(commonTree, (CommonTree) treeAdaptor5.create(208, token5));
                        simple_name_returnVar.tree = commonTree;
                    } else if (LA == 76) {
                        Token token6 = (Token) match(this.input, 76, FOLLOW_INSTRUCTION_FORMAT31i_OR_ID_in_simple_name2269);
                        rewriteRuleTokenStream26.add(token6);
                        simple_name_returnVar.tree = null;
                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                        commonTree = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor6 = this.adaptor;
                        treeAdaptor6.addChild(commonTree, (CommonTree) treeAdaptor6.create(208, token6));
                        simple_name_returnVar.tree = commonTree;
                    } else if (LA != 77) {
                        switch (LA) {
                            case 6:
                                break;
                            case 11:
                                Token token7 = (Token) match(this.input, 11, FOLLOW_BOOL_LITERAL_in_simple_name1972);
                                rewriteRuleTokenStream33.add(token7);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor7 = this.adaptor;
                                treeAdaptor7.addChild(commonTree, (CommonTree) treeAdaptor7.create(208, token7));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 24:
                                Token token8 = (Token) match(this.input, 24, FOLLOW_DOUBLE_LITERAL_OR_ID_in_simple_name1961);
                                rewriteRuleTokenStream25.add(token8);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor8 = this.adaptor;
                                treeAdaptor8.addChild(commonTree, (CommonTree) treeAdaptor8.create(208, token8));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 48:
                                Token token9 = (Token) match(this.input, 48, FOLLOW_INSTRUCTION_FORMAT11x_in_simple_name2093);
                                rewriteRuleTokenStream38.add(token9);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor9 = this.adaptor;
                                treeAdaptor9.addChild(commonTree, (CommonTree) treeAdaptor9.create(208, token9));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 50:
                                Token token10 = (Token) match(this.input, 50, FOLLOW_INSTRUCTION_FORMAT12x_OR_ID_in_simple_name2104);
                                rewriteRuleTokenStream11.add(token10);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor10 = this.adaptor;
                                treeAdaptor10.addChild(commonTree, (CommonTree) treeAdaptor10.create(208, token10));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 62:
                                Token token11 = (Token) match(this.input, 62, FOLLOW_INSTRUCTION_FORMAT21t_in_simple_name2181);
                                rewriteRuleTokenStream27.add(token11);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor11 = this.adaptor;
                                treeAdaptor11.addChild(commonTree, (CommonTree) treeAdaptor11.create(208, token11));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 72:
                                Token token12 = (Token) match(this.input, 72, FOLLOW_INSTRUCTION_FORMAT23x_in_simple_name2258);
                                rewriteRuleTokenStream29.add(token12);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor12 = this.adaptor;
                                treeAdaptor12.addChild(commonTree, (CommonTree) treeAdaptor12.create(208, token12));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 79:
                                Token token13 = (Token) match(this.input, 79, FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_simple_name2291);
                                rewriteRuleTokenStream30.add(token13);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor13 = this.adaptor;
                                treeAdaptor13.addChild(commonTree, (CommonTree) treeAdaptor13.create(208, token13));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 80:
                                Token token14 = (Token) match(this.input, 80, FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_simple_name2302);
                                rewriteRuleTokenStream13.add(token14);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor14 = this.adaptor;
                                treeAdaptor14.addChild(commonTree, (CommonTree) treeAdaptor14.create(208, token14));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 81:
                                Token token15 = (Token) match(this.input, 81, FOLLOW_INSTRUCTION_FORMAT35c_METHOD_ODEX_in_simple_name2313);
                                rewriteRuleTokenStream21.add(token15);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor15 = this.adaptor;
                                treeAdaptor15.addChild(commonTree, (CommonTree) treeAdaptor15.create(208, token15));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 82:
                                Token token16 = (Token) match(this.input, 82, f425x8f35779b);
                                rewriteRuleTokenStream2.add(token16);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor16 = this.adaptor;
                                treeAdaptor16.addChild(commonTree, (CommonTree) treeAdaptor16.create(208, token16));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 83:
                                Token token17 = (Token) match(this.input, 83, FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_simple_name2335);
                                rewriteRuleTokenStream15.add(token17);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor17 = this.adaptor;
                                treeAdaptor17.addChild(commonTree, (CommonTree) treeAdaptor17.create(208, token17));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 84:
                                Token token18 = (Token) match(this.input, 84, FOLLOW_INSTRUCTION_FORMAT35mi_METHOD_in_simple_name2346);
                                rewriteRuleTokenStream8.add(token18);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor18 = this.adaptor;
                                treeAdaptor18.addChild(commonTree, (CommonTree) treeAdaptor18.create(208, token18));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 85:
                                Token token19 = (Token) match(this.input, 85, FOLLOW_INSTRUCTION_FORMAT35ms_METHOD_in_simple_name2357);
                                rewriteRuleTokenStream12.add(token19);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor19 = this.adaptor;
                                treeAdaptor19.addChild(commonTree, (CommonTree) treeAdaptor19.create(208, token19));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 204:
                                Token token20 = (Token) match(this.input, 204, FOLLOW_REGISTER_in_simple_name1994);
                                rewriteRuleTokenStream23.add(token20);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor20 = this.adaptor;
                                treeAdaptor20.addChild(commonTree, (CommonTree) treeAdaptor20.create(208, token20));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 208:
                                commonTree = (CommonTree) this.adaptor.nil();
                                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 208, FOLLOW_SIMPLE_NAME_in_simple_name1889)));
                                break;
                            case 214:
                                Token token21 = (Token) match(this.input, 214, FOLLOW_VERIFICATION_ERROR_TYPE_in_simple_name1917);
                                rewriteRuleTokenStream37.add(token21);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor21 = this.adaptor;
                                treeAdaptor21.addChild(commonTree, (CommonTree) treeAdaptor21.create(208, token21));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            case 215:
                                Token token22 = (Token) match(this.input, 215, FOLLOW_VOID_TYPE_in_simple_name2026);
                                rewriteRuleTokenStream6.add(token22);
                                simple_name_returnVar.tree = null;
                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                commonTree = (CommonTree) this.adaptor.nil();
                                TreeAdaptor treeAdaptor22 = this.adaptor;
                                treeAdaptor22.addChild(commonTree, (CommonTree) treeAdaptor22.create(208, token22));
                                simple_name_returnVar.tree = commonTree;
                                break;
                            default:
                                switch (LA) {
                                    case 44:
                                        Token token23 = (Token) match(this.input, 44, FOLLOW_INSTRUCTION_FORMAT10t_in_simple_name2060);
                                        rewriteRuleTokenStream7.add(token23);
                                        simple_name_returnVar.tree = null;
                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                        commonTree = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor23 = this.adaptor;
                                        treeAdaptor23.addChild(commonTree, (CommonTree) treeAdaptor23.create(208, token23));
                                        simple_name_returnVar.tree = commonTree;
                                        break;
                                    case 45:
                                        Token token24 = (Token) match(this.input, 45, FOLLOW_INSTRUCTION_FORMAT10x_in_simple_name2071);
                                        rewriteRuleTokenStream16.add(token24);
                                        simple_name_returnVar.tree = null;
                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                        commonTree = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor24 = this.adaptor;
                                        treeAdaptor24.addChild(commonTree, (CommonTree) treeAdaptor24.create(208, token24));
                                        simple_name_returnVar.tree = commonTree;
                                        break;
                                    case 46:
                                        Token token25 = (Token) match(this.input, 46, FOLLOW_INSTRUCTION_FORMAT10x_ODEX_in_simple_name2082);
                                        rewriteRuleTokenStream34.add(token25);
                                        simple_name_returnVar.tree = null;
                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                        commonTree = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor25 = this.adaptor;
                                        treeAdaptor25.addChild(commonTree, (CommonTree) treeAdaptor25.create(208, token25));
                                        simple_name_returnVar.tree = commonTree;
                                        break;
                                    default:
                                        switch (LA) {
                                            case 53:
                                                Token token26 = (Token) match(this.input, 53, FOLLOW_INSTRUCTION_FORMAT21c_FIELD_in_simple_name2115);
                                                rewriteRuleTokenStream35.add(token26);
                                                simple_name_returnVar.tree = null;
                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                commonTree = (CommonTree) this.adaptor.nil();
                                                TreeAdaptor treeAdaptor26 = this.adaptor;
                                                treeAdaptor26.addChild(commonTree, (CommonTree) treeAdaptor26.create(208, token26));
                                                simple_name_returnVar.tree = commonTree;
                                                break;
                                            case 54:
                                                Token token27 = (Token) match(this.input, 54, FOLLOW_INSTRUCTION_FORMAT21c_FIELD_ODEX_in_simple_name2126);
                                                rewriteRuleTokenStream44.add(token27);
                                                simple_name_returnVar.tree = null;
                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                commonTree = (CommonTree) this.adaptor.nil();
                                                TreeAdaptor treeAdaptor27 = this.adaptor;
                                                treeAdaptor27.addChild(commonTree, (CommonTree) treeAdaptor27.create(208, token27));
                                                simple_name_returnVar.tree = commonTree;
                                                break;
                                            case 55:
                                                Token token28 = (Token) match(this.input, 55, FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_simple_name2137);
                                                rewriteRuleTokenStream17.add(token28);
                                                simple_name_returnVar.tree = null;
                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                commonTree = (CommonTree) this.adaptor.nil();
                                                TreeAdaptor treeAdaptor28 = this.adaptor;
                                                treeAdaptor28.addChild(commonTree, (CommonTree) treeAdaptor28.create(208, token28));
                                                simple_name_returnVar.tree = commonTree;
                                                break;
                                            case 56:
                                                Token token29 = (Token) match(this.input, 56, FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_simple_name2148);
                                                rewriteRuleTokenStream39.add(token29);
                                                simple_name_returnVar.tree = null;
                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                commonTree = (CommonTree) this.adaptor.nil();
                                                TreeAdaptor treeAdaptor29 = this.adaptor;
                                                treeAdaptor29.addChild(commonTree, (CommonTree) treeAdaptor29.create(208, token29));
                                                simple_name_returnVar.tree = commonTree;
                                                break;
                                            case 57:
                                                Token token30 = (Token) match(this.input, 57, FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_simple_name2159);
                                                rewriteRuleTokenStream20.add(token30);
                                                simple_name_returnVar.tree = null;
                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                commonTree = (CommonTree) this.adaptor.nil();
                                                TreeAdaptor treeAdaptor30 = this.adaptor;
                                                treeAdaptor30.addChild(commonTree, (CommonTree) treeAdaptor30.create(208, token30));
                                                simple_name_returnVar.tree = commonTree;
                                                break;
                                            case 58:
                                                Token token31 = (Token) match(this.input, 58, FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_simple_name2170);
                                                rewriteRuleTokenStream4.add(token31);
                                                simple_name_returnVar.tree = null;
                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                commonTree = (CommonTree) this.adaptor.nil();
                                                TreeAdaptor treeAdaptor31 = this.adaptor;
                                                treeAdaptor31.addChild(commonTree, (CommonTree) treeAdaptor31.create(208, token31));
                                                simple_name_returnVar.tree = commonTree;
                                                break;
                                            default:
                                                switch (LA) {
                                                    case 64:
                                                        Token token32 = (Token) match(this.input, 64, FOLLOW_INSTRUCTION_FORMAT22c_FIELD_in_simple_name2192);
                                                        rewriteRuleTokenStream36.add(token32);
                                                        simple_name_returnVar.tree = null;
                                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                        commonTree = (CommonTree) this.adaptor.nil();
                                                        TreeAdaptor treeAdaptor32 = this.adaptor;
                                                        treeAdaptor32.addChild(commonTree, (CommonTree) treeAdaptor32.create(208, token32));
                                                        simple_name_returnVar.tree = commonTree;
                                                        break;
                                                    case 65:
                                                        Token token33 = (Token) match(this.input, 65, FOLLOW_INSTRUCTION_FORMAT22c_FIELD_ODEX_in_simple_name2203);
                                                        rewriteRuleTokenStream24.add(token33);
                                                        simple_name_returnVar.tree = null;
                                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                        commonTree = (CommonTree) this.adaptor.nil();
                                                        TreeAdaptor treeAdaptor33 = this.adaptor;
                                                        treeAdaptor33.addChild(commonTree, (CommonTree) treeAdaptor33.create(208, token33));
                                                        simple_name_returnVar.tree = commonTree;
                                                        break;
                                                    case 66:
                                                        Token token34 = (Token) match(this.input, 66, FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_simple_name2214);
                                                        rewriteRuleTokenStream19.add(token34);
                                                        simple_name_returnVar.tree = null;
                                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                        commonTree = (CommonTree) this.adaptor.nil();
                                                        TreeAdaptor treeAdaptor34 = this.adaptor;
                                                        treeAdaptor34.addChild(commonTree, (CommonTree) treeAdaptor34.create(208, token34));
                                                        simple_name_returnVar.tree = commonTree;
                                                        break;
                                                    case 67:
                                                        Token token35 = (Token) match(this.input, 67, FOLLOW_INSTRUCTION_FORMAT22cs_FIELD_in_simple_name2225);
                                                        rewriteRuleTokenStream10.add(token35);
                                                        simple_name_returnVar.tree = null;
                                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                        commonTree = (CommonTree) this.adaptor.nil();
                                                        TreeAdaptor treeAdaptor35 = this.adaptor;
                                                        treeAdaptor35.addChild(commonTree, (CommonTree) treeAdaptor35.create(208, token35));
                                                        simple_name_returnVar.tree = commonTree;
                                                        break;
                                                    default:
                                                        switch (LA) {
                                                            case 92:
                                                                Token token36 = (Token) match(this.input, 92, FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_simple_name2368);
                                                                rewriteRuleTokenStream14.add(token36);
                                                                simple_name_returnVar.tree = null;
                                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                                commonTree = (CommonTree) this.adaptor.nil();
                                                                TreeAdaptor treeAdaptor36 = this.adaptor;
                                                                treeAdaptor36.addChild(commonTree, (CommonTree) treeAdaptor36.create(208, token36));
                                                                simple_name_returnVar.tree = commonTree;
                                                                break;
                                                            case 93:
                                                                Token token37 = (Token) match(this.input, 93, FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_simple_name2379);
                                                                rewriteRuleTokenStream42.add(token37);
                                                                simple_name_returnVar.tree = null;
                                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                                commonTree = (CommonTree) this.adaptor.nil();
                                                                TreeAdaptor treeAdaptor37 = this.adaptor;
                                                                treeAdaptor37.addChild(commonTree, (CommonTree) treeAdaptor37.create(208, token37));
                                                                simple_name_returnVar.tree = commonTree;
                                                                break;
                                                            case 94:
                                                                Token token38 = (Token) match(this.input, 94, FOLLOW_INSTRUCTION_FORMAT51l_in_simple_name2390);
                                                                rewriteRuleTokenStream31.add(token38);
                                                                simple_name_returnVar.tree = null;
                                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                                commonTree = (CommonTree) this.adaptor.nil();
                                                                TreeAdaptor treeAdaptor38 = this.adaptor;
                                                                treeAdaptor38.addChild(commonTree, (CommonTree) treeAdaptor38.create(208, token38));
                                                                simple_name_returnVar.tree = commonTree;
                                                                break;
                                                            default:
                                                                switch (LA) {
                                                                    case 192:
                                                                        commonTree = (CommonTree) this.adaptor.nil();
                                                                        this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 192, FOLLOW_METHOD_HANDLE_TYPE_FIELD_in_simple_name2048)));
                                                                        break;
                                                                    case 193:
                                                                        commonTree = (CommonTree) this.adaptor.nil();
                                                                        this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 193, FOLLOW_METHOD_HANDLE_TYPE_METHOD_in_simple_name2054)));
                                                                        break;
                                                                    case 194:
                                                                        Token token39 = (Token) match(this.input, 194, FOLLOW_NEGATIVE_INTEGER_LITERAL_in_simple_name1939);
                                                                        rewriteRuleTokenStream22.add(token39);
                                                                        simple_name_returnVar.tree = null;
                                                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                                        commonTree = (CommonTree) this.adaptor.nil();
                                                                        TreeAdaptor treeAdaptor39 = this.adaptor;
                                                                        treeAdaptor39.addChild(commonTree, (CommonTree) treeAdaptor39.create(208, token39));
                                                                        simple_name_returnVar.tree = commonTree;
                                                                        break;
                                                                    case 195:
                                                                        Token token40 = (Token) match(this.input, 195, FOLLOW_NULL_LITERAL_in_simple_name1983);
                                                                        rewriteRuleTokenStream41.add(token40);
                                                                        simple_name_returnVar.tree = null;
                                                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                                        commonTree = (CommonTree) this.adaptor.nil();
                                                                        TreeAdaptor treeAdaptor40 = this.adaptor;
                                                                        treeAdaptor40.addChild(commonTree, (CommonTree) treeAdaptor40.create(208, token40));
                                                                        simple_name_returnVar.tree = commonTree;
                                                                        break;
                                                                    default:
                                                                        switch (LA) {
                                                                            case 200:
                                                                                pushFollow(FOLLOW_param_list_or_id_in_simple_name2005);
                                                                                param_list_or_id_return param_list_or_id = param_list_or_id();
                                                                                RecognizerSharedState recognizerSharedState = this.state;
                                                                                recognizerSharedState._fsp--;
                                                                                rewriteRuleSubtreeStream.add(param_list_or_id.getTree());
                                                                                simple_name_returnVar.tree = null;
                                                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                                                commonTree = (CommonTree) this.adaptor.nil();
                                                                                TreeAdaptor treeAdaptor41 = this.adaptor;
                                                                                treeAdaptor41.addChild(commonTree, treeAdaptor41.create(208, param_list_or_id != null ? this.input.toString(param_list_or_id.start, param_list_or_id.stop) : null));
                                                                                simple_name_returnVar.tree = commonTree;
                                                                                break;
                                                                            case 201:
                                                                                Token token41 = (Token) match(this.input, 201, FOLLOW_POSITIVE_INTEGER_LITERAL_in_simple_name1928);
                                                                                rewriteRuleTokenStream32.add(token41);
                                                                                simple_name_returnVar.tree = null;
                                                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                                                commonTree = (CommonTree) this.adaptor.nil();
                                                                                TreeAdaptor treeAdaptor42 = this.adaptor;
                                                                                treeAdaptor42.addChild(commonTree, (CommonTree) treeAdaptor42.create(208, token41));
                                                                                simple_name_returnVar.tree = commonTree;
                                                                                break;
                                                                            case 202:
                                                                                Token token42 = (Token) match(this.input, 202, FOLLOW_PRIMITIVE_TYPE_in_simple_name2015);
                                                                                rewriteRuleTokenStream43.add(token42);
                                                                                simple_name_returnVar.tree = null;
                                                                                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                                                                                commonTree = (CommonTree) this.adaptor.nil();
                                                                                TreeAdaptor treeAdaptor43 = this.adaptor;
                                                                                treeAdaptor43.addChild(commonTree, (CommonTree) treeAdaptor43.create(208, token42));
                                                                                simple_name_returnVar.tree = commonTree;
                                                                                break;
                                                                            default:
                                                                                throw new NoViableAltException("", 11, 0, this.input);
                                                                        }
                                                                }
                                                        }
                                                }
                                        }
                                }
                        }
                    } else {
                        Token token43 = (Token) match(this.input, 77, FOLLOW_INSTRUCTION_FORMAT31t_in_simple_name2280);
                        rewriteRuleTokenStream28.add(token43);
                        simple_name_returnVar.tree = null;
                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                        commonTree = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor44 = this.adaptor;
                        treeAdaptor44.addChild(commonTree, (CommonTree) treeAdaptor44.create(208, token43));
                        simple_name_returnVar.tree = commonTree;
                    }
                }
                Token token44 = (Token) match(this.input, 6, FOLLOW_ANNOTATION_VISIBILITY_in_simple_name2037);
                rewriteRuleTokenStream3.add(token44);
                simple_name_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", simple_name_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor45 = this.adaptor;
                treeAdaptor45.addChild(commonTree, (CommonTree) treeAdaptor45.create(208, token44));
                simple_name_returnVar.tree = commonTree;
            }
            simple_name_returnVar.stop = this.input.mo260LT(-1);
            simple_name_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(simple_name_returnVar.tree, simple_name_returnVar.start, simple_name_returnVar.stop);
            return simple_name_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            simple_name_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, simple_name_returnVar.start, this.input.mo260LT(-1), e);
            return simple_name_returnVar;
        }
    }

    public static class member_name_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final member_name_return member_name() throws RecognitionException {
        CommonTree commonTree;
        member_name_return member_name_returnVar = new member_name_return();
        member_name_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token MEMBER_NAME");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 4 || LA == 6 || LA == 11 || LA == 24 || ((LA >= 40 && LA <= 41) || ((LA >= 44 && LA <= 46) || LA == 48 || LA == 50 || ((LA >= 53 && LA <= 58) || LA == 62 || ((LA >= 64 && LA <= 67) || ((LA >= 69 && LA <= 70) || LA == 72 || ((LA >= 76 && LA <= 77) || ((LA >= 79 && LA <= 85) || ((LA >= 92 && LA <= 94) || ((LA >= 192 && LA <= 195) || ((LA >= 200 && LA <= 202) || LA == 204 || LA == 208 || (LA >= 214 && LA <= 215)))))))))))) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_simple_name_in_member_name2405);
                simple_name_return simple_name = simple_name();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, simple_name.getTree());
            } else {
                if (LA != 190) {
                    throw new NoViableAltException("", 12, 0, this.input);
                }
                Token token = (Token) match(this.input, 190, FOLLOW_MEMBER_NAME_in_member_name2411);
                rewriteRuleTokenStream.add(token);
                member_name_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", member_name_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(208, token));
                member_name_returnVar.tree = commonTree;
            }
            member_name_returnVar.stop = this.input.mo260LT(-1);
            member_name_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(member_name_returnVar.tree, member_name_returnVar.start, member_name_returnVar.stop);
            return member_name_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            member_name_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, member_name_returnVar.start, this.input.mo260LT(-1), e);
            return member_name_returnVar;
        }
    }

    public static class method_prototype_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final method_prototype_return method_prototype() throws RecognitionException {
        method_prototype_return method_prototype_returnVar = new method_prototype_return();
        method_prototype_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token OPEN_PAREN");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_PAREN");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule type_descriptor");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule param_list");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 197, FOLLOW_OPEN_PAREN_in_method_prototype2426));
            pushFollow(FOLLOW_param_list_in_method_prototype2428);
            param_list_return param_list = param_list();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(param_list.getTree());
            rewriteRuleTokenStream2.add((Token) match(this.input, 19, FOLLOW_CLOSE_PAREN_in_method_prototype2430));
            pushFollow(FOLLOW_type_descriptor_in_method_prototype2432);
            type_descriptor_return type_descriptor = type_descriptor();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(type_descriptor.getTree());
            method_prototype_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", method_prototype_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(128, method_prototype_returnVar.start, "I_METHOD_PROTOTYPE"), commonTree2);
            CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor2 = this.adaptor;
            CommonTree commonTree5 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(129, "I_METHOD_RETURN_TYPE"), commonTree4);
            this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, commonTree5);
            if (rewriteRuleSubtreeStream2.hasNext()) {
                this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            }
            rewriteRuleSubtreeStream2.reset();
            this.adaptor.addChild(commonTree, commonTree3);
            method_prototype_returnVar.tree = commonTree;
            method_prototype_returnVar.stop = this.input.mo260LT(-1);
            method_prototype_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(method_prototype_returnVar.tree, method_prototype_returnVar.start, method_prototype_returnVar.stop);
            return method_prototype_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            method_prototype_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, method_prototype_returnVar.start, this.input.mo260LT(-1), e);
            return method_prototype_returnVar;
        }
    }

    public static class param_list_or_id_primitive_type_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final param_list_or_id_primitive_type_return param_list_or_id_primitive_type() throws RecognitionException {
        param_list_or_id_primitive_type_return param_list_or_id_primitive_type_returnVar = new param_list_or_id_primitive_type_return();
        param_list_or_id_primitive_type_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token PARAM_LIST_OR_ID_PRIMITIVE_TYPE");
        try {
            Token token = (Token) match(this.input, 200, f436x6b13af31);
            rewriteRuleTokenStream.add(token);
            param_list_or_id_primitive_type_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", param_list_or_id_primitive_type_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(202, token));
            param_list_or_id_primitive_type_returnVar.tree = commonTree;
            param_list_or_id_primitive_type_returnVar.stop = this.input.mo260LT(-1);
            param_list_or_id_primitive_type_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(param_list_or_id_primitive_type_returnVar.tree, param_list_or_id_primitive_type_returnVar.start, param_list_or_id_primitive_type_returnVar.stop);
            return param_list_or_id_primitive_type_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            param_list_or_id_primitive_type_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, param_list_or_id_primitive_type_returnVar.start, this.input.mo260LT(-1), e);
            return param_list_or_id_primitive_type_returnVar;
        }
    }

    public static class param_list_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final param_list_return param_list() throws RecognitionException {
        CommonTree commonTree;
        param_list_return param_list_returnVar = new param_list_return();
        param_list_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            int i = 0;
            if (LA == 200) {
                commonTree = (CommonTree) this.adaptor.nil();
                while (this.input.mo252LA(1) == 200) {
                    pushFollow(FOLLOW_param_list_or_id_primitive_type_in_param_list2477);
                    param_list_or_id_primitive_type_return param_list_or_id_primitive_type = param_list_or_id_primitive_type();
                    this.state._fsp--;
                    this.adaptor.addChild(commonTree, param_list_or_id_primitive_type.getTree());
                    i++;
                }
                if (i < 1) {
                    throw new EarlyExitException(13, this.input);
                }
            } else {
                if (LA != 8 && LA != 16 && LA != 19 && LA != 202) {
                    throw new NoViableAltException("", 15, 0, this.input);
                }
                commonTree = (CommonTree) this.adaptor.nil();
                while (true) {
                    int LA2 = this.input.mo252LA(1);
                    if (LA2 != 8 && LA2 != 16 && LA2 != 202) {
                        break;
                    }
                    pushFollow(FOLLOW_nonvoid_type_descriptor_in_param_list2484);
                    nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
                    this.state._fsp--;
                    this.adaptor.addChild(commonTree, nonvoid_type_descriptor.getTree());
                }
            }
            param_list_returnVar.stop = this.input.mo260LT(-1);
            param_list_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(param_list_returnVar.tree, param_list_returnVar.start, param_list_returnVar.stop);
            return param_list_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            param_list_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, param_list_returnVar.start, this.input.mo260LT(-1), e);
            return param_list_returnVar;
        }
    }

    public static class array_descriptor_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final array_descriptor_return array_descriptor() throws RecognitionException {
        array_descriptor_return array_descriptor_returnVar = new array_descriptor_return();
        array_descriptor_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 8, FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor2495)));
            Token mo260LT = this.input.mo260LT(1);
            if (this.input.mo252LA(1) == 16 || this.input.mo252LA(1) == 202) {
                this.input.consume();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(mo260LT));
                this.state.errorRecovery = false;
                array_descriptor_returnVar.stop = this.input.mo260LT(-1);
                array_descriptor_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                this.adaptor.setTokenBoundaries(array_descriptor_returnVar.tree, array_descriptor_returnVar.start, array_descriptor_returnVar.stop);
                return array_descriptor_returnVar;
            }
            throw new MismatchedSetException(null, this.input);
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            array_descriptor_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, array_descriptor_returnVar.start, this.input.mo260LT(-1), e);
            return array_descriptor_returnVar;
        }
    }

    public static class type_descriptor_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final type_descriptor_return type_descriptor() throws RecognitionException {
        CommonTree commonTree;
        CommonTree commonTree2;
        type_descriptor_return type_descriptor_returnVar = new type_descriptor_return();
        type_descriptor_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 8) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_array_descriptor_in_type_descriptor2531);
                array_descriptor_return array_descriptor = array_descriptor();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, array_descriptor.getTree());
            } else if (LA == 16) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 16, FOLLOW_CLASS_DESCRIPTOR_in_type_descriptor2525)));
            } else {
                if (LA == 202) {
                    commonTree2 = (CommonTree) this.adaptor.nil();
                    this.adaptor.addChild(commonTree2, (CommonTree) this.adaptor.create((Token) match(this.input, 202, FOLLOW_PRIMITIVE_TYPE_in_type_descriptor2519)));
                } else {
                    if (LA != 215) {
                        throw new NoViableAltException("", 16, 0, this.input);
                    }
                    commonTree2 = (CommonTree) this.adaptor.nil();
                    this.adaptor.addChild(commonTree2, (CommonTree) this.adaptor.create((Token) match(this.input, 215, FOLLOW_VOID_TYPE_in_type_descriptor2513)));
                }
                type_descriptor_returnVar.stop = this.input.mo260LT(-1);
                type_descriptor_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree2);
                this.adaptor.setTokenBoundaries(type_descriptor_returnVar.tree, type_descriptor_returnVar.start, type_descriptor_returnVar.stop);
                return type_descriptor_returnVar;
            }
            commonTree2 = commonTree;
            type_descriptor_returnVar.stop = this.input.mo260LT(-1);
            type_descriptor_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree2);
            this.adaptor.setTokenBoundaries(type_descriptor_returnVar.tree, type_descriptor_returnVar.start, type_descriptor_returnVar.stop);
            return type_descriptor_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            type_descriptor_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, type_descriptor_returnVar.start, this.input.mo260LT(-1), e);
            return type_descriptor_returnVar;
        }
    }

    public static class nonvoid_type_descriptor_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final nonvoid_type_descriptor_return nonvoid_type_descriptor() throws RecognitionException {
        CommonTree commonTree;
        nonvoid_type_descriptor_return nonvoid_type_descriptor_returnVar = new nonvoid_type_descriptor_return();
        nonvoid_type_descriptor_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 8) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_array_descriptor_in_nonvoid_type_descriptor2553);
                array_descriptor_return array_descriptor = array_descriptor();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, array_descriptor.getTree());
            } else if (LA == 16) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 16, FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor2547)));
            } else {
                if (LA != 202) {
                    throw new NoViableAltException("", 17, 0, this.input);
                }
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 202, FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor2541)));
            }
            nonvoid_type_descriptor_returnVar.stop = this.input.mo260LT(-1);
            nonvoid_type_descriptor_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(nonvoid_type_descriptor_returnVar.tree, nonvoid_type_descriptor_returnVar.start, nonvoid_type_descriptor_returnVar.stop);
            return nonvoid_type_descriptor_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            nonvoid_type_descriptor_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, nonvoid_type_descriptor_returnVar.start, this.input.mo260LT(-1), e);
            return nonvoid_type_descriptor_returnVar;
        }
    }

    public static class reference_type_descriptor_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final reference_type_descriptor_return reference_type_descriptor() throws RecognitionException {
        CommonTree commonTree;
        reference_type_descriptor_return reference_type_descriptor_returnVar = new reference_type_descriptor_return();
        reference_type_descriptor_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 16) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 16, FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor2563)));
            } else {
                if (LA != 8) {
                    throw new NoViableAltException("", 18, 0, this.input);
                }
                CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_array_descriptor_in_reference_type_descriptor2569);
                array_descriptor_return array_descriptor = array_descriptor();
                this.state._fsp--;
                this.adaptor.addChild(commonTree2, array_descriptor.getTree());
                commonTree = commonTree2;
            }
            reference_type_descriptor_returnVar.stop = this.input.mo260LT(-1);
            reference_type_descriptor_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(reference_type_descriptor_returnVar.tree, reference_type_descriptor_returnVar.start, reference_type_descriptor_returnVar.stop);
            return reference_type_descriptor_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            reference_type_descriptor_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, reference_type_descriptor_returnVar.start, this.input.mo260LT(-1), e);
            return reference_type_descriptor_returnVar;
        }
    }

    public static class integer_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final integer_literal_return integer_literal() throws RecognitionException {
        CommonTree commonTree;
        integer_literal_return integer_literal_returnVar = new integer_literal_return();
        integer_literal_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token NEGATIVE_INTEGER_LITERAL");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token POSITIVE_INTEGER_LITERAL");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 201) {
                Token token = (Token) match(this.input, 201, FOLLOW_POSITIVE_INTEGER_LITERAL_in_integer_literal2579);
                rewriteRuleTokenStream2.add(token);
                integer_literal_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", integer_literal_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(95, token));
                integer_literal_returnVar.tree = commonTree;
            } else {
                if (LA != 194) {
                    throw new NoViableAltException("", 19, 0, this.input);
                }
                Token token2 = (Token) match(this.input, 194, FOLLOW_NEGATIVE_INTEGER_LITERAL_in_integer_literal2590);
                rewriteRuleTokenStream.add(token2);
                integer_literal_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", integer_literal_returnVar.getTree());
                CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor2 = this.adaptor;
                treeAdaptor2.addChild(commonTree2, (CommonTree) treeAdaptor2.create(95, token2));
                integer_literal_returnVar.tree = commonTree2;
                commonTree = commonTree2;
            }
            integer_literal_returnVar.stop = this.input.mo260LT(-1);
            integer_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(integer_literal_returnVar.tree, integer_literal_returnVar.start, integer_literal_returnVar.stop);
            return integer_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            integer_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, integer_literal_returnVar.start, this.input.mo260LT(-1), e);
            return integer_literal_returnVar;
        }
    }

    public static class float_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final float_literal_return float_literal() throws RecognitionException {
        CommonTree commonTree;
        float_literal_return float_literal_returnVar = new float_literal_return();
        float_literal_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token FLOAT_LITERAL_OR_ID");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 40) {
                Token token = (Token) match(this.input, 40, FOLLOW_FLOAT_LITERAL_OR_ID_in_float_literal2605);
                rewriteRuleTokenStream.add(token);
                float_literal_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", float_literal_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(39, token));
                float_literal_returnVar.tree = commonTree;
            } else {
                if (LA != 39) {
                    throw new NoViableAltException("", 20, 0, this.input);
                }
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 39, FOLLOW_FLOAT_LITERAL_in_float_literal2616)));
            }
            float_literal_returnVar.stop = this.input.mo260LT(-1);
            float_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(float_literal_returnVar.tree, float_literal_returnVar.start, float_literal_returnVar.stop);
            return float_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            float_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, float_literal_returnVar.start, this.input.mo260LT(-1), e);
            return float_literal_returnVar;
        }
    }

    public static class double_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final double_literal_return double_literal() throws RecognitionException {
        CommonTree commonTree;
        double_literal_return double_literal_returnVar = new double_literal_return();
        double_literal_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token DOUBLE_LITERAL_OR_ID");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 24) {
                Token token = (Token) match(this.input, 24, FOLLOW_DOUBLE_LITERAL_OR_ID_in_double_literal2626);
                rewriteRuleTokenStream.add(token);
                double_literal_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", double_literal_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(23, token));
                double_literal_returnVar.tree = commonTree;
            } else {
                if (LA != 23) {
                    throw new NoViableAltException("", 21, 0, this.input);
                }
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 23, FOLLOW_DOUBLE_LITERAL_in_double_literal2637)));
            }
            double_literal_returnVar.stop = this.input.mo260LT(-1);
            double_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(double_literal_returnVar.tree, double_literal_returnVar.start, double_literal_returnVar.stop);
            return double_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            double_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, double_literal_returnVar.start, this.input.mo260LT(-1), e);
            return double_literal_returnVar;
        }
    }

    public static class literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:519:0x04d2 A[FALL_THROUGH] */
    /* JADX WARN: Removed duplicated region for block: B:522:0x05a3  */
    /* JADX WARN: Removed duplicated region for block: B:525:0x05a6 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:526:0x05ca A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:527:0x05ee A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:528:0x0612 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:529:0x0636 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:530:0x065a A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:531:0x067e A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:532:0x06a1 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:533:0x06c2 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:534:0x06e5 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:535:0x0708 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:536:0x072c A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:537:0x0750 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:538:0x0772 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:539:0x0794 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:540:0x07b7 A[Catch: all -> 0x07f6, RecognitionException -> 0x07f8, TryCatch #11 {RecognitionException -> 0x07f8, blocks: (B:3:0x0011, B:28:0x005b, B:29:0x0063, B:31:0x0064, B:109:0x0104, B:115:0x0118, B:116:0x011d, B:124:0x0130, B:202:0x01d0, B:208:0x01e4, B:209:0x01e9, B:213:0x01f5, B:291:0x0295, B:297:0x02ab, B:298:0x02b0, B:300:0x02b5, B:378:0x0357, B:384:0x036c, B:385:0x0371, B:387:0x0375, B:393:0x0389, B:399:0x039f, B:400:0x03a4, B:402:0x03a5, B:408:0x03b9, B:414:0x03cf, B:415:0x03d4, B:417:0x03d9, B:423:0x03f1, B:429:0x0407, B:430:0x040c, B:432:0x0411, B:510:0x04b3, B:516:0x04c9, B:517:0x04ce, B:521:0x05a0, B:523:0x07d8, B:525:0x05a6, B:526:0x05ca, B:527:0x05ee, B:528:0x0612, B:529:0x0636, B:530:0x065a, B:531:0x067e, B:532:0x06a1, B:533:0x06c2, B:534:0x06e5, B:535:0x0708, B:536:0x072c, B:537:0x0750, B:538:0x0772, B:539:0x0794, B:540:0x07b7, B:541:0x04d9, B:619:0x057b, B:625:0x0591, B:626:0x0596, B:621:0x0581, B:622:0x058f, B:204:0x01d6, B:205:0x01e2, B:425:0x03f7, B:426:0x0405, B:111:0x010a, B:112:0x0116, B:512:0x04b9, B:513:0x04c7, B:293:0x029b, B:294:0x02a9, B:380:0x035d, B:381:0x036a, B:410:0x03bf, B:411:0x03cd, B:395:0x038f, B:396:0x039d), top: B:2:0x0011, inners: #0, #1, #2, #4, #5, #6, #7, #9, #10 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final literal_return literal() throws RecognitionException {
        CommonTree commonTree;
        char c;
        char c2;
        int mark;
        literal_return literal_returnVar = new literal_return();
        literal_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            char c3 = 4;
            if (LA != 4 && LA != 6) {
                if (LA == 11) {
                    c = '\r';
                    int LA2 = this.input.mo252LA(2);
                    if (LA2 == -1 || ((LA2 >= 4 && LA2 <= 6) || LA2 == 11 || ((LA2 >= 17 && LA2 <= 19) || LA2 == 21 || ((LA2 >= 24 && LA2 <= 25) || LA2 == 27 || LA2 == 33 || LA2 == 37 || ((LA2 >= 40 && LA2 <= 42) || ((LA2 >= 44 && LA2 <= 46) || LA2 == 48 || LA2 == 50 || ((LA2 >= 53 && LA2 <= 58) || LA2 == 62 || ((LA2 >= 64 && LA2 <= 67) || ((LA2 >= 69 && LA2 <= 70) || LA2 == 72 || ((LA2 >= 76 && LA2 <= 77) || ((LA2 >= 79 && LA2 <= 85) || ((LA2 >= 92 && LA2 <= 94) || ((LA2 >= 191 && LA2 <= 195) || ((LA2 >= 200 && LA2 <= 202) || LA2 == 204 || ((LA2 >= 208 && LA2 <= 209) || (LA2 >= 213 && LA2 <= 215)))))))))))))))) {
                        c2 = '\t';
                        c3 = c2;
                    } else {
                        if (LA2 != 20 && LA2 != 197) {
                            mark = this.input.mark();
                            try {
                                this.input.consume();
                                throw new NoViableAltException("", 22, 12, this.input);
                            } finally {
                            }
                        }
                        c3 = c;
                    }
                } else if (LA != 12) {
                    if (LA == 15) {
                        c3 = 7;
                    } else if (LA != 16) {
                        if (LA != 23) {
                            if (LA == 24) {
                                c = '\r';
                                int LA3 = this.input.mo252LA(2);
                                if (LA3 != -1 && ((LA3 < 4 || LA3 > 6) && LA3 != 11 && ((LA3 < 17 || LA3 > 19) && LA3 != 21 && ((LA3 < 24 || LA3 > 25) && LA3 != 27 && LA3 != 33 && LA3 != 37 && ((LA3 < 40 || LA3 > 42) && ((LA3 < 44 || LA3 > 46) && LA3 != 48 && LA3 != 50 && ((LA3 < 53 || LA3 > 58) && LA3 != 62 && ((LA3 < 64 || LA3 > 67) && ((LA3 < 69 || LA3 > 70) && LA3 != 72 && ((LA3 < 76 || LA3 > 77) && ((LA3 < 79 || LA3 > 85) && ((LA3 < 92 || LA3 > 94) && ((LA3 < 191 || LA3 > 195) && ((LA3 < 200 || LA3 > 202) && LA3 != 204 && ((LA3 < 208 || LA3 > 209) && (LA3 < 213 || LA3 > 215)))))))))))))))) {
                                    if (LA3 != 20 && LA3 != 197) {
                                        mark = this.input.mark();
                                        try {
                                            this.input.consume();
                                            throw new NoViableAltException("", 22, 8, this.input);
                                        } finally {
                                        }
                                    }
                                    c3 = c;
                                }
                            } else if (LA != 69 && LA != 70 && LA != 76 && LA != 77) {
                                switch (LA) {
                                    case 6:
                                    case 8:
                                    case 48:
                                    case 50:
                                    case 62:
                                    case 72:
                                    case 79:
                                    case 80:
                                    case 81:
                                    case 83:
                                    case 84:
                                    case 85:
                                    case 92:
                                    case 93:
                                    case 94:
                                    case 190:
                                    case 200:
                                    case 202:
                                    case 204:
                                    case 208:
                                    case 214:
                                    case 215:
                                        break;
                                    case 34:
                                        c3 = 14;
                                        break;
                                    case 82:
                                        c = '\r';
                                        int LA4 = this.input.mo252LA(2);
                                        if (LA4 != 10) {
                                            if (LA4 != 20 && LA4 != 197) {
                                                mark = this.input.mark();
                                                try {
                                                    this.input.consume();
                                                    throw new NoViableAltException("", 22, 19, this.input);
                                                } finally {
                                                }
                                            }
                                            c3 = c;
                                            break;
                                        }
                                        c2 = 15;
                                        c3 = c2;
                                        break;
                                    case 189:
                                        c3 = 1;
                                        break;
                                    case 192:
                                        c = '\r';
                                        int LA5 = this.input.mo252LA(2);
                                        if (LA5 != 10) {
                                            if (LA5 != 20 && LA5 != 197) {
                                                mark = this.input.mark();
                                                try {
                                                    this.input.consume();
                                                    throw new NoViableAltException("", 22, 17, this.input);
                                                } finally {
                                                }
                                            }
                                            c3 = c;
                                            break;
                                        }
                                        c2 = 15;
                                        c3 = c2;
                                        break;
                                    case 193:
                                        c = '\r';
                                        int LA6 = this.input.mo252LA(2);
                                        if (LA6 != 10) {
                                            if (LA6 != 20 && LA6 != 197) {
                                                mark = this.input.mark();
                                                try {
                                                    this.input.consume();
                                                    throw new NoViableAltException("", 22, 18, this.input);
                                                } finally {
                                                }
                                            }
                                            c3 = c;
                                            break;
                                        }
                                        c2 = 15;
                                        c3 = c2;
                                        break;
                                    case 194:
                                        c = '\r';
                                        int LA7 = this.input.mo252LA(2);
                                        if (LA7 != -1 && ((LA7 < 4 || LA7 > 6) && LA7 != 11 && ((LA7 < 17 || LA7 > 19) && LA7 != 21 && ((LA7 < 24 || LA7 > 25) && LA7 != 27 && LA7 != 33 && LA7 != 37 && ((LA7 < 40 || LA7 > 42) && ((LA7 < 44 || LA7 > 46) && LA7 != 48 && LA7 != 50 && ((LA7 < 53 || LA7 > 58) && LA7 != 62 && ((LA7 < 64 || LA7 > 67) && ((LA7 < 69 || LA7 > 70) && LA7 != 72 && ((LA7 < 76 || LA7 > 77) && ((LA7 < 79 || LA7 > 85) && ((LA7 < 92 || LA7 > 94) && ((LA7 < 191 || LA7 > 195) && ((LA7 < 200 || LA7 > 202) && LA7 != 204 && ((LA7 < 208 || LA7 > 209) && (LA7 < 213 || LA7 > 215)))))))))))))))) {
                                            if (LA7 != 20 && LA7 != 197) {
                                                mark = this.input.mark();
                                                try {
                                                    this.input.consume();
                                                    throw new NoViableAltException("", 22, 3, this.input);
                                                } finally {
                                                }
                                            }
                                            c3 = c;
                                            break;
                                        }
                                        c3 = 2;
                                        break;
                                    case 195:
                                        int LA8 = this.input.mo252LA(2);
                                        if (LA8 == -1 || ((LA8 >= 4 && LA8 <= 6) || LA8 == 11 || ((LA8 >= 17 && LA8 <= 19) || LA8 == 21 || ((LA8 >= 24 && LA8 <= 25) || LA8 == 27 || LA8 == 33 || LA8 == 37 || ((LA8 >= 40 && LA8 <= 42) || ((LA8 >= 44 && LA8 <= 46) || LA8 == 48 || LA8 == 50 || ((LA8 >= 53 && LA8 <= 58) || LA8 == 62 || ((LA8 >= 64 && LA8 <= 67) || ((LA8 >= 69 && LA8 <= 70) || LA8 == 72 || ((LA8 >= 76 && LA8 <= 77) || ((LA8 >= 79 && LA8 <= 85) || ((LA8 >= 92 && LA8 <= 94) || ((LA8 >= 191 && LA8 <= 195) || ((LA8 >= 200 && LA8 <= 202) || LA8 == 204 || ((LA8 >= 208 && LA8 <= 209) || (LA8 >= 213 && LA8 <= 215)))))))))))))))) {
                                            c2 = '\n';
                                            c3 = c2;
                                            break;
                                        } else if (LA8 != 20 && LA8 != 197) {
                                            mark = this.input.mark();
                                            try {
                                                this.input.consume();
                                                throw new NoViableAltException("", 22, 13, this.input);
                                            } finally {
                                            }
                                        }
                                        break;
                                    case 196:
                                        c3 = 11;
                                        break;
                                    case 197:
                                        c3 = 16;
                                        break;
                                    case 201:
                                        int LA9 = this.input.mo252LA(2);
                                        if (LA9 != -1 && ((LA9 < 4 || LA9 > 6) && LA9 != 11 && ((LA9 < 17 || LA9 > 19) && LA9 != 21 && ((LA9 < 24 || LA9 > 25) && LA9 != 27 && LA9 != 33 && LA9 != 37 && ((LA9 < 40 || LA9 > 42) && ((LA9 < 44 || LA9 > 46) && LA9 != 48 && LA9 != 50 && ((LA9 < 53 || LA9 > 58) && LA9 != 62 && ((LA9 < 64 || LA9 > 67) && ((LA9 < 69 || LA9 > 70) && LA9 != 72 && ((LA9 < 76 || LA9 > 77) && ((LA9 < 79 || LA9 > 85) && ((LA9 < 92 || LA9 > 94) && ((LA9 < 191 || LA9 > 195) && ((LA9 < 200 || LA9 > 202) && LA9 != 204 && ((LA9 < 208 || LA9 > 209) && (LA9 < 213 || LA9 > 215)))))))))))))))) {
                                            if (LA9 != 20 && LA9 != 197) {
                                                mark = this.input.mark();
                                                try {
                                                    this.input.consume();
                                                    throw new NoViableAltException("", 22, 2, this.input);
                                                } finally {
                                                }
                                            }
                                            c3 = '\r';
                                            break;
                                        }
                                        c3 = 2;
                                        break;
                                    case 207:
                                        c3 = 3;
                                        break;
                                    case 211:
                                        c3 = '\b';
                                        break;
                                    case 212:
                                        c3 = '\f';
                                        break;
                                    default:
                                        switch (LA) {
                                            case 39:
                                                c3 = 5;
                                                break;
                                            case 40:
                                                int LA10 = this.input.mo252LA(2);
                                                if (LA10 != -1 && ((LA10 < 4 || LA10 > 6) && LA10 != 11 && ((LA10 < 17 || LA10 > 19) && LA10 != 21 && ((LA10 < 24 || LA10 > 25) && LA10 != 27 && LA10 != 33 && LA10 != 37 && ((LA10 < 40 || LA10 > 42) && ((LA10 < 44 || LA10 > 46) && LA10 != 48 && LA10 != 50 && ((LA10 < 53 || LA10 > 58) && LA10 != 62 && ((LA10 < 64 || LA10 > 67) && ((LA10 < 69 || LA10 > 70) && LA10 != 72 && ((LA10 < 76 || LA10 > 77) && ((LA10 < 79 || LA10 > 85) && ((LA10 < 92 || LA10 > 94) && ((LA10 < 191 || LA10 > 195) && ((LA10 < 200 || LA10 > 202) && LA10 != 204 && ((LA10 < 208 || LA10 > 209) && (LA10 < 213 || LA10 > 215)))))))))))))))) {
                                                    if (LA10 != 20 && LA10 != 197) {
                                                        mark = this.input.mark();
                                                        try {
                                                            this.input.consume();
                                                            throw new NoViableAltException("", 22, 6, this.input);
                                                        } finally {
                                                        }
                                                    }
                                                    c3 = '\r';
                                                    break;
                                                } else {
                                                    c2 = 5;
                                                    c3 = c2;
                                                    break;
                                                }
                                            default:
                                                switch (LA) {
                                                    default:
                                                        switch (LA) {
                                                            default:
                                                                switch (LA) {
                                                                    case 64:
                                                                    case 65:
                                                                    case 66:
                                                                    case 67:
                                                                        break;
                                                                    default:
                                                                        throw new NoViableAltException("", 22, 0, this.input);
                                                                }
                                                                c3 = c;
                                                                break;
                                                            case 53:
                                                            case 54:
                                                            case 55:
                                                            case 56:
                                                            case 57:
                                                            case 58:
                                                                c = '\r';
                                                                c3 = c;
                                                                break;
                                                        }
                                                    case 44:
                                                    case 45:
                                                    case 46:
                                                        break;
                                                }
                                            case 41:
                                                break;
                                        }
                                }
                            }
                        }
                        c3 = 6;
                    }
                }
                switch (c3) {
                    case 1:
                        commonTree = (CommonTree) this.adaptor.nil();
                        this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 189, FOLLOW_LONG_LITERAL_in_literal2647)));
                        break;
                    case 2:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_integer_literal_in_literal2653);
                        integer_literal_return integer_literal = integer_literal();
                        RecognizerSharedState recognizerSharedState = this.state;
                        recognizerSharedState._fsp--;
                        this.adaptor.addChild(commonTree, integer_literal.getTree());
                        break;
                    case 3:
                        commonTree = (CommonTree) this.adaptor.nil();
                        this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 207, FOLLOW_SHORT_LITERAL_in_literal2659)));
                        break;
                    case 4:
                        commonTree = (CommonTree) this.adaptor.nil();
                        this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 12, FOLLOW_BYTE_LITERAL_in_literal2665)));
                        break;
                    case 5:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_float_literal_in_literal2671);
                        float_literal_return float_literal = float_literal();
                        RecognizerSharedState recognizerSharedState2 = this.state;
                        recognizerSharedState2._fsp--;
                        this.adaptor.addChild(commonTree, float_literal.getTree());
                        break;
                    case 6:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_double_literal_in_literal2677);
                        double_literal_return double_literal = double_literal();
                        RecognizerSharedState recognizerSharedState3 = this.state;
                        recognizerSharedState3._fsp--;
                        this.adaptor.addChild(commonTree, double_literal.getTree());
                        break;
                    case 7:
                        commonTree = (CommonTree) this.adaptor.nil();
                        this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 15, FOLLOW_CHAR_LITERAL_in_literal2683)));
                        break;
                    case '\b':
                        commonTree = (CommonTree) this.adaptor.nil();
                        this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 211, FOLLOW_STRING_LITERAL_in_literal2689)));
                        break;
                    case '\t':
                        commonTree = (CommonTree) this.adaptor.nil();
                        this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 11, FOLLOW_BOOL_LITERAL_in_literal2695)));
                        break;
                    case '\n':
                        commonTree = (CommonTree) this.adaptor.nil();
                        this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 195, FOLLOW_NULL_LITERAL_in_literal2701)));
                        break;
                    case 11:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_array_literal_in_literal2707);
                        array_literal_return array_literal = array_literal();
                        RecognizerSharedState recognizerSharedState4 = this.state;
                        recognizerSharedState4._fsp--;
                        this.adaptor.addChild(commonTree, array_literal.getTree());
                        break;
                    case '\f':
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_subannotation_in_literal2713);
                        subannotation_return subannotation = subannotation();
                        RecognizerSharedState recognizerSharedState5 = this.state;
                        recognizerSharedState5._fsp--;
                        this.adaptor.addChild(commonTree, subannotation.getTree());
                        break;
                    case '\r':
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_type_field_method_literal_in_literal2719);
                        type_field_method_literal_return type_field_method_literal = type_field_method_literal();
                        RecognizerSharedState recognizerSharedState6 = this.state;
                        recognizerSharedState6._fsp--;
                        this.adaptor.addChild(commonTree, type_field_method_literal.getTree());
                        break;
                    case 14:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_enum_literal_in_literal2725);
                        enum_literal_return enum_literal = enum_literal();
                        RecognizerSharedState recognizerSharedState7 = this.state;
                        recognizerSharedState7._fsp--;
                        this.adaptor.addChild(commonTree, enum_literal.getTree());
                        break;
                    case 15:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_method_handle_literal_in_literal2731);
                        method_handle_literal_return method_handle_literal = method_handle_literal();
                        RecognizerSharedState recognizerSharedState8 = this.state;
                        recognizerSharedState8._fsp--;
                        this.adaptor.addChild(commonTree, method_handle_literal.getTree());
                        break;
                    case 16:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_method_prototype_in_literal2737);
                        method_prototype_return method_prototype = method_prototype();
                        RecognizerSharedState recognizerSharedState9 = this.state;
                        recognizerSharedState9._fsp--;
                        this.adaptor.addChild(commonTree, method_prototype.getTree());
                        break;
                    default:
                        commonTree = null;
                        break;
                }
                literal_returnVar.stop = this.input.mo260LT(-1);
                literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                this.adaptor.setTokenBoundaries(literal_returnVar.tree, literal_returnVar.start, literal_returnVar.stop);
                return literal_returnVar;
            }
            c = '\r';
            c3 = c;
            switch (c3) {
            }
            literal_returnVar.stop = this.input.mo260LT(-1);
            literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(literal_returnVar.tree, literal_returnVar.start, literal_returnVar.stop);
            return literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, literal_returnVar.start, this.input.mo260LT(-1), e);
            return literal_returnVar;
        }
    }

    public static class parsed_integer_literal_return extends ParserRuleReturnScope {
        CommonTree tree;
        public int value;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final parsed_integer_literal_return parsed_integer_literal() throws RecognitionException {
        parsed_integer_literal_return parsed_integer_literal_returnVar = new parsed_integer_literal_return();
        parsed_integer_literal_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            pushFollow(FOLLOW_integer_literal_in_parsed_integer_literal2750);
            integer_literal_return integer_literal = integer_literal();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, integer_literal.getTree());
            parsed_integer_literal_returnVar.value = LiteralTools.parseInt(integer_literal != null ? this.input.toString(integer_literal.start, integer_literal.stop) : null);
            parsed_integer_literal_returnVar.stop = this.input.mo260LT(-1);
            parsed_integer_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(parsed_integer_literal_returnVar.tree, parsed_integer_literal_returnVar.start, parsed_integer_literal_returnVar.stop);
            return parsed_integer_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            parsed_integer_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, parsed_integer_literal_returnVar.start, this.input.mo260LT(-1), e);
            return parsed_integer_literal_returnVar;
        }
    }

    public static class integral_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final integral_literal_return integral_literal() throws RecognitionException {
        CommonTree commonTree;
        integral_literal_return integral_literal_returnVar = new integral_literal_return();
        integral_literal_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 12) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 12, FOLLOW_BYTE_LITERAL_in_integral_literal2786)));
            } else if (LA == 15) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 15, FOLLOW_CHAR_LITERAL_in_integral_literal2780)));
            } else if (LA == 189) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 189, FOLLOW_LONG_LITERAL_in_integral_literal2762)));
            } else if (LA == 194 || LA == 201) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_integer_literal_in_integral_literal2768);
                integer_literal_return integer_literal = integer_literal();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, integer_literal.getTree());
            } else {
                if (LA != 207) {
                    throw new NoViableAltException("", 23, 0, this.input);
                }
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 207, FOLLOW_SHORT_LITERAL_in_integral_literal2774)));
            }
            integral_literal_returnVar.stop = this.input.mo260LT(-1);
            integral_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(integral_literal_returnVar.tree, integral_literal_returnVar.start, integral_literal_returnVar.stop);
            return integral_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            integral_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, integral_literal_returnVar.start, this.input.mo260LT(-1), e);
            return integral_literal_returnVar;
        }
    }

    public static class fixed_32bit_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final fixed_32bit_literal_return fixed_32bit_literal() throws RecognitionException {
        CommonTree commonTree;
        fixed_32bit_literal_return fixed_32bit_literal_returnVar = new fixed_32bit_literal_return();
        fixed_32bit_literal_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 11) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 11, FOLLOW_BOOL_LITERAL_in_fixed_32bit_literal2832)));
            } else if (LA == 12) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 12, FOLLOW_BYTE_LITERAL_in_fixed_32bit_literal2814)));
            } else if (LA == 15) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 15, FOLLOW_CHAR_LITERAL_in_fixed_32bit_literal2826)));
            } else if (LA == 189) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 189, FOLLOW_LONG_LITERAL_in_fixed_32bit_literal2796)));
            } else if (LA == 194 || LA == 201) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_integer_literal_in_fixed_32bit_literal2802);
                integer_literal_return integer_literal = integer_literal();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, integer_literal.getTree());
            } else if (LA == 207) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 207, FOLLOW_SHORT_LITERAL_in_fixed_32bit_literal2808)));
            } else {
                if (LA != 39 && LA != 40) {
                    throw new NoViableAltException("", 24, 0, this.input);
                }
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_float_literal_in_fixed_32bit_literal2820);
                float_literal_return float_literal = float_literal();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, float_literal.getTree());
            }
            fixed_32bit_literal_returnVar.stop = this.input.mo260LT(-1);
            fixed_32bit_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(fixed_32bit_literal_returnVar.tree, fixed_32bit_literal_returnVar.start, fixed_32bit_literal_returnVar.stop);
            return fixed_32bit_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            fixed_32bit_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, fixed_32bit_literal_returnVar.start, this.input.mo260LT(-1), e);
            return fixed_32bit_literal_returnVar;
        }
    }

    public static class fixed_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final fixed_literal_return fixed_literal() throws RecognitionException {
        CommonTree commonTree;
        fixed_literal_return fixed_literal_returnVar = new fixed_literal_return();
        fixed_literal_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 11) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 11, FOLLOW_BOOL_LITERAL_in_fixed_literal2884)));
            } else if (LA == 12) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 12, FOLLOW_BYTE_LITERAL_in_fixed_literal2860)));
            } else if (LA == 15) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 15, FOLLOW_CHAR_LITERAL_in_fixed_literal2878)));
            } else if (LA == 189) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 189, FOLLOW_LONG_LITERAL_in_fixed_literal2848)));
            } else if (LA == 194 || LA == 201) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_integer_literal_in_fixed_literal2842);
                integer_literal_return integer_literal = integer_literal();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, integer_literal.getTree());
            } else if (LA == 207) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 207, FOLLOW_SHORT_LITERAL_in_fixed_literal2854)));
            } else if (LA == 23 || LA == 24) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_double_literal_in_fixed_literal2872);
                double_literal_return double_literal = double_literal();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, double_literal.getTree());
            } else {
                if (LA != 39 && LA != 40) {
                    throw new NoViableAltException("", 25, 0, this.input);
                }
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_float_literal_in_fixed_literal2866);
                float_literal_return float_literal = float_literal();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, float_literal.getTree());
            }
            fixed_literal_returnVar.stop = this.input.mo260LT(-1);
            fixed_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(fixed_literal_returnVar.tree, fixed_literal_returnVar.start, fixed_literal_returnVar.stop);
            return fixed_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            fixed_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, fixed_literal_returnVar.start, this.input.mo260LT(-1), e);
            return fixed_literal_returnVar;
        }
    }

    public static class array_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final array_literal_return array_literal() throws RecognitionException {
        array_literal_return array_literal_returnVar = new array_literal_return();
        array_literal_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule literal");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_array_literal2894));
            int LA = this.input.mo252LA(1);
            if (LA == 4 || LA == 6 || LA == 8 || ((LA >= 11 && LA <= 12) || ((LA >= 15 && LA <= 16) || ((LA >= 23 && LA <= 24) || LA == 34 || ((LA >= 39 && LA <= 41) || ((LA >= 44 && LA <= 46) || LA == 48 || LA == 50 || ((LA >= 53 && LA <= 58) || LA == 62 || ((LA >= 64 && LA <= 67) || ((LA >= 69 && LA <= 70) || LA == 72 || ((LA >= 76 && LA <= 77) || ((LA >= 79 && LA <= 85) || ((LA >= 92 && LA <= 94) || ((LA >= 189 && LA <= 190) || ((LA >= 192 && LA <= 197) || ((LA >= 200 && LA <= 202) || LA == 204 || ((LA >= 207 && LA <= 208) || ((LA >= 211 && LA <= 212) || (LA >= 214 && LA <= 215)))))))))))))))))) {
                pushFollow(FOLLOW_literal_in_array_literal2897);
                literal_return literal = literal();
                this.state._fsp--;
                rewriteRuleSubtreeStream.add(literal.getTree());
                while (this.input.mo252LA(1) == 21) {
                    rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_array_literal2900));
                    pushFollow(FOLLOW_literal_in_array_literal2902);
                    literal_return literal2 = literal();
                    this.state._fsp--;
                    rewriteRuleSubtreeStream.add(literal2.getTree());
                }
            } else if (LA != 18) {
                throw new NoViableAltException("", 27, 0, this.input);
            }
            rewriteRuleTokenStream3.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_array_literal2910));
            array_literal_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", array_literal_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(110, array_literal_returnVar.start, "I_ENCODED_ARRAY"), commonTree2);
            while (rewriteRuleSubtreeStream.hasNext()) {
                this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            }
            rewriteRuleSubtreeStream.reset();
            this.adaptor.addChild(commonTree, commonTree3);
            array_literal_returnVar.tree = commonTree;
            array_literal_returnVar.stop = this.input.mo260LT(-1);
            array_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(array_literal_returnVar.tree, array_literal_returnVar.start, array_literal_returnVar.stop);
            return array_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            array_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, array_literal_returnVar.start, this.input.mo260LT(-1), e);
            return array_literal_returnVar;
        }
    }

    public static class annotation_element_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final annotation_element_return annotation_element() throws RecognitionException {
        annotation_element_return annotation_element_returnVar = new annotation_element_return();
        annotation_element_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token EQUAL");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule simple_name");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule literal");
        try {
            pushFollow(FOLLOW_simple_name_in_annotation_element2934);
            simple_name_return simple_name = simple_name();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(simple_name.getTree());
            rewriteRuleTokenStream.add((Token) match(this.input, 36, FOLLOW_EQUAL_in_annotation_element2936));
            pushFollow(FOLLOW_literal_in_annotation_element2938);
            literal_return literal = literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(literal.getTree());
            annotation_element_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", annotation_element_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(101, annotation_element_returnVar.start, "I_ANNOTATION_ELEMENT"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            annotation_element_returnVar.tree = commonTree;
            annotation_element_returnVar.stop = this.input.mo260LT(-1);
            annotation_element_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(annotation_element_returnVar.tree, annotation_element_returnVar.start, annotation_element_returnVar.stop);
            return annotation_element_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            annotation_element_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, annotation_element_returnVar.start, this.input.mo260LT(-1), e);
            return annotation_element_returnVar;
        }
    }

    public static class annotation_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final annotation_return annotation() throws RecognitionException {
        annotation_return annotation_returnVar = new annotation_return();
        annotation_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token ANNOTATION_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token ANNOTATION_VISIBILITY");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token CLASS_DESCRIPTOR");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token END_ANNOTATION_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule annotation_element");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 5, FOLLOW_ANNOTATION_DIRECTIVE_in_annotation2963));
            rewriteRuleTokenStream2.add((Token) match(this.input, 6, FOLLOW_ANNOTATION_VISIBILITY_in_annotation2965));
            rewriteRuleTokenStream3.add((Token) match(this.input, 16, FOLLOW_CLASS_DESCRIPTOR_in_annotation2967));
            while (true) {
                int LA = this.input.mo252LA(1);
                if (LA == 4 || LA == 6 || LA == 11 || LA == 24 || ((LA >= 40 && LA <= 41) || ((LA >= 44 && LA <= 46) || LA == 48 || LA == 50 || ((LA >= 53 && LA <= 58) || LA == 62 || ((LA >= 64 && LA <= 67) || ((LA >= 69 && LA <= 70) || LA == 72 || ((LA >= 76 && LA <= 77) || ((LA >= 79 && LA <= 85) || ((LA >= 92 && LA <= 94) || ((LA >= 192 && LA <= 195) || ((LA >= 200 && LA <= 202) || LA == 204 || LA == 208 || (LA >= 214 && LA <= 215)))))))))))) {
                    pushFollow(FOLLOW_annotation_element_in_annotation2973);
                    annotation_element_return annotation_element = annotation_element();
                    this.state._fsp--;
                    rewriteRuleSubtreeStream.add(annotation_element.getTree());
                }
            }
            rewriteRuleTokenStream4.add((Token) match(this.input, 25, FOLLOW_END_ANNOTATION_DIRECTIVE_in_annotation2976));
            annotation_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", annotation_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(99, annotation_returnVar.start, "I_ANNOTATION"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor2 = this.adaptor;
            CommonTree commonTree5 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(183, annotation_returnVar.start, "I_SUBANNOTATION"), commonTree4);
            this.adaptor.addChild(commonTree5, rewriteRuleTokenStream3.nextNode());
            while (rewriteRuleSubtreeStream.hasNext()) {
                this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream.nextTree());
            }
            rewriteRuleSubtreeStream.reset();
            this.adaptor.addChild(commonTree3, commonTree5);
            this.adaptor.addChild(commonTree, commonTree3);
            annotation_returnVar.tree = commonTree;
            annotation_returnVar.stop = this.input.mo260LT(-1);
            annotation_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(annotation_returnVar.tree, annotation_returnVar.start, annotation_returnVar.stop);
            return annotation_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            annotation_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, annotation_returnVar.start, this.input.mo260LT(-1), e);
            return annotation_returnVar;
        }
    }

    public static class subannotation_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final subannotation_return subannotation() throws RecognitionException {
        subannotation_return subannotation_returnVar = new subannotation_return();
        subannotation_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token SUBANNOTATION_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token CLASS_DESCRIPTOR");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token END_SUBANNOTATION_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule annotation_element");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 212, FOLLOW_SUBANNOTATION_DIRECTIVE_in_subannotation3009));
            rewriteRuleTokenStream2.add((Token) match(this.input, 16, FOLLOW_CLASS_DESCRIPTOR_in_subannotation3011));
            while (true) {
                int LA = this.input.mo252LA(1);
                if (LA == 4 || LA == 6 || LA == 11 || LA == 24 || ((LA >= 40 && LA <= 41) || ((LA >= 44 && LA <= 46) || LA == 48 || LA == 50 || ((LA >= 53 && LA <= 58) || LA == 62 || ((LA >= 64 && LA <= 67) || ((LA >= 69 && LA <= 70) || LA == 72 || ((LA >= 76 && LA <= 77) || ((LA >= 79 && LA <= 85) || ((LA >= 92 && LA <= 94) || ((LA >= 192 && LA <= 195) || ((LA >= 200 && LA <= 202) || LA == 204 || LA == 208 || (LA >= 214 && LA <= 215)))))))))))) {
                    pushFollow(FOLLOW_annotation_element_in_subannotation3013);
                    annotation_element_return annotation_element = annotation_element();
                    this.state._fsp--;
                    rewriteRuleSubtreeStream.add(annotation_element.getTree());
                }
            }
            rewriteRuleTokenStream3.add((Token) match(this.input, 33, FOLLOW_END_SUBANNOTATION_DIRECTIVE_in_subannotation3016));
            subannotation_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", subannotation_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(183, subannotation_returnVar.start, "I_SUBANNOTATION"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            while (rewriteRuleSubtreeStream.hasNext()) {
                this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            }
            rewriteRuleSubtreeStream.reset();
            this.adaptor.addChild(commonTree, commonTree3);
            subannotation_returnVar.tree = commonTree;
            subannotation_returnVar.stop = this.input.mo260LT(-1);
            subannotation_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(subannotation_returnVar.tree, subannotation_returnVar.start, subannotation_returnVar.stop);
            return subannotation_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            subannotation_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, subannotation_returnVar.start, this.input.mo260LT(-1), e);
            return subannotation_returnVar;
        }
    }

    public static class enum_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final enum_literal_return enum_literal() throws RecognitionException {
        enum_literal_return enum_literal_returnVar = new enum_literal_return();
        enum_literal_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token ENUM_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule field_reference");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 34, FOLLOW_ENUM_DIRECTIVE_in_enum_literal3043));
            pushFollow(FOLLOW_field_reference_in_enum_literal3045);
            field_reference_return field_reference = field_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(field_reference.getTree());
            enum_literal_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", enum_literal_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(111, "I_ENCODED_ENUM"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            enum_literal_returnVar.tree = commonTree;
            enum_literal_returnVar.stop = this.input.mo260LT(-1);
            enum_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(enum_literal_returnVar.tree, enum_literal_returnVar.start, enum_literal_returnVar.stop);
            return enum_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            enum_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, enum_literal_returnVar.start, this.input.mo260LT(-1), e);
            return enum_literal_returnVar;
        }
    }

    public static class type_field_method_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:124:0x03dc  */
    /* JADX WARN: Removed duplicated region for block: B:151:0x05a6 A[Catch: all -> 0x05e9, RecognitionException -> 0x05eb, TryCatch #7 {RecognitionException -> 0x05eb, blocks: (B:3:0x0047, B:28:0x0087, B:29:0x008f, B:31:0x0090, B:113:0x013a, B:119:0x014e, B:120:0x0153, B:129:0x03e5, B:130:0x05cb, B:132:0x0409, B:133:0x042d, B:137:0x0465, B:141:0x0473, B:143:0x04de, B:144:0x04e7, B:146:0x0505, B:148:0x057f, B:149:0x0588, B:150:0x043c, B:151:0x05a6, B:152:0x0157, B:234:0x0202, B:240:0x0217, B:241:0x021c, B:243:0x0220, B:324:0x02c7, B:330:0x02dc, B:331:0x02e1, B:333:0x02e2, B:337:0x02f1, B:343:0x0306, B:344:0x030b, B:345:0x030c, B:427:0x03b4, B:434:0x03d0, B:435:0x03d5), top: B:2:0x0047 }] */
    /* JADX WARN: Removed duplicated region for block: B:440:0x03d8 A[FALL_THROUGH] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final type_field_method_literal_return type_field_method_literal() throws RecognitionException {
        char c;
        CommonTree commonTree;
        CommonTree commonTree2;
        int mark;
        type_field_method_literal_return type_field_method_literal_returnVar = new type_field_method_literal_return();
        type_field_method_literal_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token ARROW");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token COLON");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_prototype");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule nonvoid_type_descriptor");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule member_name");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream4 = new RewriteRuleSubtreeStream(this.adaptor, "rule reference_type_descriptor");
        try {
            int LA = this.input.mo252LA(1);
            if (LA != 4 && LA != 6 && LA != 40 && LA != 41 && LA != 69 && LA != 70 && LA != 76 && LA != 77) {
                switch (LA) {
                    case 6:
                    case 11:
                    case 24:
                    case 48:
                    case 50:
                    case 62:
                    case 72:
                    case 79:
                    case 80:
                    case 81:
                    case 82:
                    case 83:
                    case 84:
                    case 85:
                    case 190:
                    case 204:
                    case 208:
                    case 214:
                        break;
                    case 8:
                        int LA2 = this.input.mo252LA(2);
                        if (LA2 == 16 || LA2 == 202) {
                            int LA3 = this.input.mo252LA(3);
                            if (LA3 != -1 && ((LA3 < 4 || LA3 > 6) && LA3 != 11 && ((LA3 < 17 || LA3 > 19) && LA3 != 21 && ((LA3 < 24 || LA3 > 25) && LA3 != 27 && LA3 != 33 && LA3 != 37 && ((LA3 < 40 || LA3 > 42) && ((LA3 < 44 || LA3 > 46) && LA3 != 48 && LA3 != 50 && ((LA3 < 53 || LA3 > 58) && LA3 != 62 && ((LA3 < 64 || LA3 > 67) && ((LA3 < 69 || LA3 > 70) && LA3 != 72 && ((LA3 < 76 || LA3 > 77) && ((LA3 < 79 || LA3 > 85) && ((LA3 < 92 || LA3 > 94) && ((LA3 < 191 || LA3 > 195) && ((LA3 < 200 || LA3 > 202) && LA3 != 204 && ((LA3 < 208 || LA3 > 209) && (LA3 < 213 || LA3 > 215)))))))))))))))) {
                                if (LA3 != 9) {
                                    mark = this.input.mark();
                                    for (int i = 0; i < 2; i++) {
                                        try {
                                            this.input.consume();
                                        } finally {
                                        }
                                    }
                                    throw new NoViableAltException("", 32, 7, this.input);
                                }
                            }
                            c = 1;
                            if (c == 1) {
                                commonTree = null;
                                if (c == 2) {
                                    int LA4 = this.input.mo252LA(1);
                                    if (LA4 == 8 || LA4 == 16) {
                                        pushFollow(f440xef26b908);
                                        reference_type_descriptor_return reference_type_descriptor = reference_type_descriptor();
                                        RecognizerSharedState recognizerSharedState = this.state;
                                        recognizerSharedState._fsp--;
                                        rewriteRuleSubtreeStream4.add(reference_type_descriptor.getTree());
                                        rewriteRuleTokenStream.add((Token) match(this.input, 9, FOLLOW_ARROW_in_type_field_method_literal3076));
                                    }
                                    int predict = this.dfa31.predict(this.input);
                                    if (predict == 1) {
                                        pushFollow(FOLLOW_member_name_in_type_field_method_literal3088);
                                        member_name_return member_name = member_name();
                                        RecognizerSharedState recognizerSharedState2 = this.state;
                                        recognizerSharedState2._fsp--;
                                        rewriteRuleSubtreeStream3.add(member_name.getTree());
                                        rewriteRuleTokenStream2.add((Token) match(this.input, 20, FOLLOW_COLON_in_type_field_method_literal3090));
                                        pushFollow(FOLLOW_nonvoid_type_descriptor_in_type_field_method_literal3092);
                                        nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
                                        RecognizerSharedState recognizerSharedState3 = this.state;
                                        recognizerSharedState3._fsp--;
                                        rewriteRuleSubtreeStream2.add(nonvoid_type_descriptor.getTree());
                                        type_field_method_literal_returnVar.tree = null;
                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", type_field_method_literal_returnVar.getTree());
                                        commonTree2 = (CommonTree) this.adaptor.nil();
                                        CommonTree commonTree3 = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor = this.adaptor;
                                        CommonTree commonTree4 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(112, "I_ENCODED_FIELD"), commonTree3);
                                        if (rewriteRuleSubtreeStream4.hasNext()) {
                                            this.adaptor.addChild(commonTree4, rewriteRuleSubtreeStream4.nextTree());
                                        }
                                        rewriteRuleSubtreeStream4.reset();
                                        this.adaptor.addChild(commonTree4, rewriteRuleSubtreeStream3.nextTree());
                                        this.adaptor.addChild(commonTree4, rewriteRuleSubtreeStream2.nextTree());
                                        this.adaptor.addChild(commonTree2, commonTree4);
                                        type_field_method_literal_returnVar.tree = commonTree2;
                                    } else if (predict == 2) {
                                        pushFollow(FOLLOW_member_name_in_type_field_method_literal3115);
                                        member_name_return member_name2 = member_name();
                                        RecognizerSharedState recognizerSharedState4 = this.state;
                                        recognizerSharedState4._fsp--;
                                        rewriteRuleSubtreeStream3.add(member_name2.getTree());
                                        pushFollow(FOLLOW_method_prototype_in_type_field_method_literal3117);
                                        method_prototype_return method_prototype = method_prototype();
                                        RecognizerSharedState recognizerSharedState5 = this.state;
                                        recognizerSharedState5._fsp--;
                                        rewriteRuleSubtreeStream.add(method_prototype.getTree());
                                        type_field_method_literal_returnVar.tree = null;
                                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", type_field_method_literal_returnVar.getTree());
                                        commonTree2 = (CommonTree) this.adaptor.nil();
                                        CommonTree commonTree5 = (CommonTree) this.adaptor.nil();
                                        TreeAdaptor treeAdaptor2 = this.adaptor;
                                        CommonTree commonTree6 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(113, "I_ENCODED_METHOD"), commonTree5);
                                        if (rewriteRuleSubtreeStream4.hasNext()) {
                                            this.adaptor.addChild(commonTree6, rewriteRuleSubtreeStream4.nextTree());
                                        }
                                        rewriteRuleSubtreeStream4.reset();
                                        this.adaptor.addChild(commonTree6, rewriteRuleSubtreeStream3.nextTree());
                                        this.adaptor.addChild(commonTree6, rewriteRuleSubtreeStream.nextTree());
                                        this.adaptor.addChild(commonTree2, commonTree6);
                                        type_field_method_literal_returnVar.tree = commonTree2;
                                    }
                                    commonTree = commonTree2;
                                } else if (c == 3) {
                                    commonTree = (CommonTree) this.adaptor.nil();
                                    this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 202, FOLLOW_PRIMITIVE_TYPE_in_type_field_method_literal3150)));
                                } else if (c == 4) {
                                    commonTree = (CommonTree) this.adaptor.nil();
                                    this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 215, FOLLOW_VOID_TYPE_in_type_field_method_literal3156)));
                                }
                            } else {
                                commonTree = (CommonTree) this.adaptor.nil();
                                pushFollow(f439xef26b8ea);
                                reference_type_descriptor_return reference_type_descriptor2 = reference_type_descriptor();
                                RecognizerSharedState recognizerSharedState6 = this.state;
                                recognizerSharedState6._fsp--;
                                this.adaptor.addChild(commonTree, reference_type_descriptor2.getTree());
                            }
                            type_field_method_literal_returnVar.stop = this.input.mo260LT(-1);
                            type_field_method_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                            this.adaptor.setTokenBoundaries(type_field_method_literal_returnVar.tree, type_field_method_literal_returnVar.start, type_field_method_literal_returnVar.stop);
                            return type_field_method_literal_returnVar;
                        }
                        mark = this.input.mark();
                        try {
                            this.input.consume();
                            throw new NoViableAltException("", 32, 2, this.input);
                        } finally {
                        }
                    case 16:
                        int LA5 = this.input.mo252LA(2);
                        if (LA5 != -1 && ((LA5 < 4 || LA5 > 6) && LA5 != 11 && ((LA5 < 17 || LA5 > 19) && LA5 != 21 && ((LA5 < 24 || LA5 > 25) && LA5 != 27 && LA5 != 33 && LA5 != 37 && ((LA5 < 40 || LA5 > 42) && ((LA5 < 44 || LA5 > 46) && LA5 != 48 && LA5 != 50 && ((LA5 < 53 || LA5 > 58) && LA5 != 62 && ((LA5 < 64 || LA5 > 67) && ((LA5 < 69 || LA5 > 70) && LA5 != 72 && ((LA5 < 76 || LA5 > 77) && ((LA5 < 79 || LA5 > 85) && ((LA5 < 92 || LA5 > 94) && ((LA5 < 191 || LA5 > 195) && ((LA5 < 200 || LA5 > 202) && LA5 != 204 && ((LA5 < 208 || LA5 > 209) && (LA5 < 213 || LA5 > 215)))))))))))))))) {
                            if (LA5 != 9) {
                                mark = this.input.mark();
                                try {
                                    this.input.consume();
                                    throw new NoViableAltException("", 32, 1, this.input);
                                } finally {
                                }
                            }
                        }
                        c = 1;
                        if (c == 1) {
                        }
                        type_field_method_literal_returnVar.stop = this.input.mo260LT(-1);
                        type_field_method_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                        this.adaptor.setTokenBoundaries(type_field_method_literal_returnVar.tree, type_field_method_literal_returnVar.start, type_field_method_literal_returnVar.stop);
                        return type_field_method_literal_returnVar;
                    case 215:
                        int LA6 = this.input.mo252LA(2);
                        if (LA6 != 20 && LA6 != 197) {
                            if (LA6 != -1 && ((LA6 < 4 || LA6 > 6) && LA6 != 11 && ((LA6 < 17 || LA6 > 19) && LA6 != 21 && ((LA6 < 24 || LA6 > 25) && LA6 != 27 && LA6 != 33 && LA6 != 37 && ((LA6 < 40 || LA6 > 42) && ((LA6 < 44 || LA6 > 46) && LA6 != 48 && LA6 != 50 && ((LA6 < 53 || LA6 > 58) && LA6 != 62 && ((LA6 < 64 || LA6 > 67) && ((LA6 < 69 || LA6 > 70) && LA6 != 72 && ((LA6 < 76 || LA6 > 77) && ((LA6 < 79 || LA6 > 85) && ((LA6 < 92 || LA6 > 94) && ((LA6 < 191 || LA6 > 195) && ((LA6 < 200 || LA6 > 202) && LA6 != 204 && ((LA6 < 208 || LA6 > 209) && (LA6 < 213 || LA6 > 215)))))))))))))))) {
                                mark = this.input.mark();
                                try {
                                    this.input.consume();
                                    throw new NoViableAltException("", 32, 5, this.input);
                                } finally {
                                }
                            }
                            c = 4;
                            if (c == 1) {
                            }
                            type_field_method_literal_returnVar.stop = this.input.mo260LT(-1);
                            type_field_method_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                            this.adaptor.setTokenBoundaries(type_field_method_literal_returnVar.tree, type_field_method_literal_returnVar.start, type_field_method_literal_returnVar.stop);
                            return type_field_method_literal_returnVar;
                        }
                        break;
                    default:
                        switch (LA) {
                            default:
                                switch (LA) {
                                    default:
                                        switch (LA) {
                                            default:
                                                switch (LA) {
                                                    default:
                                                        switch (LA) {
                                                            default:
                                                                switch (LA) {
                                                                    case 202:
                                                                        int LA7 = this.input.mo252LA(2);
                                                                        if (LA7 != 20 && LA7 != 197) {
                                                                            if (LA7 != -1 && ((LA7 < 4 || LA7 > 6) && LA7 != 11 && ((LA7 < 17 || LA7 > 19) && LA7 != 21 && ((LA7 < 24 || LA7 > 25) && LA7 != 27 && LA7 != 33 && LA7 != 37 && ((LA7 < 40 || LA7 > 42) && ((LA7 < 44 || LA7 > 46) && LA7 != 48 && LA7 != 50 && ((LA7 < 53 || LA7 > 58) && LA7 != 62 && ((LA7 < 64 || LA7 > 67) && ((LA7 < 69 || LA7 > 70) && LA7 != 72 && ((LA7 < 76 || LA7 > 77) && ((LA7 < 79 || LA7 > 85) && ((LA7 < 92 || LA7 > 94) && ((LA7 < 191 || LA7 > 195) && ((LA7 < 200 || LA7 > 202) && LA7 != 204 && ((LA7 < 208 || LA7 > 209) && (LA7 < 213 || LA7 > 215)))))))))))))))) {
                                                                                mark = this.input.mark();
                                                                                try {
                                                                                    this.input.consume();
                                                                                    throw new NoViableAltException("", 32, 4, this.input);
                                                                                } finally {
                                                                                }
                                                                            }
                                                                            c = 3;
                                                                            if (c == 1) {
                                                                            }
                                                                            type_field_method_literal_returnVar.stop = this.input.mo260LT(-1);
                                                                            type_field_method_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                                                                            this.adaptor.setTokenBoundaries(type_field_method_literal_returnVar.tree, type_field_method_literal_returnVar.start, type_field_method_literal_returnVar.stop);
                                                                            return type_field_method_literal_returnVar;
                                                                        }
                                                                        break;
                                                                    case 200:
                                                                    case 201:
                                                                        c = 2;
                                                                        if (c == 1) {
                                                                        }
                                                                        type_field_method_literal_returnVar.stop = this.input.mo260LT(-1);
                                                                        type_field_method_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                                                                        this.adaptor.setTokenBoundaries(type_field_method_literal_returnVar.tree, type_field_method_literal_returnVar.start, type_field_method_literal_returnVar.stop);
                                                                        return type_field_method_literal_returnVar;
                                                                    default:
                                                                        throw new NoViableAltException("", 32, 0, this.input);
                                                                }
                                                            case 192:
                                                            case 193:
                                                            case 194:
                                                            case 195:
                                                                break;
                                                        }
                                                    case 92:
                                                    case 93:
                                                    case 94:
                                                        break;
                                                }
                                            case 64:
                                            case 65:
                                            case 66:
                                            case 67:
                                                break;
                                        }
                                    case 53:
                                    case 54:
                                    case 55:
                                    case 56:
                                    case 57:
                                    case 58:
                                        break;
                                }
                            case 44:
                            case 45:
                            case 46:
                                break;
                        }
                }
            }
            c = 2;
            if (c == 1) {
            }
            type_field_method_literal_returnVar.stop = this.input.mo260LT(-1);
            type_field_method_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(type_field_method_literal_returnVar.tree, type_field_method_literal_returnVar.start, type_field_method_literal_returnVar.stop);
            return type_field_method_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            type_field_method_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, type_field_method_literal_returnVar.start, this.input.mo260LT(-1), e);
            return type_field_method_literal_returnVar;
        }
    }

    public static class call_site_reference_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final call_site_reference_return call_site_reference() throws RecognitionException {
        TokenStream tokenStream;
        call_site_reference_return call_site_reference_returnVar = new call_site_reference_return();
        call_site_reference_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_PAREN");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token AT");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token STRING_LITERAL");
        RewriteRuleTokenStream rewriteRuleTokenStream5 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_PAREN");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_reference");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule simple_name");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule method_prototype");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream4 = new RewriteRuleSubtreeStream(this.adaptor, "rule literal");
        try {
            pushFollow(FOLLOW_simple_name_in_call_site_reference3166);
            simple_name_return simple_name = simple_name();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(simple_name.getTree());
            rewriteRuleTokenStream2.add((Token) match(this.input, 197, FOLLOW_OPEN_PAREN_in_call_site_reference3168));
            rewriteRuleTokenStream4.add((Token) match(this.input, 211, FOLLOW_STRING_LITERAL_in_call_site_reference3170));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_call_site_reference3172));
            pushFollow(FOLLOW_method_prototype_in_call_site_reference3174);
            method_prototype_return method_prototype = method_prototype();
            this.state._fsp--;
            rewriteRuleSubtreeStream3.add(method_prototype.getTree());
            while (true) {
                int LA = this.input.mo252LA(1);
                tokenStream = this.input;
                if (LA != 21) {
                    break;
                }
                rewriteRuleTokenStream.add((Token) match(tokenStream, 21, FOLLOW_COMMA_in_call_site_reference3177));
                pushFollow(FOLLOW_literal_in_call_site_reference3179);
                literal_return literal = literal();
                this.state._fsp--;
                rewriteRuleSubtreeStream4.add(literal.getTree());
            }
            rewriteRuleTokenStream5.add((Token) match(tokenStream, 19, FOLLOW_CLOSE_PAREN_in_call_site_reference3183));
            rewriteRuleTokenStream3.add((Token) match(this.input, 10, FOLLOW_AT_in_call_site_reference3185));
            pushFollow(FOLLOW_method_reference_in_call_site_reference3187);
            method_reference_return method_reference = method_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(method_reference.getTree());
            call_site_reference_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", call_site_reference_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(105, "I_CALL_SITE_REFERENCE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream4.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream3.nextTree());
            CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor2 = this.adaptor;
            CommonTree commonTree5 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(104, "I_CALL_SITE_EXTRA_ARGUMENTS"), commonTree4);
            while (rewriteRuleSubtreeStream4.hasNext()) {
                this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream4.nextTree());
            }
            rewriteRuleSubtreeStream4.reset();
            this.adaptor.addChild(commonTree3, commonTree5);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            call_site_reference_returnVar.tree = commonTree;
            call_site_reference_returnVar.stop = this.input.mo260LT(-1);
            call_site_reference_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(call_site_reference_returnVar.tree, call_site_reference_returnVar.start, call_site_reference_returnVar.stop);
            return call_site_reference_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            call_site_reference_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, call_site_reference_returnVar.start, this.input.mo260LT(-1), e);
            return call_site_reference_returnVar;
        }
    }

    public static class method_handle_reference_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final method_handle_reference_return method_handle_reference() throws RecognitionException {
        CommonTree commonTree;
        method_handle_reference_return method_handle_reference_returnVar = new method_handle_reference_return();
        method_handle_reference_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token AT");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token METHOD_HANDLE_TYPE_FIELD");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token METHOD_HANDLE_TYPE_METHOD");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_reference");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule field_reference");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 82) {
                rewriteRuleTokenStream2.add((Token) match(this.input, 82, f424xbdd8a04e));
                rewriteRuleTokenStream.add((Token) match(this.input, 10, FOLLOW_AT_in_method_handle_reference3265));
                pushFollow(FOLLOW_method_reference_in_method_handle_reference3267);
                method_reference_return method_reference = method_reference();
                this.state._fsp--;
                rewriteRuleSubtreeStream.add(method_reference.getTree());
                method_handle_reference_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", method_handle_reference_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, rewriteRuleTokenStream2.nextNode());
                this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream.nextTree());
                method_handle_reference_returnVar.tree = commonTree;
            } else if (LA == 192) {
                rewriteRuleTokenStream3.add((Token) match(this.input, 192, FOLLOW_METHOD_HANDLE_TYPE_FIELD_in_method_handle_reference3231));
                rewriteRuleTokenStream.add((Token) match(this.input, 10, FOLLOW_AT_in_method_handle_reference3233));
                pushFollow(FOLLOW_field_reference_in_method_handle_reference3235);
                field_reference_return field_reference = field_reference();
                this.state._fsp--;
                rewriteRuleSubtreeStream2.add(field_reference.getTree());
                method_handle_reference_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", method_handle_reference_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, rewriteRuleTokenStream3.nextNode());
                this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream2.nextTree());
                method_handle_reference_returnVar.tree = commonTree;
            } else {
                if (LA != 193) {
                    throw new NoViableAltException("", 34, 0, this.input);
                }
                rewriteRuleTokenStream4.add((Token) match(this.input, 193, FOLLOW_METHOD_HANDLE_TYPE_METHOD_in_method_handle_reference3247));
                rewriteRuleTokenStream.add((Token) match(this.input, 10, FOLLOW_AT_in_method_handle_reference3249));
                pushFollow(FOLLOW_method_reference_in_method_handle_reference3251);
                method_reference_return method_reference2 = method_reference();
                this.state._fsp--;
                rewriteRuleSubtreeStream.add(method_reference2.getTree());
                method_handle_reference_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", method_handle_reference_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, rewriteRuleTokenStream4.nextNode());
                this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream.nextTree());
                method_handle_reference_returnVar.tree = commonTree;
            }
            method_handle_reference_returnVar.stop = this.input.mo260LT(-1);
            method_handle_reference_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(method_handle_reference_returnVar.tree, method_handle_reference_returnVar.start, method_handle_reference_returnVar.stop);
            return method_handle_reference_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            method_handle_reference_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, method_handle_reference_returnVar.start, this.input.mo260LT(-1), e);
            return method_handle_reference_returnVar;
        }
    }

    public static class method_handle_literal_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final method_handle_literal_return method_handle_literal() throws RecognitionException {
        method_handle_literal_return method_handle_literal_returnVar = new method_handle_literal_return();
        method_handle_literal_returnVar.start = this.input.mo260LT(1);
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_handle_reference");
        try {
            pushFollow(FOLLOW_method_handle_reference_in_method_handle_literal3283);
            method_handle_reference_return method_handle_reference = method_handle_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(method_handle_reference.getTree());
            method_handle_literal_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", method_handle_literal_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(114, "I_ENCODED_METHOD_HANDLE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            method_handle_literal_returnVar.tree = commonTree;
            method_handle_literal_returnVar.stop = this.input.mo260LT(-1);
            method_handle_literal_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(method_handle_literal_returnVar.tree, method_handle_literal_returnVar.start, method_handle_literal_returnVar.stop);
            return method_handle_literal_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            method_handle_literal_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, method_handle_literal_returnVar.start, this.input.mo260LT(-1), e);
            return method_handle_literal_returnVar;
        }
    }

    public static class method_reference_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final method_reference_return method_reference() throws RecognitionException {
        method_reference_return method_reference_returnVar = new method_reference_return();
        method_reference_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token ARROW");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_prototype");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule member_name");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule reference_type_descriptor");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 8 || LA == 16) {
                pushFollow(FOLLOW_reference_type_descriptor_in_method_reference3304);
                reference_type_descriptor_return reference_type_descriptor = reference_type_descriptor();
                this.state._fsp--;
                rewriteRuleSubtreeStream3.add(reference_type_descriptor.getTree());
                rewriteRuleTokenStream.add((Token) match(this.input, 9, FOLLOW_ARROW_in_method_reference3306));
            }
            pushFollow(FOLLOW_member_name_in_method_reference3310);
            member_name_return member_name = member_name();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(member_name.getTree());
            pushFollow(FOLLOW_method_prototype_in_method_reference3312);
            method_prototype_return method_prototype = method_prototype();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(method_prototype.getTree());
            method_reference_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", method_reference_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            if (rewriteRuleSubtreeStream3.hasNext()) {
                this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream3.nextTree());
            }
            rewriteRuleSubtreeStream3.reset();
            this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream.nextTree());
            method_reference_returnVar.tree = commonTree;
            method_reference_returnVar.stop = this.input.mo260LT(-1);
            method_reference_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(method_reference_returnVar.tree, method_reference_returnVar.start, method_reference_returnVar.stop);
            return method_reference_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            method_reference_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, method_reference_returnVar.start, this.input.mo260LT(-1), e);
            return method_reference_returnVar;
        }
    }

    public static class field_reference_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final field_reference_return field_reference() throws RecognitionException {
        field_reference_return field_reference_returnVar = new field_reference_return();
        field_reference_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token ARROW");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token COLON");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule nonvoid_type_descriptor");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule member_name");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule reference_type_descriptor");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 8 || LA == 16) {
                pushFollow(FOLLOW_reference_type_descriptor_in_field_reference3334);
                reference_type_descriptor_return reference_type_descriptor = reference_type_descriptor();
                this.state._fsp--;
                rewriteRuleSubtreeStream3.add(reference_type_descriptor.getTree());
                rewriteRuleTokenStream.add((Token) match(this.input, 9, FOLLOW_ARROW_in_field_reference3336));
            }
            pushFollow(FOLLOW_member_name_in_field_reference3340);
            member_name_return member_name = member_name();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(member_name.getTree());
            rewriteRuleTokenStream2.add((Token) match(this.input, 20, FOLLOW_COLON_in_field_reference3342));
            pushFollow(FOLLOW_nonvoid_type_descriptor_in_field_reference3344);
            nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(nonvoid_type_descriptor.getTree());
            field_reference_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", field_reference_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            if (rewriteRuleSubtreeStream3.hasNext()) {
                this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream3.nextTree());
            }
            rewriteRuleSubtreeStream3.reset();
            this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream.nextTree());
            field_reference_returnVar.tree = commonTree;
            field_reference_returnVar.stop = this.input.mo260LT(-1);
            field_reference_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(field_reference_returnVar.tree, field_reference_returnVar.start, field_reference_returnVar.stop);
            return field_reference_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            field_reference_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, field_reference_returnVar.start, this.input.mo260LT(-1), e);
            return field_reference_returnVar;
        }
    }

    public static class label_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final label_return label() throws RecognitionException {
        label_return label_returnVar = new label_return();
        label_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COLON");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule simple_name");
        try {
            Token token = (Token) match(this.input, 20, FOLLOW_COLON_in_label3365);
            rewriteRuleTokenStream.add(token);
            pushFollow(FOLLOW_simple_name_in_label3367);
            simple_name_return simple_name = simple_name();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(simple_name.getTree());
            label_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", label_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(122, token, "I_LABEL"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            label_returnVar.tree = commonTree;
            label_returnVar.stop = this.input.mo260LT(-1);
            label_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(label_returnVar.tree, label_returnVar.start, label_returnVar.stop);
            return label_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            label_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, label_returnVar.start, this.input.mo260LT(-1), e);
            return label_returnVar;
        }
    }

    public static class label_ref_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final label_ref_return label_ref() throws RecognitionException {
        label_ref_return label_ref_returnVar = new label_ref_return();
        label_ref_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COLON");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule simple_name");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 20, FOLLOW_COLON_in_label_ref3386));
            pushFollow(FOLLOW_simple_name_in_label_ref3388);
            simple_name_return simple_name = simple_name();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(simple_name.getTree());
            label_ref_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", label_ref_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            this.adaptor.addChild(commonTree, rewriteRuleSubtreeStream.nextTree());
            label_ref_returnVar.tree = commonTree;
            label_ref_returnVar.stop = this.input.mo260LT(-1);
            label_ref_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(label_ref_returnVar.tree, label_ref_returnVar.start, label_ref_returnVar.stop);
            return label_ref_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            label_ref_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, label_ref_returnVar.start, this.input.mo260LT(-1), e);
            return label_ref_returnVar;
        }
    }

    public static class register_list_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final register_list_return register_list() throws RecognitionException {
        CommonTree commonTree;
        register_list_return register_list_returnVar = new register_list_return();
        register_list_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 204) {
                rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_register_list3402));
                while (this.input.mo252LA(1) == 21) {
                    rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_register_list3405));
                    rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_register_list3407));
                }
                register_list_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", register_list_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(138, register_list_returnVar.start, "I_REGISTER_LIST"), commonTree2);
                while (rewriteRuleTokenStream2.hasNext()) {
                    this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
                }
                rewriteRuleTokenStream2.reset();
                this.adaptor.addChild(commonTree, commonTree3);
                register_list_returnVar.tree = commonTree;
            } else {
                if (LA != 18) {
                    throw new NoViableAltException("", 38, 0, this.input);
                }
                register_list_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", register_list_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor2 = this.adaptor;
                this.adaptor.addChild(commonTree, (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(138, register_list_returnVar.start, "I_REGISTER_LIST"), commonTree4));
                register_list_returnVar.tree = commonTree;
            }
            register_list_returnVar.stop = this.input.mo260LT(-1);
            register_list_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(register_list_returnVar.tree, register_list_returnVar.start, register_list_returnVar.stop);
            return register_list_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            register_list_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, register_list_returnVar.start, this.input.mo260LT(-1), e);
            return register_list_returnVar;
        }
    }

    public static class register_range_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final register_range_return register_range() throws RecognitionException {
        Token token;
        Token token2;
        register_range_return register_range_returnVar = new register_range_return();
        register_range_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token DOTDOT");
        try {
            if (this.input.mo252LA(1) == 204) {
                token2 = (Token) match(this.input, 204, FOLLOW_REGISTER_in_register_range3442);
                rewriteRuleTokenStream.add(token2);
                if (this.input.mo252LA(1) == 22) {
                    rewriteRuleTokenStream2.add((Token) match(this.input, 22, FOLLOW_DOTDOT_in_register_range3445));
                    token = (Token) match(this.input, 204, FOLLOW_REGISTER_in_register_range3449);
                    rewriteRuleTokenStream.add(token);
                } else {
                    token = null;
                }
            } else {
                token = null;
                token2 = null;
            }
            register_range_returnVar.tree = null;
            RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token startreg", token2);
            RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token endreg", token);
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", register_range_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(139, register_range_returnVar.start, "I_REGISTER_RANGE"), commonTree2);
            if (rewriteRuleTokenStream3.hasNext()) {
                this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            }
            rewriteRuleTokenStream3.reset();
            if (rewriteRuleTokenStream4.hasNext()) {
                this.adaptor.addChild(commonTree3, rewriteRuleTokenStream4.nextNode());
            }
            rewriteRuleTokenStream4.reset();
            this.adaptor.addChild(commonTree, commonTree3);
            register_range_returnVar.tree = commonTree;
            register_range_returnVar.stop = this.input.mo260LT(-1);
            register_range_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(register_range_returnVar.tree, register_range_returnVar.start, register_range_returnVar.stop);
            return register_range_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            register_range_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, register_range_returnVar.start, this.input.mo260LT(-1), e);
            return register_range_returnVar;
        }
    }

    public static class verification_error_reference_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final verification_error_reference_return verification_error_reference() throws RecognitionException {
        CommonTree commonTree;
        CommonTree commonTree2;
        verification_error_reference_return verification_error_reference_returnVar = new verification_error_reference_return();
        verification_error_reference_returnVar.start = this.input.mo260LT(1);
        try {
            int predict = this.dfa41.predict(this.input);
            if (predict != 1) {
                if (predict == 2) {
                    commonTree2 = (CommonTree) this.adaptor.nil();
                    pushFollow(FOLLOW_field_reference_in_verification_error_reference3482);
                    field_reference_return field_reference = field_reference();
                    this.state._fsp--;
                    this.adaptor.addChild(commonTree2, field_reference.getTree());
                } else if (predict != 3) {
                    commonTree = null;
                } else {
                    commonTree2 = (CommonTree) this.adaptor.nil();
                    pushFollow(FOLLOW_method_reference_in_verification_error_reference3486);
                    method_reference_return method_reference = method_reference();
                    this.state._fsp--;
                    this.adaptor.addChild(commonTree2, method_reference.getTree());
                }
                commonTree = commonTree2;
            } else {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 16, FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference3478)));
            }
            verification_error_reference_returnVar.stop = this.input.mo260LT(-1);
            verification_error_reference_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(verification_error_reference_returnVar.tree, verification_error_reference_returnVar.start, verification_error_reference_returnVar.stop);
            return verification_error_reference_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            verification_error_reference_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, verification_error_reference_returnVar.start, this.input.mo260LT(-1), e);
            return verification_error_reference_returnVar;
        }
    }

    public static class catch_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final catch_directive_return catch_directive() throws RecognitionException {
        catch_directive_return catch_directive_returnVar = new catch_directive_return();
        catch_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token DOTDOT");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token CATCH_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule nonvoid_type_descriptor");
        try {
            rewriteRuleTokenStream4.add((Token) match(this.input, 14, FOLLOW_CATCH_DIRECTIVE_in_catch_directive3496));
            pushFollow(FOLLOW_nonvoid_type_descriptor_in_catch_directive3498);
            nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(nonvoid_type_descriptor.getTree());
            rewriteRuleTokenStream.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_catch_directive3500));
            pushFollow(FOLLOW_label_ref_in_catch_directive3504);
            label_ref_return label_ref = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref.getTree());
            rewriteRuleTokenStream3.add((Token) match(this.input, 22, FOLLOW_DOTDOT_in_catch_directive3506));
            pushFollow(FOLLOW_label_ref_in_catch_directive3510);
            label_ref_return label_ref2 = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref2.getTree());
            rewriteRuleTokenStream2.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_catch_directive3512));
            pushFollow(FOLLOW_label_ref_in_catch_directive3516);
            label_ref_return label_ref3 = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref3.getTree());
            catch_directive_returnVar.tree = null;
            RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule using", label_ref3 != null ? label_ref3.getTree() : null);
            RewriteRuleSubtreeStream rewriteRuleSubtreeStream4 = new RewriteRuleSubtreeStream(this.adaptor, "rule from", label_ref != null ? label_ref.getTree() : null);
            RewriteRuleSubtreeStream rewriteRuleSubtreeStream5 = new RewriteRuleSubtreeStream(this.adaptor, "rule to", label_ref2 != null ? label_ref2.getTree() : null);
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", catch_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(106, catch_directive_returnVar.start, "I_CATCH"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream4.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream5.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream3.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            catch_directive_returnVar.tree = commonTree;
            catch_directive_returnVar.stop = this.input.mo260LT(-1);
            catch_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(catch_directive_returnVar.tree, catch_directive_returnVar.start, catch_directive_returnVar.stop);
            return catch_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            catch_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, catch_directive_returnVar.start, this.input.mo260LT(-1), e);
            return catch_directive_returnVar;
        }
    }

    public static class catchall_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final catchall_directive_return catchall_directive() throws RecognitionException {
        catchall_directive_return catchall_directive_returnVar = new catchall_directive_return();
        catchall_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token DOTDOT");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token CATCHALL_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        try {
            rewriteRuleTokenStream4.add((Token) match(this.input, 13, FOLLOW_CATCHALL_DIRECTIVE_in_catchall_directive3548));
            rewriteRuleTokenStream.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_catchall_directive3550));
            pushFollow(FOLLOW_label_ref_in_catchall_directive3554);
            label_ref_return label_ref = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref.getTree());
            rewriteRuleTokenStream3.add((Token) match(this.input, 22, FOLLOW_DOTDOT_in_catchall_directive3556));
            pushFollow(FOLLOW_label_ref_in_catchall_directive3560);
            label_ref_return label_ref2 = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref2.getTree());
            rewriteRuleTokenStream2.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_catchall_directive3562));
            pushFollow(FOLLOW_label_ref_in_catchall_directive3566);
            label_ref_return label_ref3 = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref3.getTree());
            catchall_directive_returnVar.tree = null;
            RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule using", label_ref3 != null ? label_ref3.getTree() : null);
            RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule from", label_ref != null ? label_ref.getTree() : null);
            RewriteRuleSubtreeStream rewriteRuleSubtreeStream4 = new RewriteRuleSubtreeStream(this.adaptor, "rule to", label_ref2 != null ? label_ref2.getTree() : null);
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", catchall_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(107, catchall_directive_returnVar.start, "I_CATCHALL"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream3.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream4.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            catchall_directive_returnVar.tree = commonTree;
            catchall_directive_returnVar.stop = this.input.mo260LT(-1);
            catchall_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(catchall_directive_returnVar.tree, catchall_directive_returnVar.start, catchall_directive_returnVar.stop);
            return catchall_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            catchall_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, catchall_directive_returnVar.start, this.input.mo260LT(-1), e);
            return catchall_directive_returnVar;
        }
    }

    public static class parameter_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final parameter_directive_return parameter_directive() throws RecognitionException {
        CommonTree commonTree;
        parameter_directive_return parameter_directive_returnVar = new parameter_directive_return();
        parameter_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token PARAMETER_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token STRING_LITERAL");
        RewriteRuleTokenStream rewriteRuleTokenStream5 = new RewriteRuleTokenStream(this.adaptor, "token END_PARAMETER_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule annotation");
        ArrayList arrayList = new ArrayList();
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 199, FOLLOW_PARAMETER_DIRECTIVE_in_parameter_directive3605));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_parameter_directive3607));
            if (this.input.mo252LA(1) == 21) {
                rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_parameter_directive3610));
                rewriteRuleTokenStream4.add((Token) match(this.input, 211, FOLLOW_STRING_LITERAL_in_parameter_directive3612));
            }
            while (true) {
                int predict = this.dfa43.predict(this.input);
                TokenStream tokenStream = this.input;
                CommonTree commonTree2 = null;
                if (predict == 1) {
                    if (tokenStream.mo252LA(1) != 5) {
                        throw new FailedPredicateException(this.input, "parameter_directive", "input.LA(1) == ANNOTATION_DIRECTIVE");
                    }
                    pushFollow(FOLLOW_annotation_in_parameter_directive3623);
                    annotation_return annotation = annotation();
                    this.state._fsp--;
                    rewriteRuleSubtreeStream.add(annotation.getTree());
                    if (annotation != null) {
                        commonTree2 = (CommonTree) annotation.getTree();
                    }
                    arrayList.add(commonTree2);
                } else {
                    int LA = tokenStream.mo252LA(1);
                    if (LA == 31) {
                        rewriteRuleTokenStream5.add((Token) match(this.input, 31, FOLLOW_END_PARAMETER_DIRECTIVE_in_parameter_directive3636));
                        parameter_directive_returnVar.tree = null;
                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", parameter_directive_returnVar.getTree());
                        commonTree = (CommonTree) this.adaptor.nil();
                        CommonTree commonTree3 = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor = this.adaptor;
                        CommonTree commonTree4 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(133, parameter_directive_returnVar.start, "I_PARAMETER"), commonTree3);
                        this.adaptor.addChild(commonTree4, rewriteRuleTokenStream2.nextNode());
                        if (rewriteRuleTokenStream4.hasNext()) {
                            this.adaptor.addChild(commonTree4, rewriteRuleTokenStream4.nextNode());
                        }
                        rewriteRuleTokenStream4.reset();
                        CommonTree commonTree5 = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor2 = this.adaptor;
                        CommonTree commonTree6 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(100, "I_ANNOTATIONS"), commonTree5);
                        while (rewriteRuleSubtreeStream.hasNext()) {
                            this.adaptor.addChild(commonTree6, rewriteRuleSubtreeStream.nextTree());
                        }
                        rewriteRuleSubtreeStream.reset();
                        this.adaptor.addChild(commonTree4, commonTree6);
                        this.adaptor.addChild(commonTree, commonTree4);
                        parameter_directive_returnVar.tree = commonTree;
                    } else {
                        if (LA != 5 && LA != 7 && ((LA < 13 || LA > 14) && LA != 20 && ((LA < 28 || LA > 29) && LA != 35 && ((LA < 44 || LA > 94) && ((LA < 186 || LA > 188) && ((LA < 198 || LA > 199) && LA != 203 && ((LA < 205 || LA > 206) && (LA < 209 || LA > 210)))))))) {
                            throw new NoViableAltException("", 44, 0, this.input);
                        }
                        this.statements_and_directives_stack.peek().methodAnnotations.addAll(arrayList);
                        parameter_directive_returnVar.tree = null;
                        new RewriteRuleSubtreeStream(this.adaptor, "rule retval", parameter_directive_returnVar.getTree());
                        commonTree = (CommonTree) this.adaptor.nil();
                        CommonTree commonTree7 = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor3 = this.adaptor;
                        CommonTree commonTree8 = (CommonTree) treeAdaptor3.becomeRoot((CommonTree) treeAdaptor3.create(133, parameter_directive_returnVar.start, "I_PARAMETER"), commonTree7);
                        this.adaptor.addChild(commonTree8, rewriteRuleTokenStream2.nextNode());
                        if (rewriteRuleTokenStream4.hasNext()) {
                            this.adaptor.addChild(commonTree8, rewriteRuleTokenStream4.nextNode());
                        }
                        rewriteRuleTokenStream4.reset();
                        CommonTree commonTree9 = (CommonTree) this.adaptor.nil();
                        TreeAdaptor treeAdaptor4 = this.adaptor;
                        this.adaptor.addChild(commonTree8, (CommonTree) treeAdaptor4.becomeRoot((CommonTree) treeAdaptor4.create(100, "I_ANNOTATIONS"), commonTree9));
                        this.adaptor.addChild(commonTree, commonTree8);
                        parameter_directive_returnVar.tree = commonTree;
                    }
                    parameter_directive_returnVar.stop = this.input.mo260LT(-1);
                    parameter_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                    this.adaptor.setTokenBoundaries(parameter_directive_returnVar.tree, parameter_directive_returnVar.start, parameter_directive_returnVar.stop);
                    return parameter_directive_returnVar;
                }
            }
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            parameter_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, parameter_directive_returnVar.start, this.input.mo260LT(-1), e);
            return parameter_directive_returnVar;
        }
    }

    public static class debug_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final debug_directive_return debug_directive() throws RecognitionException {
        CommonTree commonTree;
        debug_directive_return debug_directive_returnVar = new debug_directive_return();
        debug_directive_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 28) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_end_local_directive_in_debug_directive3721);
                end_local_directive_return end_local_directive = end_local_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, end_local_directive.getTree());
            } else if (LA == 35) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_epilogue_directive_in_debug_directive3739);
                epilogue_directive_return epilogue_directive = epilogue_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, epilogue_directive.getTree());
            } else if (LA == 186) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_line_directive_in_debug_directive3709);
                line_directive_return line_directive = line_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, line_directive.getTree());
            } else if (LA == 188) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_local_directive_in_debug_directive3715);
                local_directive_return local_directive = local_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, local_directive.getTree());
            } else if (LA == 203) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_prologue_directive_in_debug_directive3733);
                prologue_directive_return prologue_directive = prologue_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, prologue_directive.getTree());
            } else if (LA == 206) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_restart_local_directive_in_debug_directive3727);
                restart_local_directive_return restart_local_directive = restart_local_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, restart_local_directive.getTree());
            } else {
                if (LA != 209) {
                    throw new NoViableAltException("", 45, 0, this.input);
                }
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_source_directive_in_debug_directive3745);
                source_directive_return source_directive = source_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, source_directive.getTree());
            }
            debug_directive_returnVar.stop = this.input.mo260LT(-1);
            debug_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(debug_directive_returnVar.tree, debug_directive_returnVar.start, debug_directive_returnVar.stop);
            return debug_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            debug_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, debug_directive_returnVar.start, this.input.mo260LT(-1), e);
            return debug_directive_returnVar;
        }
    }

    public static class line_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final line_directive_return line_directive() throws RecognitionException {
        line_directive_return line_directive_returnVar = new line_directive_return();
        line_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token LINE_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule integral_literal");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 186, FOLLOW_LINE_DIRECTIVE_in_line_directive3755));
            pushFollow(FOLLOW_integral_literal_in_line_directive3757);
            integral_literal_return integral_literal = integral_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(integral_literal.getTree());
            line_directive_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", line_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(123, line_directive_returnVar.start, "I_LINE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            line_directive_returnVar.tree = commonTree;
            line_directive_returnVar.stop = this.input.mo260LT(-1);
            line_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(line_directive_returnVar.tree, line_directive_returnVar.start, line_directive_returnVar.stop);
            return line_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            line_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, line_directive_returnVar.start, this.input.mo260LT(-1), e);
            return line_directive_returnVar;
        }
    }

    public static class local_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final local_directive_return local_directive() throws RecognitionException {
        Token token;
        CommonTree commonTree;
        Token token2;
        local_directive_return local_directive_returnVar = new local_directive_return();
        local_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token LOCAL_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token VOID_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream5 = new RewriteRuleTokenStream(this.adaptor, "token STRING_LITERAL");
        RewriteRuleTokenStream rewriteRuleTokenStream6 = new RewriteRuleTokenStream(this.adaptor, "token COLON");
        RewriteRuleTokenStream rewriteRuleTokenStream7 = new RewriteRuleTokenStream(this.adaptor, "token NULL_LITERAL");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule nonvoid_type_descriptor");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 188, FOLLOW_LOCAL_DIRECTIVE_in_local_directive3780));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_local_directive3782));
            if (this.input.mo252LA(1) == 21) {
                rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_local_directive3785));
                int LA = this.input.mo252LA(1);
                if (LA == 195) {
                    rewriteRuleTokenStream7.add((Token) match(this.input, 195, FOLLOW_NULL_LITERAL_in_local_directive3788));
                    token2 = null;
                } else {
                    if (LA != 211) {
                        throw new NoViableAltException("", 46, 0, this.input);
                    }
                    token2 = (Token) match(this.input, 211, FOLLOW_STRING_LITERAL_in_local_directive3794);
                    rewriteRuleTokenStream5.add(token2);
                }
                rewriteRuleTokenStream6.add((Token) match(this.input, 20, FOLLOW_COLON_in_local_directive3797));
                int LA2 = this.input.mo252LA(1);
                if (LA2 == 215) {
                    rewriteRuleTokenStream4.add((Token) match(this.input, 215, FOLLOW_VOID_TYPE_in_local_directive3800));
                } else {
                    if (LA2 != 8 && LA2 != 16 && LA2 != 202) {
                        throw new NoViableAltException("", 47, 0, this.input);
                    }
                    pushFollow(FOLLOW_nonvoid_type_descriptor_in_local_directive3804);
                    nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
                    this.state._fsp--;
                    rewriteRuleSubtreeStream.add(nonvoid_type_descriptor.getTree());
                }
                if (this.input.mo252LA(1) == 21) {
                    rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_local_directive3838));
                    token = (Token) match(this.input, 211, FOLLOW_STRING_LITERAL_in_local_directive3842);
                    rewriteRuleTokenStream5.add(token);
                } else {
                    token = null;
                }
                commonTree = null;
            } else {
                token = null;
                commonTree = null;
                token2 = null;
            }
            local_directive_returnVar.tree = commonTree;
            RewriteRuleTokenStream rewriteRuleTokenStream8 = new RewriteRuleTokenStream(this.adaptor, "token signature", token);
            RewriteRuleTokenStream rewriteRuleTokenStream9 = new RewriteRuleTokenStream(this.adaptor, "token name", token2);
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", local_directive_returnVar.getTree());
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            CommonTree commonTree3 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree4 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(124, local_directive_returnVar.start, "I_LOCAL"), commonTree3);
            this.adaptor.addChild(commonTree4, rewriteRuleTokenStream2.nextNode());
            if (rewriteRuleTokenStream7.hasNext()) {
                this.adaptor.addChild(commonTree4, rewriteRuleTokenStream7.nextNode());
            }
            rewriteRuleTokenStream7.reset();
            if (rewriteRuleTokenStream9.hasNext()) {
                this.adaptor.addChild(commonTree4, rewriteRuleTokenStream9.nextNode());
            }
            rewriteRuleTokenStream9.reset();
            if (rewriteRuleSubtreeStream.hasNext()) {
                this.adaptor.addChild(commonTree4, rewriteRuleSubtreeStream.nextTree());
            }
            rewriteRuleSubtreeStream.reset();
            if (rewriteRuleTokenStream8.hasNext()) {
                this.adaptor.addChild(commonTree4, rewriteRuleTokenStream8.nextNode());
            }
            rewriteRuleTokenStream8.reset();
            this.adaptor.addChild(commonTree2, commonTree4);
            local_directive_returnVar.tree = commonTree2;
            local_directive_returnVar.stop = this.input.mo260LT(-1);
            local_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree2);
            this.adaptor.setTokenBoundaries(local_directive_returnVar.tree, local_directive_returnVar.start, local_directive_returnVar.stop);
            return local_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            local_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, local_directive_returnVar.start, this.input.mo260LT(-1), e);
            return local_directive_returnVar;
        }
    }

    public static class end_local_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final end_local_directive_return end_local_directive() throws RecognitionException {
        end_local_directive_return end_local_directive_returnVar = new end_local_directive_return();
        end_local_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        try {
            new RewriteRuleTokenStream(this.adaptor, "token END_LOCAL_DIRECTIVE").add((Token) match(this.input, 28, FOLLOW_END_LOCAL_DIRECTIVE_in_end_local_directive3884));
            rewriteRuleTokenStream.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_end_local_directive3886));
            end_local_directive_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", end_local_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(115, end_local_directive_returnVar.start, "I_END_LOCAL"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            end_local_directive_returnVar.tree = commonTree;
            end_local_directive_returnVar.stop = this.input.mo260LT(-1);
            end_local_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(end_local_directive_returnVar.tree, end_local_directive_returnVar.start, end_local_directive_returnVar.stop);
            return end_local_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            end_local_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, end_local_directive_returnVar.start, this.input.mo260LT(-1), e);
            return end_local_directive_returnVar;
        }
    }

    public static class restart_local_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final restart_local_directive_return restart_local_directive() throws RecognitionException {
        restart_local_directive_return restart_local_directive_returnVar = new restart_local_directive_return();
        restart_local_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        try {
            new RewriteRuleTokenStream(this.adaptor, "token RESTART_LOCAL_DIRECTIVE").add((Token) match(this.input, 206, FOLLOW_RESTART_LOCAL_DIRECTIVE_in_restart_local_directive3909));
            rewriteRuleTokenStream.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_restart_local_directive3911));
            restart_local_directive_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", restart_local_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(140, restart_local_directive_returnVar.start, "I_RESTART_LOCAL"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            restart_local_directive_returnVar.tree = commonTree;
            restart_local_directive_returnVar.stop = this.input.mo260LT(-1);
            restart_local_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(restart_local_directive_returnVar.tree, restart_local_directive_returnVar.start, restart_local_directive_returnVar.stop);
            return restart_local_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            restart_local_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, restart_local_directive_returnVar.start, this.input.mo260LT(-1), e);
            return restart_local_directive_returnVar;
        }
    }

    public static class prologue_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final prologue_directive_return prologue_directive() throws RecognitionException {
        prologue_directive_return prologue_directive_returnVar = new prologue_directive_return();
        prologue_directive_returnVar.start = this.input.mo260LT(1);
        try {
            new RewriteRuleTokenStream(this.adaptor, "token PROLOGUE_DIRECTIVE").add((Token) match(this.input, 203, FOLLOW_PROLOGUE_DIRECTIVE_in_prologue_directive3934));
            prologue_directive_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", prologue_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            this.adaptor.addChild(commonTree, (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(136, prologue_directive_returnVar.start, "I_PROLOGUE"), commonTree2));
            prologue_directive_returnVar.tree = commonTree;
            prologue_directive_returnVar.stop = this.input.mo260LT(-1);
            prologue_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(prologue_directive_returnVar.tree, prologue_directive_returnVar.start, prologue_directive_returnVar.stop);
            return prologue_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            prologue_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, prologue_directive_returnVar.start, this.input.mo260LT(-1), e);
            return prologue_directive_returnVar;
        }
    }

    public static class epilogue_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final epilogue_directive_return epilogue_directive() throws RecognitionException {
        epilogue_directive_return epilogue_directive_returnVar = new epilogue_directive_return();
        epilogue_directive_returnVar.start = this.input.mo260LT(1);
        try {
            new RewriteRuleTokenStream(this.adaptor, "token EPILOGUE_DIRECTIVE").add((Token) match(this.input, 35, FOLLOW_EPILOGUE_DIRECTIVE_in_epilogue_directive3955));
            epilogue_directive_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", epilogue_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            this.adaptor.addChild(commonTree, (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(116, epilogue_directive_returnVar.start, "I_EPILOGUE"), commonTree2));
            epilogue_directive_returnVar.tree = commonTree;
            epilogue_directive_returnVar.stop = this.input.mo260LT(-1);
            epilogue_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(epilogue_directive_returnVar.tree, epilogue_directive_returnVar.start, epilogue_directive_returnVar.stop);
            return epilogue_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            epilogue_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, epilogue_directive_returnVar.start, this.input.mo260LT(-1), e);
            return epilogue_directive_returnVar;
        }
    }

    public static class source_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final source_directive_return source_directive() throws RecognitionException {
        source_directive_return source_directive_returnVar = new source_directive_return();
        source_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token SOURCE_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token STRING_LITERAL");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 209, FOLLOW_SOURCE_DIRECTIVE_in_source_directive3976));
            if (this.input.mo252LA(1) == 211) {
                rewriteRuleTokenStream2.add((Token) match(this.input, 211, FOLLOW_STRING_LITERAL_in_source_directive3978));
            }
            source_directive_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", source_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(141, source_directive_returnVar.start, "I_SOURCE"), commonTree2);
            if (rewriteRuleTokenStream2.hasNext()) {
                this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            }
            rewriteRuleTokenStream2.reset();
            this.adaptor.addChild(commonTree, commonTree3);
            source_directive_returnVar.tree = commonTree;
            source_directive_returnVar.stop = this.input.mo260LT(-1);
            source_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(source_directive_returnVar.tree, source_directive_returnVar.start, source_directive_returnVar.stop);
            return source_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            source_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, source_directive_returnVar.start, this.input.mo260LT(-1), e);
            return source_directive_returnVar;
        }
    }

    public static class instruction_format12x_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final instruction_format12x_return instruction_format12x() throws RecognitionException {
        CommonTree commonTree;
        instruction_format12x_return instruction_format12x_returnVar = new instruction_format12x_return();
        instruction_format12x_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT12x_OR_ID");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 49) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 49, FOLLOW_INSTRUCTION_FORMAT12x_in_instruction_format12x4003)));
            } else {
                if (LA != 50) {
                    throw new NoViableAltException("", 51, 0, this.input);
                }
                Token token = (Token) match(this.input, 50, FOLLOW_INSTRUCTION_FORMAT12x_OR_ID_in_instruction_format12x4009);
                rewriteRuleTokenStream.add(token);
                instruction_format12x_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", instruction_format12x_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(49, token));
                instruction_format12x_returnVar.tree = commonTree;
            }
            instruction_format12x_returnVar.stop = this.input.mo260LT(-1);
            instruction_format12x_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(instruction_format12x_returnVar.tree, instruction_format12x_returnVar.start, instruction_format12x_returnVar.stop);
            return instruction_format12x_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            instruction_format12x_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, instruction_format12x_returnVar.start, this.input.mo260LT(-1), e);
            return instruction_format12x_returnVar;
        }
    }

    public static class instruction_format22s_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final instruction_format22s_return instruction_format22s() throws RecognitionException {
        CommonTree commonTree;
        instruction_format22s_return instruction_format22s_returnVar = new instruction_format22s_return();
        instruction_format22s_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22s_OR_ID");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 68) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 68, FOLLOW_INSTRUCTION_FORMAT22s_in_instruction_format22s4024)));
            } else {
                if (LA != 69) {
                    throw new NoViableAltException("", 52, 0, this.input);
                }
                Token token = (Token) match(this.input, 69, FOLLOW_INSTRUCTION_FORMAT22s_OR_ID_in_instruction_format22s4030);
                rewriteRuleTokenStream.add(token);
                instruction_format22s_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", instruction_format22s_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(68, token));
                instruction_format22s_returnVar.tree = commonTree;
            }
            instruction_format22s_returnVar.stop = this.input.mo260LT(-1);
            instruction_format22s_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(instruction_format22s_returnVar.tree, instruction_format22s_returnVar.start, instruction_format22s_returnVar.stop);
            return instruction_format22s_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            instruction_format22s_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, instruction_format22s_returnVar.start, this.input.mo260LT(-1), e);
            return instruction_format22s_returnVar;
        }
    }

    public static class instruction_format31i_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final instruction_format31i_return instruction_format31i() throws RecognitionException {
        CommonTree commonTree;
        instruction_format31i_return instruction_format31i_returnVar = new instruction_format31i_return();
        instruction_format31i_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT31i_OR_ID");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 75) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 75, FOLLOW_INSTRUCTION_FORMAT31i_in_instruction_format31i4045)));
            } else {
                if (LA != 76) {
                    throw new NoViableAltException("", 53, 0, this.input);
                }
                Token token = (Token) match(this.input, 76, FOLLOW_INSTRUCTION_FORMAT31i_OR_ID_in_instruction_format31i4051);
                rewriteRuleTokenStream.add(token);
                instruction_format31i_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", instruction_format31i_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(75, token));
                instruction_format31i_returnVar.tree = commonTree;
            }
            instruction_format31i_returnVar.stop = this.input.mo260LT(-1);
            instruction_format31i_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(instruction_format31i_returnVar.tree, instruction_format31i_returnVar.start, instruction_format31i_returnVar.stop);
            return instruction_format31i_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            instruction_format31i_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, instruction_format31i_returnVar.start, this.input.mo260LT(-1), e);
            return instruction_format31i_returnVar;
        }
    }

    public static class instruction_format35c_method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final instruction_format35c_method_return instruction_format35c_method() throws RecognitionException {
        CommonTree commonTree;
        instruction_format35c_method_return instruction_format35c_method_returnVar = new instruction_format35c_method_return();
        instruction_format35c_method_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE");
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 80) {
                commonTree = (CommonTree) this.adaptor.nil();
                this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 80, f426x1c3a5c15)));
            } else {
                if (LA != 82) {
                    throw new NoViableAltException("", 54, 0, this.input);
                }
                Token token = (Token) match(this.input, 82, f423x303f2be0);
                rewriteRuleTokenStream.add(token);
                instruction_format35c_method_returnVar.tree = null;
                new RewriteRuleSubtreeStream(this.adaptor, "rule retval", instruction_format35c_method_returnVar.getTree());
                commonTree = (CommonTree) this.adaptor.nil();
                TreeAdaptor treeAdaptor = this.adaptor;
                treeAdaptor.addChild(commonTree, (CommonTree) treeAdaptor.create(80, token));
                instruction_format35c_method_returnVar.tree = commonTree;
            }
            instruction_format35c_method_returnVar.stop = this.input.mo260LT(-1);
            instruction_format35c_method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(instruction_format35c_method_returnVar.tree, instruction_format35c_method_returnVar.start, instruction_format35c_method_returnVar.stop);
            return instruction_format35c_method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            instruction_format35c_method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, instruction_format35c_method_returnVar.start, this.input.mo260LT(-1), e);
            return instruction_format35c_method_returnVar;
        }
    }

    public static class instruction_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final instruction_return instruction() throws RecognitionException {
        CommonTree commonTree;
        instruction_return instruction_returnVar = new instruction_return();
        instruction_returnVar.start = this.input.mo260LT(1);
        try {
            int LA = this.input.mo252LA(1);
            if (LA == 7) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_insn_array_data_directive_in_instruction4371);
                insn_array_data_directive_return insn_array_data_directive = insn_array_data_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, insn_array_data_directive.getTree());
            } else if (LA == 198) {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_insn_packed_switch_directive_in_instruction4377);
                insn_packed_switch_directive_return insn_packed_switch_directive = insn_packed_switch_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, insn_packed_switch_directive.getTree());
            } else if (LA != 210) {
                switch (LA) {
                    case 44:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format10t_in_instruction4089);
                        insn_format10t_return insn_format10t = insn_format10t();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format10t.getTree());
                        break;
                    case 45:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format10x_in_instruction4095);
                        insn_format10x_return insn_format10x = insn_format10x();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format10x.getTree());
                        break;
                    case 46:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format10x_odex_in_instruction4101);
                        insn_format10x_odex_return insn_format10x_odex = insn_format10x_odex();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format10x_odex.getTree());
                        break;
                    case 47:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format11n_in_instruction4107);
                        insn_format11n_return insn_format11n = insn_format11n();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format11n.getTree());
                        break;
                    case 48:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format11x_in_instruction4113);
                        insn_format11x_return insn_format11x = insn_format11x();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format11x.getTree());
                        break;
                    case 49:
                    case 50:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format12x_in_instruction4119);
                        insn_format12x_return insn_format12x = insn_format12x();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format12x.getTree());
                        break;
                    case 51:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format20bc_in_instruction4125);
                        insn_format20bc_return insn_format20bc = insn_format20bc();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format20bc.getTree());
                        break;
                    case 52:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format20t_in_instruction4131);
                        insn_format20t_return insn_format20t = insn_format20t();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format20t.getTree());
                        break;
                    case 53:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21c_field_in_instruction4137);
                        insn_format21c_field_return insn_format21c_field = insn_format21c_field();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21c_field.getTree());
                        break;
                    case 54:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21c_field_odex_in_instruction4143);
                        insn_format21c_field_odex_return insn_format21c_field_odex = insn_format21c_field_odex();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21c_field_odex.getTree());
                        break;
                    case 55:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21c_method_handle_in_instruction4149);
                        insn_format21c_method_handle_return insn_format21c_method_handle = insn_format21c_method_handle();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21c_method_handle.getTree());
                        break;
                    case 56:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21c_method_type_in_instruction4155);
                        insn_format21c_method_type_return insn_format21c_method_type = insn_format21c_method_type();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21c_method_type.getTree());
                        break;
                    case 57:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21c_string_in_instruction4161);
                        insn_format21c_string_return insn_format21c_string = insn_format21c_string();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21c_string.getTree());
                        break;
                    case 58:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21c_type_in_instruction4167);
                        insn_format21c_type_return insn_format21c_type = insn_format21c_type();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21c_type.getTree());
                        break;
                    case 59:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21ih_in_instruction4173);
                        insn_format21ih_return insn_format21ih = insn_format21ih();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21ih.getTree());
                        break;
                    case 60:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21lh_in_instruction4179);
                        insn_format21lh_return insn_format21lh = insn_format21lh();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21lh.getTree());
                        break;
                    case 61:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21s_in_instruction4185);
                        insn_format21s_return insn_format21s = insn_format21s();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21s.getTree());
                        break;
                    case 62:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format21t_in_instruction4191);
                        insn_format21t_return insn_format21t = insn_format21t();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format21t.getTree());
                        break;
                    case 63:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format22b_in_instruction4197);
                        insn_format22b_return insn_format22b = insn_format22b();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format22b.getTree());
                        break;
                    case 64:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format22c_field_in_instruction4203);
                        insn_format22c_field_return insn_format22c_field = insn_format22c_field();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format22c_field.getTree());
                        break;
                    case 65:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format22c_field_odex_in_instruction4209);
                        insn_format22c_field_odex_return insn_format22c_field_odex = insn_format22c_field_odex();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format22c_field_odex.getTree());
                        break;
                    case 66:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format22c_type_in_instruction4215);
                        insn_format22c_type_return insn_format22c_type = insn_format22c_type();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format22c_type.getTree());
                        break;
                    case 67:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format22cs_field_in_instruction4221);
                        insn_format22cs_field_return insn_format22cs_field = insn_format22cs_field();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format22cs_field.getTree());
                        break;
                    case 68:
                    case 69:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format22s_in_instruction4227);
                        insn_format22s_return insn_format22s = insn_format22s();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format22s.getTree());
                        break;
                    case 70:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format22t_in_instruction4233);
                        insn_format22t_return insn_format22t = insn_format22t();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format22t.getTree());
                        break;
                    case 71:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format22x_in_instruction4239);
                        insn_format22x_return insn_format22x = insn_format22x();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format22x.getTree());
                        break;
                    case 72:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format23x_in_instruction4245);
                        insn_format23x_return insn_format23x = insn_format23x();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format23x.getTree());
                        break;
                    case 73:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format30t_in_instruction4251);
                        insn_format30t_return insn_format30t = insn_format30t();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format30t.getTree());
                        break;
                    case 74:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format31c_in_instruction4257);
                        insn_format31c_return insn_format31c = insn_format31c();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format31c.getTree());
                        break;
                    case 75:
                    case 76:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format31i_in_instruction4263);
                        insn_format31i_return insn_format31i = insn_format31i();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format31i.getTree());
                        break;
                    case 77:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format31t_in_instruction4269);
                        insn_format31t_return insn_format31t = insn_format31t();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format31t.getTree());
                        break;
                    case 78:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format32x_in_instruction4275);
                        insn_format32x_return insn_format32x = insn_format32x();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format32x.getTree());
                        break;
                    case 79:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format35c_call_site_in_instruction4281);
                        insn_format35c_call_site_return insn_format35c_call_site = insn_format35c_call_site();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format35c_call_site.getTree());
                        break;
                    case 80:
                    case 82:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format35c_method_in_instruction4287);
                        insn_format35c_method_return insn_format35c_method = insn_format35c_method();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format35c_method.getTree());
                        break;
                    case 81:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format35c_method_odex_in_instruction4299);
                        insn_format35c_method_odex_return insn_format35c_method_odex = insn_format35c_method_odex();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format35c_method_odex.getTree());
                        break;
                    case 83:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format35c_type_in_instruction4293);
                        insn_format35c_type_return insn_format35c_type = insn_format35c_type();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format35c_type.getTree());
                        break;
                    case 84:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format35mi_method_in_instruction4305);
                        insn_format35mi_method_return insn_format35mi_method = insn_format35mi_method();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format35mi_method.getTree());
                        break;
                    case 85:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format35ms_method_in_instruction4311);
                        insn_format35ms_method_return insn_format35ms_method = insn_format35ms_method();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format35ms_method.getTree());
                        break;
                    case 86:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format3rc_call_site_in_instruction4317);
                        insn_format3rc_call_site_return insn_format3rc_call_site = insn_format3rc_call_site();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format3rc_call_site.getTree());
                        break;
                    case 87:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format3rc_method_in_instruction4323);
                        insn_format3rc_method_return insn_format3rc_method = insn_format3rc_method();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format3rc_method.getTree());
                        break;
                    case 88:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format3rc_method_odex_in_instruction4329);
                        insn_format3rc_method_odex_return insn_format3rc_method_odex = insn_format3rc_method_odex();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format3rc_method_odex.getTree());
                        break;
                    case 89:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format3rc_type_in_instruction4335);
                        insn_format3rc_type_return insn_format3rc_type = insn_format3rc_type();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format3rc_type.getTree());
                        break;
                    case 90:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format3rmi_method_in_instruction4341);
                        insn_format3rmi_method_return insn_format3rmi_method = insn_format3rmi_method();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format3rmi_method.getTree());
                        break;
                    case 91:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format3rms_method_in_instruction4347);
                        insn_format3rms_method_return insn_format3rms_method = insn_format3rms_method();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format3rms_method.getTree());
                        break;
                    case 92:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format45cc_method_in_instruction4353);
                        insn_format45cc_method_return insn_format45cc_method = insn_format45cc_method();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format45cc_method.getTree());
                        break;
                    case 93:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format4rcc_method_in_instruction4359);
                        insn_format4rcc_method_return insn_format4rcc_method = insn_format4rcc_method();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format4rcc_method.getTree());
                        break;
                    case 94:
                        commonTree = (CommonTree) this.adaptor.nil();
                        pushFollow(FOLLOW_insn_format51l_in_instruction4365);
                        insn_format51l_return insn_format51l = insn_format51l();
                        this.state._fsp--;
                        this.adaptor.addChild(commonTree, insn_format51l.getTree());
                        break;
                    default:
                        throw new NoViableAltException("", 55, 0, this.input);
                }
            } else {
                commonTree = (CommonTree) this.adaptor.nil();
                pushFollow(FOLLOW_insn_sparse_switch_directive_in_instruction4383);
                insn_sparse_switch_directive_return insn_sparse_switch_directive = insn_sparse_switch_directive();
                this.state._fsp--;
                this.adaptor.addChild(commonTree, insn_sparse_switch_directive.getTree());
            }
            instruction_returnVar.stop = this.input.mo260LT(-1);
            instruction_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(instruction_returnVar.tree, instruction_returnVar.start, instruction_returnVar.stop);
            return instruction_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            instruction_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, instruction_returnVar.start, this.input.mo260LT(-1), e);
            return instruction_returnVar;
        }
    }

    public static class insn_format10t_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format10t_return insn_format10t() throws RecognitionException {
        insn_format10t_return insn_format10t_returnVar = new insn_format10t_return();
        insn_format10t_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT10t");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 44, FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t4403));
            pushFollow(FOLLOW_label_ref_in_insn_format10t4405);
            label_ref_return label_ref = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref.getTree());
            insn_format10t_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format10t_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(144, insn_format10t_returnVar.start, "I_STATEMENT_FORMAT10t"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format10t_returnVar.tree = commonTree;
            insn_format10t_returnVar.stop = this.input.mo260LT(-1);
            insn_format10t_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format10t_returnVar.tree, insn_format10t_returnVar.start, insn_format10t_returnVar.stop);
            return insn_format10t_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format10t_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format10t_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format10t_returnVar;
        }
    }

    public static class insn_format10x_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format10x_return insn_format10x() throws RecognitionException {
        insn_format10x_return insn_format10x_returnVar = new insn_format10x_return();
        insn_format10x_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT10x");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 45, FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x4435));
            insn_format10x_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format10x_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(145, insn_format10x_returnVar.start, "I_STATEMENT_FORMAT10x"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format10x_returnVar.tree = commonTree;
            insn_format10x_returnVar.stop = this.input.mo260LT(-1);
            insn_format10x_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format10x_returnVar.tree, insn_format10x_returnVar.start, insn_format10x_returnVar.stop);
            return insn_format10x_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format10x_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format10x_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format10x_returnVar;
        }
    }

    public static class insn_format10x_odex_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format10x_odex_return insn_format10x_odex() throws RecognitionException {
        insn_format10x_odex_return insn_format10x_odex_returnVar = new insn_format10x_odex_return();
        insn_format10x_odex_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            Token token = (Token) match(this.input, 46, FOLLOW_INSTRUCTION_FORMAT10x_ODEX_in_insn_format10x_odex4463);
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create(token));
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format10x_odex_returnVar.stop = this.input.mo260LT(-1);
            insn_format10x_odex_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format10x_odex_returnVar.tree, insn_format10x_odex_returnVar.start, insn_format10x_odex_returnVar.stop);
            return insn_format10x_odex_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format10x_odex_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format10x_odex_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format10x_odex_returnVar;
        }
    }

    public static class insn_format11n_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format11n_return insn_format11n() throws RecognitionException {
        insn_format11n_return insn_format11n_returnVar = new insn_format11n_return();
        insn_format11n_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT11n");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule integral_literal");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 47, FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n4484));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format11n4486));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format11n4488));
            pushFollow(FOLLOW_integral_literal_in_insn_format11n4490);
            integral_literal_return integral_literal = integral_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(integral_literal.getTree());
            insn_format11n_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format11n_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(146, insn_format11n_returnVar.start, "I_STATEMENT_FORMAT11n"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format11n_returnVar.tree = commonTree;
            insn_format11n_returnVar.stop = this.input.mo260LT(-1);
            insn_format11n_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format11n_returnVar.tree, insn_format11n_returnVar.start, insn_format11n_returnVar.stop);
            return insn_format11n_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format11n_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format11n_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format11n_returnVar;
        }
    }

    public static class insn_format11x_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format11x_return insn_format11x() throws RecognitionException {
        insn_format11x_return insn_format11x_returnVar = new insn_format11x_return();
        insn_format11x_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT11x");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 48, FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x4522));
            rewriteRuleTokenStream.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format11x4524));
            insn_format11x_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format11x_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(147, insn_format11x_returnVar.start, "I_STATEMENT_FORMAT11x"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format11x_returnVar.tree = commonTree;
            insn_format11x_returnVar.stop = this.input.mo260LT(-1);
            insn_format11x_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format11x_returnVar.tree, insn_format11x_returnVar.start, insn_format11x_returnVar.stop);
            return insn_format11x_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format11x_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format11x_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format11x_returnVar;
        }
    }

    public static class insn_format12x_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format12x_return insn_format12x() throws RecognitionException {
        insn_format12x_return insn_format12x_returnVar = new insn_format12x_return();
        insn_format12x_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule instruction_format12x");
        try {
            pushFollow(FOLLOW_instruction_format12x_in_insn_format12x4554);
            instruction_format12x_return instruction_format12x = instruction_format12x();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(instruction_format12x.getTree());
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format12x4556));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format12x4558));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format12x4560));
            insn_format12x_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format12x_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(148, insn_format12x_returnVar.start, "I_STATEMENT_FORMAT12x"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format12x_returnVar.tree = commonTree;
            insn_format12x_returnVar.stop = this.input.mo260LT(-1);
            insn_format12x_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format12x_returnVar.tree, insn_format12x_returnVar.start, insn_format12x_returnVar.stop);
            return insn_format12x_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format12x_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format12x_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format12x_returnVar;
        }
    }

    public static class insn_format20bc_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0090, code lost:
    
        if (r11.apiLevel < 14) goto L18;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final insn_format20bc_return insn_format20bc() throws RecognitionException {
        insn_format20bc_return insn_format20bc_returnVar = new insn_format20bc_return();
        insn_format20bc_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token VERIFICATION_ERROR_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT20bc");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule verification_error_reference");
        try {
            Token token = (Token) match(this.input, 51, FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc4592);
            rewriteRuleTokenStream3.add(token);
            rewriteRuleTokenStream2.add((Token) match(this.input, 214, FOLLOW_VERIFICATION_ERROR_TYPE_in_insn_format20bc4594));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format20bc4596));
            pushFollow(FOLLOW_verification_error_reference_in_insn_format20bc4598);
            verification_error_reference_return verification_error_reference = verification_error_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(verification_error_reference.getTree());
            if (this.allowOdex) {
                if (this.opcodes.getOpcodeByName(token != null ? token.getText() : null) != null) {
                }
            }
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format20bc_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format20bc_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(149, "I_STATEMENT_FORMAT20bc"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format20bc_returnVar.tree = commonTree;
            insn_format20bc_returnVar.stop = this.input.mo260LT(-1);
            insn_format20bc_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format20bc_returnVar.tree, insn_format20bc_returnVar.start, insn_format20bc_returnVar.stop);
            return insn_format20bc_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format20bc_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format20bc_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format20bc_returnVar;
        }
    }

    public static class insn_format20t_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format20t_return insn_format20t() throws RecognitionException {
        insn_format20t_return insn_format20t_returnVar = new insn_format20t_return();
        insn_format20t_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT20t");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 52, FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t4635));
            pushFollow(FOLLOW_label_ref_in_insn_format20t4637);
            label_ref_return label_ref = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref.getTree());
            insn_format20t_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format20t_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(150, insn_format20t_returnVar.start, "I_STATEMENT_FORMAT20t"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format20t_returnVar.tree = commonTree;
            insn_format20t_returnVar.stop = this.input.mo260LT(-1);
            insn_format20t_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format20t_returnVar.tree, insn_format20t_returnVar.start, insn_format20t_returnVar.stop);
            return insn_format20t_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format20t_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format20t_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format20t_returnVar;
        }
    }

    public static class insn_format21c_field_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format21c_field_return insn_format21c_field() throws RecognitionException {
        insn_format21c_field_return insn_format21c_field_returnVar = new insn_format21c_field_return();
        insn_format21c_field_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_FIELD");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule field_reference");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 53, FOLLOW_INSTRUCTION_FORMAT21c_FIELD_in_insn_format21c_field4667));
            rewriteRuleTokenStream3.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21c_field4669));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21c_field4671));
            pushFollow(FOLLOW_field_reference_in_insn_format21c_field4673);
            field_reference_return field_reference = field_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(field_reference.getTree());
            insn_format21c_field_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21c_field_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(151, insn_format21c_field_returnVar.start, "I_STATEMENT_FORMAT21c_FIELD"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21c_field_returnVar.tree = commonTree;
            insn_format21c_field_returnVar.stop = this.input.mo260LT(-1);
            insn_format21c_field_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21c_field_returnVar.tree, insn_format21c_field_returnVar.start, insn_format21c_field_returnVar.stop);
            return insn_format21c_field_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21c_field_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21c_field_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21c_field_returnVar;
        }
    }

    public static class insn_format21c_field_odex_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0090, code lost:
    
        if (r11.apiLevel < 14) goto L18;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final insn_format21c_field_odex_return insn_format21c_field_odex() throws RecognitionException {
        insn_format21c_field_odex_return insn_format21c_field_odex_returnVar = new insn_format21c_field_odex_return();
        insn_format21c_field_odex_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_FIELD_ODEX");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule field_reference");
        try {
            Token token = (Token) match(this.input, 54, f417x696f81cd);
            rewriteRuleTokenStream3.add(token);
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21c_field_odex4707));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21c_field_odex4709));
            pushFollow(FOLLOW_field_reference_in_insn_format21c_field_odex4711);
            field_reference_return field_reference = field_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(field_reference.getTree());
            if (this.allowOdex) {
                if (this.opcodes.getOpcodeByName(token != null ? token.getText() : null) != null) {
                }
            }
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format21c_field_odex_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21c_field_odex_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(151, insn_format21c_field_odex_returnVar.start, "I_STATEMENT_FORMAT21c_FIELD"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21c_field_odex_returnVar.tree = commonTree;
            insn_format21c_field_odex_returnVar.stop = this.input.mo260LT(-1);
            insn_format21c_field_odex_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21c_field_odex_returnVar.tree, insn_format21c_field_odex_returnVar.start, insn_format21c_field_odex_returnVar.stop);
            return insn_format21c_field_odex_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21c_field_odex_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21c_field_odex_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21c_field_odex_returnVar;
        }
    }

    public static class insn_format21c_method_handle_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format21c_method_handle_return insn_format21c_method_handle() throws RecognitionException {
        insn_format21c_method_handle_return insn_format21c_method_handle_returnVar = new insn_format21c_method_handle_return();
        insn_format21c_method_handle_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_METHOD_HANDLE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_handle_reference");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 55, f418x8b67cd6d));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21c_method_handle4751));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21c_method_handle4753));
            pushFollow(f438xd17c1e37);
            method_handle_reference_return method_handle_reference = method_handle_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(method_handle_reference.getTree());
            insn_format21c_method_handle_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21c_method_handle_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(152, insn_format21c_method_handle_returnVar.start, "I_STATEMENT_FORMAT21c_METHOD_HANDLE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21c_method_handle_returnVar.tree = commonTree;
            insn_format21c_method_handle_returnVar.stop = this.input.mo260LT(-1);
            insn_format21c_method_handle_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21c_method_handle_returnVar.tree, insn_format21c_method_handle_returnVar.start, insn_format21c_method_handle_returnVar.stop);
            return insn_format21c_method_handle_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21c_method_handle_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21c_method_handle_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21c_method_handle_returnVar;
        }
    }

    public static class insn_format21c_method_type_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format21c_method_type_return insn_format21c_method_type() throws RecognitionException {
        insn_format21c_method_type_return insn_format21c_method_type_returnVar = new insn_format21c_method_type_return();
        insn_format21c_method_type_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_METHOD_TYPE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_prototype");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 56, f419xcbb28bce));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21c_method_type4803));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21c_method_type4805));
            pushFollow(FOLLOW_method_prototype_in_insn_format21c_method_type4807);
            method_prototype_return method_prototype = method_prototype();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(method_prototype.getTree());
            insn_format21c_method_type_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21c_method_type_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(153, insn_format21c_method_type_returnVar.start, "I_STATEMENT_FORMAT21c_METHOD_TYPE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21c_method_type_returnVar.tree = commonTree;
            insn_format21c_method_type_returnVar.stop = this.input.mo260LT(-1);
            insn_format21c_method_type_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21c_method_type_returnVar.tree, insn_format21c_method_type_returnVar.start, insn_format21c_method_type_returnVar.stop);
            return insn_format21c_method_type_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21c_method_type_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21c_method_type_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21c_method_type_returnVar;
        }
    }

    public static class insn_format21c_string_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format21c_string_return insn_format21c_string() throws RecognitionException {
        insn_format21c_string_return insn_format21c_string_returnVar = new insn_format21c_string_return();
        insn_format21c_string_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token STRING_LITERAL");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_STRING");
        try {
            rewriteRuleTokenStream4.add((Token) match(this.input, 57, FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string4851));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21c_string4853));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21c_string4855));
            rewriteRuleTokenStream3.add((Token) match(this.input, 211, FOLLOW_STRING_LITERAL_in_insn_format21c_string4857));
            insn_format21c_string_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21c_string_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(154, insn_format21c_string_returnVar.start, "I_STATEMENT_FORMAT21c_STRING"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream4.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21c_string_returnVar.tree = commonTree;
            insn_format21c_string_returnVar.stop = this.input.mo260LT(-1);
            insn_format21c_string_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21c_string_returnVar.tree, insn_format21c_string_returnVar.start, insn_format21c_string_returnVar.stop);
            return insn_format21c_string_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21c_string_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21c_string_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21c_string_returnVar;
        }
    }

    public static class insn_format21c_type_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format21c_type_return insn_format21c_type() throws RecognitionException {
        insn_format21c_type_return insn_format21c_type_returnVar = new insn_format21c_type_return();
        insn_format21c_type_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21c_TYPE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule nonvoid_type_descriptor");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 58, FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type4889));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21c_type4891));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21c_type4893));
            pushFollow(FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type4895);
            nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(nonvoid_type_descriptor.getTree());
            insn_format21c_type_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21c_type_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(155, insn_format21c_type_returnVar.start, "I_STATEMENT_FORMAT21c"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21c_type_returnVar.tree = commonTree;
            insn_format21c_type_returnVar.stop = this.input.mo260LT(-1);
            insn_format21c_type_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21c_type_returnVar.tree, insn_format21c_type_returnVar.start, insn_format21c_type_returnVar.stop);
            return insn_format21c_type_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21c_type_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21c_type_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21c_type_returnVar;
        }
    }

    public static class insn_format21ih_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format21ih_return insn_format21ih() throws RecognitionException {
        insn_format21ih_return insn_format21ih_returnVar = new insn_format21ih_return();
        insn_format21ih_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21ih");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule fixed_32bit_literal");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 59, FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih4927));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21ih4929));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21ih4931));
            pushFollow(FOLLOW_fixed_32bit_literal_in_insn_format21ih4933);
            fixed_32bit_literal_return fixed_32bit_literal = fixed_32bit_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(fixed_32bit_literal.getTree());
            insn_format21ih_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21ih_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(156, insn_format21ih_returnVar.start, "I_STATEMENT_FORMAT21ih"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21ih_returnVar.tree = commonTree;
            insn_format21ih_returnVar.stop = this.input.mo260LT(-1);
            insn_format21ih_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21ih_returnVar.tree, insn_format21ih_returnVar.start, insn_format21ih_returnVar.stop);
            return insn_format21ih_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21ih_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21ih_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21ih_returnVar;
        }
    }

    public static class insn_format21lh_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format21lh_return insn_format21lh() throws RecognitionException {
        insn_format21lh_return insn_format21lh_returnVar = new insn_format21lh_return();
        insn_format21lh_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21lh");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule fixed_32bit_literal");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 60, FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh4965));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21lh4967));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21lh4969));
            pushFollow(FOLLOW_fixed_32bit_literal_in_insn_format21lh4971);
            fixed_32bit_literal_return fixed_32bit_literal = fixed_32bit_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(fixed_32bit_literal.getTree());
            insn_format21lh_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21lh_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(157, insn_format21lh_returnVar.start, "I_STATEMENT_FORMAT21lh"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21lh_returnVar.tree = commonTree;
            insn_format21lh_returnVar.stop = this.input.mo260LT(-1);
            insn_format21lh_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21lh_returnVar.tree, insn_format21lh_returnVar.start, insn_format21lh_returnVar.stop);
            return insn_format21lh_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21lh_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21lh_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21lh_returnVar;
        }
    }

    public static class insn_format21s_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format21s_return insn_format21s() throws RecognitionException {
        insn_format21s_return insn_format21s_returnVar = new insn_format21s_return();
        insn_format21s_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21s");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule integral_literal");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 61, FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s5003));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21s5005));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21s5007));
            pushFollow(FOLLOW_integral_literal_in_insn_format21s5009);
            integral_literal_return integral_literal = integral_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(integral_literal.getTree());
            insn_format21s_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21s_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(158, insn_format21s_returnVar.start, "I_STATEMENT_FORMAT21s"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21s_returnVar.tree = commonTree;
            insn_format21s_returnVar.stop = this.input.mo260LT(-1);
            insn_format21s_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21s_returnVar.tree, insn_format21s_returnVar.start, insn_format21s_returnVar.stop);
            return insn_format21s_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21s_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21s_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21s_returnVar;
        }
    }

    public static class insn_format21t_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format21t_return insn_format21t() throws RecognitionException {
        insn_format21t_return insn_format21t_returnVar = new insn_format21t_return();
        insn_format21t_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT21t");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 62, FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t5041));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format21t5043));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format21t5045));
            pushFollow(FOLLOW_label_ref_in_insn_format21t5047);
            label_ref_return label_ref = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref.getTree());
            insn_format21t_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format21t_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(159, insn_format21t_returnVar.start, "I_STATEMENT_FORMAT21t"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format21t_returnVar.tree = commonTree;
            insn_format21t_returnVar.stop = this.input.mo260LT(-1);
            insn_format21t_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format21t_returnVar.tree, insn_format21t_returnVar.start, insn_format21t_returnVar.stop);
            return insn_format21t_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format21t_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format21t_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format21t_returnVar;
        }
    }

    public static class insn_format22b_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format22b_return insn_format22b() throws RecognitionException {
        insn_format22b_return insn_format22b_returnVar = new insn_format22b_return();
        insn_format22b_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22b");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule integral_literal");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 63, FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b5079));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22b5081));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22b5083));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22b5085));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22b5087));
            pushFollow(FOLLOW_integral_literal_in_insn_format22b5089);
            integral_literal_return integral_literal = integral_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(integral_literal.getTree());
            insn_format22b_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format22b_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(160, insn_format22b_returnVar.start, "I_STATEMENT_FORMAT22b"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format22b_returnVar.tree = commonTree;
            insn_format22b_returnVar.stop = this.input.mo260LT(-1);
            insn_format22b_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format22b_returnVar.tree, insn_format22b_returnVar.start, insn_format22b_returnVar.stop);
            return insn_format22b_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format22b_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format22b_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format22b_returnVar;
        }
    }

    public static class insn_format22c_field_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format22c_field_return insn_format22c_field() throws RecognitionException {
        insn_format22c_field_return insn_format22c_field_returnVar = new insn_format22c_field_return();
        insn_format22c_field_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22c_FIELD");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule field_reference");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 64, FOLLOW_INSTRUCTION_FORMAT22c_FIELD_in_insn_format22c_field5123));
            rewriteRuleTokenStream3.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22c_field5125));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22c_field5127));
            rewriteRuleTokenStream3.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22c_field5129));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22c_field5131));
            pushFollow(FOLLOW_field_reference_in_insn_format22c_field5133);
            field_reference_return field_reference = field_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(field_reference.getTree());
            insn_format22c_field_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format22c_field_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(161, insn_format22c_field_returnVar.start, "I_STATEMENT_FORMAT22c_FIELD"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format22c_field_returnVar.tree = commonTree;
            insn_format22c_field_returnVar.stop = this.input.mo260LT(-1);
            insn_format22c_field_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format22c_field_returnVar.tree, insn_format22c_field_returnVar.start, insn_format22c_field_returnVar.stop);
            return insn_format22c_field_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format22c_field_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format22c_field_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format22c_field_returnVar;
        }
    }

    public static class insn_format22c_field_odex_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x00aa, code lost:
    
        if (r12.apiLevel < 14) goto L18;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final insn_format22c_field_odex_return insn_format22c_field_odex() throws RecognitionException {
        insn_format22c_field_odex_return insn_format22c_field_odex_returnVar = new insn_format22c_field_odex_return();
        insn_format22c_field_odex_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22c_FIELD_ODEX");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule field_reference");
        try {
            Token token = (Token) match(this.input, 65, f420x73914c02);
            rewriteRuleTokenStream3.add(token);
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22c_field_odex5169));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22c_field_odex5171));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22c_field_odex5173));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22c_field_odex5175));
            pushFollow(FOLLOW_field_reference_in_insn_format22c_field_odex5177);
            field_reference_return field_reference = field_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(field_reference.getTree());
            if (this.allowOdex) {
                if (this.opcodes.getOpcodeByName(token != null ? token.getText() : null) != null) {
                }
            }
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format22c_field_odex_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format22c_field_odex_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(161, insn_format22c_field_odex_returnVar.start, "I_STATEMENT_FORMAT22c_FIELD"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format22c_field_odex_returnVar.tree = commonTree;
            insn_format22c_field_odex_returnVar.stop = this.input.mo260LT(-1);
            insn_format22c_field_odex_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format22c_field_odex_returnVar.tree, insn_format22c_field_odex_returnVar.start, insn_format22c_field_odex_returnVar.stop);
            return insn_format22c_field_odex_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format22c_field_odex_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format22c_field_odex_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format22c_field_odex_returnVar;
        }
    }

    public static class insn_format22c_type_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format22c_type_return insn_format22c_type() throws RecognitionException {
        insn_format22c_type_return insn_format22c_type_returnVar = new insn_format22c_type_return();
        insn_format22c_type_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22c_TYPE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule nonvoid_type_descriptor");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 66, FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type5217));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22c_type5219));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22c_type5221));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22c_type5223));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22c_type5225));
            pushFollow(FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type5227);
            nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(nonvoid_type_descriptor.getTree());
            insn_format22c_type_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format22c_type_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(162, insn_format22c_type_returnVar.start, "I_STATEMENT_FORMAT22c_TYPE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format22c_type_returnVar.tree = commonTree;
            insn_format22c_type_returnVar.stop = this.input.mo260LT(-1);
            insn_format22c_type_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format22c_type_returnVar.tree, insn_format22c_type_returnVar.start, insn_format22c_type_returnVar.stop);
            return insn_format22c_type_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format22c_type_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format22c_type_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format22c_type_returnVar;
        }
    }

    public static class insn_format22cs_field_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format22cs_field_return insn_format22cs_field() throws RecognitionException {
        insn_format22cs_field_return insn_format22cs_field_returnVar = new insn_format22cs_field_return();
        insn_format22cs_field_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            Token token = (Token) match(this.input, 67, FOLLOW_INSTRUCTION_FORMAT22cs_FIELD_in_insn_format22cs_field5261);
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create(token));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22cs_field5263)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22cs_field5265)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22cs_field5267)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22cs_field5269)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 38, FOLLOW_FIELD_OFFSET_in_insn_format22cs_field5271)));
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format22cs_field_returnVar.stop = this.input.mo260LT(-1);
            insn_format22cs_field_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format22cs_field_returnVar.tree, insn_format22cs_field_returnVar.start, insn_format22cs_field_returnVar.stop);
            return insn_format22cs_field_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format22cs_field_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format22cs_field_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format22cs_field_returnVar;
        }
    }

    public static class insn_format22s_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format22s_return insn_format22s() throws RecognitionException {
        insn_format22s_return insn_format22s_returnVar = new insn_format22s_return();
        insn_format22s_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule instruction_format22s");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule integral_literal");
        try {
            pushFollow(FOLLOW_instruction_format22s_in_insn_format22s5292);
            instruction_format22s_return instruction_format22s = instruction_format22s();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(instruction_format22s.getTree());
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22s5294));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22s5296));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22s5298));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22s5300));
            pushFollow(FOLLOW_integral_literal_in_insn_format22s5302);
            integral_literal_return integral_literal = integral_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(integral_literal.getTree());
            insn_format22s_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format22s_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(163, insn_format22s_returnVar.start, "I_STATEMENT_FORMAT22s"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format22s_returnVar.tree = commonTree;
            insn_format22s_returnVar.stop = this.input.mo260LT(-1);
            insn_format22s_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format22s_returnVar.tree, insn_format22s_returnVar.start, insn_format22s_returnVar.stop);
            return insn_format22s_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format22s_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format22s_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format22s_returnVar;
        }
    }

    public static class insn_format22t_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format22t_return insn_format22t() throws RecognitionException {
        insn_format22t_return insn_format22t_returnVar = new insn_format22t_return();
        insn_format22t_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22t");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 70, FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t5336));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22t5338));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22t5340));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22t5342));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22t5344));
            pushFollow(FOLLOW_label_ref_in_insn_format22t5346);
            label_ref_return label_ref = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref.getTree());
            insn_format22t_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format22t_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(164, insn_format22t_returnVar.start, "I_STATEMENT_FFORMAT22t"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format22t_returnVar.tree = commonTree;
            insn_format22t_returnVar.stop = this.input.mo260LT(-1);
            insn_format22t_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format22t_returnVar.tree, insn_format22t_returnVar.start, insn_format22t_returnVar.stop);
            return insn_format22t_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format22t_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format22t_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format22t_returnVar;
        }
    }

    public static class insn_format22x_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format22x_return insn_format22x() throws RecognitionException {
        insn_format22x_return insn_format22x_returnVar = new insn_format22x_return();
        insn_format22x_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT22x");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 71, FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x5380));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22x5382));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format22x5384));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format22x5386));
            insn_format22x_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format22x_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(165, insn_format22x_returnVar.start, "I_STATEMENT_FORMAT22x"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format22x_returnVar.tree = commonTree;
            insn_format22x_returnVar.stop = this.input.mo260LT(-1);
            insn_format22x_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format22x_returnVar.tree, insn_format22x_returnVar.start, insn_format22x_returnVar.stop);
            return insn_format22x_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format22x_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format22x_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format22x_returnVar;
        }
    }

    public static class insn_format23x_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format23x_return insn_format23x() throws RecognitionException {
        insn_format23x_return insn_format23x_returnVar = new insn_format23x_return();
        insn_format23x_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT23x");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 72, FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x5418));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format23x5420));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format23x5422));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format23x5424));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format23x5426));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format23x5428));
            insn_format23x_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format23x_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(166, insn_format23x_returnVar.start, "I_STATEMENT_FORMAT23x"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format23x_returnVar.tree = commonTree;
            insn_format23x_returnVar.stop = this.input.mo260LT(-1);
            insn_format23x_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format23x_returnVar.tree, insn_format23x_returnVar.start, insn_format23x_returnVar.stop);
            return insn_format23x_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format23x_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format23x_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format23x_returnVar;
        }
    }

    public static class insn_format30t_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format30t_return insn_format30t() throws RecognitionException {
        insn_format30t_return insn_format30t_returnVar = new insn_format30t_return();
        insn_format30t_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT30t");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        try {
            rewriteRuleTokenStream.add((Token) match(this.input, 73, FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t5462));
            pushFollow(FOLLOW_label_ref_in_insn_format30t5464);
            label_ref_return label_ref = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref.getTree());
            insn_format30t_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format30t_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(167, insn_format30t_returnVar.start, "I_STATEMENT_FORMAT30t"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format30t_returnVar.tree = commonTree;
            insn_format30t_returnVar.stop = this.input.mo260LT(-1);
            insn_format30t_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format30t_returnVar.tree, insn_format30t_returnVar.start, insn_format30t_returnVar.stop);
            return insn_format30t_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format30t_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format30t_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format30t_returnVar;
        }
    }

    public static class insn_format31c_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format31c_return insn_format31c() throws RecognitionException {
        insn_format31c_return insn_format31c_returnVar = new insn_format31c_return();
        insn_format31c_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT31c");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token STRING_LITERAL");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 74, FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c5494));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format31c5496));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format31c5498));
            rewriteRuleTokenStream4.add((Token) match(this.input, 211, FOLLOW_STRING_LITERAL_in_insn_format31c5500));
            insn_format31c_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format31c_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(168, insn_format31c_returnVar.start, "I_STATEMENT_FORMAT31c"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream4.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format31c_returnVar.tree = commonTree;
            insn_format31c_returnVar.stop = this.input.mo260LT(-1);
            insn_format31c_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format31c_returnVar.tree, insn_format31c_returnVar.start, insn_format31c_returnVar.stop);
            return insn_format31c_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format31c_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format31c_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format31c_returnVar;
        }
    }

    public static class insn_format31i_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format31i_return insn_format31i() throws RecognitionException {
        insn_format31i_return insn_format31i_returnVar = new insn_format31i_return();
        insn_format31i_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule fixed_32bit_literal");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule instruction_format31i");
        try {
            pushFollow(FOLLOW_instruction_format31i_in_insn_format31i5531);
            instruction_format31i_return instruction_format31i = instruction_format31i();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(instruction_format31i.getTree());
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format31i5533));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format31i5535));
            pushFollow(FOLLOW_fixed_32bit_literal_in_insn_format31i5537);
            fixed_32bit_literal_return fixed_32bit_literal = fixed_32bit_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(fixed_32bit_literal.getTree());
            insn_format31i_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format31i_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(169, insn_format31i_returnVar.start, "I_STATEMENT_FORMAT31i"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format31i_returnVar.tree = commonTree;
            insn_format31i_returnVar.stop = this.input.mo260LT(-1);
            insn_format31i_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format31i_returnVar.tree, insn_format31i_returnVar.start, insn_format31i_returnVar.stop);
            return insn_format31i_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format31i_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format31i_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format31i_returnVar;
        }
    }

    public static class insn_format31t_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format31t_return insn_format31t() throws RecognitionException {
        insn_format31t_return insn_format31t_returnVar = new insn_format31t_return();
        insn_format31t_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT31t");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 77, FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t5569));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format31t5571));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format31t5573));
            pushFollow(FOLLOW_label_ref_in_insn_format31t5575);
            label_ref_return label_ref = label_ref();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(label_ref.getTree());
            insn_format31t_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format31t_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(170, insn_format31t_returnVar.start, "I_STATEMENT_FORMAT31t"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format31t_returnVar.tree = commonTree;
            insn_format31t_returnVar.stop = this.input.mo260LT(-1);
            insn_format31t_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format31t_returnVar.tree, insn_format31t_returnVar.start, insn_format31t_returnVar.stop);
            return insn_format31t_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format31t_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format31t_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format31t_returnVar;
        }
    }

    public static class insn_format32x_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format32x_return insn_format32x() throws RecognitionException {
        insn_format32x_return insn_format32x_returnVar = new insn_format32x_return();
        insn_format32x_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT32x");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 78, FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x5607));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format32x5609));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format32x5611));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format32x5613));
            insn_format32x_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format32x_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(171, insn_format32x_returnVar.start, "I_STATEMENT_FORMAT32x"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format32x_returnVar.tree = commonTree;
            insn_format32x_returnVar.stop = this.input.mo260LT(-1);
            insn_format32x_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format32x_returnVar.tree, insn_format32x_returnVar.start, insn_format32x_returnVar.stop);
            return insn_format32x_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format32x_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format32x_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format32x_returnVar;
        }
    }

    public static class insn_format35c_call_site_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format35c_call_site_return insn_format35c_call_site() throws RecognitionException {
        insn_format35c_call_site_return insn_format35c_call_site_returnVar = new insn_format35c_call_site_return();
        insn_format35c_call_site_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35c_CALL_SITE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule register_list");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule call_site_reference");
        try {
            rewriteRuleTokenStream4.add((Token) match(this.input, 79, f421x5962a41f));
            rewriteRuleTokenStream2.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format35c_call_site5652));
            pushFollow(FOLLOW_register_list_in_insn_format35c_call_site5654);
            register_list_return register_list = register_list();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(register_list.getTree());
            rewriteRuleTokenStream3.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format35c_call_site5656));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format35c_call_site5658));
            pushFollow(FOLLOW_call_site_reference_in_insn_format35c_call_site5660);
            call_site_reference_return call_site_reference = call_site_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(call_site_reference.getTree());
            insn_format35c_call_site_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format35c_call_site_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(172, insn_format35c_call_site_returnVar.start, "I_STATEMENT_FORMAT35c_CALL_SITE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream4.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format35c_call_site_returnVar.tree = commonTree;
            insn_format35c_call_site_returnVar.stop = this.input.mo260LT(-1);
            insn_format35c_call_site_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format35c_call_site_returnVar.tree, insn_format35c_call_site_returnVar.start, insn_format35c_call_site_returnVar.stop);
            return insn_format35c_call_site_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format35c_call_site_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format35c_call_site_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format35c_call_site_returnVar;
        }
    }

    public static class insn_format35c_method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format35c_method_return insn_format35c_method() throws RecognitionException {
        insn_format35c_method_return insn_format35c_method_returnVar = new insn_format35c_method_return();
        insn_format35c_method_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule instruction_format35c_method");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule method_reference");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule register_list");
        try {
            pushFollow(FOLLOW_instruction_format35c_method_in_insn_format35c_method5692);
            instruction_format35c_method_return instruction_format35c_method = instruction_format35c_method();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(instruction_format35c_method.getTree());
            rewriteRuleTokenStream2.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format35c_method5694));
            pushFollow(FOLLOW_register_list_in_insn_format35c_method5696);
            register_list_return register_list = register_list();
            this.state._fsp--;
            rewriteRuleSubtreeStream3.add(register_list.getTree());
            rewriteRuleTokenStream3.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format35c_method5698));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format35c_method5700));
            pushFollow(FOLLOW_method_reference_in_insn_format35c_method5702);
            method_reference_return method_reference = method_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(method_reference.getTree());
            insn_format35c_method_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format35c_method_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(173, insn_format35c_method_returnVar.start, "I_STATEMENT_FORMAT35c_METHOD"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream3.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format35c_method_returnVar.tree = commonTree;
            insn_format35c_method_returnVar.stop = this.input.mo260LT(-1);
            insn_format35c_method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format35c_method_returnVar.tree, insn_format35c_method_returnVar.start, insn_format35c_method_returnVar.stop);
            return insn_format35c_method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format35c_method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format35c_method_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format35c_method_returnVar;
        }
    }

    public static class insn_format35c_type_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format35c_type_return insn_format35c_type() throws RecognitionException {
        insn_format35c_type_return insn_format35c_type_returnVar = new insn_format35c_type_return();
        insn_format35c_type_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT35c_TYPE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule register_list");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule nonvoid_type_descriptor");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 83, FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type5734));
            rewriteRuleTokenStream3.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format35c_type5736));
            pushFollow(FOLLOW_register_list_in_insn_format35c_type5738);
            register_list_return register_list = register_list();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(register_list.getTree());
            rewriteRuleTokenStream4.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format35c_type5740));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format35c_type5742));
            pushFollow(FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type5744);
            nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(nonvoid_type_descriptor.getTree());
            insn_format35c_type_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format35c_type_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(174, insn_format35c_type_returnVar.start, "I_STATEMENT_FORMAT35c_TYPE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format35c_type_returnVar.tree = commonTree;
            insn_format35c_type_returnVar.stop = this.input.mo260LT(-1);
            insn_format35c_type_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format35c_type_returnVar.tree, insn_format35c_type_returnVar.start, insn_format35c_type_returnVar.stop);
            return insn_format35c_type_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format35c_type_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format35c_type_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format35c_type_returnVar;
        }
    }

    public static class insn_format35c_method_odex_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format35c_method_odex_return insn_format35c_method_odex() throws RecognitionException {
        insn_format35c_method_odex_return insn_format35c_method_odex_returnVar = new insn_format35c_method_odex_return();
        insn_format35c_method_odex_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            Token token = (Token) match(this.input, 81, f422x425422a0);
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create(token));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format35c_method_odex5778)));
            pushFollow(FOLLOW_register_list_in_insn_format35c_method_odex5780);
            register_list_return register_list = register_list();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, register_list.getTree());
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format35c_method_odex5782)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format35c_method_odex5784)));
            pushFollow(FOLLOW_method_reference_in_insn_format35c_method_odex5786);
            method_reference_return method_reference = method_reference();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, method_reference.getTree());
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format35c_method_odex_returnVar.stop = this.input.mo260LT(-1);
            insn_format35c_method_odex_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format35c_method_odex_returnVar.tree, insn_format35c_method_odex_returnVar.start, insn_format35c_method_odex_returnVar.stop);
            return insn_format35c_method_odex_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format35c_method_odex_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format35c_method_odex_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format35c_method_odex_returnVar;
        }
    }

    public static class insn_format35mi_method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format35mi_method_return insn_format35mi_method() throws RecognitionException {
        insn_format35mi_method_return insn_format35mi_method_returnVar = new insn_format35mi_method_return();
        insn_format35mi_method_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            Token token = (Token) match(this.input, 84, f427xb940873d);
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create(token));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format35mi_method5809)));
            pushFollow(FOLLOW_register_list_in_insn_format35mi_method5811);
            register_list_return register_list = register_list();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, register_list.getTree());
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format35mi_method5813)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format35mi_method5815)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 43, FOLLOW_INLINE_INDEX_in_insn_format35mi_method5817)));
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format35mi_method_returnVar.stop = this.input.mo260LT(-1);
            insn_format35mi_method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format35mi_method_returnVar.tree, insn_format35mi_method_returnVar.start, insn_format35mi_method_returnVar.stop);
            return insn_format35mi_method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format35mi_method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format35mi_method_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format35mi_method_returnVar;
        }
    }

    public static class insn_format35ms_method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format35ms_method_return insn_format35ms_method() throws RecognitionException {
        insn_format35ms_method_return insn_format35ms_method_returnVar = new insn_format35ms_method_return();
        insn_format35ms_method_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            Token token = (Token) match(this.input, 85, f428xd36b1b87);
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create(token));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format35ms_method5840)));
            pushFollow(FOLLOW_register_list_in_insn_format35ms_method5842);
            register_list_return register_list = register_list();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, register_list.getTree());
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format35ms_method5844)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format35ms_method5846)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 216, FOLLOW_VTABLE_INDEX_in_insn_format35ms_method5848)));
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format35ms_method_returnVar.stop = this.input.mo260LT(-1);
            insn_format35ms_method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format35ms_method_returnVar.tree, insn_format35ms_method_returnVar.start, insn_format35ms_method_returnVar.stop);
            return insn_format35ms_method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format35ms_method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format35ms_method_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format35ms_method_returnVar;
        }
    }

    public static class insn_format3rc_call_site_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format3rc_call_site_return insn_format3rc_call_site() throws RecognitionException {
        insn_format3rc_call_site_return insn_format3rc_call_site_returnVar = new insn_format3rc_call_site_return();
        insn_format3rc_call_site_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT3rc_CALL_SITE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule register_range");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule call_site_reference");
        try {
            rewriteRuleTokenStream4.add((Token) match(this.input, 86, f429x8b79a5a9));
            rewriteRuleTokenStream2.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format3rc_call_site5876));
            pushFollow(FOLLOW_register_range_in_insn_format3rc_call_site5878);
            register_range_return register_range = register_range();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(register_range.getTree());
            rewriteRuleTokenStream3.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format3rc_call_site5880));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format3rc_call_site5882));
            pushFollow(FOLLOW_call_site_reference_in_insn_format3rc_call_site5884);
            call_site_reference_return call_site_reference = call_site_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(call_site_reference.getTree());
            insn_format3rc_call_site_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format3rc_call_site_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(175, insn_format3rc_call_site_returnVar.start, "I_STATEMENT_FORMAT3rc_CALL_SITE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream4.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format3rc_call_site_returnVar.tree = commonTree;
            insn_format3rc_call_site_returnVar.stop = this.input.mo260LT(-1);
            insn_format3rc_call_site_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format3rc_call_site_returnVar.tree, insn_format3rc_call_site_returnVar.start, insn_format3rc_call_site_returnVar.stop);
            return insn_format3rc_call_site_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format3rc_call_site_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format3rc_call_site_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format3rc_call_site_returnVar;
        }
    }

    public static class insn_format3rc_method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format3rc_method_return insn_format3rc_method() throws RecognitionException {
        insn_format3rc_method_return insn_format3rc_method_returnVar = new insn_format3rc_method_return();
        insn_format3rc_method_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT3rc_METHOD");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_reference");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule register_range");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 87, FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method5916));
            rewriteRuleTokenStream3.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format3rc_method5918));
            pushFollow(FOLLOW_register_range_in_insn_format3rc_method5920);
            register_range_return register_range = register_range();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(register_range.getTree());
            rewriteRuleTokenStream4.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format3rc_method5922));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format3rc_method5924));
            pushFollow(FOLLOW_method_reference_in_insn_format3rc_method5926);
            method_reference_return method_reference = method_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(method_reference.getTree());
            insn_format3rc_method_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format3rc_method_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(176, insn_format3rc_method_returnVar.start, "I_STATEMENT_FORMAT3rc_METHOD"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format3rc_method_returnVar.tree = commonTree;
            insn_format3rc_method_returnVar.stop = this.input.mo260LT(-1);
            insn_format3rc_method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format3rc_method_returnVar.tree, insn_format3rc_method_returnVar.start, insn_format3rc_method_returnVar.stop);
            return insn_format3rc_method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format3rc_method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format3rc_method_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format3rc_method_returnVar;
        }
    }

    public static class insn_format3rc_method_odex_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format3rc_method_odex_return insn_format3rc_method_odex() throws RecognitionException {
        insn_format3rc_method_odex_return insn_format3rc_method_odex_returnVar = new insn_format3rc_method_odex_return();
        insn_format3rc_method_odex_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            Token token = (Token) match(this.input, 88, f430xde5f9d6c);
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create(token));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format3rc_method_odex5960)));
            pushFollow(FOLLOW_register_list_in_insn_format3rc_method_odex5962);
            register_list_return register_list = register_list();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, register_list.getTree());
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format3rc_method_odex5964)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format3rc_method_odex5966)));
            pushFollow(FOLLOW_method_reference_in_insn_format3rc_method_odex5968);
            method_reference_return method_reference = method_reference();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, method_reference.getTree());
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format3rc_method_odex_returnVar.stop = this.input.mo260LT(-1);
            insn_format3rc_method_odex_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format3rc_method_odex_returnVar.tree, insn_format3rc_method_odex_returnVar.start, insn_format3rc_method_odex_returnVar.stop);
            return insn_format3rc_method_odex_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format3rc_method_odex_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format3rc_method_odex_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format3rc_method_odex_returnVar;
        }
    }

    public static class insn_format3rc_type_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format3rc_type_return insn_format3rc_type() throws RecognitionException {
        insn_format3rc_type_return insn_format3rc_type_returnVar = new insn_format3rc_type_return();
        insn_format3rc_type_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT3rc_TYPE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule nonvoid_type_descriptor");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule register_range");
        try {
            rewriteRuleTokenStream4.add((Token) match(this.input, 89, FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type5989));
            rewriteRuleTokenStream2.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format3rc_type5991));
            pushFollow(FOLLOW_register_range_in_insn_format3rc_type5993);
            register_range_return register_range = register_range();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(register_range.getTree());
            rewriteRuleTokenStream3.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format3rc_type5995));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format3rc_type5997));
            pushFollow(FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type5999);
            nonvoid_type_descriptor_return nonvoid_type_descriptor = nonvoid_type_descriptor();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(nonvoid_type_descriptor.getTree());
            insn_format3rc_type_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format3rc_type_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(177, insn_format3rc_type_returnVar.start, "I_STATEMENT_FORMAT3rc_TYPE"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream4.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format3rc_type_returnVar.tree = commonTree;
            insn_format3rc_type_returnVar.stop = this.input.mo260LT(-1);
            insn_format3rc_type_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format3rc_type_returnVar.tree, insn_format3rc_type_returnVar.start, insn_format3rc_type_returnVar.stop);
            return insn_format3rc_type_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format3rc_type_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format3rc_type_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format3rc_type_returnVar;
        }
    }

    public static class insn_format3rmi_method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format3rmi_method_return insn_format3rmi_method() throws RecognitionException {
        insn_format3rmi_method_return insn_format3rmi_method_returnVar = new insn_format3rmi_method_return();
        insn_format3rmi_method_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            Token token = (Token) match(this.input, 90, f431x4d3c4df1);
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create(token));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format3rmi_method6033)));
            pushFollow(FOLLOW_register_range_in_insn_format3rmi_method6035);
            register_range_return register_range = register_range();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, register_range.getTree());
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format3rmi_method6037)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format3rmi_method6039)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 43, FOLLOW_INLINE_INDEX_in_insn_format3rmi_method6041)));
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format3rmi_method_returnVar.stop = this.input.mo260LT(-1);
            insn_format3rmi_method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format3rmi_method_returnVar.tree, insn_format3rmi_method_returnVar.start, insn_format3rmi_method_returnVar.stop);
            return insn_format3rmi_method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format3rmi_method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format3rmi_method_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format3rmi_method_returnVar;
        }
    }

    public static class insn_format3rms_method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format3rms_method_return insn_format3rms_method() throws RecognitionException {
        insn_format3rms_method_return insn_format3rms_method_returnVar = new insn_format3rms_method_return();
        insn_format3rms_method_returnVar.start = this.input.mo260LT(1);
        try {
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            Token token = (Token) match(this.input, 91, f432x6766e23b);
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create(token));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format3rms_method6064)));
            pushFollow(FOLLOW_register_range_in_insn_format3rms_method6066);
            register_range_return register_range = register_range();
            this.state._fsp--;
            this.adaptor.addChild(commonTree, register_range.getTree());
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format3rms_method6068)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format3rms_method6070)));
            this.adaptor.addChild(commonTree, (CommonTree) this.adaptor.create((Token) match(this.input, 216, FOLLOW_VTABLE_INDEX_in_insn_format3rms_method6072)));
            throwOdexedInstructionException(this.input, token != null ? token.getText() : null);
            insn_format3rms_method_returnVar.stop = this.input.mo260LT(-1);
            insn_format3rms_method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format3rms_method_returnVar.tree, insn_format3rms_method_returnVar.start, insn_format3rms_method_returnVar.stop);
            return insn_format3rms_method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format3rms_method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format3rms_method_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format3rms_method_returnVar;
        }
    }

    public static class insn_format45cc_method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format45cc_method_return insn_format45cc_method() throws RecognitionException {
        insn_format45cc_method_return insn_format45cc_method_returnVar = new insn_format45cc_method_return();
        insn_format45cc_method_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT45cc_METHOD");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_reference");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule method_prototype");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule register_list");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 92, f433xfe7afe61));
            rewriteRuleTokenStream3.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format45cc_method6095));
            pushFollow(FOLLOW_register_list_in_insn_format45cc_method6097);
            register_list_return register_list = register_list();
            this.state._fsp--;
            rewriteRuleSubtreeStream3.add(register_list.getTree());
            rewriteRuleTokenStream4.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format45cc_method6099));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format45cc_method6101));
            pushFollow(FOLLOW_method_reference_in_insn_format45cc_method6103);
            method_reference_return method_reference = method_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(method_reference.getTree());
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format45cc_method6105));
            pushFollow(FOLLOW_method_prototype_in_insn_format45cc_method6107);
            method_prototype_return method_prototype = method_prototype();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(method_prototype.getTree());
            insn_format45cc_method_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format45cc_method_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(178, insn_format45cc_method_returnVar.start, "I_STATEMENT_FORMAT45cc_METHOD"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream3.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format45cc_method_returnVar.tree = commonTree;
            insn_format45cc_method_returnVar.stop = this.input.mo260LT(-1);
            insn_format45cc_method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format45cc_method_returnVar.tree, insn_format45cc_method_returnVar.start, insn_format45cc_method_returnVar.stop);
            return insn_format45cc_method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format45cc_method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format45cc_method_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format45cc_method_returnVar;
        }
    }

    public static class insn_format4rcc_method_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format4rcc_method_return insn_format4rcc_method() throws RecognitionException {
        insn_format4rcc_method_return insn_format4rcc_method_returnVar = new insn_format4rcc_method_return();
        insn_format4rcc_method_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token OPEN_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token CLOSE_BRACE");
        RewriteRuleTokenStream rewriteRuleTokenStream4 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT4rcc_METHOD");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule method_reference");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule method_prototype");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream3 = new RewriteRuleSubtreeStream(this.adaptor, "rule register_range");
        try {
            rewriteRuleTokenStream4.add((Token) match(this.input, 93, f434x9276718b));
            rewriteRuleTokenStream2.add((Token) match(this.input, 196, FOLLOW_OPEN_BRACE_in_insn_format4rcc_method6143));
            pushFollow(FOLLOW_register_range_in_insn_format4rcc_method6145);
            register_range_return register_range = register_range();
            this.state._fsp--;
            rewriteRuleSubtreeStream3.add(register_range.getTree());
            rewriteRuleTokenStream3.add((Token) match(this.input, 18, FOLLOW_CLOSE_BRACE_in_insn_format4rcc_method6147));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format4rcc_method6149));
            pushFollow(FOLLOW_method_reference_in_insn_format4rcc_method6151);
            method_reference_return method_reference = method_reference();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(method_reference.getTree());
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format4rcc_method6153));
            pushFollow(FOLLOW_method_prototype_in_insn_format4rcc_method6155);
            method_prototype_return method_prototype = method_prototype();
            this.state._fsp--;
            rewriteRuleSubtreeStream2.add(method_prototype.getTree());
            insn_format4rcc_method_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format4rcc_method_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(179, insn_format4rcc_method_returnVar.start, "I_STATEMENT_FORMAT4rcc_METHOD"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream4.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream3.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream2.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format4rcc_method_returnVar.tree = commonTree;
            insn_format4rcc_method_returnVar.stop = this.input.mo260LT(-1);
            insn_format4rcc_method_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format4rcc_method_returnVar.tree, insn_format4rcc_method_returnVar.start, insn_format4rcc_method_returnVar.stop);
            return insn_format4rcc_method_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format4rcc_method_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format4rcc_method_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format4rcc_method_returnVar;
        }
    }

    public static class insn_format51l_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_format51l_return insn_format51l() throws RecognitionException {
        insn_format51l_return insn_format51l_returnVar = new insn_format51l_return();
        insn_format51l_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token COMMA");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token REGISTER");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token INSTRUCTION_FORMAT51l");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule fixed_literal");
        try {
            rewriteRuleTokenStream3.add((Token) match(this.input, 94, FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l6189));
            rewriteRuleTokenStream2.add((Token) match(this.input, 204, FOLLOW_REGISTER_in_insn_format51l6191));
            rewriteRuleTokenStream.add((Token) match(this.input, 21, FOLLOW_COMMA_in_insn_format51l6193));
            pushFollow(FOLLOW_fixed_literal_in_insn_format51l6195);
            fixed_literal_return fixed_literal = fixed_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(fixed_literal.getTree());
            insn_format51l_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_format51l_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(180, insn_format51l_returnVar.start, "I_STATEMENT_FORMAT51l"), commonTree2);
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream3.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleTokenStream2.nextNode());
            this.adaptor.addChild(commonTree3, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree, commonTree3);
            insn_format51l_returnVar.tree = commonTree;
            insn_format51l_returnVar.stop = this.input.mo260LT(-1);
            insn_format51l_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_format51l_returnVar.tree, insn_format51l_returnVar.start, insn_format51l_returnVar.stop);
            return insn_format51l_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_format51l_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_format51l_returnVar.start, this.input.mo260LT(-1), e);
            return insn_format51l_returnVar;
        }
    }

    public static class insn_array_data_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_array_data_directive_return insn_array_data_directive() throws RecognitionException {
        int i;
        insn_array_data_directive_return insn_array_data_directive_returnVar = new insn_array_data_directive_return();
        insn_array_data_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token END_ARRAY_DATA_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token ARRAY_DATA_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule parsed_integer_literal");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule fixed_literal");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 7, FOLLOW_ARRAY_DATA_DIRECTIVE_in_insn_array_data_directive6222));
            pushFollow(FOLLOW_parsed_integer_literal_in_insn_array_data_directive6228);
            parsed_integer_literal_return parsed_integer_literal = parsed_integer_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(parsed_integer_literal.getTree());
            if (parsed_integer_literal != null) {
                parsed_integer_literal_return parsed_integer_literal_returnVar = parsed_integer_literal;
                i = parsed_integer_literal.value;
            } else {
                i = 0;
            }
            if (i != 4 && i != 8 && i != 1 && i != 2) {
                throw new SemanticException(this.input, insn_array_data_directive_returnVar.start, "Invalid element width: %d. Must be 1, 2, 4 or 8", Integer.valueOf(i));
            }
            while (true) {
                int LA = this.input.mo252LA(1);
                if ((LA < 11 || LA > 12) && LA != 15 && ((LA < 23 || LA > 24) && !((LA >= 39 && LA <= 40) || LA == 189 || LA == 194 || LA == 201 || LA == 207))) {
                    break;
                }
                pushFollow(FOLLOW_fixed_literal_in_insn_array_data_directive6240);
                fixed_literal_return fixed_literal = fixed_literal();
                this.state._fsp--;
                rewriteRuleSubtreeStream2.add(fixed_literal.getTree());
            }
            rewriteRuleTokenStream.add((Token) match(this.input, 26, FOLLOW_END_ARRAY_DATA_DIRECTIVE_in_insn_array_data_directive6243));
            insn_array_data_directive_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_array_data_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(143, insn_array_data_directive_returnVar.start, "I_STATEMENT_ARRAY_DATA"), commonTree2);
            CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor2 = this.adaptor;
            CommonTree commonTree5 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(103, "I_ARRAY_ELEMENT_SIZE"), commonTree4);
            this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, commonTree5);
            CommonTree commonTree6 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor3 = this.adaptor;
            CommonTree commonTree7 = (CommonTree) treeAdaptor3.becomeRoot((CommonTree) treeAdaptor3.create(102, "I_ARRAY_ELEMENTS"), commonTree6);
            while (rewriteRuleSubtreeStream2.hasNext()) {
                this.adaptor.addChild(commonTree7, rewriteRuleSubtreeStream2.nextTree());
            }
            rewriteRuleSubtreeStream2.reset();
            this.adaptor.addChild(commonTree3, commonTree7);
            this.adaptor.addChild(commonTree, commonTree3);
            insn_array_data_directive_returnVar.tree = commonTree;
            insn_array_data_directive_returnVar.stop = this.input.mo260LT(-1);
            insn_array_data_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_array_data_directive_returnVar.tree, insn_array_data_directive_returnVar.start, insn_array_data_directive_returnVar.stop);
            return insn_array_data_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_array_data_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_array_data_directive_returnVar.start, this.input.mo260LT(-1), e);
            return insn_array_data_directive_returnVar;
        }
    }

    public static class insn_packed_switch_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_packed_switch_directive_return insn_packed_switch_directive() throws RecognitionException {
        insn_packed_switch_directive_return insn_packed_switch_directive_returnVar = new insn_packed_switch_directive_return();
        insn_packed_switch_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token END_PACKED_SWITCH_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token PACKED_SWITCH_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule fixed_32bit_literal");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 198, f435xce30e181));
            pushFollow(FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive6295);
            fixed_32bit_literal_return fixed_32bit_literal = fixed_32bit_literal();
            this.state._fsp--;
            rewriteRuleSubtreeStream.add(fixed_32bit_literal.getTree());
            while (this.input.mo252LA(1) == 20) {
                pushFollow(FOLLOW_label_ref_in_insn_packed_switch_directive6301);
                label_ref_return label_ref = label_ref();
                this.state._fsp--;
                rewriteRuleSubtreeStream2.add(label_ref.getTree());
            }
            rewriteRuleTokenStream.add((Token) match(this.input, 30, f415xf8c31dc5));
            insn_packed_switch_directive_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_packed_switch_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(181, insn_packed_switch_directive_returnVar.start, "I_STATEMENT_PACKED_SWITCH"), commonTree2);
            CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor2 = this.adaptor;
            CommonTree commonTree5 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(132, insn_packed_switch_directive_returnVar.start, "I_PACKED_SWITCH_START_KEY"), commonTree4);
            this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream.nextTree());
            this.adaptor.addChild(commonTree3, commonTree5);
            CommonTree commonTree6 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor3 = this.adaptor;
            CommonTree commonTree7 = (CommonTree) treeAdaptor3.becomeRoot((CommonTree) treeAdaptor3.create(131, insn_packed_switch_directive_returnVar.start, "I_PACKED_SWITCH_ELEMENTS"), commonTree6);
            while (rewriteRuleSubtreeStream2.hasNext()) {
                this.adaptor.addChild(commonTree7, rewriteRuleSubtreeStream2.nextTree());
            }
            rewriteRuleSubtreeStream2.reset();
            this.adaptor.addChild(commonTree3, commonTree7);
            this.adaptor.addChild(commonTree, commonTree3);
            insn_packed_switch_directive_returnVar.tree = commonTree;
            insn_packed_switch_directive_returnVar.stop = this.input.mo260LT(-1);
            insn_packed_switch_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
            this.adaptor.setTokenBoundaries(insn_packed_switch_directive_returnVar.tree, insn_packed_switch_directive_returnVar.start, insn_packed_switch_directive_returnVar.stop);
            return insn_packed_switch_directive_returnVar;
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_packed_switch_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_packed_switch_directive_returnVar.start, this.input.mo260LT(-1), e);
            return insn_packed_switch_directive_returnVar;
        }
    }

    public static class insn_sparse_switch_directive_return extends ParserRuleReturnScope {
        CommonTree tree;

        @Override // org.antlr.runtime.ParserRuleReturnScope, org.antlr.runtime.RuleReturnScope
        public CommonTree getTree() {
            return this.tree;
        }
    }

    public final insn_sparse_switch_directive_return insn_sparse_switch_directive() throws RecognitionException {
        insn_sparse_switch_directive_return insn_sparse_switch_directive_returnVar = new insn_sparse_switch_directive_return();
        insn_sparse_switch_directive_returnVar.start = this.input.mo260LT(1);
        RewriteRuleTokenStream rewriteRuleTokenStream = new RewriteRuleTokenStream(this.adaptor, "token ARROW");
        RewriteRuleTokenStream rewriteRuleTokenStream2 = new RewriteRuleTokenStream(this.adaptor, "token SPARSE_SWITCH_DIRECTIVE");
        RewriteRuleTokenStream rewriteRuleTokenStream3 = new RewriteRuleTokenStream(this.adaptor, "token END_SPARSE_SWITCH_DIRECTIVE");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream = new RewriteRuleSubtreeStream(this.adaptor, "rule fixed_32bit_literal");
        RewriteRuleSubtreeStream rewriteRuleSubtreeStream2 = new RewriteRuleSubtreeStream(this.adaptor, "rule label_ref");
        try {
            rewriteRuleTokenStream2.add((Token) match(this.input, 210, f437x94d87beb));
            while (true) {
                int LA = this.input.mo252LA(1);
                if ((LA < 11 || LA > 12) && LA != 15 && ((LA < 39 || LA > 40) && LA != 189 && LA != 194 && LA != 201 && LA != 207)) {
                    break;
                }
                pushFollow(FOLLOW_fixed_32bit_literal_in_insn_sparse_switch_directive6389);
                fixed_32bit_literal_return fixed_32bit_literal = fixed_32bit_literal();
                this.state._fsp--;
                rewriteRuleSubtreeStream.add(fixed_32bit_literal.getTree());
                rewriteRuleTokenStream.add((Token) match(this.input, 9, FOLLOW_ARROW_in_insn_sparse_switch_directive6391));
                pushFollow(FOLLOW_label_ref_in_insn_sparse_switch_directive6393);
                label_ref_return label_ref = label_ref();
                this.state._fsp--;
                rewriteRuleSubtreeStream2.add(label_ref.getTree());
            }
            rewriteRuleTokenStream3.add((Token) match(this.input, 32, f416xbf6ab82f));
            insn_sparse_switch_directive_returnVar.tree = null;
            new RewriteRuleSubtreeStream(this.adaptor, "rule retval", insn_sparse_switch_directive_returnVar.getTree());
            CommonTree commonTree = (CommonTree) this.adaptor.nil();
            CommonTree commonTree2 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor = this.adaptor;
            CommonTree commonTree3 = (CommonTree) treeAdaptor.becomeRoot((CommonTree) treeAdaptor.create(182, insn_sparse_switch_directive_returnVar.start, "I_STATEMENT_SPARSE_SWITCH"), commonTree2);
            CommonTree commonTree4 = (CommonTree) this.adaptor.nil();
            TreeAdaptor treeAdaptor2 = this.adaptor;
            CommonTree commonTree5 = (CommonTree) treeAdaptor2.becomeRoot((CommonTree) treeAdaptor2.create(142, insn_sparse_switch_directive_returnVar.start, "I_SPARSE_SWITCH_ELEMENTS"), commonTree4);
            while (true) {
                if (rewriteRuleSubtreeStream2.hasNext() || rewriteRuleSubtreeStream.hasNext()) {
                    this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream.nextTree());
                    this.adaptor.addChild(commonTree5, rewriteRuleSubtreeStream2.nextTree());
                } else {
                    rewriteRuleSubtreeStream2.reset();
                    rewriteRuleSubtreeStream.reset();
                    this.adaptor.addChild(commonTree3, commonTree5);
                    this.adaptor.addChild(commonTree, commonTree3);
                    insn_sparse_switch_directive_returnVar.tree = commonTree;
                    insn_sparse_switch_directive_returnVar.stop = this.input.mo260LT(-1);
                    insn_sparse_switch_directive_returnVar.tree = (CommonTree) this.adaptor.rulePostProcessing(commonTree);
                    this.adaptor.setTokenBoundaries(insn_sparse_switch_directive_returnVar.tree, insn_sparse_switch_directive_returnVar.start, insn_sparse_switch_directive_returnVar.stop);
                    return insn_sparse_switch_directive_returnVar;
                }
            }
        } catch (RecognitionException e) {
            reportError(e);
            recover(this.input, e);
            insn_sparse_switch_directive_returnVar.tree = (CommonTree) this.adaptor.errorNode(this.input, insn_sparse_switch_directive_returnVar.start, this.input.mo260LT(-1), e);
            return insn_sparse_switch_directive_returnVar;
        }
    }

    protected class DFA31 extends DFA {
        public DFA31(BaseRecognizer baseRecognizer) {
            this.recognizer = baseRecognizer;
            this.decisionNumber = 31;
            this.eot = smaliParser.DFA31_eot;
            this.eof = smaliParser.DFA31_eof;
            this.min = smaliParser.DFA31_min;
            this.max = smaliParser.DFA31_max;
            this.accept = smaliParser.DFA31_accept;
            this.special = smaliParser.DFA31_special;
            this.transition = smaliParser.DFA31_transition;
        }

        @Override // org.antlr.runtime.DFA
        public String getDescription() {
            return "725:7: ( member_name COLON nonvoid_type_descriptor -> ^( I_ENCODED_FIELD ( reference_type_descriptor )? member_name nonvoid_type_descriptor ) | member_name method_prototype -> ^( I_ENCODED_METHOD ( reference_type_descriptor )? member_name method_prototype ) )";
        }
    }

    protected class DFA41 extends DFA {
        public DFA41(BaseRecognizer baseRecognizer) {
            this.recognizer = baseRecognizer;
            this.decisionNumber = 41;
            this.eot = smaliParser.DFA41_eot;
            this.eof = smaliParser.DFA41_eof;
            this.min = smaliParser.DFA41_min;
            this.max = smaliParser.DFA41_max;
            this.accept = smaliParser.DFA41_accept;
            this.special = smaliParser.DFA41_special;
            this.transition = smaliParser.DFA41_transition;
        }

        @Override // org.antlr.runtime.DFA
        public String getDescription() {
            return "767:1: verification_error_reference : ( CLASS_DESCRIPTOR | field_reference | method_reference );";
        }
    }

    protected class DFA43 extends DFA {
        public DFA43(BaseRecognizer baseRecognizer) {
            this.recognizer = baseRecognizer;
            this.decisionNumber = 43;
            this.eot = smaliParser.DFA43_eot;
            this.eof = smaliParser.DFA43_eof;
            this.min = smaliParser.DFA43_min;
            this.max = smaliParser.DFA43_max;
            this.accept = smaliParser.DFA43_accept;
            this.special = smaliParser.DFA43_special;
            this.transition = smaliParser.DFA43_transition;
        }

        @Override // org.antlr.runtime.DFA
        public String getDescription() {
            return "()* loopback of 785:5: ({...}? annotation )*";
        }

        @Override // org.antlr.runtime.DFA
        public int specialStateTransition(int i, IntStream intStream) throws NoViableAltException {
            TokenStream tokenStream = (TokenStream) intStream;
            if (i == 0) {
                tokenStream.mo252LA(1);
                int index = tokenStream.index();
                tokenStream.rewind();
                int i2 = tokenStream.mo252LA(1) == 5 ? 71 : 1;
                tokenStream.seek(index);
                return i2;
            }
            NoViableAltException noViableAltException = new NoViableAltException(getDescription(), 43, i, tokenStream);
            error(noViableAltException);
            throw noViableAltException;
        }
    }
}
