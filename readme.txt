svg.hs
   Use the `<object>` tag instead of `<img>` tag for svgs. Using `<object>`
   allows for interactive SVGs (ie, selectable text).

Do `cabal install --lib pandoc-types` to install the pandoc Haskell module.

Compile with `ghc -package pandoc -package text svg.hs`

Then `pandoc --filter ./svg <rest of options>`
