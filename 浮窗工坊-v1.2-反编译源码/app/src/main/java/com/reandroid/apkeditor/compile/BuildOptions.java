package com.reandroid.apkeditor.compile;

import androidx.compose.p000ui.text.android.LayoutCompat;
import com.reandroid.apkeditor.Options;
import com.reandroid.apkeditor.OptionsWithFramework;
import com.reandroid.app.AndroidManifest;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.jcommand.annotations.ChoiceArg;
import com.reandroid.jcommand.annotations.CommandOptions;
import com.reandroid.jcommand.annotations.OptionArg;
import com.reandroid.jcommand.exceptions.CommandException;
import java.io.File;

@CommandOptions(alternates = {"build"}, description = "build_description", examples = {"build_example_1", "build_example_2", "build_example_3", "build_example_4"}, name = "b")
/* loaded from: classes2.dex */
public class BuildOptions extends OptionsWithFramework {

    @ChoiceArg(description = "dex_lib", name = "-dex-lib", values = {Options.DEX_LIB_INTERNAL, Options.DEX_LIB_JF})
    public String dexLib = Options.DEX_LIB_INTERNAL;

    @OptionArg(description = "encode_dex_profile", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-dex-profile")
    public boolean dexProfile;

    @ChoiceArg(description = "extract_native_libs", name = "-extractNativeLibs", values = {"manifest", "none", "false", "true"})
    public String extractNativeLibs;

    @OptionArg(description = "build_no_cache", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-no-cache")
    public boolean noCache;

    @OptionArg(description = "res_dir_name", name = "-res-dir")
    public String resDirName;

    @OptionArg(description = "signatures_path", name = "-sig")
    public File signaturesDirectory;

    @ChoiceArg(description = "build_types", name = "-t", values = {Options.TYPE_XML, Options.TYPE_JSON, Options.TYPE_RAW, Options.TYPE_SIG})
    public String type;

    @OptionArg(description = "validate_resources_dir", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-vrd")
    public boolean validateResDir;

    @Override // com.reandroid.apkeditor.Options
    public Builder newCommandExecutor() {
        return new Builder(this);
    }

    @Override // com.reandroid.apkeditor.Options
    public void validateInput(boolean z, boolean z2) {
        boolean equals = Options.TYPE_SIG.equals(this.type);
        super.validateInput(equals, !equals);
        evaluateInputDirectoryType();
        validateSignaturesDirectory();
    }

    private void evaluateInputDirectoryType() {
        String str;
        if (this.type != null) {
            return;
        }
        File file = this.inputFile;
        if (isRawInputDirectory(file)) {
            str = Options.TYPE_RAW;
        } else if (isJsonInputDirectory(file)) {
            this.inputFile = getJsonInDir(this.inputFile);
            str = Options.TYPE_JSON;
        } else if (isXmlInputDirectory(file)) {
            str = Options.TYPE_XML;
        } else if (this.signaturesDirectory != null) {
            str = Options.TYPE_SIG;
        } else {
            throw new CommandException("unknown_build_directory", file);
        }
        this.type = str;
    }

    @Override // com.reandroid.apkeditor.Options
    public void validateOutput(boolean z) {
        super.validateOutput(true);
    }

    private void validateSignaturesDirectory() {
        boolean equals = Options.TYPE_SIG.equals(this.type);
        File file = this.signaturesDirectory;
        if (!equals) {
            if (file != null) {
                throw new CommandException("invalid_sig_parameter_combination", new Object[0]);
            }
        } else {
            if (file == null) {
                throw new CommandException("missing_sig_directory", new Object[0]);
            }
            validateInputFile(file, false, true);
        }
    }

    @Override // com.reandroid.apkeditor.Options
    public File generateOutputFromInput(File file) {
        return generateOutputFromInput(file, "_out.apk");
    }

    public String getExtractNativeLibs() {
        String str = this.extractNativeLibs;
        return str == null ? "manifest" : str;
    }

    private static boolean isRawInputDirectory(File file) {
        File file2 = new File(file, AndroidManifest.FILE_NAME_BIN);
        if (!file2.isFile()) {
            file2 = new File(file, TableBlock.FILE_NAME);
        }
        return file2.isFile();
    }

    private static boolean isXmlInputDirectory(File file) {
        return new File(file, AndroidManifest.FILE_NAME).isFile();
    }

    private static boolean isJsonInputDirectory(File file) {
        if (isModuleDir(file)) {
            return true;
        }
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return false;
        }
        for (File file2 : listFiles) {
            if (isModuleDir(file2)) {
                return true;
            }
        }
        return false;
    }

    private static boolean isModuleDir(File file) {
        if (file.isDirectory()) {
            return new File(file, AndroidManifest.FILE_NAME_JSON).isFile();
        }
        return false;
    }

    private static File getJsonInDir(File file) {
        if (isModuleDir(file)) {
            return file;
        }
        File[] listFiles = file.listFiles();
        if (listFiles == null || listFiles.length == 0) {
            throw new CommandException("Empty directory: %s", file);
        }
        for (File file2 : listFiles) {
            if (isModuleDir(file2)) {
                return file2;
            }
        }
        throw new CommandException("Invalid directory: '%s', missing file \"uncompressed-files.json\"", file);
    }
}
