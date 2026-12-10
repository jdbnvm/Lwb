package org.p017jf.baksmali;

import androidx.compose.p000ui.text.android.LayoutCompat;
import com.beust.jcommander.JCommander;
import com.beust.jcommander.Parameter;
import com.beust.jcommander.Parameters;
import java.util.List;
import org.p017jf.util.ConsoleUtil;
import org.p017jf.util.collection.Iterables;
import org.p017jf.util.jcommander.Command;
import org.p017jf.util.jcommander.ExtendedCommands;
import org.p017jf.util.jcommander.ExtendedParameter;
import org.p017jf.util.jcommander.ExtendedParameters;
import org.p017jf.util.jcommander.HelpFormatter;

@ExtendedParameters(commandAliases = {"h"}, commandName = "help")
@Parameters(commandDescription = "Shows usage information")
/* loaded from: classes3.dex */
public class ListHelpCommand extends Command {

    @ExtendedParameter(argumentNames = {"commands"})
    @Parameter(description = "If specified, show the detailed usage information for the given commands")
    private List<String> commands;

    public ListHelpCommand(List<JCommander> list) {
        super(list);
    }

    @Override // org.p017jf.util.jcommander.Command
    public void run() {
        List<String> list = this.commands;
        if (list == null || list.isEmpty()) {
            System.out.println(new HelpFormatter().width(ConsoleUtil.getConsoleWidth()).format(this.commandAncestors));
            return;
        }
        JCommander jCommander = (JCommander) Iterables.getLast(this.commandAncestors);
        boolean z = false;
        for (String str : this.commands) {
            JCommander subcommand = ExtendedCommands.getSubcommand(jCommander, str);
            if (subcommand == null) {
                System.err.println("No such command: " + str);
            } else {
                System.out.println(new HelpFormatter().width(ConsoleUtil.getConsoleWidth()).format(((Command) subcommand.getObjects().get(0)).getCommandHierarchy()));
                z = true;
            }
        }
        if (z) {
            return;
        }
        System.out.println(new HelpFormatter().width(ConsoleUtil.getConsoleWidth()).format(this.commandAncestors));
    }

    @ExtendedParameters(commandName = "hlep")
    @Parameters(hidden = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING)
    public static class ListHlepCommand extends ListHelpCommand {
        public ListHlepCommand(List<JCommander> list) {
            super(list);
        }
    }
}
