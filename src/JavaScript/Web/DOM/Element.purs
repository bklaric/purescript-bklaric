module JavaScript.Web.DOM.Element where

import Prelude

import Data.Either (Either(..))
import Data.Maybe (Maybe)
import Data.Nullable (Nullable, toMaybe)
import Effect (Effect)
import JavaScript.Error (Error)
import JavaScript.Promise (Promise)
import JavaScript.Web.DOM.Animation (Animation)
import JavaScript.Web.DOM.Class (class Element, class Node)
import JavaScript.Web.DOM.DomRect (DomRect)
import JavaScript.Web.DOM.DomTokenList (DomTokenList)
import JavaScript.Web.DOM.ElementType (Element)
import JavaScript.Web.DOM.HtmlCollection (HtmlCollection)
import JavaScript.Web.DOM.NodeList (NodeList)
import JavaScript.Web.DOM.ShadowRoot (ShadowRoot)
import JavaScript.Web.DOM.Utils (toArray, toArrayDefault, unsafeReadProtoTagged)
import Literals (StringLit)
import Unsafe.Coerce (unsafeCoerce)
import Untagged.Castable (class Castable, cast)
import Untagged.Union (type (|+|))

toElement :: forall element. Element element => element -> Element
toElement = unsafeCoerce

readElement :: forall object. object -> Maybe Element
readElement = unsafeReadProtoTagged "Element"

foreign import _getBoundingClientRect :: forall element. element -> Effect DomRect
foreign import _checkVisibility :: forall element. {opacityProperty :: Boolean, visibilityProperty :: Boolean} -> element -> Effect Boolean
foreign import _getAttribute :: forall element. String -> element -> Effect (Nullable String)
foreign import _setAttribute :: forall element. String -> String -> element -> Effect Unit
foreign import _removeAttribute :: forall element. String -> element -> Effect Unit
foreign import _innerHtml :: forall element. element -> Effect String
foreign import _setInnerHtml :: forall element. String -> element -> Effect Unit
foreign import _outerHtml :: forall element. element -> Effect String
foreign import _setOuterHtml :: forall element. String -> element -> Effect Unit
foreign import _insertAdjacentHTML :: forall element. StringLit "beforebegin" |+| StringLit "afterbegin" |+| StringLit "beforeend" |+| StringLit "afterend" -> String -> element -> Effect Unit
foreign import _insertAdjacentElement :: forall adjacentElement element. StringLit "beforebegin" |+| StringLit "afterbegin" |+| StringLit "beforeend" |+| StringLit "afterend" -> adjacentElement -> element -> Effect Unit
foreign import _replaceWith :: forall node element. node -> element -> Effect Unit
foreign import _scrollWidth :: forall element. element -> Effect Int
foreign import _scrollHeight :: forall element. element -> Effect Int
foreign import _clientWidth :: forall element. element -> Effect Int
foreign import _scrollTop :: forall element. element -> Effect Int
foreign import _scrollLeft :: forall element. element -> Effect Int
foreign import _setScrollTop :: forall element. Int -> element -> Effect Unit
foreign import _setScrollLeft :: forall element. Int -> element -> Effect Unit
foreign import _scrollBy :: forall element. Int -> Int -> element -> Effect Unit
foreign import _querySelector :: forall element. String -> element -> Effect (Nullable Element)
foreign import _querySelectorAll :: forall element. String -> element -> Effect NodeList
foreign import _getElementsByClassName :: forall element. String -> element -> Effect HtmlCollection
foreign import _closest :: forall element. String -> element -> Effect (Nullable Element)
foreign import _matches :: forall element. String -> element -> Effect Boolean
foreign import _id :: forall element. element -> Effect String
foreign import _setId :: forall element. String -> element -> Effect Unit
foreign import _className :: forall element. element -> Effect String
foreign import _setClassName :: forall element. String -> element -> Effect Unit
foreign import _classList :: forall element. element -> Effect DomTokenList
foreign import _remove :: forall element. element -> Effect Unit
foreign import _children :: forall element. element -> Effect HtmlCollection
foreign import _replaceChildren :: forall node element. (Error -> Either Error Unit) -> (Unit -> Either Error Unit) -> Array node -> element -> Effect (Either Error Unit)
foreign import _nextElementSibling :: forall element. element -> Effect (Nullable Element)
foreign import _previousElementSibling :: forall element. element -> Effect (Nullable Element)
foreign import _parentElement :: forall element. element -> Effect (Nullable Element)
foreign import _tagName :: forall element. element -> Effect String
foreign import _shadowRoot :: forall element. element -> Effect (Nullable ShadowRoot)

getBoundingClientRect :: forall element. Element element => element -> Effect DomRect
getBoundingClientRect = _getBoundingClientRect

-- | Whether the element is rendered: false for one under `display: none` or `content-visibility`
-- | that skips it, and with the options set, for one that is `visibility: hidden` or fully
-- | transparent too. Says nothing of whether it is scrolled into view or covered by another.
checkVisibility :: forall element. Element element => {opacityProperty :: Boolean, visibilityProperty :: Boolean} -> element -> Effect Boolean
checkVisibility = _checkVisibility

getAttribute :: forall element. Element element => String -> element -> Effect (Maybe String)
getAttribute attribute element = _getAttribute attribute element <#> toMaybe

setAttribute :: forall element. Element element => String -> String -> element -> Effect Unit
setAttribute = _setAttribute

removeAttribute :: forall element. Element element => String -> element -> Effect Unit
removeAttribute = _removeAttribute

innerHtml :: forall element. Element element => element -> Effect String
innerHtml = _innerHtml

setInnerHtml :: forall element. Element element => String -> element -> Effect Unit
setInnerHtml = _setInnerHtml

outerHtml :: forall element. Element element => element -> Effect String
outerHtml = _outerHtml

setOuterHtml :: forall element. Element element => String -> element -> Effect Unit
setOuterHtml = _setOuterHtml

insertAdjacentHTML :: forall element position. Castable position (StringLit "beforebegin" |+| StringLit "afterbegin" |+| StringLit "beforeend" |+| StringLit "afterend") =>
    position -> String -> element -> Effect Unit
insertAdjacentHTML position text element = _insertAdjacentHTML (cast position) text element

insertAdjacentElement :: forall adjacentElement element position. Castable position (StringLit "beforebegin" |+| StringLit "afterbegin" |+| StringLit "beforeend" |+| StringLit "afterend") => Element adjacentElement =>
    position -> adjacentElement -> element -> Effect Unit
insertAdjacentElement position adjacentElement element = _insertAdjacentElement (cast position) adjacentElement element

replaceWith :: forall node element. Node node => Element element => node -> element -> Effect Unit
replaceWith = _replaceWith

scrollWidth :: forall element. Element element => element -> Effect Int
scrollWidth = _scrollWidth

scrollHeight :: forall element. Element element => element -> Effect Int
scrollHeight = _scrollHeight

clientWidth :: forall element. Element element => element -> Effect Int
clientWidth = _clientWidth

scrollTop :: forall element. Element element => element -> Effect Int
scrollTop = _scrollTop

scrollLeft :: forall element. Element element => element -> Effect Int
scrollLeft = _scrollLeft

setScrollTop :: forall element. Element element => Int -> element -> Effect Unit
setScrollTop = _setScrollTop

setScrollLeft :: forall element. Element element => Int -> element -> Effect Unit
setScrollLeft = _setScrollLeft

scrollBy :: forall element. Element element => Int -> Int -> element -> Effect Unit
scrollBy = _scrollBy

querySelector :: forall element. Element element => String -> element -> Effect (Maybe Element)
querySelector selector element = _querySelector selector element <#> toMaybe

querySelectorAll :: forall element. Element element => String -> element -> Effect NodeList
querySelectorAll = _querySelectorAll

querySelectorAll' :: forall element. Element element => String -> element -> Effect (Array Element)
querySelectorAll' selector element = querySelectorAll selector element >>= toArrayDefault

getElementsByClassName :: forall element. Element element => String -> element -> Effect HtmlCollection
getElementsByClassName = _getElementsByClassName

getElementsByClassName' :: forall element. Element element => String -> element -> Effect (Array Element)
getElementsByClassName' className' document = getElementsByClassName className' document >>= toArray

closest :: forall element. Element element => String -> element -> Effect (Maybe Element)
closest selector element = _closest selector element <#> toMaybe

-- | Whether the element matches the selector, within its own tree: a selector doesn't reach
-- | across a shadow root's boundary.
matches :: forall element. Element element => String -> element -> Effect Boolean
matches = _matches

id :: forall element. Element element => element -> Effect String
id = _id

setId :: forall element. Element element => String -> element -> Effect Unit
setId = _setId

className :: forall element. Element element => element -> Effect String
className = _className

setClassName :: forall element. Element element => String -> element -> Effect Unit
setClassName = _setClassName

classList :: forall element. Element element => element -> Effect DomTokenList
classList = _classList

classList' :: forall element. Element element => element -> Effect (Array String)
classList' element = element # classList >>= toArray

remove :: forall element. Element element => element -> Effect Unit
remove = _remove

children :: forall element. Element element => element -> Effect HtmlCollection
children = _children

children' :: forall element. Element element => element -> Effect (Array Element)
children' element = element # children >>= toArray

replaceChildren :: forall node element. Node node => Element element => Array node -> element -> Effect (Either Error Unit)
replaceChildren nodes element = _replaceChildren Left Right nodes element

nextElementSibling :: forall element. Element element => element -> Effect (Maybe Element)
nextElementSibling element = _nextElementSibling element <#> toMaybe

previousElementSibling :: forall element. Element element => element -> Effect (Maybe Element)
previousElementSibling element = _previousElementSibling element <#> toMaybe

parentElement :: forall element. Element element => element -> Effect (Maybe Element)
parentElement element = _parentElement element <#> toMaybe

tagName :: forall element. Element element => element -> Effect String
tagName = _tagName

shadowRoot :: forall element. Element element => element -> Effect (Maybe ShadowRoot)
shadowRoot element = _shadowRoot element <#> toMaybe

foreign import _attachShadow :: forall element. (Error -> Either Error ShadowRoot) -> (ShadowRoot -> Either Error ShadowRoot) -> element -> Effect (Either Error ShadowRoot)

-- | `element.attachShadow({mode: "open"})`: gives the element a shadow root, which keeps the
-- | element's insides out of reach of the page's stylesheets and its own sheets out of the page.
-- | Fails for an element that can't host one, or already has one.
attachShadow :: forall element. Element element => element -> Effect (Either Error ShadowRoot)
attachShadow element = _attachShadow Left Right element

foreign import _animate :: forall keyframe options element. Array (Record keyframe) -> Record options -> element -> Effect Unit

-- | `element.animate(keyframes, options)`: runs a Web Animations effect on the element without a
-- | stylesheet, for injected UI that must not add rules to the host page. The returned
-- | `Animation` is dropped; the effect ends when its options say so, or with the element.
animate :: forall element keyframe options. Element element => Array (Record keyframe) -> Record options -> element -> Effect Unit
animate = _animate

foreign import _animateAnswering :: forall keyframe options element. Array (Record keyframe) -> Record options -> element -> Effect Animation

-- | `element.animate(keyframes, options)`, answering with the `Animation`, to cancel it by.
animate' :: forall element keyframe options. Element element => Array (Record keyframe) -> Record options -> element -> Effect Animation
animate' = _animateAnswering

foreign import _requestFullscreen :: forall element. element -> Promise Error Unit

-- | Rejects without the user's input, or where the page's permissions policy refuses it.
requestFullscreen :: forall element. Element element => element -> Promise Error Unit
requestFullscreen = _requestFullscreen
