#!/bin/sh /etc/rc.common

. /usr/lib/amx/scripts/amx_procd_init_functions.sh

START=START_ORDER
STOP=STOP_ORDER
USE_PROCD=1

name="tr181-captiveportal"
PROG="/usr/bin/tr181-captiveportal"
datamodel_root="CaptivePortal"
PROG_OPTIONS=""

#Guideline- this function has the instructions to execute
#before starting this service
#End

preservice_hook() {
    logger -s "pre-service hook ${name}"
    if [[ -e "/etc/amx/tr181-captiveportal/webpage/lighttpd.conf" ]]; then
        lighttpd -f "/etc/amx/tr181-captiveportal/webpage/lighttpd.conf"
    fi
}

#Guideline- uncomment this function and place the instructions
#for functionality to execute after stopping this service
#End

#postservice_hook() {
#    logger -s "post-service hook ${name}"
#}

start_service() {
    preservice_hook
    register_service ${name} ${PROG} ${PROG_OPTIONS}
}

stop_service() {
    deregister_service ${name}
    #postservice_hook
}
