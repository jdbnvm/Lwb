package com.reandroid.apkeditor.decompile;

import androidx.compose.p000ui.text.android.LayoutCompat;
import com.reandroid.apkeditor.Options;
import com.reandroid.apkeditor.OptionsWithFramework;
import com.reandroid.jcommand.annotations.ChoiceArg;
import com.reandroid.jcommand.annotations.CommandOptions;
import com.reandroid.jcommand.annotations.OptionArg;
import com.reandroid.utils.StringsUtil;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

@CommandOptions(alternates = {"decode"}, description = "decode_description", examples = {"decode_example_1", "decode_example_2", "decode_example_3", "decode_example_4", "decode_example_5"}, name = "d", notes = {"decode_note_1", "decode_note_2"}, usage = "decode_usage")
/* loaded from: classes2.dex */
public class DecompileOptions extends OptionsWithFramework {
    public static final String COMMENT_LEVEL_BASIC = "basic";
    public static final String COMMENT_LEVEL_DETAIL = "detail";
    public static final String COMMENT_LEVEL_DETAIL2 = "detail2";
    public static final String COMMENT_LEVEL_FULL = "full";
    public static final String COMMENT_LEVEL_OFF = "off";

    @OptionArg(description = "raw_dex", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-dex")
    public boolean dex;

    @OptionArg(description = "dump_dex_markers", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-dex-markers")
    public boolean dexMarkers;

    @OptionArg(description = "decode_dex_profile", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-dex-profile")
    public boolean dexProfile;

    @OptionArg(description = "keep_original_res", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-keep-res-path")
    public boolean keepResPath;

    @OptionArg(description = "decode_no_cache", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-no-cache")
    public boolean noCache;

    @OptionArg(description = "no_dex_debug", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-no-dex-debug")
    public boolean noDexDebug;

    @OptionArg(description = "res_dir_name", name = "-res-dir")
    public String resDirName;

    @OptionArg(description = "signatures_path", name = "-sig")
    public File signaturesDirectory;

    @OptionArg(description = "smali_registers", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-smali-registers")
    public boolean smaliRegisters;

    @OptionArg(description = "split_json", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-split-json")
    public boolean splitJson;

    @OptionArg(description = "validate_resources_dir", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-vrd")
    public boolean validateResDir;

    @ChoiceArg(description = "decode_types", name = "-t", values = {Options.TYPE_XML, Options.TYPE_JSON, Options.TYPE_RAW, Options.TYPE_SIG})
    public String type = Options.TYPE_XML;

    @OptionArg(description = "decode_load_dex", name = "-load-dex")
    public int loadDex = 3;

    @ChoiceArg(description = "dex_lib", name = "-dex-lib", values = {Options.DEX_LIB_INTERNAL, Options.DEX_LIB_JF})
    public String dexLib = Options.DEX_LIB_INTERNAL;

    @ChoiceArg(description = "comment_level", name = "-comment-level", values = {"off", COMMENT_LEVEL_BASIC, COMMENT_LEVEL_DETAIL, COMMENT_LEVEL_DETAIL2, COMMENT_LEVEL_FULL})
    public String commentLevel = COMMENT_LEVEL_BASIC;

    @OptionArg(description = "remove_annotation", name = "-remove-annotation")
    public final List<String> removeAnnotations = new ArrayList();

    @Override // com.reandroid.apkeditor.Options
    public Decompiler newCommandExecutor() {
        return new Decompiler(this);
    }

    @Override // com.reandroid.apkeditor.Options
    public void validateInput(boolean z, boolean z2) {
        super.validateInput(true, false);
    }

    @Override // com.reandroid.apkeditor.Options
    public void validateOutput(boolean z) {
        super.validateOutput(false);
    }

    public boolean containsCommentLevel(String str) {
        String str2 = this.commentLevel;
        if (StringsUtil.isEmpty(str)) {
            return "off".equals(str2);
        }
        if ("off".equals(str)) {
            return str2.equals(str);
        }
        if (COMMENT_LEVEL_BASIC.equals(str)) {
            return str2.equals(str) || COMMENT_LEVEL_DETAIL.equals(str2) || COMMENT_LEVEL_DETAIL2.equals(str2) || COMMENT_LEVEL_FULL.equals(str2);
        }
        if (COMMENT_LEVEL_DETAIL.equals(str)) {
            return str2.equals(str) || COMMENT_LEVEL_DETAIL2.equals(str2) || COMMENT_LEVEL_FULL.equals(str2);
        }
        if (COMMENT_LEVEL_DETAIL2.equals(str)) {
            return str2.equals(str) || COMMENT_LEVEL_FULL.equals(str2);
        }
        if (COMMENT_LEVEL_FULL.equals(str)) {
            return str2.equals(str);
        }
        return false;
    }

    @Override // com.reandroid.apkeditor.Options
    public File generateOutputFromInput(File file) {
        return generateOutputFromInput(file, "_decompile_" + this.type);
    }
}
