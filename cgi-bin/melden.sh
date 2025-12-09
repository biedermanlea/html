#!/bin/bash


#QUERY_STRING="melden.sh?name=Tom&rasse=Zwergspitz"
#echo $QUERY_STRING

### Parameter lesen aus dem Formular
TIERNAME=`echo "$QUERY_STRING" | sed -n 's/^.*name=\([^&]*\).*$/\1/p' | sed "s/%20/ /g"`
RASSE=`echo "$QUERY_STRING" | sed -n 's/^.*rasse=\([^&]*\).*$/\1/p' | sed "s/%20/ /g"`
VERMISST_SEIT=`echo "$QUERY_STRING" | sed -n 's/^.*seit=\([^&]*\).*$/\1/p' | sed "s/%20/ /g"`


# Daten in einer Datei speichern
#DATEI_PFAD="/var/www/html/data/vermisstetiere.txt"
DATEI_PFAD="../Data/Bewertungen.txt"
#echo "$DATEI_PFAD"

echo "$TIERNAME $RASSE $VERMISST_SEIT" >> "$DATEI_PFAD"


### Ausgabe, die dem Browser übermittelt wird 
echo "Content-type: text/html"
echo ""
echo "<html><head><title>Vermisstmeldung</title></head>"
echo "<body>"
echo "<p>Der $RASSE <b>$TIERNAME</b>, vermisst seit dem $VERMISST_SEIT, wurde erfolgreich als vermisst gemeldet.</p>"
echo "<p>Zur&uuml;ck zur <a href="../index.html">Haupseite.</a></p>"
echo "</body></html>"

