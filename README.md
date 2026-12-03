# nl-kvk-number

Use this package when you take a Dutch Chamber of Commerce number (KVK-nummer) as text and need to know it is well-formed before you store or send it. Start from `NL.KVK.Number`. A value that passes is well-formed. It is not necessarily issued.

## Laws

- Text is never cleaned up. Spaces, dots, letters and missing leading zeros are all refused, and `value` holds the text exactly as given.
- Only ASCII digits count as digits. Digits from other scripts, such as Arabic-Indic ones, are refused.
- Characters are checked before length. Text with a separator fails as an invalid character even when its length is also wrong.
- `NL.KVK.Number` takes exactly eight digits. It has no check digit, so any eight digits pass. The twelve-digit vestigingsnummer is refused.
