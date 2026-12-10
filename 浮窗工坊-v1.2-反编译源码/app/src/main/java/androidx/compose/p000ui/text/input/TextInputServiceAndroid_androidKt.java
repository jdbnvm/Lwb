package androidx.compose.p000ui.text.input;

import android.view.Choreographer;
import android.view.inputmethod.EditorInfo;
import androidx.compose.p000ui.text.TextRange;
import androidx.core.view.inputmethod.EditorInfoCompat;
import androidx.emoji2.text.EmojiCompat;
import com.reandroid.arsc.chunk.SpecBlock;
import java.util.concurrent.Executor;
import kotlin.Metadata;

/* compiled from: TextInputServiceAndroid.android.kt */
@Metadata(m216d1 = {"\u00008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0002\u001a\f\u0010\u0007\u001a\u00020\b*\u00020\tH\u0000\u001a\u001c\u0010\n\u001a\u00020\u000b*\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0000\u001a\f\u0010\u0011\u001a\u00020\u000b*\u00020\fH\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0012"}, m217d2 = {"DEBUG_CLASS", "", "hasFlag", "", "bits", "", SpecBlock.NAME_flag, "asExecutor", "Ljava/util/concurrent/Executor;", "Landroid/view/Choreographer;", "update", "", "Landroid/view/inputmethod/EditorInfo;", "imeOptions", "Landroidx/compose/ui/text/input/ImeOptions;", "textFieldValue", "Landroidx/compose/ui/text/input/TextFieldValue;", "updateWithEmojiCompat", "ui_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class TextInputServiceAndroid_androidKt {
    private static final String DEBUG_CLASS = "TextInputServiceAndroid";

    private static final boolean hasFlag(int i, int i2) {
        return (i & i2) == i2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateWithEmojiCompat(EditorInfo editorInfo) {
        if (EmojiCompat.isConfigured()) {
            EmojiCompat.get().updateEditorInfo(editorInfo);
        }
    }

    public static final void update(EditorInfo editorInfo, ImeOptions imeOptions, TextFieldValue textFieldValue) {
        String privateImeOptions;
        int imeAction = imeOptions.getImeAction();
        int i = 6;
        if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7022getDefaulteUduSuo())) {
            if (!imeOptions.getSingleLine()) {
                i = 0;
            }
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7026getNoneeUduSuo())) {
            i = 1;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7024getGoeUduSuo())) {
            i = 2;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7025getNexteUduSuo())) {
            i = 5;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7027getPreviouseUduSuo())) {
            i = 7;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7028getSearcheUduSuo())) {
            i = 3;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7029getSendeUduSuo())) {
            i = 4;
        } else if (!ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7023getDoneeUduSuo())) {
            throw new IllegalStateException("invalid ImeAction".toString());
        }
        editorInfo.imeOptions = i;
        PlatformImeOptions platformImeOptions = imeOptions.getPlatformImeOptions();
        if (platformImeOptions != null && (privateImeOptions = platformImeOptions.getPrivateImeOptions()) != null) {
            editorInfo.privateImeOptions = privateImeOptions;
        }
        int keyboardType = imeOptions.getKeyboardType();
        if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7083getTextPjHm6EE())) {
            editorInfo.inputType = 1;
        } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7076getAsciiPjHm6EE())) {
            editorInfo.inputType = 1;
            editorInfo.imeOptions |= Integer.MIN_VALUE;
        } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7079getNumberPjHm6EE())) {
            editorInfo.inputType = 2;
        } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7082getPhonePjHm6EE())) {
            editorInfo.inputType = 3;
        } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7085getUriPjHm6EE())) {
            editorInfo.inputType = 17;
        } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7078getEmailPjHm6EE())) {
            editorInfo.inputType = 33;
        } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7081getPasswordPjHm6EE())) {
            editorInfo.inputType = 129;
        } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7080getNumberPasswordPjHm6EE())) {
            editorInfo.inputType = 18;
        } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7077getDecimalPjHm6EE())) {
            editorInfo.inputType = 8194;
        } else {
            throw new IllegalStateException("Invalid Keyboard Type".toString());
        }
        if (!imeOptions.getSingleLine() && hasFlag(editorInfo.inputType, 1)) {
            editorInfo.inputType |= 131072;
            if (ImeAction.m7009equalsimpl0(imeOptions.getImeAction(), ImeAction.INSTANCE.m7022getDefaulteUduSuo())) {
                editorInfo.imeOptions |= 1073741824;
            }
        }
        if (hasFlag(editorInfo.inputType, 1)) {
            int capitalization = imeOptions.getCapitalization();
            if (KeyboardCapitalization.m7045equalsimpl0(capitalization, KeyboardCapitalization.INSTANCE.m7054getCharactersIUNYP9k())) {
                editorInfo.inputType |= 4096;
            } else if (KeyboardCapitalization.m7045equalsimpl0(capitalization, KeyboardCapitalization.INSTANCE.m7058getWordsIUNYP9k())) {
                editorInfo.inputType |= 8192;
            } else if (KeyboardCapitalization.m7045equalsimpl0(capitalization, KeyboardCapitalization.INSTANCE.m7056getSentencesIUNYP9k())) {
                editorInfo.inputType |= 16384;
            }
            if (imeOptions.getAutoCorrect()) {
                editorInfo.inputType |= 32768;
            }
        }
        editorInfo.initialSelStart = TextRange.m6843getStartimpl(textFieldValue.getSelection());
        editorInfo.initialSelEnd = TextRange.m6838getEndimpl(textFieldValue.getSelection());
        EditorInfoCompat.setInitialSurroundingText(editorInfo, textFieldValue.getText());
        editorInfo.imeOptions |= 33554432;
    }

    public static final Executor asExecutor(final Choreographer choreographer) {
        return new Executor() { // from class: androidx.compose.ui.text.input.TextInputServiceAndroid_androidKt$$ExternalSyntheticLambda1
            @Override // java.util.concurrent.Executor
            public final void execute(Runnable runnable) {
                choreographer.postFrameCallback(new Choreographer.FrameCallback() { // from class: androidx.compose.ui.text.input.TextInputServiceAndroid_androidKt$$ExternalSyntheticLambda0
                    @Override // android.view.Choreographer.FrameCallback
                    public final void doFrame(long j) {
                        runnable.run();
                    }
                });
            }
        };
    }
}
