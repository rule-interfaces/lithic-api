# Notice

`lithic-openapi.yml` in this folder is Lithic's description of its API, copied unchanged from
https://github.com/lithic-com/lithic-openapi, where it has the same name on `main`. The weekly update (`.github/workflows/update.yml`) copies it again, from the addresses in `source.json`, so the history of the file says when its copy was made.
It is licensed under the Apache License 2.0, the text of which is in `LICENSE`, unchanged; the update stops when that
text changes.

## Corrections

`profile.json` corrects one thing in the description when the package is generated: it marks card numbers, CVVs, PIN
blocks, payment credentials, signing secrets, bank account numbers and government ids as sensitive
(`x-sensitive`), so no description or dump of a value shows them.

## Names

`profile.json` also gives names: the collections that are listed (`list`), the steps of addresses that end in an
identifier, and a few types the description names twice.

## The API key

The description states that the key goes in the header `Authorization`. Lithic's own Python library sends it there
as it is, without a scheme (https://github.com/lithic-com/lithic-python, `_client.py`), and so does
`Lithic HTTP Client`.
