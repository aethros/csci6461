$M2_REPO   = "$HOME\.m2\repository";
$MODPATH   = "$PWD\architecture\target\classes;$M2_REPO\org\openjfx\javafx-controls\22.0.2\javafx-controls-22.0.2-win.jar;$M2_REPO\org\openjfx\javafx-graphics\22.0.2\javafx-graphics-22.0.2-win.jar;$M2_REPO\org\openjfx\javafx-base\22.0.2\javafx-base-22.0.2-win.jar;$M2_REPO\org\openjfx\javafx-fxml\22.0.2\javafx-fxml-22.0.2-win.jar;$M2_REPO\org\projectlombok\lombok\1.18.32\lombok-1.18.32.jar";
$CLASSPATH = "$M2_REPO\org\openjfx\javafx-controls\22.0.2\javafx-controls-22.0.2.jar;$M2_REPO\org\openjfx\javafx-graphics\22.0.2\javafx-graphics-22.0.2.jar;$M2_REPO\org\openjfx\javafx-base\22.0.2\javafx-base-22.0.2.jar;$M2_REPO\org\openjfx\javafx-fxml\22.0.2\javafx-fxml-22.0.2.jar";
$JARFILE   = ".\architecture\target\architecture-1.0.0.jar";
$VMARGS    = "-agentlib:jdwp=transport=dt_socket,server=y,address=5005";
$NAMESPACE = "edu.gwu.seas.csci.architecture6461";
$MODULE    = "$NAMESPACE/$NAMESPACE.MainClass";

if (!$(Test-Path $JARFILE)) {
  mvn -f "architecture\pom.xml" clean compile package;
}

if ($args[0] -ne "--debug") {
  $VMARGS="";
}

java $VMARGS --module-path $MODPATH --add-modules $NAMESPACE -classpath $CLASSPATH --module $MODULE -jar $JARFILE;