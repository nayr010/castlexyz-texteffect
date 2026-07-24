# scull-castle
module script to create effects on text actor for [castlexyz](https://docs.castle.xyz)

## What it does
parsing tags, creating proxy actors, implementing effect & font datas

## Setup
- get castlexyz, make deck, make blueprint and put this into script
- get a blueprint named scull:font-data blueprint with script containing font datas
- create text blueprint, then-
- add tag:
 * scull:host to pend
 * scull:tag=symbols -replace the symbols w symbols- to choose tagging styles
- add actor var:
 * $font to set castle font index
 * $align to set left, middle, or right
 * \* optional var \*
 * chars = to set visible chars from 0 to length
 * len -> const var of text length
- place the text actor, write the text with tags
 * example: text\\C\[2\]yellow

## The scripting
the script currently only supports 4 tagging styles: <>, \\\[\], §, ::
so you can add your own tagging styles in the script, or modify the script itself to your own liking.

## Help
please conttribute to this project if you can, it's very helpful and best way to support it.
- If you couldn't contribute code, open an issue to report or discuss a problem
- If you can provide a fix or feature, create a pull request
- Provide clear descriptions in both issues and pull request.

## Bottom note
The project made for hobby.