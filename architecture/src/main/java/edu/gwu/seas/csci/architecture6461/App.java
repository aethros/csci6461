package edu.gwu.seas.csci.architecture6461;

import java.io.IOException;

import edu.gwu.seas.csci.architecture6461.views.AssemblerView;
import javafx.application.Application;
import javafx.scene.Scene;
import javafx.stage.Stage;

/**
 * JavaFX App
 */
public final class App extends Application {

    /**
     *<p><b>FORMAT:</b></p>
     *<p>{@code [%1$tc]}<b>:</b></p>
     *<ul>
     *<li>    {@code [} and {@code ]} are literal characters that will appear in the output.</li>
     *<li>    {@code %1$} refers to the first argument passed to the formatter, which is the log record's date or {@code ZonedDateTime}.</li>
     *<li>    {@code t} is the prefix for all date/time format conversions. It indicates that the conversion character that follows is for formatting a date or time value.</li>
     *<li>    {@code c} is a date/time conversion character that formats the date and time in a complete format, such as {@code "Tue Mar 22 13:11:31 PDT 2011"}.</li>
     *</ul>
     *<p> <b># NOTE: </b>Second argument (the function being logged) is excluded.</li>
     *<p>{@code %3$-20s}<b>:</b></p>
     *<ul>
     *<li>    {@code %3$} indicates that this specifier refers to the third argument passed to the formatter, which is the log record's logger name.</li>
     *<li>    {@code -} is a flag that left-justifies the output within the specified width.</li>
     *<li>    {@code 20} is the width, meaning the output will be padded with spaces to a minimum length of 20 characters.</li>
     *<li>    {@code s} is the conversion for a String.</li>
     *</ul>
     *<p>{@code %4$s:}<b>:</b></p>
     *<ul>
     *<li>    {@code %4$s} refers to the fourth argument, which is the log record's level, as a string.</li>
     *<li>    {@code :} is a literal colon character.</li>
     *</ul>
     *<p>{@code %5$s}<b>:</b> refers to the fifth argument, which is the log record's message, as a string.</p>
     *<p>{@code %6$s}<b>:</b> refers to the sixth argument (if one exists), which is the thrown Throwable, as a string.</p>
     *<p>{@code %n} is a platform-specific line separator. It is a portable way to insert a newline, as it produces {@code \n} on Unix and {@code \r\n} on Windows.</p>
     */
    private static final String FORMAT = "[%1$tc] %3$-20s  %4$s: %5$s %6$s%n";
    private static final String CLASS = "java.util.logging.SimpleFormatter.format";

    @Override
    public void start(Stage stage) throws IOException {
        System.setProperty(CLASS, FORMAT);
        stage.setTitle("Architecture 6461 Assembler/Simulator");
        Scene appScene = new Scene(new AssemblerView(), 1280, 960);
        stage.setScene(appScene);
        stage.show();
    }

    public static void entry() {
        System.setProperty(CLASS, FORMAT);
        launch();
    }
}