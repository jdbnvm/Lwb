.class public Lorg/jf/smali/smaliTreeWalker;
.super Lorg/antlr/runtime/tree/TreeParser;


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

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v7, 0x4

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CLASS_DEF_in_smali_file52:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_0

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_header_in_smali_file54:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_1

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_methods_in_smali_file56:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fields_in_smali_file58:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v9, 0x8

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_smali_file60:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_3

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_class_spec_in_header85:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_4

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_super_spec_in_header87:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_5

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_list_in_header90:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v11, 0x2

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_spec_in_header92:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_6

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_class_spec110:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_list_in_class_spec112:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUPER_in_super_spec130:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_super_spec132:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_IMPLEMENTS_in_implements_spec152:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_implements_spec154:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_7

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_spec_in_implements_list184:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source_spec213:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source_spec215:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_LIST_in_access_list247:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v13, 0x18

    aput-wide v13, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_list265:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_OR_RESTRICTION_LIST_in_access_or_restriction_list308:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide v13, 0x20000000018L

    aput-wide v13, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_or_restriction_list326:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v13, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_HIDDENAPI_RESTRICTION_in_access_or_restriction_list356:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELDS_in_fields405:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_8

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_in_fields414:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHODS_in_methods446:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_9

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_in_methods455:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_in_field480:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field482:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_field484:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_TYPE_in_field487:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field489:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_initial_value_in_field492:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_field494:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_INITIAL_VALUE_in_field_initial_value515:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_field_initial_value517:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_literal539:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_literal547:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_literal555:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_literal563:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_literal571:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_literal579:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_literal587:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_literal595:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_literal603:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_literal611:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_literal619:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_literal_in_literal627:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_literal635:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_literal_in_literal643:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_literal_in_literal651:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_enum_literal_in_literal659:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_literal_in_literal667:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_literal675:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal_number691:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal_number699:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal_number707:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal_number715:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal_number723:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal_number731:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal_number739:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal_number747:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal762:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal770:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal778:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal786:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal794:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal802:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal810:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal818:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_32bit_literal835:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_32bit_literal843:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_32bit_literal851:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_32bit_literal859:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_32bit_literal867:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_32bit_literal875:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_32bit_literal883:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENTS_in_array_elements905:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_number_in_array_elements914:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_ELEMENTS_in_packed_switch_elements950:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_packed_switch_elements959:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SPARSE_SWITCH_ELEMENTS_in_sparse_switch_elements994:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_sparse_switch_elements1004:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_10

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_sparse_switch_elements1006:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_in_method1058:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_11

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_name_and_prototype_in_method1066:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_12

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_method1074:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_13

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_registers_directive_in_method1101:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_14

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ordered_method_items_in_method1158:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_15

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catches_in_method1166:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_16

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameters_in_method1174:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_method1183:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_PROTOTYPE_in_method_prototype1207:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_RETURN_TYPE_in_method_prototype1210:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_method_prototype1212:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_type_list_in_method_prototype1215:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_17

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_name_and_prototype1233:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_name_and_prototype1235:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_18

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_method_type_list1269:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_REFERENCE_in_call_site_reference1300:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_19

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_call_site_reference1304:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_1a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_call_site_reference1308:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_1b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_call_site_reference1310:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_1c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_extra_arguments_in_call_site_reference1320:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_call_site_reference1322:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_set_in_method_handle_type1342:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_1d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_type_in_method_handle_reference1367:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_method_handle_reference1370:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_handle_reference1374:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_HANDLE_in_method_handle_literal1391:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_method_handle_literal1393:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_1e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_method_reference1409:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_1f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_reference1412:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_reference1414:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_20

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_field_reference1431:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_21

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field_reference1434:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field_reference1436:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTERS_in_registers_directive1462:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCALS_in_registers_directive1474:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_registers_directive1492:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LABEL_in_label_def1512:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_def1514:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHES_in_catches1540:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_22

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catch_directive_in_catches1542:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_23

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catchall_directive_in_catches1545:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCH_in_catch_directive1558:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_24

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_catch_directive1560:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_25

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1564:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_26

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1568:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1572:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHALL_in_catchall_directive1588:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_27

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1592:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_28

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1596:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1600:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETERS_in_parameters1617:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_29

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameter_in_parameters1620:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETER_in_parameter1636:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_parameter1638:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_2b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_parameter1640:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_parameter1643:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_line_in_debug_directive1660:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_local_in_debug_directive1666:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_end_local_in_debug_directive1672:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_restart_local_in_debug_directive1678:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_prologue_in_debug_directive1684:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_epilogue_in_debug_directive1690:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_in_debug_directive1696:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LINE_in_line1707:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integral_literal_in_line1709:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCAL_in_local1727:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_local1729:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_local1733:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1739:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_local1742:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1747:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_END_LOCAL_in_end_local1768:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_end_local1770:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_RESTART_LOCAL_in_restart_local1788:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_restart_local1790:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PROLOGUE_in_prologue1807:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_EPILOGUE_in_epilogue1823:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source1840:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source1842:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_EXTRA_ARGUMENTS_in_call_site_extra_arguments1868:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_30

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_call_site_extra_arguments1871:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ORDERED_METHOD_ITEMS_in_ordered_method_items1887:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_31

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_def_in_ordered_method_items1890:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_32

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_instruction_in_ordered_method_items1894:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_33

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_debug_directive_in_ordered_method_items1898:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_ref1914:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_LIST_in_register_list1939:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_34

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_list1948:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_RANGE_in_register_range1973:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_35

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1978:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1982:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference2005:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_verification_error_reference2015:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_verification_error_reference2025:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VERIFICATION_ERROR_TYPE_in_verification_error_type2042:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10t_in_instruction2056:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10x_in_instruction2062:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11n_in_instruction2068:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11x_in_instruction2074:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format12x_in_instruction2080:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20bc_in_instruction2086:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20t_in_instruction2092:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_field_in_instruction2098:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_handle_in_instruction2104:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_type_in_instruction2110:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_string_in_instruction2116:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_type_in_instruction2122:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21ih_in_instruction2128:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21lh_in_instruction2134:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21s_in_instruction2140:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21t_in_instruction2146:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22b_in_instruction2152:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_field_in_instruction2158:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_type_in_instruction2164:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22s_in_instruction2170:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22t_in_instruction2176:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22x_in_instruction2182:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format23x_in_instruction2188:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format30t_in_instruction2194:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31c_in_instruction2200:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31i_in_instruction2206:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31t_in_instruction2212:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format32x_in_instruction2218:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_call_site_in_instruction2224:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_method_in_instruction2230:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_type_in_instruction2236:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_call_site_in_instruction2242:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_method_in_instruction2248:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_type_in_instruction2254:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format45cc_method_in_instruction2260:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format4rcc_method_in_instruction2266:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format51l_type_in_instruction2272:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_array_data_directive_in_instruction2278:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_packed_switch_directive_in_instruction2284:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_sparse_switch_directive_in_instruction2290:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10t_in_insn_format10t2314:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_36

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t2316:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format10t2318:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10x_in_insn_format10x2341:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x2343:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11n_in_insn_format11n2366:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_37

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n2368:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_38

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11n2370:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format11n2372:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11x_in_insn_format11x2395:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_39

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x2397:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11x2399:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT12x_in_insn_format12x2422:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT12x_in_insn_format12x2424:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2428:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2432:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20bc_in_insn_format20bc2455:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc2457:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_type_in_insn_format20bc2459:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_reference_in_insn_format20bc2461:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20t_in_insn_format20t2484:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t2486:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format20t2488:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_FIELD_in_insn_format21c_field2511:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_set_in_insn_format21c_field2515:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_40

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_field2523:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format21c_field2525:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2548:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_41

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2553:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_42

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_handle2556:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_insn_format21c_method_handle2558:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2581:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_43

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2586:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_44

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_type2589:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format21c_method_type2591:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_STRING_in_insn_format21c_string2614:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_45

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string2616:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_46

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_string2618:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format21c_string2620:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_TYPE_in_insn_format21c_type2643:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_47

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type2645:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_48

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_type2647:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type2649:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21ih_in_insn_format21ih2672:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_49

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih2674:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21ih2676:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format21ih2678:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21lh_in_insn_format21lh2701:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh2703:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21lh2705:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format21lh2707:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21s_in_insn_format21s2730:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s2732:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21s2734:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format21s2736:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21t_in_insn_format21t2759:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t2761:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_50

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21t2763:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format21t2765:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22b_in_insn_format22b2788:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_51

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b2790:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_52

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2794:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_53

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2798:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22b2800:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_FIELD_in_insn_format22c_field2823:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_54

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_set_in_insn_format22c_field2827:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_55

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2837:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_56

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2841:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format22c_field2843:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_TYPE_in_insn_format22c_type2866:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_57

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type2868:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_58

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2872:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_59

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2876:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type2878:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22s_in_insn_format22s2901:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22s_in_insn_format22s2903:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2907:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2911:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22s2913:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22t_in_insn_format22t2936:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t2938:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2942:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2946:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format22t2948:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22x_in_insn_format22x2971:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_60

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x2973:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_61

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2977:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2981:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT23x_in_insn_format23x3004:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_62

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x3006:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_63

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3010:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_64

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3014:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3018:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT30t_in_insn_format30t3041:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_65

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t3043:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format30t3045:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31c_in_insn_format31c3068:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_66

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c3070:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_67

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31c3072:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format31c3074:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31i_in_insn_format31i3097:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_68

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31i_in_insn_format31i3099:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_69

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31i3101:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format31i3103:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31t_in_insn_format31t3126:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t3128:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31t3130:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format31t3132:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT32x_in_insn_format32x3155:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x3157:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3161:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3165:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3193:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_6e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3195:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_6f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_call_site3197:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format35c_call_site3199:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_METHOD_in_insn_format35c_method3222:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_70

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_insn_format35c_method3224:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_71

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_method3226:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format35c_method3228:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_TYPE_in_insn_format35c_type3251:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_72

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type3253:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_73

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_type3255:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type3257:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3285:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_74

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3287:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_75

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_call_site3289:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format3rc_call_site3291:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_METHOD_in_insn_format3rc_method3314:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_76

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method3316:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_77

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_method3318:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format3rc_method3320:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_TYPE_in_insn_format3rc_type3343:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_78

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type3345:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_79

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_type3347:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type3349:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT45cc_METHOD_in_insn_format45cc_method3372:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_insn_format45cc_method3374:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_7b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format45cc_method3376:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format45cc_method3378:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format45cc_method3380:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT4rcc_METHOD_in_insn_format4rcc_method3403:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_insn_format4rcc_method3405:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_7e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format4rcc_method3407:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format4rcc_method3409:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format4rcc_method3411:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT51l_in_insn_format51l_type3434:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_80

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l_type3436:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_81

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format51l_type3438:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format51l_type3440:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_ARRAY_DATA_in_insn_array_data_directive3463:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENT_SIZE_in_insn_array_data_directive3466:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_array_data_directive3468:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_elements_in_insn_array_data_directive3471:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_PACKED_SWITCH_in_insn_packed_switch_directive3493:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_START_KEY_in_insn_packed_switch_directive3496:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive3498:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_packed_switch_elements_in_insn_packed_switch_directive3501:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_SPARSE_SWITCH_in_insn_sparse_switch_directive3525:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_sparse_switch_elements_in_insn_sparse_switch_directive3527:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_82

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor3548:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_array_descriptor3552:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_array_descriptor3580:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor3598:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor3606:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_nonvoid_type_descriptor3614:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor3635:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_reference_type_descriptor3643:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VOID_TYPE_in_type_descriptor3663:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_type_descriptor3671:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_short_integral_literal3689:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_short_integral_literal3701:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_short_integral_literal3713:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_short_integral_literal3721:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_short_integral_literal3729:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_integral_literal3744:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_integral_literal3756:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_integral_literal3764:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_integral_literal3772:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INTEGER_LITERAL_in_integer_literal3788:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_LONG_LITERAL_in_long_literal3803:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SHORT_LITERAL_in_short_literal3818:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BYTE_LITERAL_in_byte_literal3833:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_FLOAT_LITERAL_in_float_literal3848:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_DOUBLE_LITERAL_in_double_literal3863:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CHAR_LITERAL_in_char_literal3878:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_STRING_LITERAL_in_string_literal3893:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BOOL_LITERAL_in_bool_literal3912:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ARRAY_in_array_literal3934:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_83

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_array_literal3937:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATIONS_in_annotations3962:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_84

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_in_annotations3965:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_in_annotation3994:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_85

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ANNOTATION_VISIBILITY_in_annotation3996:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_annotation3998:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_ELEMENT_in_annotation_element4019:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_86

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_annotation_element4021:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_annotation_element4023:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUBANNOTATION_in_subannotation4050:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_87

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_subannotation4060:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_88

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_element_in_subannotation4071:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_FIELD_in_field_literal4110:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_field_literal4112:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_in_method_literal4133:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_literal4135:Lorg/antlr/runtime/BitSet;

    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ENUM_in_enum_literal4156:Lorg/antlr/runtime/BitSet;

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

    new-instance v0, Lorg/antlr/runtime/RecognizerSharedState;

    invoke-direct {v0}, Lorg/antlr/runtime/RecognizerSharedState;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/jf/smali/smaliTreeWalker;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeParser;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/jf/smali/smaliTreeWalker;->verboseErrors:Z

    const/16 p2, 0xf

    iput p2, p0, Lorg/jf/smali/smaliTreeWalker;->apiLevel:I

    invoke-static {p2}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object p2

    iput-object p2, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iput p1, p0, Lorg/jf/smali/smaliTreeWalker;->callSiteNameIndex:I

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

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v2

    const/4 v3, 0x0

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

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v2

    const/4 v3, 0x0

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

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_LIST_in_access_list247:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x61

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x4

    if-ne v1, v5, :cond_0

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_list265:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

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

    invoke-virtual {p0, v3, v1, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return v0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->start:Ljava/lang/Object;

    const/4 v1, 0x0

    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_OR_RESTRICTION_LIST_in_access_or_restriction_list308:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0x62

    invoke-virtual {p0, v4, v6, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-ne v4, v5, :cond_5

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v5, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v4, v6

    :goto_0
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/4 v7, 0x4

    if-ne v5, v7, :cond_0

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_or_restriction_list326:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5, v7, v8}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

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

    :cond_0
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v8, 0x29

    if-ne v5, v8, :cond_4

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_HIDDENAPI_RESTRICTION_in_access_or_restriction_list356:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v7, v8, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iget v7, v7, Lorg/jf/dexlib2/Opcodes;->api:I

    const/16 v8, 0x1d

    if-lt v7, v8, :cond_3

    invoke-virtual {v5}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/jf/dexlib2/HiddenApiRestriction;->forName(Ljava/lang/String;)Lorg/jf/dexlib2/HiddenApiRestriction;

    move-result-object v7

    invoke-virtual {v7}, Lorg/jf/dexlib2/HiddenApiRestriction;->isDomainSpecificApiFlag()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    if-nez v4, :cond_2

    move-object v4, v7

    goto :goto_0

    :cond_2
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Only one hidden api restriction may be specified."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v2, v3, v5, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    :cond_3
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Hidden API restrictions are only supported on api 29 and above."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v2, v3, v5, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    :cond_4
    const/4 v1, 0x3

    invoke-virtual {p0, v7, v1, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v6, v4

    :cond_5
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    if-eqz v6, :cond_6

    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_6
    invoke-virtual {v1, v3}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->hiddenApiRestrictions:Ljava/util/Set;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_in_annotation3994:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x63

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ANNOTATION_VISIBILITY_in_annotation3996:Lorg/antlr/runtime/BitSet;

    const/4 v3, 0x6

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_annotation3998:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->subannotation()Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    move-result-object v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-static {v1}, Lorg/jf/dexlib2/AnnotationVisibility;->getVisibility(Ljava/lang/String;)I

    move-result v1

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_ELEMENT_in_annotation_element4019:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x65

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_annotation_element4021:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_annotation_element4023:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATIONS_in_annotations3962:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x64

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    :cond_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0x63

    if-ne v2, v4, :cond_1

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_in_annotations3965:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotation()Lorg/jf/dexlib2/iface/Annotation;

    move-result-object v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/Annotation;

    if-eqz v4, :cond_0

    new-instance v1, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Multiple annotations of type %s"

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v1, v3, v4, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    :cond_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor3548:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x8

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v3, 0xca

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_array_descriptor3552:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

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

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_array_descriptor3580:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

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

    :cond_5
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x28

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENTS_in_array_elements905:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x66

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    :cond_1
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_number_in_array_elements914:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_64bit_literal_number()Ljava/lang/Number;

    move-result-object v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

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

    throw p0

    :catch_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    :goto_1
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ARRAY_in_array_literal3934:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x6e

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v5, 0x2

    if-ne v2, v5, :cond_4

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v5, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    :cond_3
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_array_literal3937:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v2

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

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

    throw p0

    :catch_1
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    :goto_1
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BOOL_LITERAL_in_bool_literal3912:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BYTE_LITERAL_in_byte_literal3833:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xc

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_EXTRA_ARGUMENTS_in_call_site_extra_arguments1868:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x68

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_4

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    :cond_3
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_call_site_extra_arguments1871:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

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

    throw p0

    :catch_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    :goto_1
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_REFERENCE_in_call_site_reference1300:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x69

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_call_site_reference1304:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_call_site_reference1308:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v6

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_call_site_reference1310:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v7

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_extra_arguments_in_call_site_reference1320:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->call_site_extra_arguments()Ljava/util/List;

    move-result-object v8

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_call_site_reference1322:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_0

    :cond_0
    move-object v4, v1

    :goto_0
    new-instance v5, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    const/4 v0, 0x4

    invoke-direct {v5, v0, v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;-><init>(ILorg/jf/dexlib2/immutable/reference/ImmutableReference;)V

    new-instance v3, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    invoke-direct/range {v3 .. v8}, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;-><init>(Ljava/lang/String;Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;Ljava/lang/String;Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;Ljava/util/List;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception v0

    move-object p0, v0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCH_in_catch_directive1558:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x6a

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_catch_directive1560:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1564:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1568:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1572:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHALL_in_catchall_directive1588:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x6b

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1592:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1596:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1600:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHES_in_catches1540:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x6c

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x6a

    if-ne v1, v3, :cond_0

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catch_directive_in_catches1542:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->catch_directive()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v2

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    :goto_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x6b

    if-ne v1, v3, :cond_1

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catchall_directive_in_catches1545:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->catchall_directive()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v2

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_1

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CHAR_LITERAL_in_char_literal3878:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xf

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$class_spec_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->start:Ljava/lang/Object;

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_class_spec110:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x10

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_list_in_class_spec112:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->access_list()I

    move-result v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->type:Ljava/lang/String;

    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->accessFlags:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_in_debug_directive1696:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->source()V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    :cond_0
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v1, ""

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v3, 0x1b

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0

    :cond_1
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_restart_local_in_debug_directive1678:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->restart_local()V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    :cond_2
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_prologue_in_debug_directive1684:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->prologue()V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    :cond_3
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_local_in_debug_directive1666:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->local()V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    :cond_4
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_line_in_debug_directive1660:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->line()V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    :cond_5
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_epilogue_in_debug_directive1690:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->epilogue()V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    :cond_6
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_end_local_in_debug_directive1672:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->end_local()V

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_DOUBLE_LITERAL_in_double_literal3863:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x17

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_END_LOCAL_in_end_local1768:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x73

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_end_local1770:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xcc

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ENUM_in_enum_literal4156:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x6f

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_enum_literal4158:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_EPILOGUE_in_epilogue1823:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x74

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_in_field480:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x75

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field482:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xd0

    invoke-virtual {p0, v0, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_field484:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->access_or_restriction_list()Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_TYPE_in_field487:Lorg/antlr/runtime/BitSet;

    const/16 v7, 0x78

    invoke-virtual {p0, v4, v7, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field489:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v6

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_initial_value_in_field492:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_initial_value()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v12

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v6

    iput v7, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v6}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v4

    const/16 v7, 0x64

    if-ne v4, v7, :cond_0

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_field494:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v4

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v6

    iput v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    move-object v13, v4

    goto :goto_0

    :cond_0
    move-object v13, v1

    :goto_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    move-object v5, v3

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget v5, v3, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    move v11, v5

    goto :goto_1

    :cond_1
    move v11, v4

    :goto_1
    if-eqz v3, :cond_2

    move-object v5, v3

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->hiddenApiRestrictions:Ljava/util/Set;

    move-object v14, v3

    goto :goto_2

    :cond_2
    move-object v14, v1

    :goto_2
    sget-object v3, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v3, v11}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v3

    if-nez v3, :cond_3

    if-eqz v12, :cond_3

    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v3, "Initial field values can only be specified for static fields."

    new-array v4, v4, [Ljava/lang/Object;

    invoke-direct {v0, v2, v3, v4}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x3

    const/16 v4, 0x77

    if-ne v1, v4, :cond_0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_INITIAL_VALUE_in_field_initial_value515:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x2

    invoke-virtual {p0, v1, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_field_initial_value517:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v1

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    :cond_0
    if-eq v1, v3, :cond_1

    const/16 v2, 0x64

    if-eq v1, v2, :cond_1

    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x9

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_FIELD_in_field_literal4110:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x70

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_field_literal4112:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$field_reference_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->start:Ljava/lang/Object;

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

    :cond_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_field_reference1431:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->reference_type_descriptor()Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    :goto_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field_reference1434:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0xd0

    invoke-virtual {p0, v3, v6, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field_reference1436:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v5

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v2

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v2, v4

    :goto_1
    if-nez v2, :cond_2

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    goto :goto_2

    :cond_2
    if-eqz v1, :cond_3

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_2

    :cond_3
    move-object v1, v4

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELDS_in_fields405:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x76

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x75

    if-ne v1, v3, :cond_0

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_in_fields414:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field()Lorg/jf/dexlib2/writer/builder/BuilderField;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_32bit_literal851:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0xd

    invoke-direct {v1, v2, v4, v0, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1

    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_32bit_literal843:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v3, v4}, Lorg/jf/smali/LiteralTools;->checkInt(J)V

    long-to-int p0, v3

    return p0

    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_32bit_literal835:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_32bit_literal867:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    return p0

    :cond_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_32bit_literal875:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    :cond_5
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_32bit_literal859:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    :cond_6
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_32bit_literal883:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v1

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal778:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto/16 :goto_0

    :cond_0
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    const-string v3, ""

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x0

    invoke-direct {v2, v3, v4, v6, v5}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2

    :cond_1
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal770:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v4

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-wide v4

    :cond_2
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal762:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_3
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal794:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long v0, p0

    return-wide v0

    :cond_4
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal802:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->double_literal()D

    move-result-wide v4

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    return-wide v0

    :cond_5
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal810:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_6
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal786:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    :goto_0
    int-to-long v0, v2

    return-wide v0

    :cond_7
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal818:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v2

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

    throw p0

    :catch_0
    move-exception v2

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal_number707:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v0

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v1, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0

    :cond_1
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal_number699:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v2

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v1

    iput v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    :cond_2
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal_number691:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v0

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_3
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal_number723:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v0

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_4
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal_number731:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->double_literal()D

    move-result-wide v2

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v1

    iput v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    :cond_5
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal_number739:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v0

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_6
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal_number715:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v0

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    :cond_7
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal_number747:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v0

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_FLOAT_LITERAL_in_float_literal3848:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x27

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return p0
.end method

.method public getDelegates()[Lorg/antlr/runtime/tree/TreeParser;
    .locals 0

    const/4 p0, 0x0

    new-array p0, p0, [Lorg/antlr/runtime/tree/TreeParser;

    return-object p0
.end method

.method public getErrorHeader(Lorg/antlr/runtime/RecognitionException;)Ljava/lang/String;
    .locals 1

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

    instance-of v0, p1, Lorg/jf/smali/SemanticException;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/antlr/runtime/RecognitionException;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-super {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeParser;->getErrorMessage(Lorg/antlr/runtime/RecognitionException;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getGrammarFileName()Ljava/lang/String;
    .locals 0

    const-string p0, "smaliTreeWalker.g"

    return-object p0
.end method

.method public getTokenNames()[Ljava/lang/String;
    .locals 0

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$header_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$header_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->start:Ljava/lang/Object;

    :try_start_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_class_spec_in_header85:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->class_spec()Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0xb8

    const/4 v5, 0x0

    if-ne v3, v4, :cond_0

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_super_spec_in_header87:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->super_spec()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v2

    iput v6, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_list_in_header90:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->implements_list()Ljava/util/List;

    move-result-object v4

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v2

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_spec_in_header92:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v6}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->source_spec()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v2

    iput v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->type:Ljava/lang/String;

    :cond_1
    iput-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    iput-object v5, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->classType:Ljava/lang/String;

    if-eqz v1, :cond_2

    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->accessFlags:I

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->accessFlags:I

    iput-object v3, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->superType:Ljava/lang/String;

    iput-object v4, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->implementsList:Ljava/util/List;

    iput-object v6, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->sourceSpec:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1

    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0x79

    if-ne v2, v4, :cond_0

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_spec_in_implements_list184:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->implements_spec()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_IMPLEMENTS_in_implements_spec152:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x79

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_implements_spec154:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x10

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_ARRAY_DATA_in_insn_array_data_directive3463:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x8f

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENT_SIZE_in_insn_array_data_directive3466:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x67

    invoke-virtual {p0, v0, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_array_data_directive3468:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_elements_in_insn_array_data_directive3471:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_elements()Ljava/util/List;

    move-result-object v1

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10t_in_insn_format10t2314:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x90

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t2316:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x2c

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format10t2318:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10x_in_insn_format10x2341:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x91

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x2343:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x2d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11n_in_insn_format11n2366:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x92

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n2368:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x2f

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11n2370:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format11n2372:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    int-to-long v4, v3

    invoke-static {v4, v5}, Lorg/jf/smali/LiteralTools;->checkNibble(J)V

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11x_in_insn_format11x2395:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x93

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x2397:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x30

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11x2399:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT12x_in_insn_format12x2422:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x94

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT12x_in_insn_format12x2424:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x31

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2428:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2432:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v2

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20bc_in_insn_format20bc2455:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x95

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc2457:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x33

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_type_in_insn_format20bc2459:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->verification_error_type()I

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_reference_in_insn_format20bc2461:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->verification_error_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v4, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20bc;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internReference(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/writer/builder/BuilderReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20bc;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20t_in_insn_format20t2484:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x96

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t2486:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x34

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format20t2488:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_FIELD_in_insn_format21c_field2511:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x97

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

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

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_field2523:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xcc

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format21c_field2525:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v1, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v4, :cond_2

    move-object v2, v4

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v2, v4, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    :cond_2
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v5, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object v2

    invoke-direct {v4, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    :cond_3
    new-instance v0, Lorg/antlr/runtime/MismatchedSetException;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v2, v1}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2548:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x98

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2553:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x37

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_handle2556:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_insn_format21c_method_handle2558:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2581:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x99

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2586:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x38

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_type2589:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format21c_method_type2591:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_STRING_in_insn_format21c_string2614:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9a

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string2616:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x39

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_string2618:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format21c_string2620:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_TYPE_in_insn_format21c_type2643:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9b

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type2645:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3a

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_type2647:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type2649:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v3, :cond_2

    move-object v2, v3

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v3, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_2
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    invoke-direct {v5, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21ih_in_insn_format21ih2672:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9c

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih2674:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3b

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21ih2676:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format21ih2678:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21lh_in_insn_format21lh2701:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9d

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh2703:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3c

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21lh2705:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format21lh2707:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_64bit_literal()J

    move-result-wide v3

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21s_in_insn_format21s2730:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9e

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s2732:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21s2734:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format21s2736:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21t_in_insn_format21t2759:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9f

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t2761:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3e

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21t2763:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format21t2765:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22b_in_insn_format22b2788:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa0

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b2790:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3f

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2794:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2798:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22b2800:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v2

    int-to-long v5, v4

    invoke-static {v5, v6}, Lorg/jf/smali/LiteralTools;->checkByte(J)V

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_FIELD_in_insn_format22c_field2823:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa1

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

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

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2837:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xcc

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2841:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4, v5, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format22c_field2843:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v5

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v1

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v1, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v3

    if-eqz v5, :cond_3

    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v2, v5, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    :cond_3
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object v2

    invoke-direct {v5, v0, v1, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    :cond_4
    new-instance v0, Lorg/antlr/runtime/MismatchedSetException;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v2, v1}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_TYPE_in_insn_format22c_type2866:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type2868:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x42

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2872:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2876:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type2878:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v3

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v5, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v6, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v4, :cond_3

    move-object v2, v4

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v4, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_3
    invoke-virtual {v7, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    invoke-direct {v6, v0, v1, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v5, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22s_in_insn_format22s2901:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa3

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22s_in_insn_format22s2903:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x44

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2907:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2911:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22s2913:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v2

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22t_in_insn_format22t2936:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa4

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t2938:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x46

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2942:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2946:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format22t2948:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v2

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22x_in_insn_format22x2971:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa5

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x2973:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x47

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2977:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2981:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v2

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT23x_in_insn_format23x3004:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa6

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x3006:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x48

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3010:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3014:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3018:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5, v4, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v3

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_3
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v2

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT30t_in_insn_format30t3041:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa7

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t3043:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x49

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format30t3045:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31c_in_insn_format31c3068:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa8

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c3070:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4a

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31c3072:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format31c3074:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31i_in_insn_format31i3097:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa9

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31i_in_insn_format31i3099:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4b

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31i3101:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format31i3103:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31t_in_insn_format31t3126:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xaa

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t3128:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31t3130:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format31t3132:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT32x_in_insn_format32x3155:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xab

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x3157:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4e

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3161:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3165:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v2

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3193:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xac

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3195:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x4f

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_call_site3197:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format35c_call_site3199:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->call_site_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    move-result-object v5

    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v8, 0x3

    invoke-virtual {v1, v6, v8, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v3, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    :cond_1
    const/4 v0, 0x0

    if-eqz v4, :cond_2

    move-object v6, v4

    check-cast v6, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v11, v4

    goto :goto_1

    :cond_2
    move v11, v0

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

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object v17

    invoke-direct/range {v9 .. v17}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v9}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    throw v0

    :catch_0
    move-exception v0

    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_METHOD_in_insn_format35c_method3222:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xad

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_insn_format35c_method3224:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x50

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_method3226:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format35c_method3228:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v5

    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v8, 0x3

    invoke-virtual {v1, v6, v8, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v3, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    :cond_1
    const/4 v0, 0x0

    if-eqz v4, :cond_2

    move-object v6, v4

    check-cast v6, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v11, v4

    goto :goto_1

    :cond_2
    move v11, v0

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

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v17

    invoke-direct/range {v9 .. v17}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v9}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    throw v0

    :catch_0
    move-exception v0

    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_TYPE_in_insn_format35c_type3251:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xae

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type3253:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x53

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_type3255:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type3257:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v5

    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v8, 0x3

    invoke-virtual {v1, v6, v8, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v0, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    goto :goto_1

    :cond_1
    move-object v0, v3

    :goto_1
    const/4 v6, 0x0

    if-eqz v4, :cond_2

    move-object v9, v4

    check-cast v9, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v11, v4

    goto :goto_2

    :cond_2
    move v11, v6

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

    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v3, v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_3
    invoke-virtual {v0, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v17

    invoke-direct/range {v9 .. v17}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v9}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    throw v0

    :catch_0
    move-exception v0

    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3285:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xaf

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3287:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x56

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_call_site3289:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format3rc_call_site3291:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->call_site_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v4, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v4, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v1, :cond_2

    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v2, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v6, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object v3

    invoke-direct {v5, v0, v4, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v1, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_METHOD_in_insn_format3rc_method3314:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb0

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method3316:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x57

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_method3318:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format3rc_method3320:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v4, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v4, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v1, :cond_2

    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v2, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v6, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v3

    invoke-direct {v5, v0, v4, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v1, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_TYPE_in_insn_format3rc_type3343:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb1

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type3345:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x59

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_type3347:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type3349:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    move-object v5, v1

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v5, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    if-eqz v1, :cond_2

    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v4, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v6, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v3, :cond_3

    move-object v2, v3

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v3, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_3
    invoke-virtual {v7, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    invoke-direct {v6, v0, v5, v4, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v1, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT45cc_METHOD_in_insn_format45cc_method3372:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xb2

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_insn_format45cc_method3374:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x5c

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format45cc_method3376:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format45cc_method3378:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v5

    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format45cc_method3380:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v6}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v6

    iget-object v8, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v9, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v9, v7

    iput v9, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v8, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v9, 0x3

    invoke-virtual {v1, v8, v9, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v3, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    :cond_1
    const/4 v0, 0x0

    if-eqz v4, :cond_2

    move-object v8, v4

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v12, v4

    goto :goto_1

    :cond_2
    move v12, v0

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

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v18

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v0, v6}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object v19

    invoke-direct/range {v10 .. v19}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v10}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    throw v0

    :catch_0
    move-exception v0

    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT4rcc_METHOD_in_insn_format4rcc_method3403:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb3

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_insn_format4rcc_method3405:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x5d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format4rcc_method3407:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format4rcc_method3409:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format4rcc_method3411:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v5, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v7

    const/4 v0, 0x0

    if-eqz v1, :cond_1

    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v2, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    move v8, v2

    goto :goto_0

    :cond_1
    move v8, v0

    :goto_0
    if-eqz v1, :cond_2

    move-object v0, v1

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v0, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v0, v8

    add-int/lit8 v9, v0, 0x1

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v6, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v10

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v1, v4}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object v11

    invoke-direct/range {v6 .. v11}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v0, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT51l_in_insn_format51l_type3434:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb4

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l_type3436:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x5e

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format51l_type3438:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format51l_type3440:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_64bit_literal()J

    move-result-wide v3

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_PACKED_SWITCH_in_insn_packed_switch_directive3493:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb5

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_START_KEY_in_insn_packed_switch_directive3496:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x84

    invoke-virtual {p0, v0, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive3498:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_packed_switch_elements_in_insn_packed_switch_directive3501:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->packed_switch_elements()Ljava/util/List;

    move-result-object v1

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_SPARSE_SWITCH_in_insn_sparse_switch_directive3525:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb6

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_sparse_switch_elements_in_insn_sparse_switch_directive3527:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->sparse_switch_elements()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$instruction_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$instruction_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$instruction_return;->start:Ljava/lang/Object;

    const/4 v1, 0x0

    :try_start_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    packed-switch v3, :pswitch_data_0

    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    goto/16 :goto_0

    :pswitch_0
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_sparse_switch_directive_in_instruction2290:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_sparse_switch_directive()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_1
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_packed_switch_directive_in_instruction2284:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_packed_switch_directive()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_2
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format51l_type_in_instruction2272:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format51l_type()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_3
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format4rcc_method_in_instruction2266:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format4rcc_method()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_4
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format45cc_method_in_instruction2260:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format45cc_method()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_5
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_type_in_instruction2254:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format3rc_type()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_6
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_method_in_instruction2248:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format3rc_method()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_7
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_call_site_in_instruction2242:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format3rc_call_site()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_8
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_type_in_instruction2236:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format35c_type()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_9
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_method_in_instruction2230:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format35c_method()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_a
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_call_site_in_instruction2224:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format35c_call_site()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_b
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format32x_in_instruction2218:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format32x()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_c
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31t_in_instruction2212:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format31t()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_d
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31i_in_instruction2206:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format31i()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_e
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31c_in_instruction2200:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format31c()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_f
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format30t_in_instruction2194:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format30t()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_10
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format23x_in_instruction2188:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format23x()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_11
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22x_in_instruction2182:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22x()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_12
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22t_in_instruction2176:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22t()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_13
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22s_in_instruction2170:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22s()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_14
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_type_in_instruction2164:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22c_type()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_15
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_field_in_instruction2158:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22c_field()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_16
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22b_in_instruction2152:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22b()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_17
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21t_in_instruction2146:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21t()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_18
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21s_in_instruction2140:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21s()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_19
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21lh_in_instruction2134:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21lh()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_1a
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21ih_in_instruction2128:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21ih()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_1b
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_type_in_instruction2122:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_type()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_1c
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_string_in_instruction2116:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_string()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_1d
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_type_in_instruction2110:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_method_type()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_1e
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_handle_in_instruction2104:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_method_handle()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_1f
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_field_in_instruction2098:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_field()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_20
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20t_in_instruction2092:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format20t()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_21
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20bc_in_instruction2086:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format20bc()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_22
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format12x_in_instruction2080:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format12x()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_23
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11x_in_instruction2074:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format11x()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_24
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11n_in_instruction2068:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format11n()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_25
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10x_in_instruction2062:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format10x()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_26
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10t_in_instruction2056:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format10t()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :pswitch_27
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_array_data_directive_in_instruction2278:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_array_data_directive()V

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    :goto_0
    const-string v3, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v5, 0x27

    invoke-direct {v2, v3, v5, v1, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v2

    new-instance v3, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    iget-object v5, v0, Lorg/jf/smali/smaliTreeWalker$instruction_return;->start:Ljava/lang/Object;

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v3, v4, v5, v2, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INTEGER_LITERAL_in_integer_literal3788:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x5f

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_integral_literal3764:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2d

    invoke-direct {v1, v2, v4, v0, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1

    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_integral_literal3744:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v3, v4}, Lorg/jf/smali/LiteralTools;->checkInt(J)V

    long-to-int p0, v3

    return p0

    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_integral_literal3756:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_integral_literal3772:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LABEL_in_label_def1512:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x7a

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_def1514:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_ref1914:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LINE_in_line1707:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x7b

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integral_literal_in_line1709:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integral_literal()I

    move-result v0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0xa

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1

    :pswitch_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_literal_in_literal667:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableMethodHandleEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodHandleEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;)V

    return-object v2

    :pswitch_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_literal_in_literal651:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableMethodEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;)V

    return-object v2

    :pswitch_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_literal_in_literal643:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableFieldEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableFieldEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;)V

    return-object v2

    :pswitch_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_enum_literal_in_literal659:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->enum_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;)V

    return-object v2

    :pswitch_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_literal_in_literal627:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_literal()Ljava/util/List;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;-><init>(Ljava/util/Collection;)V

    return-object v2

    :sswitch_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_literal595:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;-><init>(Ljava/lang/String;)V

    return-object v2

    :sswitch_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_literal555:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;-><init>(S)V

    return-object v2

    :sswitch_2
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_literal611:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xc3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object p0, Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;->INSTANCE:Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;

    return-object p0

    :sswitch_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_literal547:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v1, Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;

    invoke-direct {v1, v3, v4}, Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;-><init>(J)V

    return-object v1

    :sswitch_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_literal635:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->subannotation()Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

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

    :sswitch_5
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_literal675:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;)V

    return-object v2

    :sswitch_6
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_literal539:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;-><init>(I)V

    return-object v2

    :sswitch_7
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_literal571:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;-><init>(F)V

    return-object v2

    :sswitch_8
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_literal579:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->double_literal()D

    move-result-wide v3

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v1, Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;

    invoke-direct {v1, v3, v4}, Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;-><init>(D)V

    return-object v1

    :cond_2
    :sswitch_9
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_literal619:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->type_descriptor()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;-><init>(Ljava/lang/String;)V

    return-object v2

    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_literal587:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;-><init>(C)V

    return-object v2

    :cond_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_literal563:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;-><init>(B)V

    return-object v2

    :cond_5
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_literal603:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v1}, Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->forBoolean(Z)Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    move-result-object p0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCAL_in_local1727:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x7c

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_local1729:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xcc

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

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

    :cond_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-ne v1, v5, :cond_1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_local1733:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v5, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v1, v2

    goto :goto_0

    :cond_1
    if-ne v1, v4, :cond_6

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1739:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v1

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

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

    :cond_2
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_local1742:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v5

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v3

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    :goto_1
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v6, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v6

    if-ne v6, v4, :cond_3

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1747:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v3

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_2

    :cond_3
    move-object v4, v2

    :goto_2
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v3, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    move-object v0, v2

    :goto_3
    invoke-direct {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v0

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v6, v1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v1

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v5, :cond_5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_5
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v5, v4}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v4

    invoke-virtual {v3, v0, v1, v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addStartLocal(ILorg/jf/dexlib2/iface/reference/StringReference;Lorg/jf/dexlib2/iface/reference/TypeReference;Lorg/jf/dexlib2/iface/reference/StringReference;)V

    return-void

    :cond_6
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v1, ""

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v3, 0x1c

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_LONG_LITERAL_in_long_literal3803:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xbd

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    new-instance v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    invoke-direct {v2}, Lorg/jf/smali/smaliTreeWalker$method_scope;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    const/4 v2, 0x0

    iput v2, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iput v2, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iput-boolean v2, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    const/4 v1, 0x0

    :try_start_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_in_method1058:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x7e

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x2

    invoke-virtual {p0, v4, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_name_and_prototype_in_method1066:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_name_and_prototype()Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    move-result-object v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_method1074:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->access_or_restriction_list()Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    move-result-object v5

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v5, :cond_0

    move-object v6, v5

    check-cast v6, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget v6, v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    goto :goto_0

    :cond_0
    move v6, v2

    :goto_0
    if-eqz v5, :cond_1

    move-object v8, v5

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget-object v5, v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->hiddenApiRestrictions:Ljava/util/Set;

    move-object v9, v5

    goto :goto_1

    :cond_1
    move-object v9, v1

    :goto_1
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    sget-object v8, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v8, v6}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v8

    iput-boolean v8, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    if-eqz v4, :cond_2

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

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v7}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/16 v8, 0x7d

    if-eq v5, v8, :cond_4

    const/16 v8, 0x89

    if-eq v5, v8, :cond_4

    const/16 v8, 0x82

    if-ne v5, v8, :cond_3

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    new-instance v8, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v8, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    iput-object v8, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    move-object v5, v1

    goto/16 :goto_6

    :cond_3
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v3, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v5, 0x11

    invoke-direct {v0, v3, v5, v2, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0

    :cond_4
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_registers_directive_in_method1101:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->registers_directive()Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    move-result-object v5

    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v5, :cond_6

    move-object v8, v5

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget-boolean v8, v5, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    if-eqz v8, :cond_6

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

    :goto_6
    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ordered_method_items_in_method1158:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->ordered_method_items()V

    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catches_in_method1166:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->catches()Ljava/util/List;

    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameters_in_method1174:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    if-eqz v4, :cond_8

    move-object v8, v4

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v8, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    goto :goto_7

    :cond_8
    move-object v8, v1

    :goto_7
    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->parameters(Ljava/util/List;)V

    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_method1183:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v8

    iget-object v10, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v11, v10, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v11, v7

    iput v11, v10, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v10, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v11, 0x3

    invoke-virtual {p0, v10, v11, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v10, Lorg/jf/dexlib2/AccessFlags;->ABSTRACT:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v10}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v10

    and-int/2addr v10, v6

    if-eqz v10, :cond_9

    move v10, v2

    goto :goto_8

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

    :goto_8
    iget-object v11, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v11}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v11, v11, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v11

    invoke-interface {v11}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v12

    invoke-static {v12}, Lorg/jf/util/collection/Iterables;->isEmpty(Ljava/lang/Iterable;)Z

    move-result v12

    if-eqz v12, :cond_14

    if-nez v7, :cond_c

    if-eqz v10, :cond_b

    const-string v0, "a native"

    goto :goto_9

    :cond_b
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A non-abstract/non-native method must have at least 1 instruction"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_c
    const-string v0, "an abstract"

    :goto_9
    if-eqz v5, :cond_d

    iget-object v2, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_a

    :cond_d
    move-object v2, v1

    :goto_a
    if-eqz v2, :cond_11

    if-eqz v5, :cond_f

    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget-boolean v2, v2, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    if-eqz v2, :cond_f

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

    :cond_11
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_13

    invoke-interface {v11}, Lorg/jf/dexlib2/iface/MethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object v2

    invoke-static {v2}, Lorg/jf/util/collection/Iterables;->isEmpty(Ljava/lang/Iterable;)Z

    move-result v2

    if-eqz v2, :cond_12

    move-object v10, v1

    goto/16 :goto_f

    :cond_12
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "debug directives cannot be present in %s method"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v4, v3, v5, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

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

    iget-object v7, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v7, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_d

    :cond_15
    move-object v7, v1

    :goto_d
    if-eqz v7, :cond_1b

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

    :goto_f
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    if-eqz v4, :cond_18

    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v0, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->name:Ljava/lang/String;

    goto :goto_10

    :cond_18
    move-object v0, v1

    :goto_10
    if-eqz v4, :cond_19

    move-object v5, v4

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v5, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    goto :goto_11

    :cond_19
    move-object v5, v1

    :goto_11
    if-eqz v4, :cond_1a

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

    invoke-virtual/range {v2 .. v10}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethod(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    return-object v0

    :cond_1b
    :try_start_1
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A .registers or .locals directive must be present for a non-abstract/non-final method"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_1c
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A native method cannot have any instructions"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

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

    :try_start_2
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object p0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    return-object v1

    :catchall_0
    move-exception v0

    iget-object p0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_HANDLE_in_method_handle_literal1391:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x72

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_method_handle_literal1393:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_type_in_method_handle_reference1367:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_handle_type()Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;

    move-result-object v0

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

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

    :try_start_1
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    if-eq v3, v8, :cond_5

    if-eq v3, v9, :cond_5

    if-eq v3, v7, :cond_5

    if-eq v3, v4, :cond_2

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v3
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    :try_start_2
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v11, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    :try_start_3
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v0

    :cond_0
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v10, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0

    :cond_1
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    iget-object v15, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v3, v6, :cond_6

    invoke-interface {v15, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    if-eq v3, v8, :cond_5

    if-eq v3, v9, :cond_5

    if-eq v3, v7, :cond_5

    if-ne v3, v4, :cond_3

    :cond_2
    move v3, v14

    goto :goto_1

    :cond_3
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v3
    :try_end_3
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    :goto_0
    if-ge v10, v14, :cond_4

    :try_start_4
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_4
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v11, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_5
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v0

    :cond_5
    move v3, v5

    :goto_1
    const/16 v16, 0x0

    goto/16 :goto_6

    :cond_6
    invoke-interface {v15}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v3
    :try_end_5
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    :try_start_6
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v5, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    :try_start_7
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v0

    :cond_7
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/4 v15, 0x4

    if-ne v3, v7, :cond_b

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3
    :try_end_7
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    const/16 v16, 0x0

    :try_start_8
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v3, v6, :cond_9

    invoke-interface {v2, v15}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-eq v2, v8, :cond_f

    if-eq v2, v9, :cond_f

    if-eq v2, v7, :cond_f

    if-eq v2, v4, :cond_c

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_8
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    :goto_2
    if-ge v10, v11, :cond_8

    :try_start_9
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_8
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v11, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    move-exception v0

    :try_start_a
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v0

    :cond_9
    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_a
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    :goto_3
    if-ge v10, v14, :cond_a

    :try_start_b
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_a
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v15, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception v0

    :try_start_c
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v0

    :cond_b
    const/16 v16, 0x0

    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v3, v9, :cond_18

    invoke-interface {v2, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v2, v6, :cond_16

    invoke-interface {v3, v15}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-eq v2, v8, :cond_f

    if-eq v2, v9, :cond_f

    if-eq v2, v7, :cond_f

    if-ne v2, v4, :cond_d

    :cond_c
    move v2, v14

    goto :goto_5

    :cond_d
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_c
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    :goto_4
    if-ge v10, v11, :cond_e

    :try_start_d
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_e
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v11, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    move-exception v0

    :try_start_e
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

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

    :cond_10
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_handle_reference1374:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v2

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v5

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    move-object v3, v2

    move-object/from16 v2, v16

    goto :goto_7

    :cond_11
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_method_handle_reference1370:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v2

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v5

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    move-object/from16 v3, v16

    :goto_7
    if-eqz v2, :cond_12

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

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-object v3, v2

    goto :goto_9

    :cond_13
    move-object/from16 v3, v16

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

    :cond_16
    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_e
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_e .. :try_end_e} :catch_0
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    :goto_a
    if-ge v10, v14, :cond_17

    :try_start_f
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_a

    :cond_17
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x5

    invoke-direct {v0, v13, v12, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    :catchall_6
    move-exception v0

    :try_start_10
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v0

    :cond_18
    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v2
    :try_end_10
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_10 .. :try_end_10} :catch_0
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    :try_start_11
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v13, v12, v14, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    :catchall_7
    move-exception v0

    :try_start_12
    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v0
    :try_end_12
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_12 .. :try_end_12} :catch_0
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    :catch_0
    move-exception v0

    goto :goto_b

    :catchall_8
    move-exception v0

    throw v0

    :catch_1
    move-exception v0

    const/16 v16, 0x0

    :goto_b
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->start:Ljava/lang/Object;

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

    :cond_0
    new-instance v1, Lorg/antlr/runtime/MismatchedSetException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    throw v1

    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_in_method_literal4133:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x71

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_literal4135:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->start:Ljava/lang/Object;

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_name_and_prototype1233:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xd0

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_name_and_prototype1235:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->name:Ljava/lang/String;

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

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

    iget-object v6, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    new-instance v7, Lorg/jf/smali/SmaliMethodParameter;

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v4, v9}, Lorg/jf/smali/SmaliMethodParameter;-><init>(ILjava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_PROTOTYPE_in_method_prototype1207:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x80

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_RETURN_TYPE_in_method_prototype1210:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x81

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_method_prototype1212:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->type_descriptor()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_type_list_in_method_prototype1215:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_type_list()Ljava/util/List;

    move-result-object v2

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    new-instance v3, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    invoke-direct {v3, v2, v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;-><init>(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :cond_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_method_reference1409:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->reference_type_descriptor()Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    :goto_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_reference1412:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xd0

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_reference1414:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v2

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    if-nez v2, :cond_2

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    goto :goto_2

    :cond_2
    if-eqz v1, :cond_3

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_2

    :cond_3
    move-object v1, v0

    :goto_2
    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_4
    move-object v3, v0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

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

    :cond_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_method_type_list1269:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHODS_in_methods446:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x7f

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x7e

    if-ne v1, v3, :cond_0

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_in_methods455:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method()Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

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

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor3598:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x29

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1

    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor3606:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_nonvoid_type_descriptor3614:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_descriptor()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ORDERED_METHOD_ITEMS_in_ordered_method_items1887:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x82

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-void

    :pswitch_0
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_instruction_in_ordered_method_items1894:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->instruction()Lorg/jf/smali/smaliTreeWalker$instruction_return;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :pswitch_1
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_def_in_ordered_method_items1890:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_def()V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    :pswitch_2
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_debug_directive_in_ordered_method_items1898:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->debug_directive()V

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_ELEMENTS_in_packed_switch_elements950:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x83

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xd0

    if-ne v1, v3, :cond_0

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_packed_switch_elements959:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETER_in_parameter1636:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x85

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_parameter1638:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x1

    invoke-interface {v2, v4}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v5, 0xd3

    if-ne v2, v5, :cond_0

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_parameter1640:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v4

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    move-object v2, v3

    :goto_0
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_parameter1643:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v5

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v4

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v7, 0x3

    invoke-virtual {p0, v6, v7, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_1
    move-object v6, v3

    :goto_1
    invoke-direct {p0, v6}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v6

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v7, v7, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v8}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v8, v8, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    if-lt v6, v7, :cond_3

    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "Register %s is larger than the maximum register v%d for this method"

    if-eqz v1, :cond_2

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

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-boolean v7, v7, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    xor-int/2addr v7, v4

    sub-int/2addr v6, v7

    if-gez v6, :cond_5

    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Register %s is not a parameter register."

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    :cond_4
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p1, v2, v0, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_5
    sget-object v4, Lorg/jf/smali/SmaliMethodParameter;->COMPARATOR:Ljava/util/Comparator;

    new-instance v7, Lorg/jf/smali/smaliTreeWalker$1;

    invoke-direct {v7, p0, v6}, Lorg/jf/smali/smaliTreeWalker$1;-><init>(Lorg/jf/smali/smaliTreeWalker;I)V

    invoke-static {p1, v4, v7, v6}, Lorg/jf/util/LinearSearch;->linearSearch(Ljava/util/List;Ljava/util/Comparator;Ljava/lang/Object;I)I

    move-result v4

    if-gez v4, :cond_7

    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Register %s is the second half of a wide parameter."

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    :cond_6
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p1, v2, v0, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_7
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jf/smali/SmaliMethodParameter;

    iput-object v2, p1, Lorg/jf/smali/SmaliMethodParameter;->name:Ljava/lang/String;

    if-eqz v5, :cond_8

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_8

    iput-object v5, p1, Lorg/jf/smali/SmaliMethodParameter;->annotations:Ljava/util/Set;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception p1

    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETERS_in_parameters1617:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x86

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    :goto_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0x85

    if-ne v0, v2, :cond_0

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameter_in_parameters1620:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->parameter(Ljava/util/List;)V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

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

    throw p0

    :catch_0
    move-exception p1

    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PROLOGUE_in_prologue1807:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x88

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->start:Ljava/lang/Object;

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x10

    if-ne v1, v3, :cond_0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor3635:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_reference_type_descriptor3643:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_descriptor()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    return-object v0

    :cond_1
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2a

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$register_list_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->start:Ljava/lang/Object;

    const/4 v1, 0x5

    new-array v3, v1, [B

    iput-object v3, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    const/4 v3, 0x0

    iput-byte v3, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    :try_start_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_LIST_in_register_list1939:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0x8a

    invoke-virtual {p0, v4, v6, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v7, 0x0

    invoke-virtual {p0, v5, v6, v7}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    :goto_0
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v8, 0xcc

    if-ne v5, v8, :cond_2

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_list1948:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v6, v8, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    iget-byte v6, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    if-eq v6, v1, :cond_1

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

    :cond_1
    new-instance v1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A list of registers can only have a maximum of 5 registers. Use the <op>/range alternate opcode instead."

    new-array v3, v3, [Ljava/lang/Object;

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    :cond_2
    const/4 v1, 0x3

    invoke-virtual {p0, v6, v1, v7}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$register_range_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->start:Ljava/lang/Object;

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_RANGE_in_register_range1973:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x8b

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0xcc

    if-ne v3, v4, :cond_1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1978:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v6, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v6

    if-ne v6, v4, :cond_0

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

    iput v6, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    const/4 v1, -0x1

    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    return-object v0

    :cond_3
    if-eqz v3, :cond_4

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

    iget v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    goto :goto_3

    :cond_5
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    :cond_6
    invoke-direct {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :goto_3
    iget v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    iget v4, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    sub-int/2addr v3, v4

    add-int/2addr v3, v2

    if-ge v3, v2, :cond_7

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->start:Ljava/lang/Object;

    const/4 v1, 0x0

    :try_start_0
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x89

    if-ne v3, v4, :cond_0

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTERS_in_registers_directive1462:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iput-boolean v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    goto :goto_0

    :cond_0
    const/16 v4, 0x7d

    if-ne v3, v4, :cond_1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCALS_in_registers_directive1474:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iput-boolean v2, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_registers_directive1492:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const v2, 0xffff

    and-int/2addr v1, v2

    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v0

    :cond_1
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    const-string v3, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v5, 0x16

    invoke-direct {v2, v3, v5, v1, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_RESTART_LOCAL_in_restart_local1788:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x8c

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_restart_local1790:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xcc

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public setApiLevel(I)V
    .locals 1

    invoke-static {p1}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iput p1, p0, Lorg/jf/smali/smaliTreeWalker;->apiLevel:I

    return-void
.end method

.method public setDexBuilder(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V
    .locals 0

    iput-object p1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    return-void
.end method

.method public setVerboseErrors(Z)V
    .locals 0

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

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_short_integral_literal3713:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2c

    invoke-direct {v1, v2, v4, v0, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1

    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_short_integral_literal3689:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-static {v3, v4}, Lorg/jf/smali/LiteralTools;->checkShort(J)V

    long-to-int p0, v3

    int-to-short p0, p0

    return p0

    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_short_integral_literal3701:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    int-to-long v2, v1

    invoke-static {v2, v3}, Lorg/jf/smali/LiteralTools;->checkShort(J)V

    goto :goto_0

    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_short_integral_literal3721:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_short_integral_literal3729:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SHORT_LITERAL_in_short_literal3818:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xcf

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CLASS_DEF_in_smali_file52:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x6d

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_header_in_smali_file54:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->header()Lorg/jf/smali/smaliTreeWalker$header_return;

    move-result-object v0

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_methods_in_smali_file56:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->methods()Ljava/util/List;

    move-result-object v11

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fields_in_smali_file58:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fields()Ljava/util/List;

    move-result-object v10

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_smali_file60:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v9

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    throw p0

    :catch_0
    move-exception v0

    iget-boolean v2, p0, Lorg/jf/smali/smaliTreeWalker;->verboseErrors:Z

    if-eqz v2, :cond_5

    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source1840:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x8d

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0xd3

    if-ne v0, v2, :cond_0

    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source1842:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v1

    iput v4, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v3, v0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x3

    const/16 v4, 0x8d

    if-ne v1, v4, :cond_0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source_spec213:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x2

    invoke-virtual {p0, v1, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source_spec215:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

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

    :cond_1
    :try_start_2
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v5, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1
    :try_end_2
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    throw p0

    :catch_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    :goto_0
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SPARSE_SWITCH_ELEMENTS_in_sparse_switch_elements994:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x8e

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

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

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v0

    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_sparse_switch_elements1004:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_sparse_switch_elements1006:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v2

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    new-instance v5, Lorg/jf/dexlib2/builder/SwitchLabelElement;

    invoke-direct {v5, v1, v3}, Lorg/jf/dexlib2/builder/SwitchLabelElement;-><init>(ILorg/jf/dexlib2/builder/Label;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_STRING_LITERAL_in_string_literal3893:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    new-instance v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$subannotation_return;-><init>()V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->start:Ljava/lang/Object;

    :try_start_0
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUBANNOTATION_in_subannotation4050:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xb7

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_subannotation4060:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0x10

    invoke-virtual {p0, v3, v6, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    :goto_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v4

    const/16 v6, 0x65

    if-ne v4, v6, :cond_0

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_element_in_subannotation4071:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotation_element()Lorg/jf/dexlib2/iface/AnnotationElement;

    move-result-object v4

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v2

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v2, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    :cond_1
    iput-object v5, v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->annotationType:Ljava/lang/String;

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->elements:Ljava/util/List;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUPER_in_super_spec130:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xb8

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_super_spec132:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x10

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xd7

    if-ne v1, v3, :cond_0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VOID_TYPE_in_type_descriptor3663:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    const-string p0, "V"

    return-object p0

    :cond_0
    const/16 v3, 0x8

    if-eq v1, v3, :cond_1

    const/16 v3, 0x10

    if-eq v1, v3, :cond_1

    const/16 v3, 0xca

    if-eq v1, v3, :cond_1

    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2b

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1

    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_type_descriptor3671:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_2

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

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_d

    if-eq v1, v8, :cond_d

    if-eq v1, v5, :cond_d

    if-eq v1, v3, :cond_a

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    :try_start_2
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v2

    :try_start_3
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v2

    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v1, v10, v9, v7, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v1

    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-ne v1, v12, :cond_2

    move v1, v2

    goto/16 :goto_4

    :cond_2
    iget-object v13, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v1, v4, :cond_4

    invoke-interface {v13, v12}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_d

    if-eq v1, v8, :cond_d

    if-eq v1, v5, :cond_d

    if-eq v1, v3, :cond_a

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_3
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    :goto_0
    if-ge v7, v11, :cond_3

    :try_start_4
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v2

    :try_start_5
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v2

    :cond_4
    invoke-interface {v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_5
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    :try_start_6
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    new-instance v3, Lorg/antlr/runtime/NoViableAltException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v3, v10, v9, v2, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    :try_start_7
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v2

    :cond_5
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v13, 0x4

    if-ne v1, v5, :cond_9

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v12}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    iget-object v14, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v1, v4, :cond_7

    invoke-interface {v14, v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_d

    if-eq v1, v8, :cond_d

    if-eq v1, v5, :cond_d

    if-eq v1, v3, :cond_a

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_7
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    :goto_1
    if-ge v7, v12, :cond_6

    :try_start_8
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_6
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v2

    :try_start_9
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v2

    :cond_7
    invoke-interface {v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_9
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :goto_2
    if-ge v7, v11, :cond_8

    :try_start_a
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_8
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x5

    invoke-direct {v2, v10, v9, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    move-exception v2

    :try_start_b
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v2

    :cond_9
    iget-object v14, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v1, v8, :cond_14

    invoke-interface {v14, v12}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    iget-object v14, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-ne v1, v4, :cond_12

    invoke-interface {v14, v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_d

    if-eq v1, v8, :cond_d

    if-eq v1, v5, :cond_d

    if-ne v1, v3, :cond_b

    :cond_a
    move v1, v12

    goto :goto_4

    :cond_b
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_b
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    :goto_3
    if-ge v7, v12, :cond_c

    :try_start_c
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_c
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception v2

    :try_start_d
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v2

    :cond_d
    move v1, v11

    :goto_4
    if-eq v1, v2, :cond_10

    if-eq v1, v11, :cond_e

    if-ne v1, v12, :cond_15

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_verification_error_reference2025:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v1

    :cond_e
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_verification_error_reference2015:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v1

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_f

    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object p0, v1, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    return-object p0

    :cond_f
    return-object v0

    :cond_10
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference2005:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v8, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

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

    :cond_12
    invoke-interface {v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_d
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    :goto_6
    if-ge v7, v11, :cond_13

    :try_start_e
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_13
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x6

    invoke-direct {v2, v10, v9, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :catchall_6
    move-exception v2

    :try_start_f
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v2

    :cond_14
    invoke-interface {v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_f
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    :try_start_10
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v11, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    throw v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    :catchall_7
    move-exception v2

    :try_start_11
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    throw v2
    :try_end_11
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_11 .. :try_end_11} :catch_0
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    :catchall_8
    move-exception p0

    throw p0

    :catch_0
    move-exception v1

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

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

    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VERIFICATION_ERROR_TYPE_in_verification_error_type2042:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xd6

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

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

    throw p0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 p0, 0x0

    return p0
.end method
