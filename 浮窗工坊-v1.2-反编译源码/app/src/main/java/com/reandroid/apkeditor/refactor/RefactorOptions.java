package com.reandroid.apkeditor.refactor;

import androidx.compose.p000ui.text.android.LayoutCompat;
import com.reandroid.apkeditor.Options;
import com.reandroid.jcommand.annotations.CommandOptions;
import com.reandroid.jcommand.annotations.OptionArg;
import java.io.File;

@CommandOptions(alternates = {"refactor"}, description = "refactor_description", examples = {"refactor_example_1"}, name = "x")
/* loaded from: classes2.dex */
public class RefactorOptions extends Options {

    @OptionArg(description = "clean_meta", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-clean-meta")
    public boolean cleanMeta;

    @OptionArg(description = "refactor_fix_types", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-fix-types")
    public boolean fixTypeNames;

    @OptionArg(description = "refactor_public_xml", name = "-public-xml")
    public File publicXml;

    @Override // com.reandroid.apkeditor.Options
    public Refactor newCommandExecutor() {
        return new Refactor(this);
    }

    @Override // com.reandroid.apkeditor.Options
    public void validateValues() {
        super.validateValues();
        validatePublicXml();
    }

    private void validatePublicXml() {
        File file = this.publicXml;
        if (file != null) {
            validateInputFile(file, true, false);
        }
    }

    @Override // com.reandroid.apkeditor.Options
    public File generateOutputFromInput(File file) {
        return generateOutputFromInput(file, "_refactored.apk");
    }
}
