# 🌍 Esercitazione SQL – Subquery con Filtro su Paese (NOT IN)

## 🧩 Descrizione

In questa esercitazione utilizziamo una **subquery nel `WHERE`** per filtrare dati in base a una condizione in un’altra tabella.  
L’obiettivo è mostrare **i dettagli degli ordini effettuati da clienti che **non** si trovano in Germania**.

---

## 🧱 Struttura della query

```sql
/* Mostra i dettagli degli ordini di clienti non tedeschi */
SELECT
    *
FROM
    orders
WHERE
    customerid NOT IN (
        SELECT
            customerid
        FROM
            customers
        WHERE
            country = 'Germany'
    );
```

🧠 Cosa fa la query

- Tutti i campi della tabella orders

-Filtro applicato: Vengono esclusi gli ordini dei clienti il cui customerid appartiene alla lista dei clienti tedeschi

🇩🇪 In altre parole, il risultato mostra solo gli ordini di clienti non residenti in Germania.

📘 Concetti chiave

Subquery nel WHERE:
La sottoquery restituisce l’elenco dei customerid dei clienti in Germania.

Operatore NOT IN:
Esclude dalla query principale tutti i record che corrispondono a uno degli ID restituiti dalla subquery.

Filtro basato su un’altra tabella:
È un caso tipico di subquery correlata per esclusione logica, utile quando le condizioni di filtro dipendono da dati in un’altra entità.
