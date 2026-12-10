package com.reandroid.apkeditor.merge;

import androidx.compose.p000ui.text.android.LayoutCompat;
import com.reandroid.apkeditor.Options;
import com.reandroid.jcommand.annotations.ChoiceArg;
import com.reandroid.jcommand.annotations.CommandOptions;
import com.reandroid.jcommand.annotations.OptionArg;
import java.io.File;

@CommandOptions(alternates = {"merge"}, description = "merge_description", examples = {"merge_example_1"}, name = "m")
/* loaded from: classes2.dex */
public class MergerOptions extends Options {

    @OptionArg(description = "clean_meta", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-clean-meta")
    public boolean cleanMeta;

    @ChoiceArg(description = "extract_native_libs", name = "-extractNativeLibs", values = {"manifest", "none", "false", "true"})
    public String extractNativeLibs;

    @OptionArg(description = "res_dir_name", name = "-res-dir")
    public String resDirName;

    @OptionArg(description = "validate_modules", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-validate-modules")
    public boolean validateModules;

    @OptionArg(description = "validate_resources_dir", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-vrd")
    public boolean validateResDir;

    @Override // com.reandroid.apkeditor.Options
    public Merger newCommandExecutor() {
        return new Merger(this);
    }

    @Override // com.reandroid.apkeditor.Options
    public void validateInput(boolean z, boolean z2) {
        super.validateInput(true, true);
    }

    @Override // com.reandroid.apkeditor.Options
    public File generateOutputFromInput(File file) {
        return generateOutputFromInput(file, "_merged.apk");
    }

    public String getExtractNativeLibs() {
        String str = this.extractNativeLibs;
        return str == null ? "manifest" : str;
    }
}
