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

* A few more outputs were added in an attempt to alleviate tangles in the
  geometry networks.

* Geometry has been reduced along the generated mesh to allow the use of the
  `Bevel Mesh` node in Blender 5.3.
