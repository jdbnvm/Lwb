package org.p017jf.baksmali;

import androidx.savedstate.serialization.ClassDiscriminatorModeKt;
import com.beust.jcommander.JCommander;
import com.beust.jcommander.Parameters;
import com.reandroid.arsc.container.SpecTypePair;
import java.util.List;
import org.p017jf.util.jcommander.ExtendedParameters;

@ExtendedParameters(commandAliases = {ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY, "t"}, commandName = SpecTypePair.NAME_types)
@Parameters(commandDescription = "Lists the type ids in a dex file's type table.")
/* loaded from: classes3.dex */
public class ListTypesCommand extends ListReferencesCommand {
    public ListTypesCommand(List<JCommander> list) {
        super(list, 1);
    }
}
