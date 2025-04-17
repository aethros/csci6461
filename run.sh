#!/usr/bin/env bash
M2_REPO="$HOME/.m2/repository";
MODPATH_DARWIN="$PWD/architecture/target/classes:$M2_REPO/org/openjfx/javafx-base/22.0.2/javafx-base-22.0.2-mac.jar:$M2_REPO/org/openjfx/javafx-fxml/22.0.2/javafx-fxml-22.0.2-mac.jar:$M2_REPO/org/openjfx/javafx-controls/22.0.2/javafx-controls-22.0.2-mac.jar:$M2_REPO/org/openjfx/javafx-graphics/22.0.2/javafx-graphics-22.0.2-mac.jar:$M2_REPO/org/projectlombok/lombok/1.18.32/lombok-1.18.32.jar";
MODPATH_ARM_DARWIN="$PWD/architecture/target/classes:$M2_REPO/org/openjfx/javafx-base/22.0.2/javafx-base-22.0.2-mac-aarch64.jar:$M2_REPO/org/openjfx/javafx-fxml/22.0.2/javafx-fxml-22.0.2-mac-aarch64.jar:$M2_REPO/org/openjfx/javafx-controls/22.0.2/javafx-controls-22.0.2-mac-aarch64.jar:$M2_REPO/org/openjfx/javafx-graphics/22.0.2/javafx-graphics-22.0.2-mac-aarch64.jar:$M2_REPO/org/projectlombok/lombok/1.18.32/lombok-1.18.32.jar";
MODPATH="$PWD/architecture/target/classes:$M2_REPO/org/openjfx/javafx-base/22.0.2/javafx-base-22.0.2-linux.jar:$M2_REPO/org/openjfx/javafx-fxml/22.0.2/javafx-fxml-22.0.2-linux.jar:$M2_REPO/org/openjfx/javafx-controls/22.0.2/javafx-controls-22.0.2-linux.jar:$M2_REPO/org/openjfx/javafx-graphics/22.0.2/javafx-graphics-22.0.2-linux.jar:$M2_REPO/org/projectlombok/lombok/1.18.32/lombok-1.18.32.jar";
MODPATH_ARM="$PWD/architecture/target/classes:$M2_REPO/org/openjfx/javafx-base/22.0.2/javafx-base-22.0.2-linux-aarch64.jar:$M2_REPO/org/openjfx/javafx-fxml/22.0.2/javafx-fxml-22.0.2-linux-aarch64.jar:$M2_REPO/org/openjfx/javafx-controls/22.0.2/javafx-controls-22.0.2-linux-aarch64.jar:$M2_REPO/org/openjfx/javafx-graphics/22.0.2/javafx-graphics-22.0.2-linux-aarch64.jar:$M2_REPO/org/projectlombok/lombok/1.18.32/lombok-1.18.32.jar";
CLASSPATH="$M2_REPO/org/openjfx/javafx-base/22.0.2/javafx-base-22.0.2.jar:$M2_REPO/org/openjfx/javafx-fxml/22.0.2/javafx-fxml-22.0.2.jar:$M2_REPO/org/openjfx/javafx-controls/22.0.2/javafx-controls-22.0.2.jar:$M2_REPO/org/openjfx/javafx-graphics/22.0.2/javafx-graphics-22.0.2.jar";
JARFILE="architecture/target/architecture-1.0.0.jar";
VMARGS="-agentlib:jdwp=transport=dt_socket,server=y,address=5005";

if ! test -f $JARFILE; then
    mvn -f architecture/pom.xml clean compile package
fi

if [[ $1 != "--debug" ]]; then
    VMARGS="";
fi

if [[ $(uname) == "Darwin" ]]; then
    if [[ $(uname -m) == "arm64" ]] then
        java $VMARGS --module-path $MODPATH_ARM_DARWIN --add-modules edu.gwu.seas.csci.architecture6461 -classpath $CLASSPATH --module edu.gwu.seas.csci.architecture6461/edu.gwu.seas.csci.architecture6461.MainClass -jar $JARFILE;
    else
        java $VMARGS --module-path $MODPATH_DARWIN --add-modules edu.gwu.seas.csci.architecture6461 -classpath $CLASSPATH --module edu.gwu.seas.csci.architecture6461/edu.gwu.seas.csci.architecture6461.MainClass -jar $JARFILE;
    fi
else
    if [[ $(uname -m) == "aarch64" ]] then
        java $VMARGS --module-path $MODPATH_ARM --add-modules edu.gwu.seas.csci.architecture6461 -classpath $CLASSPATH --module edu.gwu.seas.csci.architecture6461/edu.gwu.seas.csci.architecture6461.MainClass -jar $JARFILE;
    else
        java $VMARGS --module-path $MODPATH --add-modules edu.gwu.seas.csci.architecture6461 -classpath $CLASSPATH --module edu.gwu.seas.csci.architecture6461/edu.gwu.seas.csci.architecture6461.MainClass -jar $JARFILE;
    fi
fi
