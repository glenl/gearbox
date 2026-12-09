---
Title: Overview
layout: default
nav_order: 1
math: mathjax
permalink: /
---

# Gearbox Geometry Nodes

Gearbox is a Blender asset library providing geometry nodes that generate gear
objects. The nodes provided are,

 * Spur
 * Helical
 * Herringbone
 * Bevel
 * Rack

There are a few nodes included to help with animations.

## Overview

This documentation is structured more as a user guide than a reference manual.
The maths involved in collecting gears into a drivetrain are simpler than how
the gears themselves are designed. One can find plenty of information on the
internet regarding how gears are designed but most of the geometry in these
pages will be about how those gear objects are put together.

The intention of all versions of these nodes has always been to create an
object that is as real as possible. This was difficult for a general asset
library since most gears are nowhere near the size of the default cube.

## Notes on Version 2.1

* Scene scaling does not have to be in millimeters. This change towards more
  general scaling required that more care was taken with floating point
  equality (the epsilon value) as well as when merging by distance.

* A few more outputs were added in attempt to alleviate tangles in the
  geometry networks.

* Geometry has been reduced along the generated mesh to allow the use of the
  `Bevel Mesh` node in Blender 5.3.


## Gear basics

A little trigonometry is required to assemble gears into a drivetrain. But
first, some definitions.

Tooth
: is a single gear element or cog.

Module
: is the basic sizing value for a gear. Each tooth has a height of 2 modules.

Pressure angle
: defines the shape of the flank of the gear tooth, which sets the angle of
  push the driving gear sets against the driven gear.

Gear pitch
: is the distance from the center of one tooth to the center of its adjacent
  tooth. This value is always two modules.

Pitch radius
: is the radius of the circle, the _pitch circle, that forms along center of a
  gears cogs. This pitch radius is determined by the module and tooth count.

Helix angle
: is the angle that forms from the bottom to top of the teeth of a helical
  gear. A spur gear has a helix angle of $$0^\circ$$.

Root clearance
: is the amount of space added between adjacent teeth to allow the tooth of an
  engaged gear to pass through.

{: .important }
> For two gears to mesh they must have the same module and pressure angle.

### Gear sizing

The size of a gear depends entirely on the _module_ and the number of teeth.
For $$n$$ gears on a tooth with a module of $$m$$, the circumference of its
pitch circle is,

$$
C = n\times\left({2\times{m}}\right)
$$

Having the circumference of the pitch circle means that the pitch radius can be derived.

$$
\begin{align}
C &= 2\pi{r} \\
2\pi\times{r_\text{pitch}} &= 2\times{n}\times{m} \\
r_\text{pitch} &= \frac{n\times{m}}{\pi}
\end{align}
$$

Except for the bevel gear, all gear nodes will provide this pitch radius to
facilitate modeling sets of gears. This pitch radius value bisects the gear at
its halfway point so the gear itself will have a radius of $$r_\text{pitch}+m$$.
