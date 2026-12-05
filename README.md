# ChangeArticleCustomerVisibility

## English

This package allows agents to change whether a ticket article is visible to customers. The article action label states the available operation—**Make visible to customer** or **Hide from customer**—so visibility is not communicated by color alone.

### Article action position

Older 6.0.x packages that used the legacy output filter inserted **Change customer visibility** as the first article action. Current releases use Znuny's `ArticleAction` registration and explicitly assign priority `401`, so the action appears according to Znuny's priority ordering and is no longer necessarily first.

To restore the previous position:

1. Open **Admin → System Configuration**.
2. Edit all of these settings:
   - `Ticket::Frontend::Article::Actions###Internal`
   - `Ticket::Frontend::Article::Actions###Phone`
   - `Ticket::Frontend::Article::Actions###Email`
3. In `ChangeArticleCustomerVisibility`, change `Prio` from `401` to `1`.
4. Deploy the configuration changes.

Lower priority values are displayed first. Package upgrades and reinstalls preserve an existing action configuration.

## Deutsch

Dieses Paket ermöglicht Agenten, die Kundensichtbarkeit eines Ticketartikels zu ändern. Die Bezeichnung der Artikelaktion nennt die jeweils verfügbare Aktion – **Für Kunden sichtbar machen** oder **Vor Kunden verbergen** –, sodass die Sichtbarkeit nicht nur durch eine Farbe vermittelt wird.

### Position der Artikelaktion

Ältere 6.0.x-Pakete mit dem bisherigen Output-Filter fügten **Kundensichtbarkeit ändern** als erste Artikelaktion ein. Aktuelle Versionen verwenden die `ArticleAction`-Registrierung von Znuny und weisen ausdrücklich die Priorität `401` zu. Deshalb wird die Aktion entsprechend der Znuny-Prioritätssortierung angezeigt und steht nicht mehr zwingend an erster Stelle.

So wird die bisherige Position wiederhergestellt:

1. **Administration → Systemkonfiguration** öffnen.
2. Alle folgenden Einstellungen bearbeiten:
   - `Ticket::Frontend::Article::Actions###Internal`
   - `Ticket::Frontend::Article::Actions###Phone`
   - `Ticket::Frontend::Article::Actions###Email`
3. Unter `ChangeArticleCustomerVisibility` den Wert `Prio` von `401` auf `1` ändern.
4. Die Konfigurationsänderungen in Betrieb nehmen.

Niedrigere Prioritätswerte werden zuerst angezeigt. Paketaktualisierungen und Neuinstallationen behalten eine bereits vorhandene Aktionskonfiguration bei.

## Italiano

Questo pacchetto permette agli agenti di modificare la visibilità al cliente di un articolo del ticket. Il testo dell'azione indica l'operazione disponibile — **Rendi visibile al cliente** oppure **Nascondi al cliente** — in modo che la visibilità non sia comunicata soltanto tramite il colore.

### Posizione dell'azione sull'articolo

I precedenti pacchetti 6.0.x basati sul vecchio output filter inserivano **Cambia visibilità per il cliente** come prima azione dell'articolo. Le versioni attuali utilizzano la registrazione `ArticleAction` di Znuny e assegnano esplicitamente la priorità `401`; l'azione segue quindi l'ordinamento per priorità di Znuny e non appare necessariamente per prima.

Per ripristinare la posizione precedente:

1. Aprire **Amministrazione → Configurazione di sistema**.
2. Modificare tutte queste impostazioni:
   - `Ticket::Frontend::Article::Actions###Internal`
   - `Ticket::Frontend::Article::Actions###Phone`
   - `Ticket::Frontend::Article::Actions###Email`
3. Nella voce `ChangeArticleCustomerVisibility`, cambiare `Prio` da `401` a `1`.
4. Distribuire le modifiche alla configurazione.

I valori di priorità più bassi vengono visualizzati per primi. Gli aggiornamenti e le reinstallazioni del pacchetto conservano una configurazione dell'azione già esistente.
