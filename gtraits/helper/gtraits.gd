# ##########################################################################
# This file is auto generated and should ne be edited !
# It can safely be committed to your VCS.
# This script is automatically declared as singleton in your
# Project Settings. Do not remove it or disable it or GTraits will not
# work as expected
# ##########################################################################

extends RefCounted
class_name GTraits

#region Core methods

## Shortcut for [method GTraitsCore.as_a]
static func as_a(a_trait:Script, object:Object) -> Object:
	return GTraitsCore.as_a(a_trait, object)

## Shortcut for [method GTraitsCore.is_a]
static func is_a(a_trait:Script, object:Object) -> bool:
	return GTraitsCore.is_a(a_trait, object)

## Shortcut for [method GTraitsCore.add_trait_to]
static func add_trait_to(a_trait:Script, object:Object) -> Object:
	return GTraitsCore.add_trait_to(a_trait, object)

## Shortcut for [method GTraitsCore.remove_trait_from]
static func remove_trait_from(a_trait:Script, object:Object) -> void:
	GTraitsCore.remove_trait_from(a_trait, object)

## Shortcut for [method GTraitsCore.if_is_a]
static func if_is_a(a_trait:Script, object:Object, if_callable:Callable, deferred_call:bool = false) -> Variant:
	return GTraitsCore.if_is_a(a_trait, object, if_callable, deferred_call)

## Shortcut for [method GTraitsCore.if_is_a_or_else]
static func if_is_a_or_else(a_trait:Script, object:Object, if_callable:Callable, else_callable:Callable, deferred_call:bool = false) -> Variant:
	return GTraitsCore.if_is_a_or_else(a_trait, object, if_callable, else_callable, deferred_call)

#endregion

#region Trait FacingCursorTrait
# Trait script path: 'res://_traits/movement/facing_cursor.gd'


## Get [FacingCursorTrait] trait from the given object. Raise an assertion error if trait is not found.
## See [method GTraits.as_a] for more details.
static func as_facing_cursor_trait(object:Object) -> FacingCursorTrait:
	return as_a(FacingCursorTrait, object)

## Gets if the given object is a [FacingCursorTrait].
## See [method GTraits.is_a] for more details.
static func is_facing_cursor_trait(object:Object) -> bool:
	return is_a(FacingCursorTrait, object)

## Add trait [FacingCursorTrait] to the given object.
## See [method GTraits.add_trait_to] for more details.
static func set_facing_cursor_trait(object:Object) -> FacingCursorTrait:
	return add_trait_to(FacingCursorTrait, object)

## Remove trait [FacingCursorTrait] from the given object. Removed trait instance is automatically freed.
## See [method GTraits.remove_trait_from] for more details.
static func unset_facing_cursor_trait(object:Object) -> void:
	remove_trait_from(FacingCursorTrait, object)

## Calls the given [Callable] if and only if an object is a [FacingCursorTrait]. The callable.
## takes the [FacingCursorTrait] trait as argument. Returns the callable result if the object is a
## [FacingCursorTrait], [code]null[/code] otherwise.
## [br][br]
## If [code]deferred_call[/code] is [code]true[/code], the callable is called using [method Callable.call_deferred] and
## the returned value will always be [code]null[/code].
## [br][br]
## See [method GTraits.if_is_a] for more details.
static func if_is_facing_cursor_trait(object:Object, if_callable:Callable, deferred_call:bool = false) -> Variant:
	return if_is_a(FacingCursorTrait, object, if_callable, deferred_call)

## Calls the given [i]if[/i] [Callable] if and only if an object is a [FacingCursorTrait], or else calls
## the given [i]else[/i] callable. The [i]if[/i] callable takes the [FacingCursorTrait] trait as argument, and the
## [i]else[/i] callable does not take any argument. Returns the called callable result..
## [br][br]
## If [code]deferred_call[/code] is [code]true[/code], the callable is called using [method Callable.call_deferred] and
## the returned value will always be [code]null[/code].
## [br][br]
## See [method GTraits.if_is_a_or_else] for more details.
static func if_is_facing_cursor_trait_or_else(object:Object, if_callable:Callable, else_callable:Callable, deferred_call:bool = false) -> Variant:
	return if_is_a_or_else(FacingCursorTrait, object, if_callable, else_callable, deferred_call)

#endregion

