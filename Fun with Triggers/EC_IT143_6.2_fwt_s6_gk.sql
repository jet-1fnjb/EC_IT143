/*
Next Question:

How do I automatically record who last modified a record?

Answer:

Use the SUSER_NAME() function inside an AFTER UPDATE trigger
to save the current SQL Server user whenever a record changes.
*/