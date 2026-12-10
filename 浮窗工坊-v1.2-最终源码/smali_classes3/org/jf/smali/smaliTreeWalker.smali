.class public Lorg/jf/smali/smaliTreeWalker;
.super Lorg/antlr/runtime/tree/TreeParser;
.source "smaliTreeWalker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/smali/smaliTreeWalker$subannotation_return;,
        Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;,
        Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;,
        Lorg/jf/smali/smaliTreeWalker$instruction_return;,
        Lorg/jf/smali/smaliTreeWalker$register_range_return;,
        Lorg/jf/smali/smaliTreeWalker$register_list_return;,
        Lorg/jf/smali/smaliTreeWalker$registers_directive_return;,
        Lorg/jf/smali/smaliTreeWalker$field_reference_return;,
        Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;,
        Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;,
        Lorg/jf/smali/smaliTreeWalker$method_scope;,
        Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;,
        Lorg/jf/smali/smaliTreeWalker$class_spec_return;,
        Lorg/jf/smali/smaliTreeWalker$header_return;
    }
.end annotation


# static fields
.field public static final ACCESS_SPEC:I = 0x4

.field public static final ANNOTATION_DIRECTIVE:I = 0x5

.field public static final ANNOTATION_VISIBILITY:I = 0x6

.field public static final ARRAY_DATA_DIRECTIVE:I = 0x7

.field public static final ARRAY_TYPE_PREFIX:I = 0x8

.field public static final ARROW:I = 0x9

.field public static final AT:I = 0xa

.field public static final BOOL_LITERAL:I = 0xb

.field public static final BYTE_LITERAL:I = 0xc

.field public static final CATCHALL_DIRECTIVE:I = 0xd

.field public static final CATCH_DIRECTIVE:I = 0xe

.field public static final CHAR_LITERAL:I = 0xf

.field public static final CLASS_DESCRIPTOR:I = 0x10

.field public static final CLASS_DIRECTIVE:I = 0x11

.field public static final CLOSE_BRACE:I = 0x12

.field public static final CLOSE_PAREN:I = 0x13

.field public static final COLON:I = 0x14

.field public static final COMMA:I = 0x15

.field public static final DOTDOT:I = 0x16

.field public static final DOUBLE_LITERAL:I = 0x17

.field public static final DOUBLE_LITERAL_OR_ID:I = 0x18

.field public static final END_ANNOTATION_DIRECTIVE:I = 0x19

.field public static final END_ARRAY_DATA_DIRECTIVE:I = 0x1a

.field public static final END_FIELD_DIRECTIVE:I = 0x1b

.field public static final END_LOCAL_DIRECTIVE:I = 0x1c

.field public static final END_METHOD_DIRECTIVE:I = 0x1d

.field public static final END_PACKED_SWITCH_DIRECTIVE:I = 0x1e

.field public static final END_PARAMETER_DIRECTIVE:I = 0x1f

.field public static final END_SPARSE_SWITCH_DIRECTIVE:I = 0x20

.field public static final END_SUBANNOTATION_DIRECTIVE:I = 0x21

.field public static final ENUM_DIRECTIVE:I = 0x22

.field public static final EOF:I = -0x1

.field public static final EPILOGUE_DIRECTIVE:I = 0x23

.field public static final EQUAL:I = 0x24

.field public static final FIELD_DIRECTIVE:I = 0x25

.field public static final FIELD_OFFSET:I = 0x26

.field public static final FLOAT_LITERAL:I = 0x27

.field public static final FLOAT_LITERAL_OR_ID:I = 0x28

.field public static final FOLLOW_ACCESS_SPEC_in_access_list265:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_ACCESS_SPEC_in_access_or_restriction_list326:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_ANNOTATION_VISIBILITY_in_annotation3996:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor3548:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_BOOL_LITERAL_in_bool_literal3912:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_BYTE_LITERAL_in_byte_literal3833:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CHAR_LITERAL_in_char_literal3878:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_array_descriptor3580:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_class_spec110:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_implements_spec154:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor3606:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor3635:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_subannotation4060:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_super_spec132:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference2005:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_DOUBLE_LITERAL_in_double_literal3863:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_FLOAT_LITERAL_in_float_literal3848:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_HIDDENAPI_RESTRICTION_in_access_or_restriction_list356:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t2316:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x2343:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n2368:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x2397:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT12x_in_insn_format12x2424:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc2457:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t2486:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2553:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2586:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string2616:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type2645:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih2674:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh2703:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s2732:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t2761:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b2790:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type2868:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22s_in_insn_format22s2903:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t2938:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x2973:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x3006:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t3043:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c3070:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT31i_in_insn_format31i3099:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t3128:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x3157:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3195:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_insn_format35c_method3224:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type3253:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3287:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method3316:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type3345:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_insn_format45cc_method3374:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_insn_format4rcc_method3405:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l_type3436:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INTEGER_LITERAL_in_integer_literal3788:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ACCESS_LIST_in_access_list247:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ACCESS_OR_RESTRICTION_LIST_in_access_or_restriction_list308:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ANNOTATIONS_in_annotations3962:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ANNOTATION_ELEMENT_in_annotation_element4019:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ANNOTATION_in_annotation3994:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ARRAY_ELEMENTS_in_array_elements905:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ARRAY_ELEMENT_SIZE_in_insn_array_data_directive3466:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CALL_SITE_EXTRA_ARGUMENTS_in_call_site_extra_arguments1868:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CALL_SITE_REFERENCE_in_call_site_reference1300:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CATCHALL_in_catchall_directive1588:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CATCHES_in_catches1540:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CATCH_in_catch_directive1558:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CLASS_DEF_in_smali_file52:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_ARRAY_in_array_literal3934:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_ENUM_in_enum_literal4156:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_FIELD_in_field_literal4110:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_METHOD_HANDLE_in_method_handle_literal1391:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_METHOD_in_method_literal4133:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_END_LOCAL_in_end_local1768:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_EPILOGUE_in_epilogue1823:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_FIELDS_in_fields405:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_FIELD_INITIAL_VALUE_in_field_initial_value515:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_FIELD_TYPE_in_field487:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_FIELD_in_field480:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_IMPLEMENTS_in_implements_spec152:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_LABEL_in_label_def1512:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_LINE_in_line1707:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_LOCALS_in_registers_directive1474:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_LOCAL_in_local1727:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_METHODS_in_methods446:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_METHOD_PROTOTYPE_in_method_prototype1207:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_METHOD_RETURN_TYPE_in_method_prototype1210:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_METHOD_in_method1058:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ORDERED_METHOD_ITEMS_in_ordered_method_items1887:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PACKED_SWITCH_ELEMENTS_in_packed_switch_elements950:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PACKED_SWITCH_START_KEY_in_insn_packed_switch_directive3496:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PARAMETERS_in_parameters1617:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PARAMETER_in_parameter1636:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PROLOGUE_in_prologue1807:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_REGISTERS_in_registers_directive1462:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_REGISTER_LIST_in_register_list1939:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_REGISTER_RANGE_in_register_range1973:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_RESTART_LOCAL_in_restart_local1788:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SOURCE_in_source1840:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SOURCE_in_source_spec213:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SPARSE_SWITCH_ELEMENTS_in_sparse_switch_elements994:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_ARRAY_DATA_in_insn_array_data_directive3463:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT10t_in_insn_format10t2314:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT10x_in_insn_format10x2341:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT11n_in_insn_format11n2366:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT11x_in_insn_format11x2395:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT12x_in_insn_format12x2422:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT20bc_in_insn_format20bc2455:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT20t_in_insn_format20t2484:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_FIELD_in_insn_format21c_field2511:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2548:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2581:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_STRING_in_insn_format21c_string2614:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_TYPE_in_insn_format21c_type2643:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21ih_in_insn_format21ih2672:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21lh_in_insn_format21lh2701:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21s_in_insn_format21s2730:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21t_in_insn_format21t2759:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22b_in_insn_format22b2788:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22c_FIELD_in_insn_format22c_field2823:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22c_TYPE_in_insn_format22c_type2866:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22s_in_insn_format22s2901:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22t_in_insn_format22t2936:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22x_in_insn_format22x2971:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT23x_in_insn_format23x3004:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT30t_in_insn_format30t3041:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT31c_in_insn_format31c3068:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT31i_in_insn_format31i3097:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT31t_in_insn_format31t3126:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT32x_in_insn_format32x3155:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3193:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT35c_METHOD_in_insn_format35c_method3222:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT35c_TYPE_in_insn_format35c_type3251:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3285:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT3rc_METHOD_in_insn_format3rc_method3314:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT3rc_TYPE_in_insn_format3rc_type3343:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT45cc_METHOD_in_insn_format45cc_method3372:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT4rcc_METHOD_in_insn_format4rcc_method3403:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT51l_in_insn_format51l_type3434:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_PACKED_SWITCH_in_insn_packed_switch_directive3493:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_SPARSE_SWITCH_in_insn_sparse_switch_directive3525:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SUBANNOTATION_in_subannotation4050:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SUPER_in_super_spec130:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_LONG_LITERAL_in_long_literal3803:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_NULL_LITERAL_in_literal611:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_NULL_LITERAL_in_local1733:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_PRIMITIVE_TYPE_in_array_descriptor3552:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor3598:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_end_local1770:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format11n2370:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format11x2399:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format12x2428:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format12x2432:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_field2523:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_method_handle2556:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_method_type2589:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_string2618:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_type2647:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21ih2676:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21lh2705:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21s2734:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21t2763:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22b2794:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22b2798:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22c_field2837:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22c_field2841:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22c_type2872:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22c_type2876:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22s2907:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22s2911:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22t2942:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22t2946:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22x2977:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22x2981:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format23x3010:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format23x3014:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format23x3018:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format31c3072:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format31i3101:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format31t3130:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format32x3161:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format32x3165:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format51l_type3438:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_local1729:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_parameter1638:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_register_list1948:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_register_range1978:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_register_range1982:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_restart_local1790:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SHORT_LITERAL_in_short_literal3818:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_annotation_element4021:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_call_site_reference1304:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_field482:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_field_reference1434:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_label_def1514:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_label_ref1914:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_method_name_and_prototype1233:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_method_reference1412:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_STRING_LITERAL_in_string_literal3893:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_VERIFICATION_ERROR_TYPE_in_verification_error_type2042:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_VOID_TYPE_in_type_descriptor3663:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_access_list_in_class_spec112:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_access_or_restriction_list_in_field484:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_access_or_restriction_list_in_method1074:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotation_element_in_subannotation4071:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotation_in_annotations3965:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotations_in_field494:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotations_in_method1183:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotations_in_parameter1643:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotations_in_smali_file60:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_array_descriptor_in_nonvoid_type_descriptor3614:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_array_descriptor_in_reference_type_descriptor3643:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_array_elements_in_insn_array_data_directive3471:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_array_literal_in_literal627:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_bool_literal_in_fixed_32bit_literal883:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_bool_literal_in_fixed_64bit_literal818:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_bool_literal_in_fixed_64bit_literal_number747:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_bool_literal_in_literal603:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_fixed_32bit_literal859:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_fixed_64bit_literal786:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_fixed_64bit_literal_number715:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_integral_literal3772:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_literal563:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_short_integral_literal3729:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_call_site_extra_arguments_in_call_site_reference1320:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_call_site_reference_in_insn_format35c_call_site3199:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_call_site_reference_in_insn_format3rc_call_site3291:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_catch_directive_in_catches1542:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_catchall_directive_in_catches1545:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_catches_in_method1166:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_fixed_32bit_literal875:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_fixed_64bit_literal810:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_fixed_64bit_literal_number739:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_literal587:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_short_integral_literal3721:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_class_spec_in_header85:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_debug_directive_in_ordered_method_items1898:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_double_literal_in_fixed_64bit_literal802:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_double_literal_in_fixed_64bit_literal_number731:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_double_literal_in_literal579:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_end_local_in_debug_directive1672:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_enum_literal_in_literal659:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_epilogue_in_debug_directive1690:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_in_fields414:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_initial_value_in_field492:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_literal_in_literal643:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_enum_literal4158:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_field_literal4112:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_insn_format21c_field2525:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_insn_format22c_field2843:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_method_handle_reference1370:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_verification_error_reference2015:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fields_in_smali_file58:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_32bit_literal_in_insn_format21ih2678:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_32bit_literal_in_insn_format31i3103:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive3498:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_32bit_literal_in_sparse_switch_elements1004:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_64bit_literal_in_insn_format21lh2707:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_64bit_literal_in_insn_format51l_type3440:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_64bit_literal_number_in_array_elements914:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_float_literal_in_fixed_32bit_literal867:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_float_literal_in_fixed_64bit_literal794:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_float_literal_in_fixed_64bit_literal_number723:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_float_literal_in_literal571:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_header_in_smali_file54:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_implements_list_in_header90:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_implements_spec_in_implements_list184:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_array_data_directive_in_instruction2278:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format10t_in_instruction2056:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format10x_in_instruction2062:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format11n_in_instruction2068:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format11x_in_instruction2074:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format12x_in_instruction2080:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format20bc_in_instruction2086:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format20t_in_instruction2092:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_field_in_instruction2098:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_method_handle_in_instruction2104:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_method_type_in_instruction2110:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_string_in_instruction2116:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_type_in_instruction2122:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21ih_in_instruction2128:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21lh_in_instruction2134:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21s_in_instruction2140:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21t_in_instruction2146:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22b_in_instruction2152:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22c_field_in_instruction2158:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22c_type_in_instruction2164:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22s_in_instruction2170:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22t_in_instruction2176:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22x_in_instruction2182:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format23x_in_instruction2188:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format30t_in_instruction2194:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format31c_in_instruction2200:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format31i_in_instruction2206:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format31t_in_instruction2212:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format32x_in_instruction2218:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format35c_call_site_in_instruction2224:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format35c_method_in_instruction2230:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format35c_type_in_instruction2236:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format3rc_call_site_in_instruction2242:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format3rc_method_in_instruction2248:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format3rc_type_in_instruction2254:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format45cc_method_in_instruction2260:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format4rcc_method_in_instruction2266:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format51l_type_in_instruction2272:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_packed_switch_directive_in_instruction2284:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_sparse_switch_directive_in_instruction2290:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_instruction_in_ordered_method_items1894:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_fixed_32bit_literal835:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_fixed_64bit_literal762:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_fixed_64bit_literal_number691:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_integral_literal3756:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_literal539:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_short_integral_literal3701:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integral_literal_in_line1709:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_def_in_ordered_method_items1890:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catch_directive1564:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catch_directive1568:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catch_directive1572:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catchall_directive1592:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catchall_directive1596:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catchall_directive1600:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format10t2318:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format20t2488:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format21t2765:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format22t2948:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format30t3045:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format31t3132:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_packed_switch_elements959:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_sparse_switch_elements1006:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_line_in_debug_directive1660:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_literal_in_annotation_element4023:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_literal_in_array_literal3937:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_literal_in_call_site_extra_arguments1871:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_literal_in_field_initial_value517:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_local_in_debug_directive1666:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_fixed_32bit_literal843:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_fixed_64bit_literal770:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_fixed_64bit_literal_number699:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_integral_literal3744:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_literal547:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_short_integral_literal3689:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_handle_literal_in_literal667:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_handle_reference_in_insn_format21c_method_handle2558:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_handle_reference_in_method_handle_literal1393:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_handle_type_in_method_handle_reference1367:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_in_methods455:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_literal_in_literal651:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_name_and_prototype_in_method1066:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_call_site_reference1310:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_insn_format21c_method_type2591:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_insn_format45cc_method3380:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_insn_format4rcc_method3411:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_literal675:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_method_name_and_prototype1235:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_method_reference1414:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_call_site_reference1322:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_insn_format35c_method3228:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_insn_format3rc_method3320:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_insn_format45cc_method3378:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_insn_format4rcc_method3409:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_method_handle_reference1374:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_method_literal4135:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_verification_error_reference2025:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_type_list_in_method_prototype1215:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_methods_in_smali_file56:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_catch_directive1560:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_field489:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_field_reference1436:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type2649:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type2878:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type3257:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type3349:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_local1742:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_method_type_list1269:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_type_descriptor3671:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_ordered_method_items_in_method1158:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_packed_switch_elements_in_insn_packed_switch_directive3501:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_parameter_in_parameters1620:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_parameters_in_method1174:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_prologue_in_debug_directive1684:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_reference_type_descriptor_in_field_reference1431:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_reference_type_descriptor_in_method_reference1409:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_list_in_insn_format35c_call_site3197:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_list_in_insn_format35c_method3226:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_list_in_insn_format35c_type3255:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_list_in_insn_format45cc_method3376:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_range_in_insn_format3rc_call_site3289:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_range_in_insn_format3rc_method3318:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_range_in_insn_format3rc_type3347:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_range_in_insn_format4rcc_method3407:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_registers_directive_in_method1101:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_restart_local_in_debug_directive1678:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_set_in_insn_format21c_field2515:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_set_in_insn_format22c_field2827:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_set_in_method_handle_type1342:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_array_data_directive3468:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_format11n2372:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_format21s2736:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_format22b2800:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_format22s2913:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_registers_directive1492:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_fixed_32bit_literal851:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_fixed_64bit_literal778:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_fixed_64bit_literal_number707:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_integral_literal3764:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_literal555:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_short_integral_literal3713:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_source_in_debug_directive1696:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_source_spec_in_header92:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_sparse_switch_elements_in_insn_sparse_switch_directive3527:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_call_site_reference1308:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_insn_format21c_string2620:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_insn_format31c3074:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_literal595:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_local1739:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_local1747:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_parameter1640:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_source1842:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_source_spec215:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_subannotation_in_annotation3998:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_subannotation_in_literal635:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_super_spec_in_header87:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_type_descriptor_in_literal619:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_type_descriptor_in_method_prototype1212:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_verification_error_reference_in_insn_format20bc2461:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_verification_error_type_in_insn_format20bc2459:Lorg/antlr/runtime/BitSet;

.field public static final HIDDENAPI_RESTRICTION:I = 0x29

.field public static final IMPLEMENTS_DIRECTIVE:I = 0x2a

.field public static final INLINE_INDEX:I = 0x2b

.field public static final INSTRUCTION_FORMAT10t:I = 0x2c

.field public static final INSTRUCTION_FORMAT10x:I = 0x2d

.field public static final INSTRUCTION_FORMAT10x_ODEX:I = 0x2e

.field public static final INSTRUCTION_FORMAT11n:I = 0x2f

.field public static final INSTRUCTION_FORMAT11x:I = 0x30

.field public static final INSTRUCTION_FORMAT12x:I = 0x31

.field public static final INSTRUCTION_FORMAT12x_OR_ID:I = 0x32

.field public static final INSTRUCTION_FORMAT20bc:I = 0x33

.field public static final INSTRUCTION_FORMAT20t:I = 0x34

.field public static final INSTRUCTION_FORMAT21c_FIELD:I = 0x35

.field public static final INSTRUCTION_FORMAT21c_FIELD_ODEX:I = 0x36

.field public static final INSTRUCTION_FORMAT21c_METHOD_HANDLE:I = 0x37

.field public static final INSTRUCTION_FORMAT21c_METHOD_TYPE:I = 0x38

.field public static final INSTRUCTION_FORMAT21c_STRING:I = 0x39

.field public static final INSTRUCTION_FORMAT21c_TYPE:I = 0x3a

.field public static final INSTRUCTION_FORMAT21ih:I = 0x3b

.field public static final INSTRUCTION_FORMAT21lh:I = 0x3c

.field public static final INSTRUCTION_FORMAT21s:I = 0x3d

.field public static final INSTRUCTION_FORMAT21t:I = 0x3e

.field public static final INSTRUCTION_FORMAT22b:I = 0x3f

.field public static final INSTRUCTION_FORMAT22c_FIELD:I = 0x40

.field public static final INSTRUCTION_FORMAT22c_FIELD_ODEX:I = 0x41

.field public static final INSTRUCTION_FORMAT22c_TYPE:I = 0x42

.field public static final INSTRUCTION_FORMAT22cs_FIELD:I = 0x43

.field public static final INSTRUCTION_FORMAT22s:I = 0x44

.field public static final INSTRUCTION_FORMAT22s_OR_ID:I = 0x45

.field public static final INSTRUCTION_FORMAT22t:I = 0x46

.field public static final INSTRUCTION_FORMAT22x:I = 0x47

.field public static final INSTRUCTION_FORMAT23x:I = 0x48

.field public static final INSTRUCTION_FORMAT30t:I = 0x49

.field public static final INSTRUCTION_FORMAT31c:I = 0x4a

.field public static final INSTRUCTION_FORMAT31i:I = 0x4b

.field public static final INSTRUCTION_FORMAT31i_OR_ID:I = 0x4c

.field public static final INSTRUCTION_FORMAT31t:I = 0x4d

.field public static final INSTRUCTION_FORMAT32x:I = 0x4e

.field public static final INSTRUCTION_FORMAT35c_CALL_SITE:I = 0x4f

.field public static final INSTRUCTION_FORMAT35c_METHOD:I = 0x50

.field public static final INSTRUCTION_FORMAT35c_METHOD_ODEX:I = 0x51

.field public static final INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE:I = 0x52

.field public static final INSTRUCTION_FORMAT35c_TYPE:I = 0x53

.field public static final INSTRUCTION_FORMAT35mi_METHOD:I = 0x54

.field public static final INSTRUCTION_FORMAT35ms_METHOD:I = 0x55

.field public static final INSTRUCTION_FORMAT3rc_CALL_SITE:I = 0x56

.field public static final INSTRUCTION_FORMAT3rc_METHOD:I = 0x57

.field public static final INSTRUCTION_FORMAT3rc_METHOD_ODEX:I = 0x58

.field public static final INSTRUCTION_FORMAT3rc_TYPE:I = 0x59

.field public static final INSTRUCTION_FORMAT3rmi_METHOD:I = 0x5a

.field public static final INSTRUCTION_FORMAT3rms_METHOD:I = 0x5b

.field public static final INSTRUCTION_FORMAT45cc_METHOD:I = 0x5c

.field public static final INSTRUCTION_FORMAT4rcc_METHOD:I = 0x5d

.field public static final INSTRUCTION_FORMAT51l:I = 0x5e

.field public static final INTEGER_LITERAL:I = 0x5f

.field public static final INVALID_TOKEN:I = 0x60

.field public static final I_ACCESS_LIST:I = 0x61

.field public static final I_ACCESS_OR_RESTRICTION_LIST:I = 0x62

.field public static final I_ANNOTATION:I = 0x63

.field public static final I_ANNOTATIONS:I = 0x64

.field public static final I_ANNOTATION_ELEMENT:I = 0x65

.field public static final I_ARRAY_ELEMENTS:I = 0x66

.field public static final I_ARRAY_ELEMENT_SIZE:I = 0x67

.field public static final I_CALL_SITE_EXTRA_ARGUMENTS:I = 0x68

.field public static final I_CALL_SITE_REFERENCE:I = 0x69

.field public static final I_CATCH:I = 0x6a

.field public static final I_CATCHALL:I = 0x6b

.field public static final I_CATCHES:I = 0x6c

.field public static final I_CLASS_DEF:I = 0x6d

.field public static final I_ENCODED_ARRAY:I = 0x6e

.field public static final I_ENCODED_ENUM:I = 0x6f

.field public static final I_ENCODED_FIELD:I = 0x70

.field public static final I_ENCODED_METHOD:I = 0x71

.field public static final I_ENCODED_METHOD_HANDLE:I = 0x72

.field public static final I_END_LOCAL:I = 0x73

.field public static final I_EPILOGUE:I = 0x74

.field public static final I_FIELD:I = 0x75

.field public static final I_FIELDS:I = 0x76

.field public static final I_FIELD_INITIAL_VALUE:I = 0x77

.field public static final I_FIELD_TYPE:I = 0x78

.field public static final I_IMPLEMENTS:I = 0x79

.field public static final I_LABEL:I = 0x7a

.field public static final I_LINE:I = 0x7b

.field public static final I_LOCAL:I = 0x7c

.field public static final I_LOCALS:I = 0x7d

.field public static final I_METHOD:I = 0x7e

.field public static final I_METHODS:I = 0x7f

.field public static final I_METHOD_PROTOTYPE:I = 0x80

.field public static final I_METHOD_RETURN_TYPE:I = 0x81

.field public static final I_ORDERED_METHOD_ITEMS:I = 0x82

.field public static final I_PACKED_SWITCH_ELEMENTS:I = 0x83

.field public static final I_PACKED_SWITCH_START_KEY:I = 0x84

.field public static final I_PARAMETER:I = 0x85

.field public static final I_PARAMETERS:I = 0x86

.field public static final I_PARAMETER_NOT_SPECIFIED:I = 0x87

.field public static final I_PROLOGUE:I = 0x88

.field public static final I_REGISTERS:I = 0x89

.field public static final I_REGISTER_LIST:I = 0x8a

.field public static final I_REGISTER_RANGE:I = 0x8b

.field public static final I_RESTART_LOCAL:I = 0x8c

.field public static final I_SOURCE:I = 0x8d

.field public static final I_SPARSE_SWITCH_ELEMENTS:I = 0x8e

.field public static final I_STATEMENT_ARRAY_DATA:I = 0x8f

.field public static final I_STATEMENT_FORMAT10t:I = 0x90

.field public static final I_STATEMENT_FORMAT10x:I = 0x91

.field public static final I_STATEMENT_FORMAT11n:I = 0x92

.field public static final I_STATEMENT_FORMAT11x:I = 0x93

.field public static final I_STATEMENT_FORMAT12x:I = 0x94

.field public static final I_STATEMENT_FORMAT20bc:I = 0x95

.field public static final I_STATEMENT_FORMAT20t:I = 0x96

.field public static final I_STATEMENT_FORMAT21c_FIELD:I = 0x97

.field public static final I_STATEMENT_FORMAT21c_METHOD_HANDLE:I = 0x98

.field public static final I_STATEMENT_FORMAT21c_METHOD_TYPE:I = 0x99

.field public static final I_STATEMENT_FORMAT21c_STRING:I = 0x9a

.field public static final I_STATEMENT_FORMAT21c_TYPE:I = 0x9b

.field public static final I_STATEMENT_FORMAT21ih:I = 0x9c

.field public static final I_STATEMENT_FORMAT21lh:I = 0x9d

.field public static final I_STATEMENT_FORMAT21s:I = 0x9e

.field public static final I_STATEMENT_FORMAT21t:I = 0x9f

.field public static final I_STATEMENT_FORMAT22b:I = 0xa0

.field public static final I_STATEMENT_FORMAT22c_FIELD:I = 0xa1

.field public static final I_STATEMENT_FORMAT22c_TYPE:I = 0xa2

.field public static final I_STATEMENT_FORMAT22s:I = 0xa3

.field public static final I_STATEMENT_FORMAT22t:I = 0xa4

.field public static final I_STATEMENT_FORMAT22x:I = 0xa5

.field public static final I_STATEMENT_FORMAT23x:I = 0xa6

.field public static final I_STATEMENT_FORMAT30t:I = 0xa7

.field public static final I_STATEMENT_FORMAT31c:I = 0xa8

.field public static final I_STATEMENT_FORMAT31i:I = 0xa9

.field public static final I_STATEMENT_FORMAT31t:I = 0xaa

.field public static final I_STATEMENT_FORMAT32x:I = 0xab

.field public static final I_STATEMENT_FORMAT35c_CALL_SITE:I = 0xac

.field public static final I_STATEMENT_FORMAT35c_METHOD:I = 0xad

.field public static final I_STATEMENT_FORMAT35c_TYPE:I = 0xae

.field public static final I_STATEMENT_FORMAT3rc_CALL_SITE:I = 0xaf

.field public static final I_STATEMENT_FORMAT3rc_METHOD:I = 0xb0

.field public static final I_STATEMENT_FORMAT3rc_TYPE:I = 0xb1

.field public static final I_STATEMENT_FORMAT45cc_METHOD:I = 0xb2

.field public static final I_STATEMENT_FORMAT4rcc_METHOD:I = 0xb3

.field public static final I_STATEMENT_FORMAT51l:I = 0xb4

.field public static final I_STATEMENT_PACKED_SWITCH:I = 0xb5

.field public static final I_STATEMENT_SPARSE_SWITCH:I = 0xb6

.field public static final I_SUBANNOTATION:I = 0xb7

.field public static final I_SUPER:I = 0xb8

.field public static final LINE_COMMENT:I = 0xb9

.field public static final LINE_DIRECTIVE:I = 0xba

.field public static final LOCALS_DIRECTIVE:I = 0xbb

.field public static final LOCAL_DIRECTIVE:I = 0xbc

.field public static final LONG_LITERAL:I = 0xbd

.field public static final MEMBER_NAME:I = 0xbe

.field public static final METHOD_DIRECTIVE:I = 0xbf

.field public static final METHOD_HANDLE_TYPE_FIELD:I = 0xc0

.field public static final METHOD_HANDLE_TYPE_METHOD:I = 0xc1

.field public static final NEGATIVE_INTEGER_LITERAL:I = 0xc2

.field public static final NULL_LITERAL:I = 0xc3

.field public static final OPEN_BRACE:I = 0xc4

.field public static final OPEN_PAREN:I = 0xc5

.field public static final PACKED_SWITCH_DIRECTIVE:I = 0xc6

.field public static final PARAMETER_DIRECTIVE:I = 0xc7

.field public static final PARAM_LIST_OR_ID_PRIMITIVE_TYPE:I = 0xc8

.field public static final POSITIVE_INTEGER_LITERAL:I = 0xc9

.field public static final PRIMITIVE_TYPE:I = 0xca

.field public static final PROLOGUE_DIRECTIVE:I = 0xcb

.field public static final REGISTER:I = 0xcc

.field public static final REGISTERS_DIRECTIVE:I = 0xcd

.field public static final RESTART_LOCAL_DIRECTIVE:I = 0xce

.field public static final SHORT_LITERAL:I = 0xcf

.field public static final SIMPLE_NAME:I = 0xd0

.field public static final SOURCE_DIRECTIVE:I = 0xd1

.field public static final SPARSE_SWITCH_DIRECTIVE:I = 0xd2

.field public static final STRING_LITERAL:I = 0xd3

.field public static final SUBANNOTATION_DIRECTIVE:I = 0xd4

.field public static final SUPER_DIRECTIVE:I = 0xd5

.field public static final VERIFICATION_ERROR_TYPE:I = 0xd6

.field public static final VOID_TYPE:I = 0xd7

.field public static final VTABLE_INDEX:I = 0xd8

.field public static final WHITE_SPACE:I = 0xd9

.field public static final tokenNames:[Ljava/lang/String;


# instance fields
.field private apiLevel:I

.field private callSiteNameIndex:I

.field public classType:Ljava/lang/String;

.field private dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

.field protected method_stack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lorg/jf/smali/smaliTreeWalker$method_scope;",
            ">;"
        }
    .end annotation
.end field

.field private opcodes:Lorg/jf/dexlib2/Opcodes;

.field private verboseErrors:Z


# direct methods
.method static constructor <clinit>()V
    .locals 15

    const/16 v0, 0xda

    .line 51
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "<invalid>"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "<EOR>"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "<DOWN>"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "<UP>"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const-string v1, "ACCESS_SPEC"

    const/4 v6, 0x4

    aput-object v1, v0, v6

    const/4 v1, 0x5

    const-string v7, "ANNOTATION_DIRECTIVE"

    aput-object v7, v0, v1

    const/4 v1, 0x6

    const-string v7, "ANNOTATION_VISIBILITY"

    aput-object v7, v0, v1

    const/4 v1, 0x7

    const-string v7, "ARRAY_DATA_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x8

    const-string v7, "ARRAY_TYPE_PREFIX"

    aput-object v7, v0, v1

    const/16 v1, 0x9

    const-string v7, "ARROW"

    aput-object v7, v0, v1

    const/16 v1, 0xa

    const-string v7, "AT"

    aput-object v7, v0, v1

    const/16 v1, 0xb

    const-string v7, "BOOL_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xc

    const-string v7, "BYTE_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xd

    const-string v7, "CATCHALL_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xe

    const-string v7, "CATCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xf

    const-string v7, "CHAR_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0x10

    const-string v7, "CLASS_DESCRIPTOR"

    aput-object v7, v0, v1

    const/16 v1, 0x11

    const-string v7, "CLASS_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x12

    const-string v7, "CLOSE_BRACE"

    aput-object v7, v0, v1

    const/16 v1, 0x13

    const-string v7, "CLOSE_PAREN"

    aput-object v7, v0, v1

    const/16 v1, 0x14

    const-string v7, "COLON"

    aput-object v7, v0, v1

    const/16 v1, 0x15

    const-string v7, "COMMA"

    aput-object v7, v0, v1

    const/16 v1, 0x16

    const-string v7, "DOTDOT"

    aput-object v7, v0, v1

    const/16 v1, 0x17

    const-string v7, "DOUBLE_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0x18

    const-string v7, "DOUBLE_LITERAL_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x19

    const-string v7, "END_ANNOTATION_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1a

    const-string v7, "END_ARRAY_DATA_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1b

    const-string v7, "END_FIELD_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1c

    const-string v7, "END_LOCAL_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1d

    const-string v7, "END_METHOD_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1e

    const-string v7, "END_PACKED_SWITCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1f

    const-string v7, "END_PARAMETER_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x20

    const-string v7, "END_SPARSE_SWITCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x21

    const-string v7, "END_SUBANNOTATION_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x22

    const-string v7, "ENUM_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x23

    const-string v7, "EPILOGUE_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x24

    const-string v7, "EQUAL"

    aput-object v7, v0, v1

    const/16 v1, 0x25

    const-string v7, "FIELD_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x26

    const-string v7, "FIELD_OFFSET"

    aput-object v7, v0, v1

    const/16 v1, 0x27

    const-string v7, "FLOAT_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0x28

    const-string v7, "FLOAT_LITERAL_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x29

    const-string v7, "HIDDENAPI_RESTRICTION"

    aput-object v7, v0, v1

    const/16 v1, 0x2a

    const-string v7, "IMPLEMENTS_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x2b

    const-string v7, "INLINE_INDEX"

    aput-object v7, v0, v1

    const/16 v1, 0x2c

    const-string v7, "INSTRUCTION_FORMAT10t"

    aput-object v7, v0, v1

    const/16 v1, 0x2d

    const-string v7, "INSTRUCTION_FORMAT10x"

    aput-object v7, v0, v1

    const/16 v1, 0x2e

    const-string v7, "INSTRUCTION_FORMAT10x_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x2f

    const-string v7, "INSTRUCTION_FORMAT11n"

    aput-object v7, v0, v1

    const/16 v1, 0x30

    const-string v7, "INSTRUCTION_FORMAT11x"

    aput-object v7, v0, v1

    const/16 v1, 0x31

    const-string v7, "INSTRUCTION_FORMAT12x"

    aput-object v7, v0, v1

    const/16 v1, 0x32

    const-string v7, "INSTRUCTION_FORMAT12x_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x33

    const-string v7, "INSTRUCTION_FORMAT20bc"

    aput-object v7, v0, v1

    const/16 v1, 0x34

    const-string v7, "INSTRUCTION_FORMAT20t"

    aput-object v7, v0, v1

    const/16 v1, 0x35

    const-string v7, "INSTRUCTION_FORMAT21c_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x36

    const-string v7, "INSTRUCTION_FORMAT21c_FIELD_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x37

    const-string v7, "INSTRUCTION_FORMAT21c_METHOD_HANDLE"

    aput-object v7, v0, v1

    const/16 v1, 0x38

    const-string v7, "INSTRUCTION_FORMAT21c_METHOD_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x39

    const-string v7, "INSTRUCTION_FORMAT21c_STRING"

    aput-object v7, v0, v1

    const/16 v1, 0x3a

    const-string v7, "INSTRUCTION_FORMAT21c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x3b

    const-string v7, "INSTRUCTION_FORMAT21ih"

    aput-object v7, v0, v1

    const/16 v1, 0x3c

    const-string v7, "INSTRUCTION_FORMAT21lh"

    aput-object v7, v0, v1

    const/16 v1, 0x3d

    const-string v7, "INSTRUCTION_FORMAT21s"

    aput-object v7, v0, v1

    const/16 v1, 0x3e

    const-string v7, "INSTRUCTION_FORMAT21t"

    aput-object v7, v0, v1

    const/16 v1, 0x3f

    const-string v7, "INSTRUCTION_FORMAT22b"

    aput-object v7, v0, v1

    const/16 v1, 0x40

    const-string v7, "INSTRUCTION_FORMAT22c_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x41

    const-string v7, "INSTRUCTION_FORMAT22c_FIELD_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x42

    const-string v7, "INSTRUCTION_FORMAT22c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x43

    const-string v7, "INSTRUCTION_FORMAT22cs_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x44

    const-string v7, "INSTRUCTION_FORMAT22s"

    aput-object v7, v0, v1

    const/16 v1, 0x45

    const-string v7, "INSTRUCTION_FORMAT22s_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x46

    const-string v7, "INSTRUCTION_FORMAT22t"

    aput-object v7, v0, v1

    const/16 v1, 0x47

    const-string v7, "INSTRUCTION_FORMAT22x"

    aput-object v7, v0, v1

    const/16 v1, 0x48

    const-string v7, "INSTRUCTION_FORMAT23x"

    aput-object v7, v0, v1

    const/16 v1, 0x49

    const-string v7, "INSTRUCTION_FORMAT30t"

    aput-object v7, v0, v1

    const/16 v1, 0x4a

    const-string v7, "INSTRUCTION_FORMAT31c"

    aput-object v7, v0, v1

    const/16 v1, 0x4b

    const-string v7, "INSTRUCTION_FORMAT31i"

    aput-object v7, v0, v1

    const/16 v1, 0x4c

    const-string v7, "INSTRUCTION_FORMAT31i_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x4d

    const-string v7, "INSTRUCTION_FORMAT31t"

    aput-object v7, v0, v1

    const/16 v1, 0x4e

    const-string v7, "INSTRUCTION_FORMAT32x"

    aput-object v7, v0, v1

    const/16 v1, 0x4f

    const-string v7, "INSTRUCTION_FORMAT35c_CALL_SITE"

    aput-object v7, v0, v1

    const/16 v1, 0x50

    const-string v7, "INSTRUCTION_FORMAT35c_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x51

    const-string v7, "INSTRUCTION_FORMAT35c_METHOD_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x52

    const-string v7, "INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x53

    const-string v7, "INSTRUCTION_FORMAT35c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x54

    const-string v7, "INSTRUCTION_FORMAT35mi_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x55

    const-string v7, "INSTRUCTION_FORMAT35ms_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x56

    const-string v7, "INSTRUCTION_FORMAT3rc_CALL_SITE"

    aput-object v7, v0, v1

    const/16 v1, 0x57

    const-string v7, "INSTRUCTION_FORMAT3rc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x58

    const-string v7, "INSTRUCTION_FORMAT3rc_METHOD_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x59

    const-string v7, "INSTRUCTION_FORMAT3rc_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x5a

    const-string v7, "INSTRUCTION_FORMAT3rmi_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x5b

    const-string v7, "INSTRUCTION_FORMAT3rms_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x5c

    const-string v7, "INSTRUCTION_FORMAT45cc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x5d

    const-string v7, "INSTRUCTION_FORMAT4rcc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x5e

    const-string v7, "INSTRUCTION_FORMAT51l"

    aput-object v7, v0, v1

    const/16 v1, 0x5f

    const-string v7, "INTEGER_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0x60

    const-string v7, "INVALID_TOKEN"

    aput-object v7, v0, v1

    const/16 v1, 0x61

    const-string v7, "I_ACCESS_LIST"

    aput-object v7, v0, v1

    const/16 v1, 0x62

    const-string v7, "I_ACCESS_OR_RESTRICTION_LIST"

    aput-object v7, v0, v1

    const/16 v1, 0x63

    const-string v7, "I_ANNOTATION"

    aput-object v7, v0, v1

    const/16 v1, 0x64

    const-string v7, "I_ANNOTATIONS"

    aput-object v7, v0, v1

    const/16 v1, 0x65

    const-string v7, "I_ANNOTATION_ELEMENT"

    aput-object v7, v0, v1

    const/16 v1, 0x66

    const-string v7, "I_ARRAY_ELEMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x67

    const-string v7, "I_ARRAY_ELEMENT_SIZE"

    aput-object v7, v0, v1

    const/16 v1, 0x68

    const-string v7, "I_CALL_SITE_EXTRA_ARGUMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x69

    const-string v7, "I_CALL_SITE_REFERENCE"

    aput-object v7, v0, v1

    const/16 v1, 0x6a

    const-string v7, "I_CATCH"

    aput-object v7, v0, v1

    const/16 v1, 0x6b

    const-string v7, "I_CATCHALL"

    aput-object v7, v0, v1

    const/16 v1, 0x6c

    const-string v7, "I_CATCHES"

    aput-object v7, v0, v1

    const/16 v1, 0x6d

    const-string v7, "I_CLASS_DEF"

    aput-object v7, v0, v1

    const/16 v1, 0x6e

    const-string v7, "I_ENCODED_ARRAY"

    aput-object v7, v0, v1

    const/16 v1, 0x6f

    const-string v7, "I_ENCODED_ENUM"

    aput-object v7, v0, v1

    const/16 v1, 0x70

    const-string v7, "I_ENCODED_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x71

    const-string v7, "I_ENCODED_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x72

    const-string v7, "I_ENCODED_METHOD_HANDLE"

    aput-object v7, v0, v1

    const/16 v1, 0x73

    const-string v7, "I_END_LOCAL"

    aput-object v7, v0, v1

    const/16 v1, 0x74

    const-string v7, "I_EPILOGUE"

    aput-object v7, v0, v1

    const/16 v1, 0x75

    const-string v7, "I_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x76

    const-string v7, "I_FIELDS"

    aput-object v7, v0, v1

    const/16 v1, 0x77

    const-string v7, "I_FIELD_INITIAL_VALUE"

    aput-object v7, v0, v1

    const/16 v1, 0x78

    const-string v7, "I_FIELD_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x79

    const-string v7, "I_IMPLEMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x7a

    const-string v7, "I_LABEL"

    aput-object v7, v0, v1

    const/16 v1, 0x7b

    const-string v7, "I_LINE"

    aput-object v7, v0, v1

    const/16 v1, 0x7c

    const-string v7, "I_LOCAL"

    aput-object v7, v0, v1

    const/16 v1, 0x7d

    const-string v7, "I_LOCALS"

    aput-object v7, v0, v1

    const/16 v1, 0x7e

    const-string v7, "I_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x7f

    const-string v7, "I_METHODS"

    aput-object v7, v0, v1

    const/16 v1, 0x80

    const-string v7, "I_METHOD_PROTOTYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x81

    const-string v7, "I_METHOD_RETURN_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x82

    const-string v7, "I_ORDERED_METHOD_ITEMS"

    aput-object v7, v0, v1

    const/16 v1, 0x83

    const-string v7, "I_PACKED_SWITCH_ELEMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x84

    const-string v7, "I_PACKED_SWITCH_START_KEY"

    aput-object v7, v0, v1

    const/16 v1, 0x85

    const-string v7, "I_PARAMETER"

    aput-object v7, v0, v1

    const/16 v1, 0x86

    const-string v7, "I_PARAMETERS"

    aput-object v7, v0, v1

    const/16 v1, 0x87

    const-string v7, "I_PARAMETER_NOT_SPECIFIED"

    aput-object v7, v0, v1

    const/16 v1, 0x88

    const-string v7, "I_PROLOGUE"

    aput-object v7, v0, v1

    const/16 v1, 0x89

    const-string v7, "I_REGISTERS"

    aput-object v7, v0, v1

    const/16 v1, 0x8a

    const-string v7, "I_REGISTER_LIST"

    aput-object v7, v0, v1

    const/16 v1, 0x8b

    const-string v7, "I_REGISTER_RANGE"

    aput-object v7, v0, v1

    const/16 v1, 0x8c

    const-string v7, "I_RESTART_LOCAL"

    aput-object v7, v0, v1

    const/16 v1, 0x8d

    const-string v7, "I_SOURCE"

    aput-object v7, v0, v1

    const/16 v1, 0x8e

    const-string v7, "I_SPARSE_SWITCH_ELEMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x8f

    const-string v7, "I_STATEMENT_ARRAY_DATA"

    aput-object v7, v0, v1

    const/16 v1, 0x90

    const-string v7, "I_STATEMENT_FORMAT10t"

    aput-object v7, v0, v1

    const/16 v1, 0x91

    const-string v7, "I_STATEMENT_FORMAT10x"

    aput-object v7, v0, v1

    const/16 v1, 0x92

    const-string v7, "I_STATEMENT_FORMAT11n"

    aput-object v7, v0, v1

    const/16 v1, 0x93

    const-string v7, "I_STATEMENT_FORMAT11x"

    aput-object v7, v0, v1

    const/16 v1, 0x94

    const-string v7, "I_STATEMENT_FORMAT12x"

    aput-object v7, v0, v1

    const/16 v1, 0x95

    const-string v7, "I_STATEMENT_FORMAT20bc"

    aput-object v7, v0, v1

    const/16 v1, 0x96

    const-string v7, "I_STATEMENT_FORMAT20t"

    aput-object v7, v0, v1

    const/16 v1, 0x97

    const-string v7, "I_STATEMENT_FORMAT21c_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x98

    const-string v7, "I_STATEMENT_FORMAT21c_METHOD_HANDLE"

    aput-object v7, v0, v1

    const/16 v1, 0x99

    const-string v7, "I_STATEMENT_FORMAT21c_METHOD_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x9a

    const-string v7, "I_STATEMENT_FORMAT21c_STRING"

    aput-object v7, v0, v1

    const/16 v1, 0x9b

    const-string v7, "I_STATEMENT_FORMAT21c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x9c

    const-string v7, "I_STATEMENT_FORMAT21ih"

    aput-object v7, v0, v1

    const/16 v1, 0x9d

    const-string v7, "I_STATEMENT_FORMAT21lh"

    aput-object v7, v0, v1

    const/16 v1, 0x9e

    const-string v7, "I_STATEMENT_FORMAT21s"

    aput-object v7, v0, v1

    const/16 v1, 0x9f

    const-string v7, "I_STATEMENT_FORMAT21t"

    aput-object v7, v0, v1

    const/16 v1, 0xa0

    const-string v7, "I_STATEMENT_FORMAT22b"

    aput-object v7, v0, v1

    const/16 v1, 0xa1

    const-string v7, "I_STATEMENT_FORMAT22c_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0xa2

    const-string v7, "I_STATEMENT_FORMAT22c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xa3

    const-string v7, "I_STATEMENT_FORMAT22s"

    aput-object v7, v0, v1

    const/16 v1, 0xa4

    const-string v7, "I_STATEMENT_FORMAT22t"

    aput-object v7, v0, v1

    const/16 v1, 0xa5

    const-string v7, "I_STATEMENT_FORMAT22x"

    aput-object v7, v0, v1

    const/16 v1, 0xa6

    const-string v7, "I_STATEMENT_FORMAT23x"

    aput-object v7, v0, v1

    const/16 v1, 0xa7

    const-string v7, "I_STATEMENT_FORMAT30t"

    aput-object v7, v0, v1

    const/16 v1, 0xa8

    const-string v7, "I_STATEMENT_FORMAT31c"

    aput-object v7, v0, v1

    const/16 v1, 0xa9

    const-string v7, "I_STATEMENT_FORMAT31i"

    aput-object v7, v0, v1

    const/16 v1, 0xaa

    const-string v7, "I_STATEMENT_FORMAT31t"

    aput-object v7, v0, v1

    const/16 v1, 0xab

    const-string v7, "I_STATEMENT_FORMAT32x"

    aput-object v7, v0, v1

    const/16 v1, 0xac

    const-string v7, "I_STATEMENT_FORMAT35c_CALL_SITE"

    aput-object v7, v0, v1

    const/16 v1, 0xad

    const-string v7, "I_STATEMENT_FORMAT35c_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xae

    const-string v7, "I_STATEMENT_FORMAT35c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xaf

    const-string v7, "I_STATEMENT_FORMAT3rc_CALL_SITE"

    aput-object v7, v0, v1

    const/16 v1, 0xb0

    const-string v7, "I_STATEMENT_FORMAT3rc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xb1

    const-string v7, "I_STATEMENT_FORMAT3rc_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xb2

    const-string v7, "I_STATEMENT_FORMAT45cc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xb3

    const-string v7, "I_STATEMENT_FORMAT4rcc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xb4

    const-string v7, "I_STATEMENT_FORMAT51l"

    aput-object v7, v0, v1

    const/16 v1, 0xb5

    const-string v7, "I_STATEMENT_PACKED_SWITCH"

    aput-object v7, v0, v1

    const/16 v1, 0xb6

    const-string v7, "I_STATEMENT_SPARSE_SWITCH"

    aput-object v7, v0, v1

    const/16 v1, 0xb7

    const-string v7, "I_SUBANNOTATION"

    aput-object v7, v0, v1

    const/16 v1, 0xb8

    const-string v7, "I_SUPER"

    aput-object v7, v0, v1

    const/16 v1, 0xb9

    const-string v7, "LINE_COMMENT"

    aput-object v7, v0, v1

    const/16 v1, 0xba

    const-string v7, "LINE_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xbb

    const-string v7, "LOCALS_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xbc

    const-string v7, "LOCAL_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xbd

    const-string v7, "LONG_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xbe

    const-string v7, "MEMBER_NAME"

    aput-object v7, v0, v1

    const/16 v1, 0xbf

    const-string v7, "METHOD_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xc0

    const-string v7, "METHOD_HANDLE_TYPE_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0xc1

    const-string v7, "METHOD_HANDLE_TYPE_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xc2

    const-string v7, "NEGATIVE_INTEGER_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xc3

    const-string v7, "NULL_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xc4

    const-string v7, "OPEN_BRACE"

    aput-object v7, v0, v1

    const/16 v1, 0xc5

    const-string v7, "OPEN_PAREN"

    aput-object v7, v0, v1

    const/16 v1, 0xc6

    const-string v7, "PACKED_SWITCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xc7

    const-string v7, "PARAMETER_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xc8

    const-string v7, "PARAM_LIST_OR_ID_PRIMITIVE_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xc9

    const-string v7, "POSITIVE_INTEGER_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xca

    const-string v7, "PRIMITIVE_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xcb

    const-string v7, "PROLOGUE_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xcc

    const-string v7, "REGISTER"

    aput-object v7, v0, v1

    const/16 v1, 0xcd

    const-string v7, "REGISTERS_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xce

    const-string v7, "RESTART_LOCAL_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xcf

    const-string v7, "SHORT_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xd0

    const-string v7, "SIMPLE_NAME"

    aput-object v7, v0, v1

    const/16 v1, 0xd1

    const-string v7, "SOURCE_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xd2

    const-string v7, "SPARSE_SWITCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xd3

    const-string v7, "STRING_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xd4

    const-string v7, "SUBANNOTATION_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xd5

    const-string v7, "SUPER_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xd6

    const-string v7, "VERIFICATION_ERROR_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xd7

    const-string v7, "VOID_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xd8

    const-string v7, "VTABLE_INDEX"

    aput-object v7, v0, v1

    const/16 v1, 0xd9

    const-string v7, "WHITE_SPACE"

    aput-object v7, v0, v1

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->tokenNames:[Ljava/lang/String;

    .line 8238
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v7, 0x4

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CLASS_DEF_in_smali_file52:Lorg/antlr/runtime/BitSet;

    .line 8239
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_0

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_header_in_smali_file54:Lorg/antlr/runtime/BitSet;

    .line 8240
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_1

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_methods_in_smali_file56:Lorg/antlr/runtime/BitSet;

    .line 8241
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fields_in_smali_file58:Lorg/antlr/runtime/BitSet;

    .line 8242
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v9, 0x8

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_smali_file60:Lorg/antlr/runtime/BitSet;

    .line 8243
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_3

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_class_spec_in_header85:Lorg/antlr/runtime/BitSet;

    .line 8244
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_4

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_super_spec_in_header87:Lorg/antlr/runtime/BitSet;

    .line 8245
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_5

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_list_in_header90:Lorg/antlr/runtime/BitSet;

    .line 8246
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v11, 0x2

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_spec_in_header92:Lorg/antlr/runtime/BitSet;

    .line 8247
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_6

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_class_spec110:Lorg/antlr/runtime/BitSet;

    .line 8248
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_list_in_class_spec112:Lorg/antlr/runtime/BitSet;

    .line 8249
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUPER_in_super_spec130:Lorg/antlr/runtime/BitSet;

    .line 8250
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_super_spec132:Lorg/antlr/runtime/BitSet;

    .line 8251
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_IMPLEMENTS_in_implements_spec152:Lorg/antlr/runtime/BitSet;

    .line 8252
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_implements_spec154:Lorg/antlr/runtime/BitSet;

    .line 8253
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_7

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_spec_in_implements_list184:Lorg/antlr/runtime/BitSet;

    .line 8254
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source_spec213:Lorg/antlr/runtime/BitSet;

    .line 8255
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source_spec215:Lorg/antlr/runtime/BitSet;

    .line 8256
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_LIST_in_access_list247:Lorg/antlr/runtime/BitSet;

    .line 8257
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v13, 0x18

    aput-wide v13, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_list265:Lorg/antlr/runtime/BitSet;

    .line 8258
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_OR_RESTRICTION_LIST_in_access_or_restriction_list308:Lorg/antlr/runtime/BitSet;

    .line 8259
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide v13, 0x20000000018L

    aput-wide v13, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_or_restriction_list326:Lorg/antlr/runtime/BitSet;

    .line 8260
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v13, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_HIDDENAPI_RESTRICTION_in_access_or_restriction_list356:Lorg/antlr/runtime/BitSet;

    .line 8261
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELDS_in_fields405:Lorg/antlr/runtime/BitSet;

    .line 8262
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_8

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_in_fields414:Lorg/antlr/runtime/BitSet;

    .line 8263
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHODS_in_methods446:Lorg/antlr/runtime/BitSet;

    .line 8264
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_9

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_in_methods455:Lorg/antlr/runtime/BitSet;

    .line 8265
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_in_field480:Lorg/antlr/runtime/BitSet;

    .line 8266
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field482:Lorg/antlr/runtime/BitSet;

    .line 8267
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_field484:Lorg/antlr/runtime/BitSet;

    .line 8268
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_TYPE_in_field487:Lorg/antlr/runtime/BitSet;

    .line 8269
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field489:Lorg/antlr/runtime/BitSet;

    .line 8270
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_initial_value_in_field492:Lorg/antlr/runtime/BitSet;

    .line 8271
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_field494:Lorg/antlr/runtime/BitSet;

    .line 8272
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_INITIAL_VALUE_in_field_initial_value515:Lorg/antlr/runtime/BitSet;

    .line 8273
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_field_initial_value517:Lorg/antlr/runtime/BitSet;

    .line 8274
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_literal539:Lorg/antlr/runtime/BitSet;

    .line 8275
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_literal547:Lorg/antlr/runtime/BitSet;

    .line 8276
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_literal555:Lorg/antlr/runtime/BitSet;

    .line 8277
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_literal563:Lorg/antlr/runtime/BitSet;

    .line 8278
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_literal571:Lorg/antlr/runtime/BitSet;

    .line 8279
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_literal579:Lorg/antlr/runtime/BitSet;

    .line 8280
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_literal587:Lorg/antlr/runtime/BitSet;

    .line 8281
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_literal595:Lorg/antlr/runtime/BitSet;

    .line 8282
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_literal603:Lorg/antlr/runtime/BitSet;

    .line 8283
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_literal611:Lorg/antlr/runtime/BitSet;

    .line 8284
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_literal619:Lorg/antlr/runtime/BitSet;

    .line 8285
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_literal_in_literal627:Lorg/antlr/runtime/BitSet;

    .line 8286
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_literal635:Lorg/antlr/runtime/BitSet;

    .line 8287
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_literal_in_literal643:Lorg/antlr/runtime/BitSet;

    .line 8288
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_literal_in_literal651:Lorg/antlr/runtime/BitSet;

    .line 8289
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_enum_literal_in_literal659:Lorg/antlr/runtime/BitSet;

    .line 8290
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_literal_in_literal667:Lorg/antlr/runtime/BitSet;

    .line 8291
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_literal675:Lorg/antlr/runtime/BitSet;

    .line 8292
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal_number691:Lorg/antlr/runtime/BitSet;

    .line 8293
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal_number699:Lorg/antlr/runtime/BitSet;

    .line 8294
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal_number707:Lorg/antlr/runtime/BitSet;

    .line 8295
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal_number715:Lorg/antlr/runtime/BitSet;

    .line 8296
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal_number723:Lorg/antlr/runtime/BitSet;

    .line 8297
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal_number731:Lorg/antlr/runtime/BitSet;

    .line 8298
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal_number739:Lorg/antlr/runtime/BitSet;

    .line 8299
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal_number747:Lorg/antlr/runtime/BitSet;

    .line 8300
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal762:Lorg/antlr/runtime/BitSet;

    .line 8301
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal770:Lorg/antlr/runtime/BitSet;

    .line 8302
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal778:Lorg/antlr/runtime/BitSet;

    .line 8303
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal786:Lorg/antlr/runtime/BitSet;

    .line 8304
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal794:Lorg/antlr/runtime/BitSet;

    .line 8305
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal802:Lorg/antlr/runtime/BitSet;

    .line 8306
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal810:Lorg/antlr/runtime/BitSet;

    .line 8307
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal818:Lorg/antlr/runtime/BitSet;

    .line 8308
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_32bit_literal835:Lorg/antlr/runtime/BitSet;

    .line 8309
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_32bit_literal843:Lorg/antlr/runtime/BitSet;

    .line 8310
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_32bit_literal851:Lorg/antlr/runtime/BitSet;

    .line 8311
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_32bit_literal859:Lorg/antlr/runtime/BitSet;

    .line 8312
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_32bit_literal867:Lorg/antlr/runtime/BitSet;

    .line 8313
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_32bit_literal875:Lorg/antlr/runtime/BitSet;

    .line 8314
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_32bit_literal883:Lorg/antlr/runtime/BitSet;

    .line 8315
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENTS_in_array_elements905:Lorg/antlr/runtime/BitSet;

    .line 8316
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_number_in_array_elements914:Lorg/antlr/runtime/BitSet;

    .line 8317
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_ELEMENTS_in_packed_switch_elements950:Lorg/antlr/runtime/BitSet;

    .line 8318
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_packed_switch_elements959:Lorg/antlr/runtime/BitSet;

    .line 8319
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SPARSE_SWITCH_ELEMENTS_in_sparse_switch_elements994:Lorg/antlr/runtime/BitSet;

    .line 8320
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_sparse_switch_elements1004:Lorg/antlr/runtime/BitSet;

    .line 8321
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_10

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_sparse_switch_elements1006:Lorg/antlr/runtime/BitSet;

    .line 8322
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_in_method1058:Lorg/antlr/runtime/BitSet;

    .line 8323
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_11

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_name_and_prototype_in_method1066:Lorg/antlr/runtime/BitSet;

    .line 8324
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_12

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_method1074:Lorg/antlr/runtime/BitSet;

    .line 8325
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_13

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_registers_directive_in_method1101:Lorg/antlr/runtime/BitSet;

    .line 8326
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_14

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ordered_method_items_in_method1158:Lorg/antlr/runtime/BitSet;

    .line 8327
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_15

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catches_in_method1166:Lorg/antlr/runtime/BitSet;

    .line 8328
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_16

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameters_in_method1174:Lorg/antlr/runtime/BitSet;

    .line 8329
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_method1183:Lorg/antlr/runtime/BitSet;

    .line 8330
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_PROTOTYPE_in_method_prototype1207:Lorg/antlr/runtime/BitSet;

    .line 8331
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_RETURN_TYPE_in_method_prototype1210:Lorg/antlr/runtime/BitSet;

    .line 8332
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_method_prototype1212:Lorg/antlr/runtime/BitSet;

    .line 8333
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_type_list_in_method_prototype1215:Lorg/antlr/runtime/BitSet;

    .line 8334
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_17

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_name_and_prototype1233:Lorg/antlr/runtime/BitSet;

    .line 8335
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_name_and_prototype1235:Lorg/antlr/runtime/BitSet;

    .line 8336
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_18

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_method_type_list1269:Lorg/antlr/runtime/BitSet;

    .line 8337
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_REFERENCE_in_call_site_reference1300:Lorg/antlr/runtime/BitSet;

    .line 8338
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_19

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_call_site_reference1304:Lorg/antlr/runtime/BitSet;

    .line 8339
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_1a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_call_site_reference1308:Lorg/antlr/runtime/BitSet;

    .line 8340
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_1b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_call_site_reference1310:Lorg/antlr/runtime/BitSet;

    .line 8341
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_1c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_extra_arguments_in_call_site_reference1320:Lorg/antlr/runtime/BitSet;

    .line 8342
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_call_site_reference1322:Lorg/antlr/runtime/BitSet;

    .line 8343
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_set_in_method_handle_type1342:Lorg/antlr/runtime/BitSet;

    .line 8344
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_1d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_type_in_method_handle_reference1367:Lorg/antlr/runtime/BitSet;

    .line 8345
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_method_handle_reference1370:Lorg/antlr/runtime/BitSet;

    .line 8346
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_handle_reference1374:Lorg/antlr/runtime/BitSet;

    .line 8347
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_HANDLE_in_method_handle_literal1391:Lorg/antlr/runtime/BitSet;

    .line 8348
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_method_handle_literal1393:Lorg/antlr/runtime/BitSet;

    .line 8349
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_1e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_method_reference1409:Lorg/antlr/runtime/BitSet;

    .line 8350
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_1f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_reference1412:Lorg/antlr/runtime/BitSet;

    .line 8351
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_reference1414:Lorg/antlr/runtime/BitSet;

    .line 8352
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_20

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_field_reference1431:Lorg/antlr/runtime/BitSet;

    .line 8353
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_21

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field_reference1434:Lorg/antlr/runtime/BitSet;

    .line 8354
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field_reference1436:Lorg/antlr/runtime/BitSet;

    .line 8355
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTERS_in_registers_directive1462:Lorg/antlr/runtime/BitSet;

    .line 8356
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCALS_in_registers_directive1474:Lorg/antlr/runtime/BitSet;

    .line 8357
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_registers_directive1492:Lorg/antlr/runtime/BitSet;

    .line 8358
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LABEL_in_label_def1512:Lorg/antlr/runtime/BitSet;

    .line 8359
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_def1514:Lorg/antlr/runtime/BitSet;

    .line 8360
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHES_in_catches1540:Lorg/antlr/runtime/BitSet;

    .line 8361
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_22

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catch_directive_in_catches1542:Lorg/antlr/runtime/BitSet;

    .line 8362
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_23

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catchall_directive_in_catches1545:Lorg/antlr/runtime/BitSet;

    .line 8363
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCH_in_catch_directive1558:Lorg/antlr/runtime/BitSet;

    .line 8364
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_24

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_catch_directive1560:Lorg/antlr/runtime/BitSet;

    .line 8365
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_25

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1564:Lorg/antlr/runtime/BitSet;

    .line 8366
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_26

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1568:Lorg/antlr/runtime/BitSet;

    .line 8367
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1572:Lorg/antlr/runtime/BitSet;

    .line 8368
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHALL_in_catchall_directive1588:Lorg/antlr/runtime/BitSet;

    .line 8369
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_27

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1592:Lorg/antlr/runtime/BitSet;

    .line 8370
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_28

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1596:Lorg/antlr/runtime/BitSet;

    .line 8371
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1600:Lorg/antlr/runtime/BitSet;

    .line 8372
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETERS_in_parameters1617:Lorg/antlr/runtime/BitSet;

    .line 8373
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_29

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameter_in_parameters1620:Lorg/antlr/runtime/BitSet;

    .line 8374
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETER_in_parameter1636:Lorg/antlr/runtime/BitSet;

    .line 8375
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_parameter1638:Lorg/antlr/runtime/BitSet;

    .line 8376
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_2b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_parameter1640:Lorg/antlr/runtime/BitSet;

    .line 8377
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_parameter1643:Lorg/antlr/runtime/BitSet;

    .line 8378
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_line_in_debug_directive1660:Lorg/antlr/runtime/BitSet;

    .line 8379
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_local_in_debug_directive1666:Lorg/antlr/runtime/BitSet;

    .line 8380
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_end_local_in_debug_directive1672:Lorg/antlr/runtime/BitSet;

    .line 8381
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_restart_local_in_debug_directive1678:Lorg/antlr/runtime/BitSet;

    .line 8382
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_prologue_in_debug_directive1684:Lorg/antlr/runtime/BitSet;

    .line 8383
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_epilogue_in_debug_directive1690:Lorg/antlr/runtime/BitSet;

    .line 8384
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_in_debug_directive1696:Lorg/antlr/runtime/BitSet;

    .line 8385
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LINE_in_line1707:Lorg/antlr/runtime/BitSet;

    .line 8386
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integral_literal_in_line1709:Lorg/antlr/runtime/BitSet;

    .line 8387
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCAL_in_local1727:Lorg/antlr/runtime/BitSet;

    .line 8388
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_local1729:Lorg/antlr/runtime/BitSet;

    .line 8389
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_local1733:Lorg/antlr/runtime/BitSet;

    .line 8390
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1739:Lorg/antlr/runtime/BitSet;

    .line 8391
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_local1742:Lorg/antlr/runtime/BitSet;

    .line 8392
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1747:Lorg/antlr/runtime/BitSet;

    .line 8393
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_END_LOCAL_in_end_local1768:Lorg/antlr/runtime/BitSet;

    .line 8394
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_end_local1770:Lorg/antlr/runtime/BitSet;

    .line 8395
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_RESTART_LOCAL_in_restart_local1788:Lorg/antlr/runtime/BitSet;

    .line 8396
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_restart_local1790:Lorg/antlr/runtime/BitSet;

    .line 8397
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PROLOGUE_in_prologue1807:Lorg/antlr/runtime/BitSet;

    .line 8398
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_EPILOGUE_in_epilogue1823:Lorg/antlr/runtime/BitSet;

    .line 8399
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source1840:Lorg/antlr/runtime/BitSet;

    .line 8400
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source1842:Lorg/antlr/runtime/BitSet;

    .line 8401
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_EXTRA_ARGUMENTS_in_call_site_extra_arguments1868:Lorg/antlr/runtime/BitSet;

    .line 8402
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_30

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_call_site_extra_arguments1871:Lorg/antlr/runtime/BitSet;

    .line 8403
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ORDERED_METHOD_ITEMS_in_ordered_method_items1887:Lorg/antlr/runtime/BitSet;

    .line 8404
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_31

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_def_in_ordered_method_items1890:Lorg/antlr/runtime/BitSet;

    .line 8405
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_32

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_instruction_in_ordered_method_items1894:Lorg/antlr/runtime/BitSet;

    .line 8406
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_33

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_debug_directive_in_ordered_method_items1898:Lorg/antlr/runtime/BitSet;

    .line 8407
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_ref1914:Lorg/antlr/runtime/BitSet;

    .line 8408
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_LIST_in_register_list1939:Lorg/antlr/runtime/BitSet;

    .line 8409
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_34

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_list1948:Lorg/antlr/runtime/BitSet;

    .line 8410
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_RANGE_in_register_range1973:Lorg/antlr/runtime/BitSet;

    .line 8411
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_35

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1978:Lorg/antlr/runtime/BitSet;

    .line 8412
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1982:Lorg/antlr/runtime/BitSet;

    .line 8413
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference2005:Lorg/antlr/runtime/BitSet;

    .line 8414
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_verification_error_reference2015:Lorg/antlr/runtime/BitSet;

    .line 8415
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_verification_error_reference2025:Lorg/antlr/runtime/BitSet;

    .line 8416
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VERIFICATION_ERROR_TYPE_in_verification_error_type2042:Lorg/antlr/runtime/BitSet;

    .line 8417
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10t_in_instruction2056:Lorg/antlr/runtime/BitSet;

    .line 8418
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10x_in_instruction2062:Lorg/antlr/runtime/BitSet;

    .line 8419
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11n_in_instruction2068:Lorg/antlr/runtime/BitSet;

    .line 8420
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11x_in_instruction2074:Lorg/antlr/runtime/BitSet;

    .line 8421
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format12x_in_instruction2080:Lorg/antlr/runtime/BitSet;

    .line 8422
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20bc_in_instruction2086:Lorg/antlr/runtime/BitSet;

    .line 8423
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20t_in_instruction2092:Lorg/antlr/runtime/BitSet;

    .line 8424
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_field_in_instruction2098:Lorg/antlr/runtime/BitSet;

    .line 8425
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_handle_in_instruction2104:Lorg/antlr/runtime/BitSet;

    .line 8426
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_type_in_instruction2110:Lorg/antlr/runtime/BitSet;

    .line 8427
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_string_in_instruction2116:Lorg/antlr/runtime/BitSet;

    .line 8428
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_type_in_instruction2122:Lorg/antlr/runtime/BitSet;

    .line 8429
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21ih_in_instruction2128:Lorg/antlr/runtime/BitSet;

    .line 8430
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21lh_in_instruction2134:Lorg/antlr/runtime/BitSet;

    .line 8431
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21s_in_instruction2140:Lorg/antlr/runtime/BitSet;

    .line 8432
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21t_in_instruction2146:Lorg/antlr/runtime/BitSet;

    .line 8433
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22b_in_instruction2152:Lorg/antlr/runtime/BitSet;

    .line 8434
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_field_in_instruction2158:Lorg/antlr/runtime/BitSet;

    .line 8435
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_type_in_instruction2164:Lorg/antlr/runtime/BitSet;

    .line 8436
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22s_in_instruction2170:Lorg/antlr/runtime/BitSet;

    .line 8437
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22t_in_instruction2176:Lorg/antlr/runtime/BitSet;

    .line 8438
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22x_in_instruction2182:Lorg/antlr/runtime/BitSet;

    .line 8439
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format23x_in_instruction2188:Lorg/antlr/runtime/BitSet;

    .line 8440
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format30t_in_instruction2194:Lorg/antlr/runtime/BitSet;

    .line 8441
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31c_in_instruction2200:Lorg/antlr/runtime/BitSet;

    .line 8442
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31i_in_instruction2206:Lorg/antlr/runtime/BitSet;

    .line 8443
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31t_in_instruction2212:Lorg/antlr/runtime/BitSet;

    .line 8444
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format32x_in_instruction2218:Lorg/antlr/runtime/BitSet;

    .line 8445
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_call_site_in_instruction2224:Lorg/antlr/runtime/BitSet;

    .line 8446
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_method_in_instruction2230:Lorg/antlr/runtime/BitSet;

    .line 8447
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_type_in_instruction2236:Lorg/antlr/runtime/BitSet;

    .line 8448
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_call_site_in_instruction2242:Lorg/antlr/runtime/BitSet;

    .line 8449
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_method_in_instruction2248:Lorg/antlr/runtime/BitSet;

    .line 8450
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_type_in_instruction2254:Lorg/antlr/runtime/BitSet;

    .line 8451
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format45cc_method_in_instruction2260:Lorg/antlr/runtime/BitSet;

    .line 8452
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format4rcc_method_in_instruction2266:Lorg/antlr/runtime/BitSet;

    .line 8453
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format51l_type_in_instruction2272:Lorg/antlr/runtime/BitSet;

    .line 8454
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_array_data_directive_in_instruction2278:Lorg/antlr/runtime/BitSet;

    .line 8455
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_packed_switch_directive_in_instruction2284:Lorg/antlr/runtime/BitSet;

    .line 8456
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_sparse_switch_directive_in_instruction2290:Lorg/antlr/runtime/BitSet;

    .line 8457
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10t_in_insn_format10t2314:Lorg/antlr/runtime/BitSet;

    .line 8458
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_36

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t2316:Lorg/antlr/runtime/BitSet;

    .line 8459
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format10t2318:Lorg/antlr/runtime/BitSet;

    .line 8460
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10x_in_insn_format10x2341:Lorg/antlr/runtime/BitSet;

    .line 8461
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x2343:Lorg/antlr/runtime/BitSet;

    .line 8462
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11n_in_insn_format11n2366:Lorg/antlr/runtime/BitSet;

    .line 8463
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_37

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n2368:Lorg/antlr/runtime/BitSet;

    .line 8464
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_38

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11n2370:Lorg/antlr/runtime/BitSet;

    .line 8465
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format11n2372:Lorg/antlr/runtime/BitSet;

    .line 8466
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11x_in_insn_format11x2395:Lorg/antlr/runtime/BitSet;

    .line 8467
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_39

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x2397:Lorg/antlr/runtime/BitSet;

    .line 8468
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11x2399:Lorg/antlr/runtime/BitSet;

    .line 8469
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT12x_in_insn_format12x2422:Lorg/antlr/runtime/BitSet;

    .line 8470
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT12x_in_insn_format12x2424:Lorg/antlr/runtime/BitSet;

    .line 8471
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2428:Lorg/antlr/runtime/BitSet;

    .line 8472
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2432:Lorg/antlr/runtime/BitSet;

    .line 8473
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20bc_in_insn_format20bc2455:Lorg/antlr/runtime/BitSet;

    .line 8474
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc2457:Lorg/antlr/runtime/BitSet;

    .line 8475
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_type_in_insn_format20bc2459:Lorg/antlr/runtime/BitSet;

    .line 8476
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_reference_in_insn_format20bc2461:Lorg/antlr/runtime/BitSet;

    .line 8477
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20t_in_insn_format20t2484:Lorg/antlr/runtime/BitSet;

    .line 8478
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t2486:Lorg/antlr/runtime/BitSet;

    .line 8479
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format20t2488:Lorg/antlr/runtime/BitSet;

    .line 8480
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_FIELD_in_insn_format21c_field2511:Lorg/antlr/runtime/BitSet;

    .line 8481
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_set_in_insn_format21c_field2515:Lorg/antlr/runtime/BitSet;

    .line 8482
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_40

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_field2523:Lorg/antlr/runtime/BitSet;

    .line 8483
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format21c_field2525:Lorg/antlr/runtime/BitSet;

    .line 8484
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2548:Lorg/antlr/runtime/BitSet;

    .line 8485
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_41

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2553:Lorg/antlr/runtime/BitSet;

    .line 8486
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_42

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_handle2556:Lorg/antlr/runtime/BitSet;

    .line 8487
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_insn_format21c_method_handle2558:Lorg/antlr/runtime/BitSet;

    .line 8488
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2581:Lorg/antlr/runtime/BitSet;

    .line 8489
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_43

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2586:Lorg/antlr/runtime/BitSet;

    .line 8490
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_44

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_type2589:Lorg/antlr/runtime/BitSet;

    .line 8491
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format21c_method_type2591:Lorg/antlr/runtime/BitSet;

    .line 8492
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_STRING_in_insn_format21c_string2614:Lorg/antlr/runtime/BitSet;

    .line 8493
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_45

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string2616:Lorg/antlr/runtime/BitSet;

    .line 8494
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_46

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_string2618:Lorg/antlr/runtime/BitSet;

    .line 8495
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format21c_string2620:Lorg/antlr/runtime/BitSet;

    .line 8496
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_TYPE_in_insn_format21c_type2643:Lorg/antlr/runtime/BitSet;

    .line 8497
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_47

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type2645:Lorg/antlr/runtime/BitSet;

    .line 8498
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_48

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_type2647:Lorg/antlr/runtime/BitSet;

    .line 8499
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type2649:Lorg/antlr/runtime/BitSet;

    .line 8500
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21ih_in_insn_format21ih2672:Lorg/antlr/runtime/BitSet;

    .line 8501
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_49

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih2674:Lorg/antlr/runtime/BitSet;

    .line 8502
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21ih2676:Lorg/antlr/runtime/BitSet;

    .line 8503
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format21ih2678:Lorg/antlr/runtime/BitSet;

    .line 8504
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21lh_in_insn_format21lh2701:Lorg/antlr/runtime/BitSet;

    .line 8505
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh2703:Lorg/antlr/runtime/BitSet;

    .line 8506
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21lh2705:Lorg/antlr/runtime/BitSet;

    .line 8507
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format21lh2707:Lorg/antlr/runtime/BitSet;

    .line 8508
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21s_in_insn_format21s2730:Lorg/antlr/runtime/BitSet;

    .line 8509
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s2732:Lorg/antlr/runtime/BitSet;

    .line 8510
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21s2734:Lorg/antlr/runtime/BitSet;

    .line 8511
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format21s2736:Lorg/antlr/runtime/BitSet;

    .line 8512
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21t_in_insn_format21t2759:Lorg/antlr/runtime/BitSet;

    .line 8513
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t2761:Lorg/antlr/runtime/BitSet;

    .line 8514
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_50

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21t2763:Lorg/antlr/runtime/BitSet;

    .line 8515
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format21t2765:Lorg/antlr/runtime/BitSet;

    .line 8516
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22b_in_insn_format22b2788:Lorg/antlr/runtime/BitSet;

    .line 8517
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_51

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b2790:Lorg/antlr/runtime/BitSet;

    .line 8518
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_52

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2794:Lorg/antlr/runtime/BitSet;

    .line 8519
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_53

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2798:Lorg/antlr/runtime/BitSet;

    .line 8520
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22b2800:Lorg/antlr/runtime/BitSet;

    .line 8521
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_FIELD_in_insn_format22c_field2823:Lorg/antlr/runtime/BitSet;

    .line 8522
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_54

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_set_in_insn_format22c_field2827:Lorg/antlr/runtime/BitSet;

    .line 8523
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_55

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2837:Lorg/antlr/runtime/BitSet;

    .line 8524
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_56

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2841:Lorg/antlr/runtime/BitSet;

    .line 8525
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format22c_field2843:Lorg/antlr/runtime/BitSet;

    .line 8526
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_TYPE_in_insn_format22c_type2866:Lorg/antlr/runtime/BitSet;

    .line 8527
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_57

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type2868:Lorg/antlr/runtime/BitSet;

    .line 8528
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_58

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2872:Lorg/antlr/runtime/BitSet;

    .line 8529
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_59

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2876:Lorg/antlr/runtime/BitSet;

    .line 8530
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type2878:Lorg/antlr/runtime/BitSet;

    .line 8531
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22s_in_insn_format22s2901:Lorg/antlr/runtime/BitSet;

    .line 8532
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22s_in_insn_format22s2903:Lorg/antlr/runtime/BitSet;

    .line 8533
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2907:Lorg/antlr/runtime/BitSet;

    .line 8534
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2911:Lorg/antlr/runtime/BitSet;

    .line 8535
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22s2913:Lorg/antlr/runtime/BitSet;

    .line 8536
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22t_in_insn_format22t2936:Lorg/antlr/runtime/BitSet;

    .line 8537
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t2938:Lorg/antlr/runtime/BitSet;

    .line 8538
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2942:Lorg/antlr/runtime/BitSet;

    .line 8539
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2946:Lorg/antlr/runtime/BitSet;

    .line 8540
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format22t2948:Lorg/antlr/runtime/BitSet;

    .line 8541
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22x_in_insn_format22x2971:Lorg/antlr/runtime/BitSet;

    .line 8542
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_60

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x2973:Lorg/antlr/runtime/BitSet;

    .line 8543
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_61

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2977:Lorg/antlr/runtime/BitSet;

    .line 8544
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2981:Lorg/antlr/runtime/BitSet;

    .line 8545
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT23x_in_insn_format23x3004:Lorg/antlr/runtime/BitSet;

    .line 8546
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_62

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x3006:Lorg/antlr/runtime/BitSet;

    .line 8547
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_63

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3010:Lorg/antlr/runtime/BitSet;

    .line 8548
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_64

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3014:Lorg/antlr/runtime/BitSet;

    .line 8549
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3018:Lorg/antlr/runtime/BitSet;

    .line 8550
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT30t_in_insn_format30t3041:Lorg/antlr/runtime/BitSet;

    .line 8551
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_65

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t3043:Lorg/antlr/runtime/BitSet;

    .line 8552
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format30t3045:Lorg/antlr/runtime/BitSet;

    .line 8553
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31c_in_insn_format31c3068:Lorg/antlr/runtime/BitSet;

    .line 8554
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_66

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c3070:Lorg/antlr/runtime/BitSet;

    .line 8555
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_67

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31c3072:Lorg/antlr/runtime/BitSet;

    .line 8556
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format31c3074:Lorg/antlr/runtime/BitSet;

    .line 8557
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31i_in_insn_format31i3097:Lorg/antlr/runtime/BitSet;

    .line 8558
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_68

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31i_in_insn_format31i3099:Lorg/antlr/runtime/BitSet;

    .line 8559
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_69

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31i3101:Lorg/antlr/runtime/BitSet;

    .line 8560
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format31i3103:Lorg/antlr/runtime/BitSet;

    .line 8561
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31t_in_insn_format31t3126:Lorg/antlr/runtime/BitSet;

    .line 8562
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t3128:Lorg/antlr/runtime/BitSet;

    .line 8563
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31t3130:Lorg/antlr/runtime/BitSet;

    .line 8564
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format31t3132:Lorg/antlr/runtime/BitSet;

    .line 8565
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT32x_in_insn_format32x3155:Lorg/antlr/runtime/BitSet;

    .line 8566
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x3157:Lorg/antlr/runtime/BitSet;

    .line 8567
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3161:Lorg/antlr/runtime/BitSet;

    .line 8568
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3165:Lorg/antlr/runtime/BitSet;

    .line 8569
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3193:Lorg/antlr/runtime/BitSet;

    .line 8570
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_6e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3195:Lorg/antlr/runtime/BitSet;

    .line 8571
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_6f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_call_site3197:Lorg/antlr/runtime/BitSet;

    .line 8572
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format35c_call_site3199:Lorg/antlr/runtime/BitSet;

    .line 8573
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_METHOD_in_insn_format35c_method3222:Lorg/antlr/runtime/BitSet;

    .line 8574
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_70

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_insn_format35c_method3224:Lorg/antlr/runtime/BitSet;

    .line 8575
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_71

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_method3226:Lorg/antlr/runtime/BitSet;

    .line 8576
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format35c_method3228:Lorg/antlr/runtime/BitSet;

    .line 8577
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_TYPE_in_insn_format35c_type3251:Lorg/antlr/runtime/BitSet;

    .line 8578
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_72

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type3253:Lorg/antlr/runtime/BitSet;

    .line 8579
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_73

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_type3255:Lorg/antlr/runtime/BitSet;

    .line 8580
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type3257:Lorg/antlr/runtime/BitSet;

    .line 8581
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3285:Lorg/antlr/runtime/BitSet;

    .line 8582
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_74

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3287:Lorg/antlr/runtime/BitSet;

    .line 8583
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_75

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_call_site3289:Lorg/antlr/runtime/BitSet;

    .line 8584
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format3rc_call_site3291:Lorg/antlr/runtime/BitSet;

    .line 8585
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_METHOD_in_insn_format3rc_method3314:Lorg/antlr/runtime/BitSet;

    .line 8586
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_76

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method3316:Lorg/antlr/runtime/BitSet;

    .line 8587
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_77

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_method3318:Lorg/antlr/runtime/BitSet;

    .line 8588
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format3rc_method3320:Lorg/antlr/runtime/BitSet;

    .line 8589
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_TYPE_in_insn_format3rc_type3343:Lorg/antlr/runtime/BitSet;

    .line 8590
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_78

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type3345:Lorg/antlr/runtime/BitSet;

    .line 8591
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_79

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_type3347:Lorg/antlr/runtime/BitSet;

    .line 8592
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type3349:Lorg/antlr/runtime/BitSet;

    .line 8593
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT45cc_METHOD_in_insn_format45cc_method3372:Lorg/antlr/runtime/BitSet;

    .line 8594
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_insn_format45cc_method3374:Lorg/antlr/runtime/BitSet;

    .line 8595
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_7b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format45cc_method3376:Lorg/antlr/runtime/BitSet;

    .line 8596
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format45cc_method3378:Lorg/antlr/runtime/BitSet;

    .line 8597
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format45cc_method3380:Lorg/antlr/runtime/BitSet;

    .line 8598
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT4rcc_METHOD_in_insn_format4rcc_method3403:Lorg/antlr/runtime/BitSet;

    .line 8599
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_insn_format4rcc_method3405:Lorg/antlr/runtime/BitSet;

    .line 8600
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_7e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format4rcc_method3407:Lorg/antlr/runtime/BitSet;

    .line 8601
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format4rcc_method3409:Lorg/antlr/runtime/BitSet;

    .line 8602
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format4rcc_method3411:Lorg/antlr/runtime/BitSet;

    .line 8603
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT51l_in_insn_format51l_type3434:Lorg/antlr/runtime/BitSet;

    .line 8604
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_80

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l_type3436:Lorg/antlr/runtime/BitSet;

    .line 8605
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_81

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format51l_type3438:Lorg/antlr/runtime/BitSet;

    .line 8606
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format51l_type3440:Lorg/antlr/runtime/BitSet;

    .line 8607
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_ARRAY_DATA_in_insn_array_data_directive3463:Lorg/antlr/runtime/BitSet;

    .line 8608
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENT_SIZE_in_insn_array_data_directive3466:Lorg/antlr/runtime/BitSet;

    .line 8609
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_array_data_directive3468:Lorg/antlr/runtime/BitSet;

    .line 8610
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_elements_in_insn_array_data_directive3471:Lorg/antlr/runtime/BitSet;

    .line 8611
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_PACKED_SWITCH_in_insn_packed_switch_directive3493:Lorg/antlr/runtime/BitSet;

    .line 8612
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_START_KEY_in_insn_packed_switch_directive3496:Lorg/antlr/runtime/BitSet;

    .line 8613
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive3498:Lorg/antlr/runtime/BitSet;

    .line 8614
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_packed_switch_elements_in_insn_packed_switch_directive3501:Lorg/antlr/runtime/BitSet;

    .line 8615
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_SPARSE_SWITCH_in_insn_sparse_switch_directive3525:Lorg/antlr/runtime/BitSet;

    .line 8616
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_sparse_switch_elements_in_insn_sparse_switch_directive3527:Lorg/antlr/runtime/BitSet;

    .line 8617
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_82

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor3548:Lorg/antlr/runtime/BitSet;

    .line 8618
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_array_descriptor3552:Lorg/antlr/runtime/BitSet;

    .line 8619
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_array_descriptor3580:Lorg/antlr/runtime/BitSet;

    .line 8620
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor3598:Lorg/antlr/runtime/BitSet;

    .line 8621
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor3606:Lorg/antlr/runtime/BitSet;

    .line 8622
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_nonvoid_type_descriptor3614:Lorg/antlr/runtime/BitSet;

    .line 8623
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor3635:Lorg/antlr/runtime/BitSet;

    .line 8624
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_reference_type_descriptor3643:Lorg/antlr/runtime/BitSet;

    .line 8625
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VOID_TYPE_in_type_descriptor3663:Lorg/antlr/runtime/BitSet;

    .line 8626
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_type_descriptor3671:Lorg/antlr/runtime/BitSet;

    .line 8627
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_short_integral_literal3689:Lorg/antlr/runtime/BitSet;

    .line 8628
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_short_integral_literal3701:Lorg/antlr/runtime/BitSet;

    .line 8629
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_short_integral_literal3713:Lorg/antlr/runtime/BitSet;

    .line 8630
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_short_integral_literal3721:Lorg/antlr/runtime/BitSet;

    .line 8631
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_short_integral_literal3729:Lorg/antlr/runtime/BitSet;

    .line 8632
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_integral_literal3744:Lorg/antlr/runtime/BitSet;

    .line 8633
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_integral_literal3756:Lorg/antlr/runtime/BitSet;

    .line 8634
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_integral_literal3764:Lorg/antlr/runtime/BitSet;

    .line 8635
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_integral_literal3772:Lorg/antlr/runtime/BitSet;

    .line 8636
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INTEGER_LITERAL_in_integer_literal3788:Lorg/antlr/runtime/BitSet;

    .line 8637
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_LONG_LITERAL_in_long_literal3803:Lorg/antlr/runtime/BitSet;

    .line 8638
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SHORT_LITERAL_in_short_literal3818:Lorg/antlr/runtime/BitSet;

    .line 8639
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BYTE_LITERAL_in_byte_literal3833:Lorg/antlr/runtime/BitSet;

    .line 8640
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_FLOAT_LITERAL_in_float_literal3848:Lorg/antlr/runtime/BitSet;

    .line 8641
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_DOUBLE_LITERAL_in_double_literal3863:Lorg/antlr/runtime/BitSet;

    .line 8642
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CHAR_LITERAL_in_char_literal3878:Lorg/antlr/runtime/BitSet;

    .line 8643
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_STRING_LITERAL_in_string_literal3893:Lorg/antlr/runtime/BitSet;

    .line 8644
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BOOL_LITERAL_in_bool_literal3912:Lorg/antlr/runtime/BitSet;

    .line 8645
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ARRAY_in_array_literal3934:Lorg/antlr/runtime/BitSet;

    .line 8646
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_83

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_array_literal3937:Lorg/antlr/runtime/BitSet;

    .line 8647
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATIONS_in_annotations3962:Lorg/antlr/runtime/BitSet;

    .line 8648
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_84

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_in_annotations3965:Lorg/antlr/runtime/BitSet;

    .line 8649
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_in_annotation3994:Lorg/antlr/runtime/BitSet;

    .line 8650
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_85

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ANNOTATION_VISIBILITY_in_annotation3996:Lorg/antlr/runtime/BitSet;

    .line 8651
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_annotation3998:Lorg/antlr/runtime/BitSet;

    .line 8652
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_ELEMENT_in_annotation_element4019:Lorg/antlr/runtime/BitSet;

    .line 8653
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_86

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_annotation_element4021:Lorg/antlr/runtime/BitSet;

    .line 8654
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_annotation_element4023:Lorg/antlr/runtime/BitSet;

    .line 8655
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUBANNOTATION_in_subannotation4050:Lorg/antlr/runtime/BitSet;

    .line 8656
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_87

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_subannotation4060:Lorg/antlr/runtime/BitSet;

    .line 8657
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_88

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_element_in_subannotation4071:Lorg/antlr/runtime/BitSet;

    .line 8658
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_FIELD_in_field_literal4110:Lorg/antlr/runtime/BitSet;

    .line 8659
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_field_literal4112:Lorg/antlr/runtime/BitSet;

    .line 8660
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_in_method_literal4133:Lorg/antlr/runtime/BitSet;

    .line 8661
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_literal4135:Lorg/antlr/runtime/BitSet;

    .line 8662
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ENUM_in_enum_literal4156:Lorg/antlr/runtime/BitSet;

    .line 8663
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_enum_literal4158:Lorg/antlr/runtime/BitSet;

    return-void

    nop

    :array_0
    .array-data 8
        0x0
        -0x8000000000000000L
    .end array-data

    :array_1
    .array-data 8
        0x0
        0x40000000000000L
    .end array-data

    :array_2
    .array-data 8
        0x0
        0x1000000000L
    .end array-data

    :array_3
    .array-data 8
        0x0
        0x200000000000000L
        0x100000000002000L
    .end array-data

    :array_4
    .array-data 8
        0x0
        0x200000000000000L
        0x2000
    .end array-data

    :array_5
    .array-data 8
        0x0
        0x0
        0x2000
    .end array-data

    :array_6
    .array-data 8
        0x0
        0x200000000L
    .end array-data

    :array_7
    .array-data 8
        0x2
        0x200000000000000L
    .end array-data

    :array_8
    .array-data 8
        0x8
        0x20000000000000L
    .end array-data

    :array_9
    .array-data 8
        0x8
        0x4000000000000000L    # 2.0
    .end array-data

    :array_a
    .array-data 8
        0x0
        0x400000000L
    .end array-data

    :array_b
    .array-data 8
        0x0
        0x100000000000000L
    .end array-data

    :array_c
    .array-data 8
        0x8
        0x1000000000L
    .end array-data

    :array_d
    .array-data 8
        0x8000809808L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_e
    .array-data 8
        0x8
        0x0
        0x0
        0x10000
    .end array-data

    :array_f
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_10
    .array-data 8
        0x8000009808L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_11
    .array-data 8
        0x0
        0x400000000L
    .end array-data

    :array_12
    .array-data 8
        0x0
        0x2000000000000000L
        0x204
    .end array-data

    :array_13
    .array-data 8
        0x0
        0x0
        0x4
    .end array-data

    :array_14
    .array-data 8
        0x0
        0x100000000000L
    .end array-data

    :array_15
    .array-data 8
        0x0
        0x0
        0x40
    .end array-data

    :array_16
    .array-data 8
        0x0
        0x1000000000L
    .end array-data

    :array_17
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_18
    .array-data 8
        0x10102
        0x0
        0x0
        0x400
    .end array-data

    :array_19
    .array-data 8
        0x0
        0x0
        0x0
        0x80000
    .end array-data

    :array_1a
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_1b
    .array-data 8
        0x0
        0x10000000000L
    .end array-data

    :array_1c
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_1d
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_1e
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_1f
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_20
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_21
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_22
    .array-data 8
        0x8
        0xc0000000000L
    .end array-data

    :array_23
    .array-data 8
        0x8
        0x80000000000L
    .end array-data

    :array_24
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_25
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_26
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_27
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_28
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_29
    .array-data 8
        0x8
        0x0
        0x20
    .end array-data

    :array_2a
    .array-data 8
        0x0
        0x1000000000L
        0x0
        0x80000
    .end array-data

    :array_2b
    .array-data 8
        0x0
        0x1000000000L
    .end array-data

    :array_2c
    .array-data 8
        0x8
        0x0
        0x0
        0x80008
    .end array-data

    :array_2d
    .array-data 8
        0x10108
        0x0
        0x0
        0x80400
    .end array-data

    :array_2e
    .array-data 8
        0x10108
        0x0
        0x0
        0x80400
    .end array-data

    :array_2f
    .array-data 8
        0x8
        0x0
        0x0
        0x80000
    .end array-data

    :array_30
    .array-data 8
        0x8000819908L
        0x7c00080000000L
        0x2080000000000001L    # 3.818670454374507E-152
        0x888408
    .end array-data

    :array_31
    .array-data 8
        0x8
        0x1c18000000000000L    # 2.425904767171317E-173
        0x7fffffffffb100L
    .end array-data

    :array_32
    .array-data 8
        0x8
        0x1c18000000000000L    # 2.425904767171317E-173
        0x7fffffffffb100L
    .end array-data

    :array_33
    .array-data 8
        0x8
        0x1c18000000000000L    # 2.425904767171317E-173
        0x7fffffffffb100L
    .end array-data

    :array_34
    .array-data 8
        0x8
        0x0
        0x0
        0x1000
    .end array-data

    :array_35
    .array-data 8
        0x8
        0x0
        0x0
        0x1000
    .end array-data

    :array_36
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_37
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_38
    .array-data 8
        0x9000
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_39
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_3a
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_3b
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_3c
    .array-data 8
        0x0
        0x0
        0x0
        0x400000
    .end array-data

    :array_3d
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_3e
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_3f
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_40
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_41
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_42
    .array-data 8
        0x0
        0x40000
        0x0
        0x3
    .end array-data

    :array_43
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_44
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_45
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_46
    .array-data 8
        0x0
        0x0
        0x0
        0x80000
    .end array-data

    :array_47
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_48
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_49
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_4a
    .array-data 8
        0x8000009800L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_4b
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_4c
    .array-data 8
        0x8000809800L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_4d
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_4e
    .array-data 8
        0x9000
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_4f
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_50
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_51
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_52
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_53
    .array-data 8
        0x9000
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_54
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_55
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_56
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_57
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_58
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_59
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_5a
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_5b
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_5c
    .array-data 8
        0x9000
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_5d
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_5e
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_5f
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_60
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_61
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_62
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_63
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_64
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_65
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_66
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_67
    .array-data 8
        0x0
        0x0
        0x0
        0x80000
    .end array-data

    :array_68
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_69
    .array-data 8
        0x8000009800L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_6a
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_6b
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_6c
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_6d
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_6e
    .array-data 8
        0x0
        0x0
        0x400
    .end array-data

    :array_6f
    .array-data 8
        0x0
        0x20000000000L
    .end array-data

    :array_70
    .array-data 8
        0x0
        0x0
        0x400
    .end array-data

    :array_71
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_72
    .array-data 8
        0x0
        0x0
        0x400
    .end array-data

    :array_73
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_74
    .array-data 8
        0x0
        0x0
        0x800
    .end array-data

    :array_75
    .array-data 8
        0x0
        0x20000000000L
    .end array-data

    :array_76
    .array-data 8
        0x0
        0x0
        0x800
    .end array-data

    :array_77
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_78
    .array-data 8
        0x0
        0x0
        0x800
    .end array-data

    :array_79
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_7a
    .array-data 8
        0x0
        0x0
        0x400
    .end array-data

    :array_7b
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_7c
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_7d
    .array-data 8
        0x0
        0x0
        0x800
    .end array-data

    :array_7e
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_7f
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_80
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_81
    .array-data 8
        0x8000809800L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_82
    .array-data 8
        0x10000
        0x0
        0x0
        0x400
    .end array-data

    :array_83
    .array-data 8
        0x8000819908L
        0x7c00080000000L
        0x2080000000000001L    # 3.818670454374507E-152
        0x888408
    .end array-data

    :array_84
    .array-data 8
        0x8
        0x800000000L
    .end array-data

    :array_85
    .array-data 8
        0x0
        0x0
        0x80000000000000L
    .end array-data

    :array_86
    .array-data 8
        0x8000819900L
        0x7c00080000000L
        0x2080000000000001L    # 3.818670454374507E-152
        0x888408
    .end array-data

    :array_87
    .array-data 8
        0x8
        0x2000000000L
    .end array-data

    :array_88
    .array-data 8
        0x8
        0x2000000000L
    .end array-data
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;)V
    .locals 1

    .line 340
    new-instance v0, Lorg/antlr/runtime/RecognizerSharedState;

    invoke-direct {v0}, Lorg/antlr/runtime/RecognizerSharedState;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/jf/smali/smaliTreeWalker;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 0

    .line 343
    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeParser;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    const/4 p1, 0x0

    .line 351
    iput-boolean p1, p0, Lorg/jf/smali/smaliTreeWalker;->verboseErrors:Z

    const/16 p2, 0xf

    .line 352
    iput p2, p0, Lorg/jf/smali/smaliTreeWalker;->apiLevel:I

    .line 353
    invoke-static {p2}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object p2

    iput-object p2, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    .line 355
    iput p1, p0, Lorg/jf/smali/smaliTreeWalker;->callSiteNameIndex:I

    .line 2230
    new-instance p1, Ljava/util/Stack;

    invoke-direct {p1}, Ljava/util/Stack;-><init>()V

    iput-object p1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    return-void
.end method

.method private parseRegister_byte(Ljava/lang/String;)S
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jf/smali/SemanticException;
        }
    .end annotation

    .line 390
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 391
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    const/4 v2, 0x1

    .line 393
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v2

    const/4 v3, 0x0

    .line 394
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v4, 0x70

    if-ne p1, v4, :cond_0

    sub-int/2addr v0, v1

    add-int/2addr v2, v0

    :cond_0
    const/16 p1, 0x200

    if-ge v2, p1, :cond_1

    int-to-short p0, v2

    return p0

    .line 398
    :cond_1
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object p0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v0, "The maximum allowed register in this context is v255"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-direct {p1, p0, v0, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method

.method private parseRegister_nibble(Ljava/lang/String;)B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jf/smali/SemanticException;
        }
    .end annotation

    .line 372
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 373
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    const/4 v2, 0x1

    .line 376
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v2

    const/4 v3, 0x0

    .line 377
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v4, 0x70

    if-ne p1, v4, :cond_0

    sub-int/2addr v0, v1

    add-int/2addr v2, v0

    :cond_0
    const/16 p1, 0x20

    if-ge v2, p1, :cond_1

    int-to-byte p0, v2

    return p0

    .line 381
    :cond_1
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object p0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v0, "The maximum allowed register in this context is list of registers is v15"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-direct {p1, p0, v0, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method

.method private parseRegister_short(Ljava/lang/String;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jf/smali/SemanticException;
        }
    .end annotation

    .line 406
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 407
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    const/4 v2, 0x1

    .line 409
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    .line 410
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v4, 0x70

    if-ne p1, v4, :cond_0

    sub-int/2addr v0, v1

    add-int/2addr v2, v0

    :cond_0
    const/high16 p1, 0x20000

    if-ge v2, p1, :cond_1

    return v2

    .line 414
    :cond_1
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object p0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v0, "The maximum allowed register in this context is v65535"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-direct {p1, p0, v0, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method


# virtual methods
.method public final access_list()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 827
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_LIST_in_access_list247:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x61

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 828
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 829
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 834
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    .line 855
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x4

    if-ne v1, v5, :cond_0

    .line 843
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_list265:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 845
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jf/dexlib2/AccessFlags;->getAccessFlag(Ljava/lang/String;)Lorg/jf/dexlib2/AccessFlags;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v1

    or-int/2addr v0, v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    .line 855
    invoke-virtual {p0, v3, v1, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return v0

    :catchall_0
    move-exception p0

    .line 867
    throw p0

    :catch_0
    move-exception v1

    .line 862
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 863
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return v0
.end method

.method public final access_or_restriction_list()Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 882
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;-><init>()V

    .line 883
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->start:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 889
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    .line 891
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 897
    :try_start_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_OR_RESTRICTION_LIST_in_access_or_restriction_list308:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0x62

    invoke-virtual {p0, v4, v6, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 898
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-ne v4, v5, :cond_5

    .line 899
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v5, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v4, v6

    .line 904
    :goto_0
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/4 v7, 0x4

    if-ne v5, v7, :cond_0

    .line 916
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_or_restriction_list326:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5, v7, v8}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    .line 918
    iget v7, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    invoke-virtual {v5}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/jf/dexlib2/AccessFlags;->getAccessFlag(Ljava/lang/String;)Lorg/jf/dexlib2/AccessFlags;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v5

    or-int/2addr v7, v5

    iput v7, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    goto :goto_0

    .line 949
    :cond_0
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v8, 0x29

    if-ne v5, v8, :cond_4

    .line 925
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_HIDDENAPI_RESTRICTION_in_access_or_restriction_list356:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v7, v8, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    .line 927
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iget v7, v7, Lorg/jf/dexlib2/Opcodes;->api:I

    const/16 v8, 0x1d

    if-lt v7, v8, :cond_3

    .line 931
    invoke-virtual {v5}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/jf/dexlib2/HiddenApiRestriction;->forName(Ljava/lang/String;)Lorg/jf/dexlib2/HiddenApiRestriction;

    move-result-object v7

    .line 932
    invoke-virtual {v7}, Lorg/jf/dexlib2/HiddenApiRestriction;->isDomainSpecificApiFlag()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 933
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    if-nez v4, :cond_2

    move-object v4, v7

    goto :goto_0

    .line 936
    :cond_2
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Only one hidden api restriction may be specified."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v2, v3, v5, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    .line 928
    :cond_3
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Hidden API restrictions are only supported on api 29 and above."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v2, v3, v5, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    :cond_4
    const/4 v1, 0x3

    .line 949
    invoke-virtual {p0, v7, v1, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v6, v4

    .line 953
    :cond_5
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    if-eqz v6, :cond_6

    .line 955
    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 957
    :cond_6
    invoke-virtual {v1, v3}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 958
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->hiddenApiRestrictions:Ljava/util/Set;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 969
    throw p0

    :catch_0
    move-exception v1

    .line 964
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 965
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final annotation()Lorg/jf/dexlib2/iface/Annotation;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7977
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_in_annotation3994:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x63

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7978
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7979
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ANNOTATION_VISIBILITY_in_annotation3996:Lorg/antlr/runtime/BitSet;

    const/4 v3, 0x6

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 7980
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_annotation3998:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7981
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->subannotation()Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    move-result-object v2

    .line 7982
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7984
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 7987
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-static {v1}, Lorg/jf/dexlib2/AnnotationVisibility;->getVisibility(Ljava/lang/String;)I

    move-result v1

    .line 7988
    new-instance v3, Lorg/jf/dexlib2/immutable/ImmutableAnnotation;

    if-eqz v2, :cond_1

    move-object v4, v2

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    iget-object v4, v2, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->annotationType:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v4, v0

    :goto_1
    if-eqz v2, :cond_2

    move-object v5, v2

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->elements:Ljava/util/List;

    goto :goto_2

    :cond_2
    move-object v2, v0

    :goto_2
    invoke-direct {v3, v1, v4, v2}, Lorg/jf/dexlib2/immutable/ImmutableAnnotation;-><init>(ILjava/lang/String;Ljava/util/Collection;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception p0

    .line 7999
    throw p0

    :catch_0
    move-exception v1

    .line 7994
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7995
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final annotation_element()Lorg/jf/dexlib2/iface/AnnotationElement;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 8019
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_ELEMENT_in_annotation_element4019:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x65

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8020
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8021
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_annotation_element4021:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 8022
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_annotation_element4023:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8023
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v2

    .line 8024
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8026
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8029
    new-instance v3, Lorg/jf/dexlib2/immutable/ImmutableAnnotationElement;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-direct {v3, v1, v2}, Lorg/jf/dexlib2/immutable/ImmutableAnnotationElement;-><init>(Ljava/lang/String;Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception p0

    .line 8040
    throw p0

    :catch_0
    move-exception v1

    .line 8035
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8036
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final annotations()Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7906
    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 7907
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATIONS_in_annotations3962:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x64

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7908
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    .line 7909
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7914
    :cond_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0x63

    if-ne v2, v4, :cond_1

    .line 7923
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_in_annotations3965:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7924
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotation()Lorg/jf/dexlib2/iface/Annotation;

    move-result-object v2

    .line 7925
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7929
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/Annotation;

    if-eqz v4, :cond_0

    .line 7931
    new-instance v1, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Multiple annotations of type %s"

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v1, v3, v4, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 7942
    :cond_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7946
    :cond_2
    new-instance v2, Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception p0

    .line 7957
    throw p0

    :catch_0
    move-exception v1

    .line 7952
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7953
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final array_descriptor()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7079
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor3548:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x8

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 7082
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v3, 0xca

    if-ne v2, v3, :cond_2

    .line 7100
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_array_descriptor3552:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    .line 7101
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 v3, 0x10

    if-ne v2, v3, :cond_5

    .line 7107
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_array_descriptor3580:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    .line 7108
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v0

    :goto_2
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_4
    move-object v2, v0

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 7091
    :cond_5
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x28

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7093
    throw v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 7123
    throw p0

    :catch_0
    move-exception v1

    .line 7118
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7119
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final array_elements()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Number;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2045
    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2046
    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENTS_in_array_elements905:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x66

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2047
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    .line 2048
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2053
    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0xb

    if-lt v2, v4, :cond_0

    const/16 v4, 0xc

    if-le v2, v4, :cond_1

    :cond_0
    const/16 v4, 0xf

    if-eq v2, v4, :cond_1

    const/16 v4, 0x17

    if-eq v2, v4, :cond_1

    const/16 v4, 0x27

    if-eq v2, v4, :cond_1

    const/16 v4, 0x5f

    if-eq v2, v4, :cond_1

    const/16 v4, 0xbd

    if-eq v2, v4, :cond_1

    const/16 v4, 0xcf

    if-eq v2, v4, :cond_1

    .line 2077
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    .line 2062
    :cond_1
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_number_in_array_elements914:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2063
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_64bit_literal_number()Ljava/lang/Number;

    move-result-object v2

    .line 2064
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2067
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    return-object v1

    :catch_0
    move-exception v0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 2089
    throw p0

    :catch_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 2084
    :goto_1
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2085
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final array_literal()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7845
    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7846
    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ARRAY_in_array_literal3934:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x6e

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7847
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v5, 0x2

    if-ne v2, v5, :cond_4

    .line 7848
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v5, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7853
    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v5, 0x8

    if-eq v2, v5, :cond_3

    const/16 v5, 0xb

    if-lt v2, v5, :cond_0

    const/16 v5, 0xc

    if-le v2, v5, :cond_3

    :cond_0
    const/16 v5, 0xf

    if-lt v2, v5, :cond_1

    const/16 v5, 0x10

    if-le v2, v5, :cond_3

    :cond_1
    const/16 v5, 0x17

    if-eq v2, v5, :cond_3

    const/16 v5, 0x27

    if-eq v2, v5, :cond_3

    const/16 v5, 0x5f

    if-eq v2, v5, :cond_3

    if-lt v2, v4, :cond_2

    const/16 v5, 0x72

    if-le v2, v5, :cond_3

    :cond_2
    const/16 v5, 0x80

    if-eq v2, v5, :cond_3

    const/16 v5, 0xb7

    if-eq v2, v5, :cond_3

    const/16 v5, 0xbd

    if-eq v2, v5, :cond_3

    const/16 v5, 0xc3

    if-eq v2, v5, :cond_3

    const/16 v5, 0xca

    if-eq v2, v5, :cond_3

    const/16 v5, 0xcf

    if-eq v2, v5, :cond_3

    const/16 v5, 0xd3

    if-eq v2, v5, :cond_3

    const/16 v5, 0xd7

    if-eq v2, v5, :cond_3

    .line 7875
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    .line 7862
    :cond_3
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_array_literal3937:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7863
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v2

    .line 7864
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7866
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_4
    return-object v1

    :catch_0
    move-exception v0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 7887
    throw p0

    :catch_1
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    .line 7882
    :goto_1
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7883
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final bool_literal()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7815
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BOOL_LITERAL_in_bool_literal3912:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7816
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 7826
    throw p0

    :catch_0
    move-exception v0

    .line 7821
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7822
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final byte_literal()B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7662
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BYTE_LITERAL_in_byte_literal3833:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xc

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7663
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseByte(Ljava/lang/String;)B

    move-result p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 7673
    throw p0

    :catch_0
    move-exception v0

    .line 7668
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7669
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final call_site_extra_arguments()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4009
    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4010
    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_EXTRA_ARGUMENTS_in_call_site_extra_arguments1868:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x68

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4011
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_4

    .line 4012
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4017
    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0x8

    if-eq v2, v4, :cond_3

    const/16 v4, 0xb

    if-lt v2, v4, :cond_0

    const/16 v4, 0xc

    if-le v2, v4, :cond_3

    :cond_0
    const/16 v4, 0xf

    if-lt v2, v4, :cond_1

    const/16 v4, 0x10

    if-le v2, v4, :cond_3

    :cond_1
    const/16 v4, 0x17

    if-eq v2, v4, :cond_3

    const/16 v4, 0x27

    if-eq v2, v4, :cond_3

    const/16 v4, 0x5f

    if-eq v2, v4, :cond_3

    const/16 v4, 0x6e

    if-lt v2, v4, :cond_2

    const/16 v4, 0x72

    if-le v2, v4, :cond_3

    :cond_2
    const/16 v4, 0x80

    if-eq v2, v4, :cond_3

    const/16 v4, 0xb7

    if-eq v2, v4, :cond_3

    const/16 v4, 0xbd

    if-eq v2, v4, :cond_3

    const/16 v4, 0xc3

    if-eq v2, v4, :cond_3

    const/16 v4, 0xca

    if-eq v2, v4, :cond_3

    const/16 v4, 0xcf

    if-eq v2, v4, :cond_3

    const/16 v4, 0xd3

    if-eq v2, v4, :cond_3

    const/16 v4, 0xd7

    if-eq v2, v4, :cond_3

    .line 4039
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    .line 4026
    :cond_3
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_call_site_extra_arguments1871:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4027
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v2

    .line 4028
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 4030
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_4
    return-object v1

    :catch_0
    move-exception v0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 4051
    throw p0

    :catch_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 4046
    :goto_1
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4047
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final call_site_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v1, 0x0

    .line 2614
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_REFERENCE_in_call_site_reference1300:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x69

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2615
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2616
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_call_site_reference1304:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 2617
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_call_site_reference1308:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2618
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v6

    .line 2619
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2621
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_call_site_reference1310:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2622
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v7

    .line 2623
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2625
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_extra_arguments_in_call_site_reference1320:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2626
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->call_site_extra_arguments()Ljava/util/List;

    move-result-object v8

    .line 2627
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2629
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_call_site_reference1322:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2630
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v2

    .line 2631
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2633
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 2636
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_0

    :cond_0
    move-object v4, v1

    .line 2637
    :goto_0
    new-instance v5, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    const/4 v0, 0x4

    invoke-direct {v5, v0, v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;-><init>(ILorg/jf/dexlib2/immutable/reference/ImmutableReference;)V

    .line 2640
    new-instance v3, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    invoke-direct/range {v3 .. v8}, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;-><init>(Ljava/lang/String;Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;Ljava/lang/String;Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;Ljava/util/List;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 2653
    throw p0

    :catch_0
    move-exception v0

    .line 2648
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2649
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final catch_directive()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3316
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCH_in_catch_directive1558:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x6a

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3317
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3318
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_catch_directive1560:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3319
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v0

    .line 3320
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3322
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1564:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3323
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 3324
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3326
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1568:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3327
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 3328
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3330
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1572:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3331
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v4

    .line 3332
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3334
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3337
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v5, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v0, :cond_0

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_0
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v0

    invoke-virtual {v5, v0, v1, v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addCatch(Lorg/jf/dexlib2/iface/reference/TypeReference;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3349
    throw p0

    :catch_0
    move-exception v0

    .line 3344
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3345
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final catchall_directive()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3366
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHALL_in_catchall_directive1588:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x6b

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3367
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3368
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1592:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3369
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v0

    .line 3370
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3372
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1596:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3373
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 3374
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3376
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1600:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3377
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 3378
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3380
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3383
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v2, v0, v1, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addCatch(Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3394
    throw p0

    :catch_0
    move-exception v0

    .line 3389
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3390
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final catches()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/writer/builder/BuilderTryBlock;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3227
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 3232
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHES_in_catches1540:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x6c

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3233
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    .line 3234
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3239
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x6a

    if-ne v1, v3, :cond_0

    .line 3248
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catch_directive_in_catches1542:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3249
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->catch_directive()V

    .line 3250
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v2

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 3264
    :cond_0
    :goto_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x6b

    if-ne v1, v3, :cond_1

    .line 3273
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catchall_directive_in_catches1545:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3274
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->catchall_directive()V

    .line 3275
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v2

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_1

    .line 3285
    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 3297
    throw p0

    :catch_0
    move-exception v1

    .line 3292
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3293
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_2
    return-object v0
.end method

.method public final char_literal()C
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7752
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CHAR_LITERAL_in_char_literal3878:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xf

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7753
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 7763
    throw p0

    :catch_0
    move-exception v0

    .line 7758
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7759
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final class_spec()Lorg/jf/smali/smaliTreeWalker$class_spec_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 580
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$class_spec_return;-><init>()V

    .line 581
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->start:Ljava/lang/Object;

    .line 590
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_class_spec110:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x10

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 591
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_list_in_class_spec112:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 592
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->access_list()I

    move-result v3

    .line 593
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_0

    .line 596
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->type:Ljava/lang/String;

    .line 597
    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->accessFlags:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 608
    throw p0

    :catch_0
    move-exception v1

    .line 603
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 604
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final debug_directive()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3545
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0x73

    if-eq v0, v2, :cond_6

    const/16 v2, 0x74

    if-eq v0, v2, :cond_5

    const/16 v2, 0x7b

    if-eq v0, v2, :cond_4

    const/16 v2, 0x7c

    if-eq v0, v2, :cond_3

    const/16 v2, 0x88

    if-eq v0, v2, :cond_2

    const/16 v2, 0x8c

    if-eq v0, v2, :cond_1

    const/16 v2, 0x8d

    if-ne v0, v2, :cond_0

    .line 3644
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_in_debug_directive1696:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3645
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->source()V

    .line 3646
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3582
    :cond_0
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v1, ""

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v3, 0x1b

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 3584
    throw v0

    .line 3617
    :cond_1
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_restart_local_in_debug_directive1678:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3618
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->restart_local()V

    .line 3619
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3626
    :cond_2
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_prologue_in_debug_directive1684:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3627
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->prologue()V

    .line 3628
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3599
    :cond_3
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_local_in_debug_directive1666:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3600
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->local()V

    .line 3601
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3590
    :cond_4
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_line_in_debug_directive1660:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3591
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->line()V

    .line 3592
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3635
    :cond_5
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_epilogue_in_debug_directive1690:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3636
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->epilogue()V

    .line 3637
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3608
    :cond_6
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_end_local_in_debug_directive1672:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3609
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->end_local()V

    .line 3610
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3659
    throw p0

    :catch_0
    move-exception v0

    .line 3654
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3655
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final double_literal()D
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7722
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_DOUBLE_LITERAL_in_double_literal3863:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x17

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7723
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception p0

    .line 7733
    throw p0

    :catch_0
    move-exception v0

    .line 7728
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7729
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final end_local()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3836
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_END_LOCAL_in_end_local1768:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x73

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3837
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3838
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_end_local1770:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xcc

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3839
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 3842
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v0

    .line 3843
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addEndLocal(I)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3854
    throw p0

    :catch_0
    move-exception v0

    .line 3849
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3850
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final enum_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 8209
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ENUM_in_enum_literal4156:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x6f

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8210
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8211
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_enum_literal4158:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8212
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v1

    .line 8213
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8215
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 8218
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object p0, v1, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    .line 8229
    throw p0

    :catch_0
    move-exception v1

    .line 8224
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8225
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final epilogue()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3926
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_EPILOGUE_in_epilogue1823:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x74

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3928
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addEpilogue()V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3939
    throw p0

    :catch_0
    move-exception v0

    .line 3934
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3935
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final field()Lorg/jf/dexlib2/writer/builder/BuilderField;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v1, 0x0

    .line 1118
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_in_field480:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x75

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1119
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1120
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field482:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xd0

    invoke-virtual {p0, v0, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 1121
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_field484:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1122
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->access_or_restriction_list()Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    move-result-object v3

    .line 1123
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1125
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_TYPE_in_field487:Lorg/antlr/runtime/BitSet;

    const/16 v7, 0x78

    invoke-virtual {p0, v4, v7, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1126
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1127
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field489:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1128
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v2

    .line 1129
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v6

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1131
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1133
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_initial_value_in_field492:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1134
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_initial_value()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v12

    .line 1135
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v6

    iput v7, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1139
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v6}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v4

    const/16 v7, 0x64

    if-ne v4, v7, :cond_0

    .line 1147
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_field494:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1148
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v4

    .line 1149
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v6

    iput v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    move-object v13, v4

    goto :goto_0

    :cond_0
    move-object v13, v1

    .line 1156
    :goto_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 1159
    move-object v5, v3

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget v5, v3, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    move v11, v5

    goto :goto_1

    :cond_1
    move v11, v4

    :goto_1
    if-eqz v3, :cond_2

    .line 1160
    move-object v5, v3

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->hiddenApiRestrictions:Ljava/util/Set;

    move-object v14, v3

    goto :goto_2

    :cond_2
    move-object v14, v1

    .line 1162
    :goto_2
    sget-object v3, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v3, v11}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v3

    if-nez v3, :cond_3

    if-eqz v12, :cond_3

    .line 1163
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v3, "Initial field values can only be specified for static fields."

    new-array v4, v4, [Ljava/lang/Object;

    invoke-direct {v0, v2, v3, v4}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 1166
    :cond_3
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    goto :goto_3

    :cond_4
    move-object v9, v1

    :goto_3
    if-eqz v2, :cond_5

    move-object v0, v2

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v0, v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    move-object v10, v0

    goto :goto_4

    :cond_5
    move-object v10, v1

    :goto_4
    invoke-virtual/range {v7 .. v14}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/jf/dexlib2/iface/value/EncodedValue;Ljava/util/Set;Ljava/util/Set;)Lorg/jf/dexlib2/writer/builder/BuilderField;

    move-result-object p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 1178
    throw p0

    :catch_0
    move-exception v0

    .line 1173
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1174
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final field_initial_value()Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1196
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x3

    const/16 v4, 0x77

    if-ne v1, v4, :cond_0

    .line 1214
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_INITIAL_VALUE_in_field_initial_value515:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1215
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x2

    invoke-virtual {p0, v1, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1216
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_field_initial_value517:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1217
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v1

    .line 1218
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1220
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    :cond_0
    if-eq v1, v3, :cond_1

    const/16 v2, 0x64

    if-eq v1, v2, :cond_1

    .line 1205
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x9

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1207
    throw v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v0

    :catchall_0
    move-exception p0

    .line 1239
    throw p0

    :catch_0
    move-exception v1

    .line 1234
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1235
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final field_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 8131
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_FIELD_in_field_literal4110:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x70

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8132
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8133
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_field_literal4112:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8134
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v1

    .line 8135
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8137
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 8140
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object p0, v1, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    .line 8151
    throw p0

    :catch_0
    move-exception v1

    .line 8146
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8147
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3052
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$field_reference_return;-><init>()V

    .line 3053
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->start:Ljava/lang/Object;

    .line 3065
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eq v1, v3, :cond_0

    const/16 v3, 0x10

    if-eq v1, v3, :cond_0

    move-object v1, v4

    goto :goto_0

    .line 3073
    :cond_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_field_reference1431:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3074
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->reference_type_descriptor()Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    move-result-object v1

    .line 3075
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3082
    :goto_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field_reference1434:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0xd0

    invoke-virtual {p0, v3, v6, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 3083
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field_reference1436:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3084
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v5

    .line 3085
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v2

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

    .line 3089
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v2, v4

    :goto_1
    if-nez v2, :cond_2

    .line 3090
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    goto :goto_2

    :cond_2
    if-eqz v1, :cond_3

    .line 3092
    check-cast v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_2

    :cond_3
    move-object v1, v4

    .line 3094
    :goto_2
    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_4
    move-object v3, v4

    :goto_3
    if-eqz v5, :cond_5

    .line 3095
    move-object v4, v5

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v4, v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_5
    invoke-direct {v2, v1, v3, v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v0, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 3106
    throw p0

    :catch_0
    move-exception v1

    .line 3101
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3102
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final fields()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 984
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 989
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELDS_in_fields405:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x76

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 990
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 991
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 996
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x75

    if-ne v1, v3, :cond_0

    .line 1005
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_in_fields414:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1006
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field()Lorg/jf/dexlib2/writer/builder/BuilderField;

    move-result-object v1

    .line 1007
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1010
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1020
    :cond_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 1032
    throw p0

    :catch_0
    move-exception v1

    .line 1027
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1028
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-object v0
.end method

.method public final fixed_32bit_literal()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1905
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xb

    if-eq v1, v3, :cond_6

    const/16 v3, 0xc

    if-eq v1, v3, :cond_5

    const/16 v3, 0xf

    if-eq v1, v3, :cond_4

    const/16 v3, 0x27

    if-eq v1, v3, :cond_3

    const/16 v3, 0x5f

    if-eq v1, v3, :cond_2

    const/16 v3, 0xbd

    if-eq v1, v3, :cond_1

    const/16 v3, 0xcf

    if-ne v1, v3, :cond_0

    .line 1970
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_32bit_literal851:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1971
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    .line 1972
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 1942
    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0xd

    invoke-direct {v1, v2, v4, v0, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1944
    throw v1

    .line 1960
    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_32bit_literal843:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1961
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    .line 1962
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1964
    invoke-static {v3, v4}, Lorg/jf/smali/LiteralTools;->checkInt(J)V

    long-to-int p0, v3

    return p0

    .line 1950
    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_32bit_literal835:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1951
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    .line 1952
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 1990
    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_32bit_literal867:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1991
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v1

    .line 1992
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1994
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    return p0

    .line 2000
    :cond_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_32bit_literal875:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2001
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v1

    .line 2002
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 1980
    :cond_5
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_32bit_literal859:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1981
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    .line 1982
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 2010
    :cond_6
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_32bit_literal883:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2011
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v1

    .line 2012
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    move-exception p0

    .line 2026
    throw p0

    :catch_0
    move-exception v1

    .line 2021
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2022
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return v0
.end method

.method public final fixed_64bit_literal()J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 1745
    :try_start_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0xb

    if-eq v2, v4, :cond_7

    const/16 v4, 0xc

    if-eq v2, v4, :cond_6

    const/16 v5, 0xf

    if-eq v2, v5, :cond_5

    const/16 v5, 0x17

    if-eq v2, v5, :cond_4

    const/16 v5, 0x27

    if-eq v2, v5, :cond_3

    const/16 v5, 0x5f

    if-eq v2, v5, :cond_2

    const/16 v5, 0xbd

    if-eq v2, v5, :cond_1

    const/16 v5, 0xcf

    if-ne v2, v5, :cond_0

    .line 1815
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal778:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1816
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v2

    .line 1817
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto/16 :goto_0

    .line 1787
    :cond_0
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    const-string v3, ""

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x0

    invoke-direct {v2, v3, v4, v6, v5}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1789
    throw v2

    .line 1805
    :cond_1
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal770:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1806
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v4

    .line 1807
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-wide v4

    .line 1795
    :cond_2
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal762:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1796
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v2

    .line 1797
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 1835
    :cond_3
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal794:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1836
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v2

    .line 1837
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1839
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long v0, p0

    return-wide v0

    .line 1845
    :cond_4
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal802:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1846
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->double_literal()D

    move-result-wide v4

    .line 1847
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1849
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    return-wide v0

    .line 1855
    :cond_5
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal810:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1856
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v2

    .line 1857
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 1825
    :cond_6
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal786:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1826
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v2

    .line 1827
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    :goto_0
    int-to-long v0, v2

    return-wide v0

    .line 1865
    :cond_7
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal818:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1866
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v2

    .line 1867
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_8

    const-wide/16 v0, 0x1

    :cond_8
    return-wide v0

    :catchall_0
    move-exception p0

    .line 1881
    throw p0

    :catch_0
    move-exception v2

    .line 1876
    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1877
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-wide v0
.end method

.method public final fixed_64bit_literal_number()Ljava/lang/Number;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 1584
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0xb

    if-eq v0, v2, :cond_7

    const/16 v3, 0xc

    if-eq v0, v3, :cond_6

    const/16 v3, 0xf

    if-eq v0, v3, :cond_5

    const/16 v3, 0x17

    if-eq v0, v3, :cond_4

    const/16 v3, 0x27

    if-eq v0, v3, :cond_3

    const/16 v3, 0x5f

    if-eq v0, v3, :cond_2

    const/16 v3, 0xbd

    if-eq v0, v3, :cond_1

    const/16 v3, 0xcf

    if-ne v0, v3, :cond_0

    .line 1654
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal_number707:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1655
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v0

    .line 1656
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1658
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    return-object p0

    .line 1626
    :cond_0
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v1, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1628
    throw v0

    .line 1644
    :cond_1
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal_number699:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1645
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v2

    .line 1646
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v1

    iput v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1648
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 1634
    :cond_2
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal_number691:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1635
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v0

    .line 1636
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1638
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 1674
    :cond_3
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal_number723:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1675
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v0

    .line 1676
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1678
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 1684
    :cond_4
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal_number731:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1685
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->double_literal()D

    move-result-wide v2

    .line 1686
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v1

    iput v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1688
    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 1694
    :cond_5
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal_number739:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1695
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v0

    .line 1696
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1698
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 1664
    :cond_6
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal_number715:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1665
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v0

    .line 1666
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1668
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1704
    :cond_7
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal_number747:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1705
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v0

    .line 1706
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1708
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1720
    throw p0

    :catch_0
    move-exception v0

    .line 1715
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1716
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final float_literal()F
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7692
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_FLOAT_LITERAL_in_float_literal3848:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x27

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7693
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 7703
    throw p0

    :catch_0
    move-exception v0

    .line 7698
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7699
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return p0
.end method

.method public getDelegates()[Lorg/antlr/runtime/tree/TreeParser;
    .locals 0

    const/4 p0, 0x0

    .line 333
    new-array p0, p0, [Lorg/antlr/runtime/tree/TreeParser;

    return-object p0
.end method

.method public getErrorHeader(Lorg/antlr/runtime/RecognitionException;)Ljava/lang/String;
    .locals 1

    .line 429
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->getSourceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, p1, Lorg/antlr/runtime/RecognitionException;->line:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, p1, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getErrorMessage(Lorg/antlr/runtime/RecognitionException;[Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 421
    instance-of v0, p1, Lorg/jf/smali/SemanticException;

    if-eqz v0, :cond_0

    .line 422
    invoke-virtual {p1}, Lorg/antlr/runtime/RecognitionException;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 424
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeParser;->getErrorMessage(Lorg/antlr/runtime/RecognitionException;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getGrammarFileName()Ljava/lang/String;
    .locals 0

    .line 347
    const-string p0, "smaliTreeWalker.g"

    return-object p0
.end method

.method public getTokenNames()[Ljava/lang/String;
    .locals 0

    .line 346
    sget-object p0, Lorg/jf/smali/smaliTreeWalker;->tokenNames:[Ljava/lang/String;

    return-object p0
.end method

.method public final header()Lorg/jf/smali/smaliTreeWalker$header_return;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 505
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$header_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$header_return;-><init>()V

    .line 506
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->start:Ljava/lang/Object;

    .line 517
    :try_start_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_class_spec_in_header85:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 518
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->class_spec()Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    move-result-object v1

    .line 519
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 523
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0xb8

    const/4 v5, 0x0

    if-ne v3, v4, :cond_0

    .line 531
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_super_spec_in_header87:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 532
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->super_spec()Ljava/lang/String;

    move-result-object v3

    .line 533
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v2

    iput v6, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    move-object v3, v5

    .line 540
    :goto_0
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_list_in_header90:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 541
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->implements_list()Ljava/util/List;

    move-result-object v4

    .line 542
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v2

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 544
    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_spec_in_header92:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v6}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 545
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->source_spec()Ljava/lang/String;

    move-result-object v6

    .line 546
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v2

    iput v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

    .line 549
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->type:Ljava/lang/String;

    :cond_1
    iput-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    .line 550
    iput-object v5, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->classType:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 551
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->accessFlags:I

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->accessFlags:I

    .line 552
    iput-object v3, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->superType:Ljava/lang/String;

    .line 553
    iput-object v4, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->implementsList:Ljava/util/List;

    .line 554
    iput-object v6, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->sourceSpec:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 565
    throw p0

    :catch_0
    move-exception v1

    .line 560
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 561
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final implements_list()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 700
    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1

    .line 705
    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0x79

    if-ne v2, v4, :cond_0

    .line 714
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_spec_in_implements_list184:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 715
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->implements_spec()Ljava/lang/String;

    move-result-object v2

    .line 716
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 718
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 728
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p0, :cond_1

    return-object v1

    :cond_1
    return-object v0

    :catchall_0
    move-exception p0

    .line 743
    throw p0

    :catch_0
    move-exception v1

    .line 738
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 739
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final implements_spec()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 663
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_IMPLEMENTS_in_implements_spec152:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x79

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 664
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 665
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_implements_spec154:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x10

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 666
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 669
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    .line 680
    throw p0

    :catch_0
    move-exception v1

    .line 675
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 676
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final insn_array_data_directive()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6947
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_ARRAY_DATA_in_insn_array_data_directive3463:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x8f

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6948
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6949
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENT_SIZE_in_insn_array_data_directive3466:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x67

    invoke-virtual {p0, v0, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6950
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6951
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_array_data_directive3468:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6952
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v0

    .line 6953
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6955
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6957
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_elements_in_insn_array_data_directive3471:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6958
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_elements()Ljava/util/List;

    move-result-object v1

    .line 6959
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6961
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6967
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderArrayPayload;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderArrayPayload;-><init>(ILjava/util/List;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6978
    throw p0

    :catch_0
    move-exception v0

    .line 6973
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6974
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format10t()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5260
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10t_in_insn_format10t2314:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x90

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5261
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5262
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t2316:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x2c

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5263
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format10t2318:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5264
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 5265
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5267
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5270
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 5271
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10t;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5282
    throw p0

    :catch_0
    move-exception v0

    .line 5277
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5278
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format10x()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5297
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10x_in_insn_format10x2341:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x91

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5298
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5299
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x2343:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x2d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5300
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5303
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 5304
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    invoke-direct {v2, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5315
    throw p0

    :catch_0
    move-exception v0

    .line 5310
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5311
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format11n()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5332
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11n_in_insn_format11n2366:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x92

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5333
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5334
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n2368:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x2f

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5335
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11n2370:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5336
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format11n2372:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5337
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v3

    .line 5338
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5340
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5343
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5344
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    int-to-long v4, v3

    .line 5347
    invoke-static {v4, v5}, Lorg/jf/smali/LiteralTools;->checkNibble(J)V

    .line 5349
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5360
    throw p0

    :catch_0
    move-exception v0

    .line 5355
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5356
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format11x()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5376
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11x_in_insn_format11x2395:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x93

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5377
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5378
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x2397:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x30

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5379
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11x2399:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5380
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5383
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v3, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5384
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5386
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5397
    throw p0

    :catch_0
    move-exception v0

    .line 5392
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5393
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format12x()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5414
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT12x_in_insn_format12x2422:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x94

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5415
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5416
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT12x_in_insn_format12x2424:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x31

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5417
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2428:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5418
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2432:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 5419
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5422
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5423
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    .line 5424
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v2

    .line 5426
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction12x;

    invoke-direct {v4, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction12x;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5437
    throw p0

    :catch_0
    move-exception v0

    .line 5432
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5433
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format20bc()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5454
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20bc_in_insn_format20bc2455:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x95

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5455
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5456
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc2457:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x33

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5457
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_type_in_insn_format20bc2459:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5458
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->verification_error_type()I

    move-result v1

    .line 5459
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5461
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_reference_in_insn_format20bc2461:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5462
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->verification_error_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    move-result-object v3

    .line 5463
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5465
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5468
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v4, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 5473
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20bc;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5474
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internReference(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/writer/builder/BuilderReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20bc;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5473
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5485
    throw p0

    :catch_0
    move-exception v0

    .line 5480
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5481
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format20t()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5501
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20t_in_insn_format20t2484:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x96

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5502
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5503
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t2486:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x34

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5504
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format20t2488:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5505
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 5506
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5508
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5511
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 5512
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20t;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5523
    throw p0

    :catch_0
    move-exception v0

    .line 5518
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5519
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_field()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5540
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_FIELD_in_insn_format21c_field2511:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x97

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5541
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5542
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5543
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x35

    if-lt v3, v4, :cond_3

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x36

    if-gt v3, v4, :cond_3

    .line 5544
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 5545
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    .line 5551
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_field2523:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xcc

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 5552
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format21c_field2525:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5553
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v4

    .line 5554
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5556
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v1, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5559
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v3, :cond_1

    .line 5560
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v4, :cond_2

    .line 5562
    move-object v2, v4

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v2, v4, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    .line 5564
    :cond_2
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5565
    invoke-virtual {v5, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object v2

    invoke-direct {v4, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5564
    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 5548
    :cond_3
    new-instance v0, Lorg/antlr/runtime/MismatchedSetException;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v2, v1}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    .line 5549
    throw v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 5576
    throw p0

    :catch_0
    move-exception v0

    .line 5571
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5572
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_method_handle()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5593
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2548:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x98

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5594
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5598
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2553:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x37

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5601
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_handle2556:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5602
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_insn_format21c_method_handle2558:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5603
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v3

    .line 5604
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5606
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5609
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5610
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5614
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5615
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5614
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5626
    throw p0

    :catch_0
    move-exception v0

    .line 5621
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5622
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_method_type()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5643
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2581:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x99

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5644
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5648
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2586:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x38

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5651
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_type2589:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5652
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format21c_method_type2591:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5653
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v3

    .line 5654
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5656
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5659
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5660
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5664
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5665
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5664
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5676
    throw p0

    :catch_0
    move-exception v0

    .line 5671
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5672
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_string()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5693
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_STRING_in_insn_format21c_string2614:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9a

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5694
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5695
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string2616:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x39

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5696
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_string2618:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5697
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format21c_string2620:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5698
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v3

    .line 5699
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5701
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5704
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5705
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5707
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5708
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5707
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5719
    throw p0

    :catch_0
    move-exception v0

    .line 5714
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5715
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_type()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5736
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_TYPE_in_insn_format21c_type2643:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9b

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5737
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5738
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type2645:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3a

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5739
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_type2647:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5740
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type2649:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5741
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v3

    .line 5742
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5744
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5747
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5748
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5750
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v3, :cond_2

    .line 5751
    move-object v2, v3

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v3, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_2
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    invoke-direct {v5, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5750
    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5762
    throw p0

    :catch_0
    move-exception v0

    .line 5757
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5758
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21ih()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5779
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21ih_in_insn_format21ih2672:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9c

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5780
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5781
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih2674:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3b

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5782
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21ih2676:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5783
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format21ih2678:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5784
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v3

    .line 5785
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5787
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5790
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5791
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5795
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5806
    throw p0

    :catch_0
    move-exception v0

    .line 5801
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5802
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21lh()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5823
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21lh_in_insn_format21lh2701:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9d

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5824
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5825
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh2703:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3c

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5826
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21lh2705:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5827
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format21lh2707:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5828
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_64bit_literal()J

    move-result-wide v3

    .line 5829
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5831
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5834
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5835
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5839
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21lh;

    invoke-direct {v5, v0, v1, v3, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21lh;-><init>(Lorg/jf/dexlib2/Opcode;IJ)V

    invoke-virtual {v2, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5850
    throw p0

    :catch_0
    move-exception v0

    .line 5845
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5846
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21s()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5867
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21s_in_insn_format21s2730:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9e

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5868
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5869
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s2732:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5870
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21s2734:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5871
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format21s2736:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5872
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v3

    .line 5873
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5875
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5878
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5879
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5883
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5894
    throw p0

    :catch_0
    move-exception v0

    .line 5889
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5890
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21t()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5911
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21t_in_insn_format21t2759:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9f

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5912
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5913
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t2761:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3e

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5914
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21t2763:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5915
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format21t2765:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5916
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 5917
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5919
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5922
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5923
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5925
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5936
    throw p0

    :catch_0
    move-exception v0

    .line 5931
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5932
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22b()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5954
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22b_in_insn_format22b2788:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa0

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5955
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5956
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b2790:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3f

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5957
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2794:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5958
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2798:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 5959
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22b2800:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5960
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v4

    .line 5961
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5963
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5966
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5967
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v3, :cond_2

    .line 5968
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v2

    int-to-long v5, v4

    .line 5971
    invoke-static {v5, v6}, Lorg/jf/smali/LiteralTools;->checkByte(J)V

    .line 5973
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22b;

    invoke-direct {v5, v0, v1, v2, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22b;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    invoke-virtual {v3, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 5984
    throw p0

    :catch_0
    move-exception v0

    .line 5979
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5980
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22c_field()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6002
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_FIELD_in_insn_format22c_field2823:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa1

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6003
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6004
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6005
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x40

    if-lt v3, v4, :cond_4

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x41

    if-gt v3, v4, :cond_4

    .line 6006
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 6007
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    .line 6013
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2837:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xcc

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6014
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2841:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4, v5, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    .line 6015
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format22c_field2843:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6016
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v5

    .line 6017
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v1

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6019
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v1, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6022
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v3, :cond_1

    .line 6023
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v4, :cond_2

    .line 6024
    invoke-virtual {v4}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v3

    if-eqz v5, :cond_3

    .line 6026
    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v2, v5, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    .line 6028
    :cond_3
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6029
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object v2

    invoke-direct {v5, v0, v1, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6028
    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 6010
    :cond_4
    new-instance v0, Lorg/antlr/runtime/MismatchedSetException;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v2, v1}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    .line 6011
    throw v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 6040
    throw p0

    :catch_0
    move-exception v0

    .line 6035
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6036
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22c_type()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6058
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_TYPE_in_insn_format22c_type2866:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6059
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6060
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type2868:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x42

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6061
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2872:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6062
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2876:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6063
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type2878:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6064
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v4

    .line 6065
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6067
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6070
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6071
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    .line 6072
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v3

    .line 6074
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v5, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v6, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v4, :cond_3

    .line 6075
    move-object v2, v4

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v4, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_3
    invoke-virtual {v7, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    invoke-direct {v6, v0, v1, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6074
    invoke-virtual {v5, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6086
    throw p0

    :catch_0
    move-exception v0

    .line 6081
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6082
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22s()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6104
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22s_in_insn_format22s2901:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa3

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6105
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6106
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22s_in_insn_format22s2903:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x44

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6107
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2907:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6108
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2911:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6109
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22s2913:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6110
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v4

    .line 6111
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6113
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6116
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6117
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    .line 6118
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v2

    .line 6122
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;

    invoke-direct {v5, v0, v1, v2, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    invoke-virtual {v3, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6133
    throw p0

    :catch_0
    move-exception v0

    .line 6128
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6129
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22t()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6151
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22t_in_insn_format22t2936:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa4

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6152
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6153
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t2938:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x46

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6154
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2942:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6155
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2946:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6156
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format22t2948:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6157
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v4

    .line 6158
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6160
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6163
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6164
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    .line 6165
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v2

    .line 6167
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22t;

    invoke-direct {v5, v0, v1, v2, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22t;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v3, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6178
    throw p0

    :catch_0
    move-exception v0

    .line 6173
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6174
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22x()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6195
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22x_in_insn_format22x2971:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa5

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6196
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6197
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x2973:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x47

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6198
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2977:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6199
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2981:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6200
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6203
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6204
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v3, :cond_2

    .line 6205
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v2

    .line 6207
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22x;

    invoke-direct {v4, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22x;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6218
    throw p0

    :catch_0
    move-exception v0

    .line 6213
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6214
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format23x()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6236
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT23x_in_insn_format23x3004:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa6

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6237
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6238
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x3006:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x48

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6239
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3010:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6240
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3014:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6241
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3018:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5, v4, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    .line 6242
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6245
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6246
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v3, :cond_2

    .line 6247
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v3

    if-eqz v4, :cond_3

    .line 6248
    invoke-virtual {v4}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_3
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v2

    .line 6250
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction23x;

    invoke-direct {v5, v0, v1, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction23x;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6261
    throw p0

    :catch_0
    move-exception v0

    .line 6256
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6257
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format30t()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6277
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT30t_in_insn_format30t3041:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa7

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6278
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6279
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t3043:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x49

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6280
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format30t3045:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6281
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 6282
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6284
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6287
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 6289
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction30t;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction30t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6300
    throw p0

    :catch_0
    move-exception v0

    .line 6295
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6296
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format31c()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6317
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31c_in_insn_format31c3068:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa8

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6318
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6319
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c3070:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4a

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6320
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31c3072:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6321
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format31c3074:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6322
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v3

    .line 6323
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6325
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6328
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6329
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 6331
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6332
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6331
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6343
    throw p0

    :catch_0
    move-exception v0

    .line 6338
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6339
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format31i()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6360
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31i_in_insn_format31i3097:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa9

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6361
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6362
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31i_in_insn_format31i3099:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4b

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6363
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31i3101:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6364
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format31i3103:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6365
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v3

    .line 6366
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6368
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6371
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6372
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 6376
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6387
    throw p0

    :catch_0
    move-exception v0

    .line 6382
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6383
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format31t()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6404
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31t_in_insn_format31t3126:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xaa

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6405
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6406
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t3128:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6407
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31t3130:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6408
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format31t3132:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6409
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 6410
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6412
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6415
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6417
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 6419
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31t;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31t;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6430
    throw p0

    :catch_0
    move-exception v0

    .line 6425
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6426
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format32x()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6447
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT32x_in_insn_format32x3155:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xab

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6448
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6449
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x3157:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4e

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6450
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3161:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6451
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3165:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6452
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6455
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6456
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v1

    if-eqz v3, :cond_2

    .line 6457
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v2

    .line 6459
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction32x;

    invoke-direct {v4, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction32x;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6470
    throw p0

    :catch_0
    move-exception v0

    .line 6465
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6466
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format35c_call_site()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 6487
    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3193:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xac

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6488
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6489
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3195:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x4f

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6490
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_call_site3197:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6491
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    .line 6492
    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6494
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format35c_call_site3199:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6495
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->call_site_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    move-result-object v5

    .line 6496
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6498
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v8, 0x3

    invoke-virtual {v1, v6, v8, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6501
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v10

    if-eqz v4, :cond_1

    .line 6504
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v3, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    :cond_1
    const/4 v0, 0x0

    if-eqz v4, :cond_2

    .line 6505
    move-object v6, v4

    check-cast v6, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v11, v4

    goto :goto_1

    :cond_2
    move v11, v0

    .line 6509
    :goto_1
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v9, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    aget-byte v12, v3, v0

    aget-byte v13, v3, v7

    aget-byte v14, v3, v2

    aget-byte v15, v3, v8

    const/4 v0, 0x4

    aget-byte v16, v3, v0

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6510
    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object v17

    invoke-direct/range {v9 .. v17}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6509
    invoke-virtual {v4, v9}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6521
    throw v0

    :catch_0
    move-exception v0

    .line 6516
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6517
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format35c_method()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 6538
    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_METHOD_in_insn_format35c_method3222:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xad

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6539
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6540
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_insn_format35c_method3224:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x50

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6541
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_method3226:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6542
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    .line 6543
    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6545
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format35c_method3228:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6546
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v5

    .line 6547
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6549
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v8, 0x3

    invoke-virtual {v1, v6, v8, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6552
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v10

    if-eqz v4, :cond_1

    .line 6555
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v3, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    :cond_1
    const/4 v0, 0x0

    if-eqz v4, :cond_2

    .line 6556
    move-object v6, v4

    check-cast v6, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v11, v4

    goto :goto_1

    :cond_2
    move v11, v0

    .line 6560
    :goto_1
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v9, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    aget-byte v12, v3, v0

    aget-byte v13, v3, v7

    aget-byte v14, v3, v2

    aget-byte v15, v3, v8

    const/4 v0, 0x4

    aget-byte v16, v3, v0

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6561
    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v17

    invoke-direct/range {v9 .. v17}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6560
    invoke-virtual {v4, v9}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6572
    throw v0

    :catch_0
    move-exception v0

    .line 6567
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6568
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format35c_type()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 6589
    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_TYPE_in_insn_format35c_type3251:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xae

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6590
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6591
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type3253:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x53

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6592
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_type3255:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6593
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    .line 6594
    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6596
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type3257:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6597
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v5

    .line 6598
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6600
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v8, 0x3

    invoke-virtual {v1, v6, v8, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6603
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v10

    if-eqz v4, :cond_1

    .line 6606
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v0, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    goto :goto_1

    :cond_1
    move-object v0, v3

    :goto_1
    const/4 v6, 0x0

    if-eqz v4, :cond_2

    .line 6607
    move-object v9, v4

    check-cast v9, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v11, v4

    goto :goto_2

    :cond_2
    move v11, v6

    .line 6609
    :goto_2
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v9, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    aget-byte v12, v0, v6

    aget-byte v13, v0, v7

    aget-byte v14, v0, v2

    aget-byte v15, v0, v8

    const/4 v2, 0x4

    aget-byte v16, v0, v2

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v5, :cond_3

    .line 6610
    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v3, v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_3
    invoke-virtual {v0, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v17

    invoke-direct/range {v9 .. v17}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6609
    invoke-virtual {v4, v9}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6621
    throw v0

    :catch_0
    move-exception v0

    .line 6616
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6617
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format3rc_call_site()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6638
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3285:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xaf

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6639
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6640
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3287:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x56

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6641
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_call_site3289:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6642
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    .line 6643
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6645
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format3rc_call_site3291:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6646
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->call_site_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    move-result-object v3

    .line 6647
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6649
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6652
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v4, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 6653
    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v4, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v1, :cond_2

    .line 6654
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v2, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x1

    .line 6660
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6661
    invoke-virtual {v6, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object v3

    invoke-direct {v5, v0, v4, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6660
    invoke-virtual {v1, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6672
    throw p0

    :catch_0
    move-exception v0

    .line 6667
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6668
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format3rc_method()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6689
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_METHOD_in_insn_format3rc_method3314:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb0

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6690
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6691
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method3316:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x57

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6692
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_method3318:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6693
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    .line 6694
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6696
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format3rc_method3320:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6697
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v3

    .line 6698
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6700
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6703
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v4, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 6704
    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v4, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v1, :cond_2

    .line 6705
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v2, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x1

    .line 6711
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6712
    invoke-virtual {v6, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v3

    invoke-direct {v5, v0, v4, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6711
    invoke-virtual {v1, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6723
    throw p0

    :catch_0
    move-exception v0

    .line 6718
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6719
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format3rc_type()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6740
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_TYPE_in_insn_format3rc_type3343:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb1

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6741
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6742
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type3345:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x59

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6743
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_type3347:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6744
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    .line 6745
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6747
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type3349:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6748
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v3

    .line 6749
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6751
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6754
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    .line 6755
    move-object v5, v1

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v5, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    if-eqz v1, :cond_2

    .line 6756
    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v4, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x1

    .line 6760
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v6, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v3, :cond_3

    .line 6761
    move-object v2, v3

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v3, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_3
    invoke-virtual {v7, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    invoke-direct {v6, v0, v5, v4, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6760
    invoke-virtual {v1, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6772
    throw p0

    :catch_0
    move-exception v0

    .line 6767
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6768
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format45cc_method()V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 6790
    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT45cc_METHOD_in_insn_format45cc_method3372:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xb2

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6791
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6792
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_insn_format45cc_method3374:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x5c

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6793
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format45cc_method3376:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6794
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    .line 6795
    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6797
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format45cc_method3378:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6798
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v5

    .line 6799
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6801
    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format45cc_method3380:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v6}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6802
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v6

    .line 6803
    iget-object v8, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v9, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v9, v7

    iput v9, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6805
    iget-object v8, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v9, 0x3

    invoke-virtual {v1, v8, v9, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6808
    iget-object v8, v1, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-virtual {v8, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v11

    if-eqz v4, :cond_1

    .line 6811
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v3, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    :cond_1
    const/4 v0, 0x0

    if-eqz v4, :cond_2

    .line 6812
    move-object v8, v4

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v12, v4

    goto :goto_1

    :cond_2
    move v12, v0

    .line 6816
    :goto_1
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v10, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;

    aget-byte v13, v3, v0

    aget-byte v14, v3, v7

    aget-byte v15, v3, v2

    aget-byte v16, v3, v9

    const/4 v0, 0x4

    aget-byte v17, v3, v0

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6818
    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v18

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6819
    invoke-virtual {v0, v6}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object v19

    invoke-direct/range {v10 .. v19}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6816
    invoke-virtual {v4, v10}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6830
    throw v0

    :catch_0
    move-exception v0

    .line 6825
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6826
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format4rcc_method()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6848
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT4rcc_METHOD_in_insn_format4rcc_method3403:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb3

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6849
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6850
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_insn_format4rcc_method3405:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x5d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6851
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format4rcc_method3407:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6852
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    .line 6853
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6855
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format4rcc_method3409:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6856
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v3

    .line 6857
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6859
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format4rcc_method3411:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6860
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v4

    .line 6861
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6863
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6866
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v5, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v7

    const/4 v0, 0x0

    if-eqz v1, :cond_1

    .line 6867
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v2, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    move v8, v2

    goto :goto_0

    :cond_1
    move v8, v0

    :goto_0
    if-eqz v1, :cond_2

    .line 6868
    move-object v0, v1

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v0, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v0, v8

    add-int/lit8 v9, v0, 0x1

    .line 6874
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v6, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6875
    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v10

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6876
    invoke-virtual {v1, v4}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object v11

    invoke-direct/range {v6 .. v11}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6874
    invoke-virtual {v0, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 6887
    throw p0

    :catch_0
    move-exception v0

    .line 6882
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6883
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format51l_type()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6904
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT51l_in_insn_format51l_type3434:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb4

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6905
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6906
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l_type3436:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x5e

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6907
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format51l_type3438:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6908
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format51l_type3440:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6909
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_64bit_literal()J

    move-result-wide v3

    .line 6910
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6912
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6915
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6916
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 6920
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;

    invoke-direct {v5, v0, v1, v3, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;-><init>(Lorg/jf/dexlib2/Opcode;IJ)V

    invoke-virtual {v2, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 6931
    throw p0

    :catch_0
    move-exception v0

    .line 6926
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6927
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_packed_switch_directive()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6994
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_PACKED_SWITCH_in_insn_packed_switch_directive3493:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb5

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6995
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6996
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_START_KEY_in_insn_packed_switch_directive3496:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x84

    invoke-virtual {p0, v0, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6997
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6998
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive3498:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6999
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v0

    .line 7000
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7002
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7004
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_packed_switch_elements_in_insn_packed_switch_directive3501:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7005
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->packed_switch_elements()Ljava/util/List;

    move-result-object v1

    .line 7006
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7008
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7012
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;-><init>(ILjava/util/List;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 7024
    throw p0

    :catch_0
    move-exception v0

    .line 7019
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7020
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_sparse_switch_directive()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7039
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_SPARSE_SWITCH_in_insn_sparse_switch_directive3525:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb6

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7040
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7041
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_sparse_switch_elements_in_insn_sparse_switch_directive3527:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7042
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->sparse_switch_elements()Ljava/util/List;

    move-result-object v0

    .line 7043
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7045
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7048
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderSparseSwitchPayload;

    invoke-direct {v2, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderSparseSwitchPayload;-><init>(Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 7059
    throw p0

    :catch_0
    move-exception v0

    .line 7054
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7055
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final instruction()Lorg/jf/smali/smaliTreeWalker$instruction_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4658
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$instruction_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$instruction_return;-><init>()V

    .line 4659
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$instruction_return;->start:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 4664
    :try_start_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 4866
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    goto/16 :goto_0

    .line 5225
    :pswitch_0
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_sparse_switch_directive_in_instruction2290:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5226
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_sparse_switch_directive()V

    .line 5227
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5216
    :pswitch_1
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_packed_switch_directive_in_instruction2284:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5217
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_packed_switch_directive()V

    .line 5218
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5198
    :pswitch_2
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format51l_type_in_instruction2272:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5199
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format51l_type()V

    .line 5200
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5189
    :pswitch_3
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format4rcc_method_in_instruction2266:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5190
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format4rcc_method()V

    .line 5191
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5180
    :pswitch_4
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format45cc_method_in_instruction2260:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5181
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format45cc_method()V

    .line 5182
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5171
    :pswitch_5
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_type_in_instruction2254:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5172
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format3rc_type()V

    .line 5173
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5162
    :pswitch_6
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_method_in_instruction2248:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5163
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format3rc_method()V

    .line 5164
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5153
    :pswitch_7
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_call_site_in_instruction2242:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5154
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format3rc_call_site()V

    .line 5155
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5144
    :pswitch_8
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_type_in_instruction2236:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5145
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format35c_type()V

    .line 5146
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5135
    :pswitch_9
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_method_in_instruction2230:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5136
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format35c_method()V

    .line 5137
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5126
    :pswitch_a
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_call_site_in_instruction2224:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5127
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format35c_call_site()V

    .line 5128
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5117
    :pswitch_b
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format32x_in_instruction2218:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5118
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format32x()V

    .line 5119
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5108
    :pswitch_c
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31t_in_instruction2212:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5109
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format31t()V

    .line 5110
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5099
    :pswitch_d
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31i_in_instruction2206:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5100
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format31i()V

    .line 5101
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5090
    :pswitch_e
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31c_in_instruction2200:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5091
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format31c()V

    .line 5092
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5081
    :pswitch_f
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format30t_in_instruction2194:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5082
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format30t()V

    .line 5083
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5072
    :pswitch_10
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format23x_in_instruction2188:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5073
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format23x()V

    .line 5074
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5063
    :pswitch_11
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22x_in_instruction2182:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5064
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22x()V

    .line 5065
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5054
    :pswitch_12
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22t_in_instruction2176:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5055
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22t()V

    .line 5056
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5045
    :pswitch_13
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22s_in_instruction2170:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5046
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22s()V

    .line 5047
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5036
    :pswitch_14
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_type_in_instruction2164:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5037
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22c_type()V

    .line 5038
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5027
    :pswitch_15
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_field_in_instruction2158:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5028
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22c_field()V

    .line 5029
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5018
    :pswitch_16
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22b_in_instruction2152:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5019
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22b()V

    .line 5020
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5009
    :pswitch_17
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21t_in_instruction2146:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5010
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21t()V

    .line 5011
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5000
    :pswitch_18
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21s_in_instruction2140:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5001
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21s()V

    .line 5002
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4991
    :pswitch_19
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21lh_in_instruction2134:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4992
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21lh()V

    .line 4993
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4982
    :pswitch_1a
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21ih_in_instruction2128:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4983
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21ih()V

    .line 4984
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4973
    :pswitch_1b
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_type_in_instruction2122:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4974
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_type()V

    .line 4975
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4964
    :pswitch_1c
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_string_in_instruction2116:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4965
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_string()V

    .line 4966
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4955
    :pswitch_1d
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_type_in_instruction2110:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4956
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_method_type()V

    .line 4957
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4946
    :pswitch_1e
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_handle_in_instruction2104:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4947
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_method_handle()V

    .line 4948
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4937
    :pswitch_1f
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_field_in_instruction2098:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4938
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_field()V

    .line 4939
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4928
    :pswitch_20
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20t_in_instruction2092:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4929
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format20t()V

    .line 4930
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4919
    :pswitch_21
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20bc_in_instruction2086:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4920
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format20bc()V

    .line 4921
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4910
    :pswitch_22
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format12x_in_instruction2080:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4911
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format12x()V

    .line 4912
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4901
    :pswitch_23
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11x_in_instruction2074:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4902
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format11x()V

    .line 4903
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4892
    :pswitch_24
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11n_in_instruction2068:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4893
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format11n()V

    .line 4894
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4883
    :pswitch_25
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10x_in_instruction2062:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4884
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format10x()V

    .line 4885
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4874
    :pswitch_26
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10t_in_instruction2056:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4875
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format10t()V

    .line 4876
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5207
    :pswitch_27
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_array_data_directive_in_instruction2278:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5208
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_array_data_directive()V

    .line 5209
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4866
    :goto_0
    const-string v3, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v5, 0x27

    invoke-direct {v2, v3, v5, v1, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4868
    throw v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 5243
    throw p0

    :catch_0
    move-exception v2

    .line 5236
    new-instance v3, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    iget-object v5, v0, Lorg/jf/smali/smaliTreeWalker$instruction_return;->start:Ljava/lang/Object;

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v3, v4, v5, v2, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5237
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x8f
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final integer_literal()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7572
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INTEGER_LITERAL_in_integer_literal3788:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x5f

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7573
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 7583
    throw p0

    :catch_0
    move-exception v0

    .line 7578
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7579
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final integral_literal()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7474
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xc

    if-eq v1, v3, :cond_3

    const/16 v3, 0x5f

    if-eq v1, v3, :cond_2

    const/16 v3, 0xbd

    if-eq v1, v3, :cond_1

    const/16 v3, 0xcf

    if-ne v1, v3, :cond_0

    .line 7527
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_integral_literal3764:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7528
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    .line 7529
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 7496
    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2d

    invoke-direct {v1, v2, v4, v0, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7498
    throw v1

    .line 7504
    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_integral_literal3744:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7505
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    .line 7506
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7509
    invoke-static {v3, v4}, Lorg/jf/smali/LiteralTools;->checkInt(J)V

    long-to-int p0, v3

    return p0

    .line 7517
    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_integral_literal3756:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7518
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    .line 7519
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 7537
    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_integral_literal3772:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7538
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    .line 7539
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    move-exception p0

    .line 7553
    throw p0

    :catch_0
    move-exception v1

    .line 7548
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7549
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return v0
.end method

.method public final label_def()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3198
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LABEL_in_label_def1512:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x7a

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3199
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3200
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_def1514:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3201
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3204
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3215
    throw p0

    :catch_0
    move-exception v0

    .line 3210
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3211
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final label_ref()Lorg/jf/dexlib2/builder/Label;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4198
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_ref1914:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 4199
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 4209
    throw p0

    :catch_0
    move-exception v1

    .line 4204
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4205
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final line()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3674
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LINE_in_line1707:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x7b

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3675
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3676
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integral_literal_in_line1709:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3677
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integral_literal()I

    move-result v0

    .line 3678
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3680
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3683
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLineNumber(I)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3694
    throw p0

    :catch_0
    move-exception v0

    .line 3689
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3690
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1273
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xb

    if-eq v1, v3, :cond_5

    const/16 v3, 0xc

    if-eq v1, v3, :cond_4

    const/16 v3, 0xf

    if-eq v1, v3, :cond_3

    const/16 v3, 0x10

    if-eq v1, v3, :cond_2

    sparse-switch v1, :sswitch_data_0

    packed-switch v1, :pswitch_data_0

    .line 1368
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0xa

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1370
    throw v1

    .line 1533
    :pswitch_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_literal_in_literal667:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1534
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v1

    .line 1535
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1537
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableMethodHandleEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodHandleEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;)V

    return-object v2

    .line 1513
    :pswitch_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_literal_in_literal651:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1514
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v1

    .line 1515
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1517
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableMethodEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;)V

    return-object v2

    .line 1503
    :pswitch_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_literal_in_literal643:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1504
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object v1

    .line 1505
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1507
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableFieldEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableFieldEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;)V

    return-object v2

    .line 1523
    :pswitch_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_enum_literal_in_literal659:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1524
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->enum_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object v1

    .line 1525
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1527
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;)V

    return-object v2

    .line 1483
    :pswitch_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_literal_in_literal627:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1484
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_literal()Ljava/util/List;

    move-result-object v1

    .line 1485
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1487
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;-><init>(Ljava/util/Collection;)V

    return-object v2

    .line 1446
    :sswitch_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_literal595:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1447
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v1

    .line 1448
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1450
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 1396
    :sswitch_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_literal555:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1397
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    .line 1398
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1400
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;-><init>(S)V

    return-object v2

    .line 1466
    :sswitch_2
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_literal611:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xc3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1467
    sget-object p0, Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;->INSTANCE:Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;

    return-object p0

    .line 1386
    :sswitch_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_literal547:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1387
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    .line 1388
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1390
    new-instance v1, Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;

    invoke-direct {v1, v3, v4}, Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;-><init>(J)V

    return-object v1

    .line 1493
    :sswitch_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_literal635:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1494
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->subannotation()Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    move-result-object v1

    .line 1495
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1497
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;

    if-eqz v1, :cond_0

    move-object v3, v1

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->annotationType:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v3, v0

    :goto_0
    if-eqz v1, :cond_1

    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->elements:Ljava/util/List;

    goto :goto_1

    :cond_1
    move-object v1, v0

    :goto_1
    invoke-direct {v2, v3, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;-><init>(Ljava/lang/String;Ljava/util/Collection;)V

    return-object v2

    .line 1543
    :sswitch_5
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_literal675:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1544
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v1

    .line 1545
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1547
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;)V

    return-object v2

    .line 1376
    :sswitch_6
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_literal539:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1377
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    .line 1378
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1380
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;-><init>(I)V

    return-object v2

    .line 1416
    :sswitch_7
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_literal571:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1417
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v1

    .line 1418
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1420
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;-><init>(F)V

    return-object v2

    .line 1426
    :sswitch_8
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_literal579:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1427
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->double_literal()D

    move-result-wide v3

    .line 1428
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1430
    new-instance v1, Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;

    invoke-direct {v1, v3, v4}, Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;-><init>(D)V

    return-object v1

    .line 1473
    :cond_2
    :sswitch_9
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_literal619:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1474
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->type_descriptor()Ljava/lang/String;

    move-result-object v1

    .line 1475
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1477
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 1436
    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_literal587:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1437
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v1

    .line 1438
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1440
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;-><init>(C)V

    return-object v2

    .line 1406
    :cond_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_literal563:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1407
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    .line 1408
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1410
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;-><init>(B)V

    return-object v2

    .line 1456
    :cond_5
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_literal603:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1457
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v1

    .line 1458
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1460
    invoke-static {v1}, Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->forBoolean(Z)Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    move-result-object p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1559
    throw p0

    :catch_0
    move-exception v1

    .line 1554
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1555
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_9
        0x17 -> :sswitch_8
        0x27 -> :sswitch_7
        0x5f -> :sswitch_6
        0x80 -> :sswitch_5
        0xb7 -> :sswitch_4
        0xbd -> :sswitch_3
        0xc3 -> :sswitch_2
        0xca -> :sswitch_9
        0xcf -> :sswitch_1
        0xd3 -> :sswitch_0
        0xd7 -> :sswitch_9
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x6e
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final local()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3712
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCAL_in_local1727:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x7c

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3713
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3714
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_local1729:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xcc

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3717
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v4, 0xd3

    const/16 v5, 0xc3

    if-eq v1, v5, :cond_0

    if-eq v1, v4, :cond_0

    move-object v1, v2

    move-object v4, v1

    move-object v5, v4

    goto :goto_2

    .line 3727
    :cond_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-ne v1, v5, :cond_1

    .line 3745
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_local1733:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v5, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v1, v2

    goto :goto_0

    :cond_1
    if-ne v1, v4, :cond_6

    .line 3751
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1739:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3752
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v1

    .line 3753
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3762
    :goto_0
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/16 v6, 0x8

    if-eq v5, v6, :cond_2

    const/16 v6, 0x10

    if-eq v5, v6, :cond_2

    const/16 v6, 0xca

    if-eq v5, v6, :cond_2

    move-object v5, v2

    goto :goto_1

    .line 3770
    :cond_2
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_local1742:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3771
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v5

    .line 3772
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v3

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3781
    :goto_1
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v6, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v6

    if-ne v6, v4, :cond_3

    .line 3789
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1747:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3790
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v4

    .line 3791
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v3

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_2

    :cond_3
    move-object v4, v2

    .line 3803
    :goto_2
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v3, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_4

    .line 3806
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    move-object v0, v2

    :goto_3
    invoke-direct {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v0

    .line 3807
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 3808
    invoke-virtual {v6, v1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v1

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v5, :cond_5

    .line 3809
    check-cast v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_5
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 3810
    invoke-virtual {v5, v4}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v4

    .line 3807
    invoke-virtual {v3, v0, v1, v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addStartLocal(ILorg/jf/dexlib2/iface/reference/StringReference;Lorg/jf/dexlib2/iface/reference/TypeReference;Lorg/jf/dexlib2/iface/reference/StringReference;)V

    return-void

    .line 3736
    :cond_6
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v1, ""

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v3, 0x1c

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 3738
    throw v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 3821
    throw p0

    :catch_0
    move-exception v0

    .line 3816
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3817
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final long_literal()J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7602
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_LONG_LITERAL_in_long_literal3803:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xbd

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7603
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception p0

    .line 7613
    throw p0

    :catch_0
    move-exception v0

    .line 7608
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7609
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final method()Lorg/jf/dexlib2/writer/builder/BuilderMethod;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const-string v0, "This method requires at least "

    .line 2236
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    new-instance v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    invoke-direct {v2}, Lorg/jf/smali/smaliTreeWalker$method_scope;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2248
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    const/4 v2, 0x0

    iput v2, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 2249
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iput v2, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    .line 2251
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iput-boolean v2, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    const/4 v1, 0x0

    .line 2258
    :try_start_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_in_method1058:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x7e

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 2259
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x2

    invoke-virtual {p0, v4, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2260
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_name_and_prototype_in_method1066:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2261
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_name_and_prototype()Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    move-result-object v4

    .line 2262
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2264
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_method1074:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2265
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->access_or_restriction_list()Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    move-result-object v5

    .line 2266
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v5, :cond_0

    .line 2269
    move-object v6, v5

    check-cast v6, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget v6, v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    goto :goto_0

    :cond_0
    move v6, v2

    :goto_0
    if-eqz v5, :cond_1

    .line 2270
    move-object v8, v5

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget-object v5, v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->hiddenApiRestrictions:Ljava/util/Set;

    move-object v9, v5

    goto :goto_1

    :cond_1
    move-object v9, v1

    .line 2271
    :goto_1
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    sget-object v8, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v8, v6}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v8

    iput-boolean v8, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    .line 2272
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    if-eqz v4, :cond_2

    .line 2273
    move-object v8, v4

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v8, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    goto :goto_2

    :cond_2
    move-object v8, v1

    :goto_2
    iget-object v10, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-boolean v10, v10, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    invoke-static {v8, v10}, Lorg/jf/dexlib2/util/MethodUtil;->getParameterRegisterCount(Ljava/util/Collection;Z)I

    move-result v8

    iput v8, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    .line 2277
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v7}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/16 v8, 0x7d

    if-eq v5, v8, :cond_4

    const/16 v8, 0x89

    if-eq v5, v8, :cond_4

    const/16 v8, 0x82

    if-ne v5, v8, :cond_3

    .line 2320
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    new-instance v8, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v8, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    iput-object v8, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    move-object v5, v1

    goto/16 :goto_6

    .line 2286
    :cond_3
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v3, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v5, 0x11

    invoke-direct {v0, v3, v5, v2, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2288
    throw v0

    .line 2298
    :cond_4
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_registers_directive_in_method1101:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2299
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->registers_directive()Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    move-result-object v5

    .line 2300
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v5, :cond_6

    .line 2303
    move-object v8, v5

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget-boolean v8, v5, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    if-eqz v8, :cond_6

    .line 2304
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v8}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_scope;

    if-eqz v5, :cond_5

    move-object v10, v5

    check-cast v10, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget v10, v5, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    goto :goto_3

    :cond_5
    move v10, v2

    :goto_3
    iget-object v11, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v11}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v11, v11, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    add-int/2addr v10, v11

    iput v10, v8, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    goto :goto_5

    .line 2306
    :cond_6
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v8}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_scope;

    if-eqz v5, :cond_7

    move-object v10, v5

    check-cast v10, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget v10, v5, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    goto :goto_4

    :cond_7
    move v10, v2

    :goto_4
    iput v10, v8, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 2309
    :goto_5
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v8}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_scope;

    new-instance v10, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    iget-object v11, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v11}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v11, v11, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    invoke-direct {v10, v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    iput-object v10, v8, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    .line 2327
    :goto_6
    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ordered_method_items_in_method1158:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2328
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->ordered_method_items()V

    .line 2329
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2331
    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catches_in_method1166:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2332
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->catches()Ljava/util/List;

    .line 2333
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2335
    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameters_in_method1174:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    if-eqz v4, :cond_8

    .line 2336
    move-object v8, v4

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v8, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    goto :goto_7

    :cond_8
    move-object v8, v1

    :goto_7
    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->parameters(Ljava/util/List;)V

    .line 2337
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2339
    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_method1183:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2340
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v8

    .line 2341
    iget-object v10, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v11, v10, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v11, v7

    iput v11, v10, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2343
    iget-object v10, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v11, 0x3

    invoke-virtual {p0, v10, v11, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2352
    sget-object v10, Lorg/jf/dexlib2/AccessFlags;->ABSTRACT:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v10}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v10

    and-int/2addr v10, v6

    if-eqz v10, :cond_9

    move v10, v2

    goto :goto_8

    .line 2354
    :cond_9
    sget-object v10, Lorg/jf/dexlib2/AccessFlags;->NATIVE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v10}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v10

    and-int/2addr v10, v6

    if-eqz v10, :cond_a

    move v10, v7

    move v7, v2

    goto :goto_8

    :cond_a
    move v7, v2

    move v10, v7

    .line 2358
    :goto_8
    iget-object v11, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v11}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v11, v11, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v11

    .line 2360
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v12

    invoke-static {v12}, Lorg/jf/util/collection/Iterables;->isEmpty(Ljava/lang/Iterable;)Z

    move-result v12

    if-eqz v12, :cond_14

    if-nez v7, :cond_c

    if-eqz v10, :cond_b

    .line 2369
    const-string v0, "a native"

    goto :goto_9

    .line 2362
    :cond_b
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A non-abstract/non-native method must have at least 1 instruction"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 2367
    :cond_c
    const-string v0, "an abstract"

    :goto_9
    if-eqz v5, :cond_d

    .line 2372
    iget-object v2, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_a

    :cond_d
    move-object v2, v1

    :goto_a
    if-eqz v2, :cond_11

    if-eqz v5, :cond_f

    .line 2373
    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget-boolean v2, v2, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    if-eqz v2, :cond_f

    .line 2374
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-eqz v5, :cond_e

    iget-object v4, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_b

    :cond_e
    move-object v4, v1

    :goto_b
    const-string v5, "A .locals directive is not valid in %s method"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v3, v4, v5, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    .line 2376
    :cond_f
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-eqz v5, :cond_10

    iget-object v4, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_c

    :cond_10
    move-object v4, v1

    :goto_c
    const-string v5, "A .registers directive is not valid in %s method"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v3, v4, v5, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    .line 2380
    :cond_11
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_13

    .line 2384
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/MethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object v2

    invoke-static {v2}, Lorg/jf/util/collection/Iterables;->isEmpty(Ljava/lang/Iterable;)Z

    move-result v2

    if-eqz v2, :cond_12

    move-object v10, v1

    goto/16 :goto_f

    .line 2385
    :cond_12
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "debug directives cannot be present in %s method"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v4, v3, v5, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    .line 2381
    :cond_13
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "try/catch blocks cannot be present in %s method"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v4, v3, v5, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    :cond_14
    if-nez v7, :cond_1d

    if-nez v10, :cond_1c

    if-eqz v5, :cond_15

    .line 2397
    iget-object v7, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v7, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_d

    :cond_15
    move-object v7, v1

    :goto_d
    if-eqz v7, :cond_1b

    .line 2401
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v7, v7, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    if-ge v3, v7, :cond_17

    .line 2402
    new-instance v3, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-eqz v5, :cond_16

    iget-object v5, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_e

    :cond_16
    move-object v5, v1

    :goto_e
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    .line 2403
    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " registers, for the method parameters"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v3, v4, v5, v0, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v3

    :cond_17
    move-object v10, v11

    .line 2408
    :goto_f
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    if-eqz v4, :cond_18

    .line 2410
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v0, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->name:Ljava/lang/String;

    goto :goto_10

    :cond_18
    move-object v0, v1

    :goto_10
    if-eqz v4, :cond_19

    .line 2411
    move-object v5, v4

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v5, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    goto :goto_11

    :cond_19
    move-object v5, v1

    :goto_11
    if-eqz v4, :cond_1a

    .line 2412
    move-object v7, v4

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->returnType:Ljava/lang/String;

    move v7, v6

    move-object v6, v4

    goto :goto_12

    :cond_1a
    move v7, v6

    move-object v6, v1

    :goto_12
    move-object v4, v0

    .line 2408
    invoke-virtual/range {v2 .. v10}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethod(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2427
    iget-object p0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    return-object v0

    .line 2398
    :cond_1b
    :try_start_1
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A .registers or .locals directive must be present for a non-abstract/non-final method"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 2394
    :cond_1c
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A native method cannot have any instructions"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 2391
    :cond_1d
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "An abstract method cannot have any instructions"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    move-exception v0

    .line 2422
    :try_start_2
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2423
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2427
    iget-object p0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    return-object v1

    :catchall_0
    move-exception v0

    iget-object p0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 2428
    throw v0
.end method

.method public final method_handle_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2954
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_HANDLE_in_method_handle_literal1391:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x72

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2955
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2956
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_method_handle_literal1393:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2957
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v1

    .line 2958
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2960
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p0

    .line 2974
    throw p0

    :catch_0
    move-exception v1

    .line 2969
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2970
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_handle_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 2715
    :try_start_0
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_type_in_method_handle_reference1367:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2716
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_handle_type()Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;

    move-result-object v0

    .line 2717
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2721
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v5}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    const/16 v4, 0x80

    const/16 v6, 0xd0

    const/16 v7, 0xca

    const/16 v8, 0x8

    const/16 v9, 0x10

    const/4 v10, 0x0

    const/4 v11, 0x3

    const/16 v12, 0x13

    const-string v13, ""

    const/4 v14, 0x2

    if-eq v3, v8, :cond_7

    if-eq v3, v9, :cond_1

    if-ne v3, v6, :cond_0

    .line 2868
    :try_start_1
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    if-eq v3, v8, :cond_5

    if-eq v3, v9, :cond_5

    if-eq v3, v7, :cond_5

    if-eq v3, v4, :cond_2

    .line 2877
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v3
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    .line 2879
    :try_start_2
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 2880
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v11, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2882
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    .line 2884
    :try_start_3
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2885
    throw v0

    .line 2891
    :cond_0
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v10, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2893
    throw v0

    .line 2724
    :cond_1
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    .line 2751
    iget-object v15, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v3, v6, :cond_6

    .line 2726
    invoke-interface {v15, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    if-eq v3, v8, :cond_5

    if-eq v3, v9, :cond_5

    if-eq v3, v7, :cond_5

    if-ne v3, v4, :cond_3

    :cond_2
    move v3, v14

    goto :goto_1

    .line 2735
    :cond_3
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v3
    :try_end_3
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    :goto_0
    if-ge v10, v14, :cond_4

    .line 2738
    :try_start_4
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 2740
    :cond_4
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v11, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2742
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    .line 2744
    :try_start_5
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2745
    throw v0

    :cond_5
    move v3, v5

    :goto_1
    const/16 v16, 0x0

    goto/16 :goto_6

    .line 2751
    :cond_6
    invoke-interface {v15}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v3
    :try_end_5
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    .line 2753
    :try_start_6
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 2754
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v5, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2756
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    .line 2758
    :try_start_7
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2759
    throw v0

    .line 2766
    :cond_7
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/4 v15, 0x4

    if-ne v3, v7, :cond_b

    .line 2768
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3
    :try_end_7
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    const/16 v16, 0x0

    .line 2795
    :try_start_8
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v3, v6, :cond_9

    .line 2770
    invoke-interface {v2, v15}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-eq v2, v8, :cond_f

    if-eq v2, v9, :cond_f

    if-eq v2, v7, :cond_f

    if-eq v2, v4, :cond_c

    .line 2779
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_8
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    :goto_2
    if-ge v10, v11, :cond_8

    .line 2782
    :try_start_9
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 2784
    :cond_8
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v11, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2786
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    move-exception v0

    .line 2788
    :try_start_a
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2789
    throw v0

    .line 2795
    :cond_9
    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_a
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    :goto_3
    if-ge v10, v14, :cond_a

    .line 2798
    :try_start_b
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 2800
    :cond_a
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v15, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2802
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception v0

    .line 2804
    :try_start_c
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2805
    throw v0

    :cond_b
    const/16 v16, 0x0

    .line 2853
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v3, v9, :cond_18

    .line 2810
    invoke-interface {v2, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    .line 2837
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v2, v6, :cond_16

    .line 2812
    invoke-interface {v3, v15}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-eq v2, v8, :cond_f

    if-eq v2, v9, :cond_f

    if-eq v2, v7, :cond_f

    if-ne v2, v4, :cond_d

    :cond_c
    move v2, v14

    goto :goto_5

    .line 2821
    :cond_d
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_c
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    :goto_4
    if-ge v10, v11, :cond_e

    .line 2824
    :try_start_d
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 2826
    :cond_e
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v11, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2828
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    move-exception v0

    .line 2830
    :try_start_e
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2831
    throw v0

    :cond_f
    move v2, v5

    :goto_5
    move v3, v2

    :goto_6
    if-eq v3, v5, :cond_11

    if-eq v3, v14, :cond_10

    move-object/from16 v2, v16

    move-object v3, v2

    goto :goto_7

    .line 2908
    :cond_10
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_handle_reference1374:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2909
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v2

    .line 2910
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v5

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    move-object v3, v2

    move-object/from16 v2, v16

    goto :goto_7

    .line 2899
    :cond_11
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_method_handle_reference1370:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2900
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v2

    .line 2901
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v5

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    move-object/from16 v3, v16

    :goto_7
    if-eqz v2, :cond_12

    .line 2919
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v4

    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v5

    iget-object v6, v2, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    invoke-interface {v5, v6}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v5

    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v6}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v6

    iget-object v7, v2, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    invoke-interface {v6, v7}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {v4, v5, v6}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_8

    :cond_12
    move-object/from16 v4, v16

    :goto_8
    if-eqz v4, :cond_14

    if-eqz v2, :cond_13

    .line 2920
    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-object v3, v2

    goto :goto_9

    :cond_13
    move-object/from16 v3, v16

    .line 2924
    :cond_14
    :goto_9
    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    if-eqz v0, :cond_15

    move-object v4, v0

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;

    iget v10, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->methodHandleType:I

    :cond_15
    invoke-direct {v2, v10, v3}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;-><init>(ILorg/jf/dexlib2/immutable/reference/ImmutableReference;)V

    return-object v2

    .line 2837
    :cond_16
    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_e
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_e .. :try_end_e} :catch_0
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    :goto_a
    if-ge v10, v14, :cond_17

    .line 2840
    :try_start_f
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_a

    .line 2842
    :cond_17
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x5

    invoke-direct {v0, v13, v12, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2844
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    :catchall_6
    move-exception v0

    .line 2846
    :try_start_10
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2847
    throw v0

    .line 2853
    :cond_18
    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_10
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_10 .. :try_end_10} :catch_0
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 2855
    :try_start_11
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 2856
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v14, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2858
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    :catchall_7
    move-exception v0

    .line 2860
    :try_start_12
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2861
    throw v0
    :try_end_12
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_12 .. :try_end_12} :catch_0
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    :catch_0
    move-exception v0

    goto :goto_b

    :catchall_8
    move-exception v0

    .line 2935
    throw v0

    :catch_1
    move-exception v0

    const/16 v16, 0x0

    .line 2930
    :goto_b
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2931
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v16
.end method

.method public final method_handle_type()Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2667
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;-><init>()V

    .line 2668
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->start:Ljava/lang/Object;

    .line 2674
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x52

    if-eq v1, v3, :cond_1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xc0

    if-lt v1, v3, :cond_0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v2, 0xc1

    if-le v1, v2, :cond_1

    .line 2679
    :cond_0
    new-instance v1, Lorg/antlr/runtime/MismatchedSetException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    .line 2680
    throw v1

    .line 2675
    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 2676
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    .line 2683
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v2

    iget-object v3, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->start:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v3

    iget-object v4, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->start:Ljava/lang/Object;

    invoke-interface {v3, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jf/dexlib2/MethodHandleType;->getMethodHandleType(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->methodHandleType:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 2694
    throw p0

    :catch_0
    move-exception v1

    .line 2689
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2690
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 8170
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_in_method_literal4133:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x71

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8171
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8172
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_literal4135:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8173
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v1

    .line 8174
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8176
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p0

    .line 8190
    throw p0

    :catch_0
    move-exception v1

    .line 8185
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8186
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_name_and_prototype()Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2494
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;-><init>()V

    .line 2495
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->start:Ljava/lang/Object;

    .line 2504
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_name_and_prototype1233:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xd0

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 2505
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_name_and_prototype1235:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2506
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v3

    .line 2507
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_0

    .line 2510
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->name:Ljava/lang/String;

    .line 2511
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    .line 2514
    invoke-virtual {v3}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v4, v2

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    .line 2515
    iget-object v6, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    new-instance v7, Lorg/jf/smali/SmaliMethodParameter;

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v4, v9}, Lorg/jf/smali/SmaliMethodParameter;-><init>(ILjava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2516
    invoke-interface {v5, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x44

    if-eq v5, v6, :cond_1

    const/16 v6, 0x4a

    if-eq v5, v6, :cond_1

    move v4, v8

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x2

    goto :goto_1

    .line 2521
    :cond_2
    invoke-virtual {v3}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->returnType:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 2532
    throw p0

    :catch_0
    move-exception v1

    .line 2527
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2528
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2448
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_PROTOTYPE_in_method_prototype1207:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x80

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2449
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2450
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_RETURN_TYPE_in_method_prototype1210:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x81

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2451
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2452
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_method_prototype1212:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2453
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->type_descriptor()Ljava/lang/String;

    move-result-object v1

    .line 2454
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2456
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2458
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_type_list_in_method_prototype1215:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2459
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_type_list()Ljava/util/List;

    move-result-object v2

    .line 2460
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2462
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2467
    new-instance v3, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    invoke-direct {v3, v2, v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;-><init>(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception p0

    .line 2478
    throw p0

    :catch_0
    move-exception v1

    .line 2473
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2474
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2997
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    if-eq v1, v3, :cond_0

    const/16 v3, 0x10

    if-eq v1, v3, :cond_0

    move-object v1, v0

    goto :goto_0

    .line 3005
    :cond_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_method_reference1409:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3006
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->reference_type_descriptor()Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    move-result-object v1

    .line 3007
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3014
    :goto_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_reference1412:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xd0

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 3015
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_reference1414:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3016
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v4

    .line 3017
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v2

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

    .line 3021
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    if-nez v2, :cond_2

    .line 3022
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    goto :goto_2

    :cond_2
    if-eqz v1, :cond_3

    .line 3024
    check-cast v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_2

    :cond_3
    move-object v1, v0

    .line 3026
    :goto_2
    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_4
    move-object v3, v0

    .line 3027
    :goto_3
    invoke-virtual {v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object v5

    invoke-virtual {v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v1, v3, v5, v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception p0

    .line 3038
    throw p0

    :catch_0
    move-exception v1

    .line 3033
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3034
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_type_list()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2548
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 2558
    :goto_0
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    if-eq v1, v3, :cond_0

    const/16 v3, 0x10

    if-eq v1, v3, :cond_0

    const/16 v3, 0xca

    if-ne v1, v3, :cond_2

    .line 2567
    :cond_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_method_type_list1269:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2568
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v1

    .line 2569
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

    .line 2572
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 2591
    throw p0

    :catch_0
    move-exception v1

    .line 2586
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2587
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_2
    return-object v0
.end method

.method public final methods()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 1047
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 1052
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHODS_in_methods446:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x7f

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1053
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 1054
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1059
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x7e

    if-ne v1, v3, :cond_0

    .line 1068
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_in_methods455:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1069
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method()Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    move-result-object v1

    .line 1070
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1073
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1083
    :cond_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 1095
    throw p0

    :catch_0
    move-exception v1

    .line 1090
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1091
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-object v0
.end method

.method public final nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7137
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;-><init>()V

    .line 7138
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    .line 7148
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    if-eq v1, v3, :cond_2

    const/16 v2, 0x10

    if-eq v1, v2, :cond_1

    const/16 v2, 0xca

    if-ne v1, v2, :cond_0

    .line 7173
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor3598:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7174
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v2

    iget-object v3, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v3

    iget-object v4, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v3, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    return-object v0

    .line 7165
    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x29

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7167
    throw v1

    .line 7180
    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor3606:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7181
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v2

    iget-object v3, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v3

    iget-object v4, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v3, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    return-object v0

    .line 7187
    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_nonvoid_type_descriptor3614:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7188
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_descriptor()Ljava/lang/String;

    move-result-object v1

    .line 7189
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7191
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 7206
    throw p0

    :catch_0
    move-exception v1

    .line 7201
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7202
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final ordered_method_items()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4065
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ORDERED_METHOD_ITEMS_in_ordered_method_items1887:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x82

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4066
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 4067
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4072
    :goto_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0x73

    if-eq v0, v2, :cond_0

    const/16 v2, 0x74

    if-eq v0, v2, :cond_0

    const/16 v2, 0x88

    if-eq v0, v2, :cond_0

    const/16 v2, 0x8c

    if-eq v0, v2, :cond_0

    const/16 v2, 0x8d

    if-eq v0, v2, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    .line 4168
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-void

    .line 4147
    :pswitch_0
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_instruction_in_ordered_method_items1894:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4148
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->instruction()Lorg/jf/smali/smaliTreeWalker$instruction_return;

    .line 4149
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 4138
    :pswitch_1
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_def_in_ordered_method_items1890:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4139
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_def()V

    .line 4140
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 4156
    :cond_0
    :pswitch_2
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_debug_directive_in_ordered_method_items1898:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4157
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->debug_directive()V

    .line 4158
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 4180
    throw p0

    :catch_0
    move-exception v0

    .line 4175
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4176
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x7a
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x8f
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final packed_switch_elements()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/builder/Label;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2104
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 2109
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_ELEMENTS_in_packed_switch_elements950:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x83

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2110
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 2111
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2116
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xd0

    if-ne v1, v3, :cond_0

    .line 2125
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_packed_switch_elements959:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2126
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 2127
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2129
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2138
    :cond_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 2150
    throw p0

    :catch_0
    move-exception v1

    .line 2145
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2146
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-object v0
.end method

.method public final parameter(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/smali/SmaliMethodParameter;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3465
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETER_in_parameter1636:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x85

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3466
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3467
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_parameter1638:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 3470
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x1

    invoke-interface {v2, v4}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v5, 0xd3

    if-ne v2, v5, :cond_0

    .line 3478
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_parameter1640:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3479
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v2

    .line 3480
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v4

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    move-object v2, v3

    .line 3487
    :goto_0
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_parameter1643:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3488
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v5

    .line 3489
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v4

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3491
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v7, 0x3

    invoke-virtual {p0, v6, v7, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_1

    .line 3494
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_1
    move-object v6, v3

    :goto_1
    invoke-direct {p0, v6}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v6

    .line 3495
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v7, v7, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 3496
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v8}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v8, v8, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    if-lt v6, v7, :cond_3

    .line 3499
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "Register %s is larger than the maximum register v%d for this method"

    if-eqz v1, :cond_2

    .line 3500
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    :cond_2
    sub-int/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p1, v2, v0, v5, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_3
    sub-int/2addr v7, v8

    sub-int/2addr v6, v7

    .line 3502
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-boolean v7, v7, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    xor-int/2addr v7, v4

    sub-int/2addr v6, v7

    if-gez v6, :cond_5

    .line 3505
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Register %s is not a parameter register."

    if-eqz v1, :cond_4

    .line 3506
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    :cond_4
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p1, v2, v0, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 3509
    :cond_5
    sget-object v4, Lorg/jf/smali/SmaliMethodParameter;->COMPARATOR:Ljava/util/Comparator;

    new-instance v7, Lorg/jf/smali/smaliTreeWalker$1;

    invoke-direct {v7, p0, v6}, Lorg/jf/smali/smaliTreeWalker$1;-><init>(Lorg/jf/smali/smaliTreeWalker;I)V

    invoke-static {p1, v4, v7, v6}, Lorg/jf/util/LinearSearch;->linearSearch(Ljava/util/List;Ljava/util/Comparator;Ljava/lang/Object;I)I

    move-result v4

    if-gez v4, :cond_7

    .line 3514
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Register %s is the second half of a wide parameter."

    if-eqz v1, :cond_6

    .line 3515
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    :cond_6
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p1, v2, v0, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 3518
    :cond_7
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jf/smali/SmaliMethodParameter;

    .line 3519
    iput-object v2, p1, Lorg/jf/smali/SmaliMethodParameter;->name:Ljava/lang/String;

    if-eqz v5, :cond_8

    .line 3520
    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_8

    .line 3521
    iput-object v5, p1, Lorg/jf/smali/SmaliMethodParameter;->annotations:Ljava/util/Set;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3533
    throw p0

    :catch_0
    move-exception p1

    .line 3528
    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3529
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, p1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_8
    return-void
.end method

.method public final parameters(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/smali/SmaliMethodParameter;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3407
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETERS_in_parameters1617:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x86

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3408
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 3409
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3414
    :goto_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0x85

    if-ne v0, v2, :cond_0

    .line 3423
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameter_in_parameters1620:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3424
    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->parameter(Ljava/util/List;)V

    .line 3425
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 3435
    :cond_0
    iget-object p1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3447
    throw p0

    :catch_0
    move-exception p1

    .line 3442
    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3443
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, p1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-void
.end method

.method public final prologue()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3900
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PROLOGUE_in_prologue1807:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x88

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3902
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addPrologue()V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3913
    throw p0

    :catch_0
    move-exception v0

    .line 3908
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3909
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final reference_type_descriptor()Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7220
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;-><init>()V

    .line 7221
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->start:Ljava/lang/Object;

    .line 7231
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x10

    if-ne v1, v3, :cond_0

    .line 7249
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor3635:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7250
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v2

    iget-object v3, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v3

    iget-object v4, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v3, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    return-object v0

    :cond_0
    const/16 v3, 0x8

    if-ne v1, v3, :cond_1

    .line 7256
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_reference_type_descriptor3643:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7257
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_descriptor()Ljava/lang/String;

    move-result-object v1

    .line 7258
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7260
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    return-object v0

    .line 7240
    :cond_1
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2a

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7242
    throw v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 7275
    throw p0

    :catch_0
    move-exception v1

    .line 7270
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7271
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4224
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$register_list_return;-><init>()V

    .line 4225
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->start:Ljava/lang/Object;

    const/4 v1, 0x5

    .line 4231
    new-array v3, v1, [B

    iput-object v3, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    const/4 v3, 0x0

    .line 4232
    iput-byte v3, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    .line 4238
    :try_start_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_LIST_in_register_list1939:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0x8a

    invoke-virtual {p0, v4, v6, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    .line 4239
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3

    .line 4240
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v7, 0x0

    invoke-virtual {p0, v5, v6, v7}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4245
    :goto_0
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    .line 4270
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v8, 0xcc

    if-ne v5, v8, :cond_2

    .line 4254
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_list1948:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v6, v8, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    .line 4256
    iget-byte v6, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    if-eq v6, v1, :cond_1

    .line 4260
    iget-object v6, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    iget-byte v8, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    add-int/lit8 v9, v8, 0x1

    int-to-byte v9, v9

    iput-byte v9, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_0
    move-object v5, v7

    :goto_1
    invoke-direct {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v5

    aput-byte v5, v6, v8

    goto :goto_0

    .line 4257
    :cond_1
    new-instance v1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A list of registers can only have a maximum of 5 registers. Use the <op>/range alternate opcode instead."

    new-array v3, v3, [Ljava/lang/Object;

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    :cond_2
    const/4 v1, 0x3

    .line 4270
    invoke-virtual {p0, v6, v1, v7}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 4282
    throw p0

    :catch_0
    move-exception v1

    .line 4277
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4278
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_3
    return-object v0
.end method

.method public final register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4297
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$register_range_return;-><init>()V

    .line 4298
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->start:Ljava/lang/Object;

    .line 4308
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_RANGE_in_register_range1973:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x8b

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 4309
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-ne v3, v4, :cond_2

    .line 4310
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4313
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0xcc

    if-ne v3, v4, :cond_1

    .line 4321
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1978:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 4324
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v6, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v6

    if-ne v6, v4, :cond_0

    .line 4332
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v7, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1982:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v6, v4, v7}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_0

    :cond_0
    move-object v4, v5

    goto :goto_0

    :cond_1
    move-object v3, v5

    move-object v4, v3

    .line 4343
    :goto_0
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v7, 0x3

    invoke-virtual {p0, v6, v7, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    move-object v3, v5

    move-object v4, v3

    :goto_1
    const/4 v6, 0x0

    if-nez v3, :cond_3

    .line 4348
    iput v6, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    const/4 v1, -0x1

    .line 4349
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    return-object v0

    :cond_3
    if-eqz v3, :cond_4

    .line 4351
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_4
    move-object v3, v5

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    if-nez v4, :cond_5

    .line 4353
    iget v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    goto :goto_3

    :cond_5
    if-eqz v4, :cond_6

    .line 4355
    invoke-virtual {v4}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    :cond_6
    invoke-direct {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    .line 4358
    :goto_3
    iget v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    iget v4, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    sub-int/2addr v3, v4

    add-int/2addr v3, v2

    if-ge v3, v2, :cond_7

    .line 4360
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "A register range must have the lower register listed first"

    new-array v5, v6, [Ljava/lang/Object;

    invoke-direct {v2, v3, v1, v4, v5}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 4373
    throw p0

    :catch_0
    move-exception v1

    .line 4368
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4369
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_7
    return-object v0
.end method

.method public final registers_directive()Lorg/jf/smali/smaliTreeWalker$registers_directive_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3121
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;-><init>()V

    .line 3122
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->start:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 3130
    :try_start_0
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    .line 3133
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x89

    if-ne v3, v4, :cond_0

    .line 3151
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTERS_in_registers_directive1462:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3152
    iput-boolean v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    goto :goto_0

    :cond_0
    const/16 v4, 0x7d

    if-ne v3, v4, :cond_1

    .line 3158
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCALS_in_registers_directive1474:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3159
    iput-boolean v2, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    .line 3165
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3166
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_registers_directive1492:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3167
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v1

    .line 3168
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const v2, 0xffff

    and-int/2addr v1, v2

    .line 3170
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    .line 3171
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v0

    .line 3142
    :cond_1
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    const-string v3, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v5, 0x16

    invoke-direct {v2, v3, v5, v1, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 3144
    throw v2
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 3182
    throw p0

    :catch_0
    move-exception v1

    .line 3177
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3178
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final restart_local()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3869
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_RESTART_LOCAL_in_restart_local1788:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x8c

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3870
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3871
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_restart_local1790:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xcc

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3872
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 3875
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v0

    .line 3876
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addRestartLocal(I)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3887
    throw p0

    :catch_0
    move-exception v0

    .line 3882
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3883
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public setApiLevel(I)V
    .locals 1

    .line 362
    invoke-static {p1}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    .line 363
    iput p1, p0, Lorg/jf/smali/smaliTreeWalker;->apiLevel:I

    return-void
.end method

.method public setDexBuilder(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V
    .locals 0

    .line 358
    iput-object p1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    return-void
.end method

.method public setVerboseErrors(Z)V
    .locals 0

    .line 367
    iput-boolean p1, p0, Lorg/jf/smali/smaliTreeWalker;->verboseErrors:Z

    return-void
.end method

.method public final short_integral_literal()S
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7356
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xc

    if-eq v1, v3, :cond_4

    const/16 v3, 0xf

    if-eq v1, v3, :cond_3

    const/16 v3, 0x5f

    if-eq v1, v3, :cond_2

    const/16 v3, 0xbd

    if-eq v1, v3, :cond_1

    const/16 v3, 0xcf

    if-ne v1, v3, :cond_0

    .line 7417
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_short_integral_literal3713:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7418
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    .line 7419
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 7383
    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2c

    invoke-direct {v1, v2, v4, v0, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7385
    throw v1

    .line 7391
    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_short_integral_literal3689:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7392
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    .line 7393
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7396
    invoke-static {v3, v4}, Lorg/jf/smali/LiteralTools;->checkShort(J)V

    long-to-int p0, v3

    int-to-short p0, p0

    return p0

    .line 7404
    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_short_integral_literal3701:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7405
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    .line 7406
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    int-to-long v2, v1

    .line 7409
    invoke-static {v2, v3}, Lorg/jf/smali/LiteralTools;->checkShort(J)V

    goto :goto_0

    .line 7427
    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_short_integral_literal3721:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7428
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v1

    .line 7429
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 7437
    :cond_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_short_integral_literal3729:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7438
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    .line 7439
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    int-to-short p0, v1

    return p0

    :catchall_0
    move-exception p0

    .line 7453
    throw p0

    :catch_0
    move-exception v1

    .line 7448
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7449
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return v0
.end method

.method public final short_literal()S
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7632
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SHORT_LITERAL_in_short_literal3818:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xcf

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7633
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseShort(Ljava/lang/String;)S

    move-result p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 7643
    throw p0

    :catch_0
    move-exception v0

    .line 7638
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7639
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final smali_file()Lorg/jf/dexlib2/iface/ClassDef;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v1, 0x0

    .line 449
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CLASS_DEF_in_smali_file52:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x6d

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 450
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 451
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_header_in_smali_file54:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 452
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->header()Lorg/jf/smali/smaliTreeWalker$header_return;

    move-result-object v0

    .line 453
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 455
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_methods_in_smali_file56:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 456
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->methods()Ljava/util/List;

    move-result-object v11

    .line 457
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 459
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fields_in_smali_file58:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 460
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fields()Ljava/util/List;

    move-result-object v10

    .line 461
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 463
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_smali_file60:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 464
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v9

    .line 465
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 467
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 470
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v0, :cond_0

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget-object v2, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->classType:Ljava/lang/String;

    move-object v4, v2

    goto :goto_0

    :cond_0
    move-object v4, v1

    :goto_0
    if-eqz v0, :cond_1

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget v2, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->accessFlags:I

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    move v5, v2

    if-eqz v0, :cond_2

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget-object v2, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->superType:Ljava/lang/String;

    move-object v6, v2

    goto :goto_2

    :cond_2
    move-object v6, v1

    :goto_2
    if-eqz v0, :cond_3

    .line 471
    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget-object v2, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->implementsList:Ljava/util/List;

    move-object v7, v2

    goto :goto_3

    :cond_3
    move-object v7, v1

    :goto_3
    if-eqz v0, :cond_4

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->sourceSpec:Ljava/lang/String;

    move-object v8, v0

    goto :goto_4

    :cond_4
    move-object v8, v1

    .line 470
    :goto_4
    invoke-virtual/range {v3 .. v11}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internClassDef(Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/Set;Ljava/lang/Iterable;Ljava/lang/Iterable;)Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 487
    throw p0

    :catch_0
    move-exception v0

    .line 478
    iget-boolean v2, p0, Lorg/jf/smali/smaliTreeWalker;->verboseErrors:Z

    if-eqz v2, :cond_5

    .line 479
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V

    .line 481
    :cond_5
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v3, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/Exception;)V

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final source()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3954
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source1840:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x8d

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3955
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    .line 3956
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3959
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0xd3

    if-ne v0, v2, :cond_0

    .line 3967
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source1842:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3968
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v0

    .line 3969
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v1

    iput v4, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    move-object v0, v3

    .line 3976
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v3, v0

    .line 3980
    :cond_1
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addSetSourceFile(Lorg/jf/dexlib2/iface/reference/StringReference;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 3991
    throw p0

    :catch_0
    move-exception v0

    .line 3986
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3987
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final source_spec()Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 761
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x3

    const/16 v4, 0x8d

    if-ne v1, v4, :cond_0

    .line 780
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source_spec213:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 781
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x2

    invoke-virtual {p0, v1, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 782
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source_spec215:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 783
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v1

    .line 784
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 787
    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v1

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_0
    const/16 v2, 0x7f

    if-ne v1, v2, :cond_1

    return-object v0

    .line 770
    :cond_1
    :try_start_2
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v5, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 772
    throw v1
    :try_end_2
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    .line 805
    throw p0

    :catch_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 800
    :goto_0
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 801
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final sparse_switch_elements()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/builder/SwitchLabelElement;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2166
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 2171
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SPARSE_SWITCH_ELEMENTS_in_sparse_switch_elements994:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x8e

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2172
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    .line 2173
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2178
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xb

    if-lt v1, v3, :cond_0

    const/16 v3, 0xc

    if-le v1, v3, :cond_1

    :cond_0
    const/16 v3, 0xf

    if-eq v1, v3, :cond_1

    const/16 v3, 0x27

    if-eq v1, v3, :cond_1

    const/16 v3, 0x5f

    if-eq v1, v3, :cond_1

    const/16 v3, 0xbd

    if-eq v1, v3, :cond_1

    const/16 v3, 0xcf

    if-eq v1, v3, :cond_1

    .line 2206
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v0

    .line 2187
    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_sparse_switch_elements1004:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2188
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v1

    .line 2189
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2191
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_sparse_switch_elements1006:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2192
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 2193
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v2

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2196
    new-instance v5, Lorg/jf/dexlib2/builder/SwitchLabelElement;

    invoke-direct {v5, v1, v3}, Lorg/jf/dexlib2/builder/SwitchLabelElement;-><init>(ILorg/jf/dexlib2/builder/Label;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 2218
    throw p0

    :catch_0
    move-exception v1

    .line 2213
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2214
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_2
    return-object v0
.end method

.method public final string_literal()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7782
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_STRING_LITERAL_in_string_literal3893:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v1, :cond_0

    .line 7784
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    .line 7785
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 7796
    throw p0

    :catch_0
    move-exception v1

    .line 7791
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7792
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final subannotation()Lorg/jf/smali/smaliTreeWalker$subannotation_return;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 8055
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$subannotation_return;-><init>()V

    .line 8056
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->start:Ljava/lang/Object;

    .line 8065
    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1

    .line 8066
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUBANNOTATION_in_subannotation4050:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xb7

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8067
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8068
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_subannotation4060:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0x10

    invoke-virtual {p0, v3, v6, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 8073
    :goto_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v4

    const/16 v6, 0x65

    if-ne v4, v6, :cond_0

    .line 8082
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_element_in_subannotation4071:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8083
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotation_element()Lorg/jf/dexlib2/iface/AnnotationElement;

    move-result-object v4

    .line 8084
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v2

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8087
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 8097
    :cond_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v2, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v3, :cond_1

    .line 8100
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    :cond_1
    iput-object v5, v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->annotationType:Ljava/lang/String;

    .line 8101
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->elements:Ljava/util/List;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 8112
    throw p0

    :catch_0
    move-exception v1

    .line 8107
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8108
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final super_spec()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 627
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUPER_in_super_spec130:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xb8

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 628
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 629
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_super_spec132:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x10

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 630
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 633
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    .line 644
    throw p0

    :catch_0
    move-exception v1

    .line 639
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 640
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final type_descriptor()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7293
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xd7

    if-ne v1, v3, :cond_0

    .line 7311
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VOID_TYPE_in_type_descriptor3663:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7312
    const-string p0, "V"

    return-object p0

    :cond_0
    const/16 v3, 0x8

    if-eq v1, v3, :cond_1

    const/16 v3, 0x10

    if-eq v1, v3, :cond_1

    const/16 v3, 0xca

    if-eq v1, v3, :cond_1

    .line 7302
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2b

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7304
    throw v1

    .line 7318
    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_type_descriptor3671:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7319
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v1

    .line 7320
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_2

    .line 7322
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object p0, v1, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_2
    return-object v0

    :catchall_0
    move-exception p0

    .line 7334
    throw p0

    :catch_0
    move-exception v1

    .line 7329
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7330
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final verification_error_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableReference;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4393
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    const/16 v3, 0x80

    const/16 v4, 0xd0

    const/16 v5, 0xca

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/16 v9, 0x26

    const-string v10, ""

    const/4 v11, 0x2

    const/4 v12, 0x3

    if-eq v1, v6, :cond_5

    if-eq v1, v8, :cond_1

    if-ne v1, v4, :cond_0

    .line 4543
    :try_start_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_d

    if-eq v1, v8, :cond_d

    if-eq v1, v5, :cond_d

    if-eq v1, v3, :cond_a

    .line 4552
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    .line 4554
    :try_start_2
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 4555
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4557
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v2

    .line 4559
    :try_start_3
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4560
    throw v2

    .line 4566
    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v1, v10, v9, v7, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4568
    throw v1

    .line 4396
    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-ne v1, v12, :cond_2

    move v1, v2

    goto/16 :goto_4

    .line 4426
    :cond_2
    iget-object v13, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v1, v4, :cond_4

    .line 4401
    invoke-interface {v13, v12}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_d

    if-eq v1, v8, :cond_d

    if-eq v1, v5, :cond_d

    if-eq v1, v3, :cond_a

    .line 4410
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_3
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    :goto_0
    if-ge v7, v11, :cond_3

    .line 4413
    :try_start_4
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 4415
    :cond_3
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4417
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v2

    .line 4419
    :try_start_5
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4420
    throw v2

    .line 4426
    :cond_4
    invoke-interface {v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_5
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    .line 4428
    :try_start_6
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 4429
    new-instance v3, Lorg/antlr/runtime/NoViableAltException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v3, v10, v9, v2, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4431
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    .line 4433
    :try_start_7
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4434
    throw v2

    .line 4441
    :cond_5
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v13, 0x4

    if-ne v1, v5, :cond_9

    .line 4443
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v12}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    .line 4470
    iget-object v14, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v1, v4, :cond_7

    .line 4445
    invoke-interface {v14, v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_d

    if-eq v1, v8, :cond_d

    if-eq v1, v5, :cond_d

    if-eq v1, v3, :cond_a

    .line 4454
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_7
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    :goto_1
    if-ge v7, v12, :cond_6

    .line 4457
    :try_start_8
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 4459
    :cond_6
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4461
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v2

    .line 4463
    :try_start_9
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4464
    throw v2

    .line 4470
    :cond_7
    invoke-interface {v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_9
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :goto_2
    if-ge v7, v11, :cond_8

    .line 4473
    :try_start_a
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 4475
    :cond_8
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x5

    invoke-direct {v2, v10, v9, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4477
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    move-exception v2

    .line 4479
    :try_start_b
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4480
    throw v2

    .line 4528
    :cond_9
    iget-object v14, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v1, v8, :cond_14

    .line 4485
    invoke-interface {v14, v12}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    .line 4512
    iget-object v14, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v1, v4, :cond_12

    .line 4487
    invoke-interface {v14, v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_d

    if-eq v1, v8, :cond_d

    if-eq v1, v5, :cond_d

    if-ne v1, v3, :cond_b

    :cond_a
    move v1, v12

    goto :goto_4

    .line 4496
    :cond_b
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_b
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    :goto_3
    if-ge v7, v12, :cond_c

    .line 4499
    :try_start_c
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 4501
    :cond_c
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4503
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception v2

    .line 4505
    :try_start_d
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4506
    throw v2

    :cond_d
    move v1, v11

    :goto_4
    if-eq v1, v2, :cond_10

    if-eq v1, v11, :cond_e

    if-ne v1, v12, :cond_15

    .line 4595
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_verification_error_reference2025:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4596
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v1

    .line 4597
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v1

    .line 4583
    :cond_e
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_verification_error_reference2015:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4584
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v1

    .line 4585
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_f

    .line 4588
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object p0, v1, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    return-object p0

    :cond_f
    return-object v0

    .line 4574
    :cond_10
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference2005:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v8, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 4576
    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_11
    move-object v1, v0

    :goto_5
    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 4512
    :cond_12
    invoke-interface {v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_d
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    :goto_6
    if-ge v7, v11, :cond_13

    .line 4515
    :try_start_e
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 4517
    :cond_13
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x6

    invoke-direct {v2, v10, v9, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4519
    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :catchall_6
    move-exception v2

    .line 4521
    :try_start_f
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4522
    throw v2

    .line 4528
    :cond_14
    invoke-interface {v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_f
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    .line 4530
    :try_start_10
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 4531
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v11, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4533
    throw v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    :catchall_7
    move-exception v2

    .line 4535
    :try_start_11
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4536
    throw v2
    :try_end_11
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_11 .. :try_end_11} :catch_0
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    :catchall_8
    move-exception p0

    .line 4613
    throw p0

    :catch_0
    move-exception v1

    .line 4608
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4609
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_15
    return-object v0
.end method

.method public final verification_error_type()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4632
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VERIFICATION_ERROR_TYPE_in_verification_error_type2042:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xd6

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 4634
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/dexlib2/VerificationError;->getVerificationError(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 4645
    throw p0

    :catch_0
    move-exception v0

    .line 4640
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4641
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return p0
.end method
