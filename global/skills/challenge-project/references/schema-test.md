# Testing a schema

Work with the user's real cases. Show the tables or documents as a short list of fields so they can follow, then try to break them.

## 1. Agree on the words

Ask what each main thing is, in one sentence. Watch for one word with two meanings ("account" as both the company and the person) and two words for one thing. Most schema mistakes start here.

## 2. Write the questions the data must answer

List the five to ten things the product has to show or do, in plain words: "all unpaid orders for this customer, newest first". Take them from the first version, not from imagined future features. Write the query for each. One that is very hard to write, or that needs data nobody stores, is a finding.

## 3. Try the awkward cases

Use the ones that fit, as concrete stories with names and dates:

- **Two at once:** two people take the last item in the same second. What stops both from succeeding?
- **Change over time:** a price or an address changes. Do old orders still show the old one?
- **Deletion:** a customer leaves. What must disappear, and what must be kept by law or for the accounts?
- **One becomes many:** a user joins a second team, or an order ships in two parcels.
- **Missing and duplicate:** the email is empty, or the same person signs up twice.
- **Repeats:** the payment service sends the same message twice.
- **Time and money:** time zones, currencies, rounding.
- **Who can see it:** what stops one customer from reading another's rows?

For each, say what the current schema does. If it gives a wrong result, show the smallest change that fixes it.

## 4. Try the likely changes

Ask which two changes they most expect in the next year. Describe the migration each would need. Painful but unlikely is acceptable; painful and expected is not. Don't add tables for changes nobody expects.

## 5. Check the rules live in the database

Unique values, required fields, links between tables and allowed values are safest as database constraints, because code gets bypassed by scripts, bugs and second applications. Name any rule that lives only in the code.

## 6. Run it when there is doubt

SQLite is on most machines and is enough to test structure: create the tables, insert the awkward cases, run the queries, show the output. Say what it can't prove. Locking, performance and database-specific features need the real database.

## Relational or document?

Decide from steps 2 and 3, not from taste. Data with many links, shared by several features, or needing several things to change together points to relational. Self-contained items that are always read whole, with fields that truly differ from item to item, point to documents. "The schema might change" is not by itself a reason for documents: the structure still exists, it has just moved into the code. Many relational databases also store JSON, so one flexible field doesn't need a second database.
