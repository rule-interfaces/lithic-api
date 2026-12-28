# Notice

`lithic-openapi.yml` in this folder is Lithic's description of its API, copied from
https://github.com/lithic-com/lithic-openapi at commit `0b872b582294555169f32611a14abf1e878d0b23` (committed 23
December 2026), where it has the same name. It was copied on 28 December 2026; it was then still the newest commit
there. It is licensed under the Apache License 2.0, the text of which is in `LICENSE`, unchanged.

The file was not changed: it is byte-identical to the one at that commit.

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
