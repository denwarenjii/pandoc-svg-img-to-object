-- svg.hs
--    Use the `<object>` tag instead of `<img>` tag for svgs. Using `<object>`
--    allows for interactive SVGs.
--
-- Do `cabal install --lib pandoc-types` to install the pandoc Haskell module.
--
-- Compile with `ghc -package pandoc -package text svg.hs`
--
-- Then `pandoc --filter ./svg <rest of options>`

{-# LANGUAGE OverloadedStrings #-}

import Data.Text
import Text.Pandoc.JSON
import Text.Pandoc.Shared

imgToObject :: Inline -> Inline
imgToObject (Image attr alt (src, title))
    | ".svg" `isSuffixOf` src =
        RawInline "html" $
            "<object data=\"" <> src <> "\" type=\"image/svg+xml\" title=\"" <> title <> "\">"
            <> (stringify alt)
            <> "</object>"
    | otherwise = (Image attr alt (src, title))

imgToObject x = x

main :: IO ()
main = toJSONFilter imgToObject
