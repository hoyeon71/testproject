#!/bin/sh

#   plugin/ezra_ag_plugin.jar

LANG=C

if [ "$#" -ne 1 ]; then

        echo "[Usage] 1:owner_pw_e"

        exit 1;

fi

 

owner_pw_e="$1"

 

AG_HOME=$( cd $(dirname 'ls -l $0 | awk '{ print $NF }'') && pwd )

cd $AG_HOME/plugin

 

#JAVA_HOME='cat $AG_HOME/java_home'

#export JAVA_HOME

#PATH=$JAVA_HOME/bin:$PATH

#export PATH

 

#echo "AG_HOME : $JAVA_HOME"

#echo "JAVA_HOME : $JAVA_HOME"

 

owner_pw_t='java -DAG_HOME="$AG_HOME" -cp "./*" plugin.PasswdDec "${owner_pw_e}"'

java_rc="$?"

if  [ "${java_rc}" = "0" ];  then

  owner_pw_d='echo "${owner_pw_t}" | awk '{print $NF}''

  echo  "${owner_pw_d}"

else

  echo ">> java Error RC = ${java_rc}"

  exit "${java_rc}"

fi