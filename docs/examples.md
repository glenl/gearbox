---
title: Examples
layout: default
nav_order: 2
math: mathjax
permalink: /examples
---

# Examples

All circular gears are created with the origin in the center and a
tooth aligned on the X-axis. This is apparent on straight spur gears,
on helical and herringbone gears this tooth is at the lowest Z-axis of
the gear. I've tried to be as consistent as possible so that all gears
can be meshed using the same method.

 1. Join both gears in the geometry.
 2. Add the `Ref. Pitch Radius` from each gear with a math node.
 3. Use a `Translate Geometry` node to move one gear that
    distance. This will align the two gears along their respctive pitch circles.
 4. Use the `Half pitch rotation` option if necessary to align teeth.

## Basic engagement

This first example is an engaged set of spur gears which shows the basic idea
of alignment.

![Basic engagement](./assets/images/basic-engagement-image.png)

To ensure that both gears have the same module, the `module` and `pressure
angle` outputs of the
first gear are used as inputs to the second gear. The second gear has a
greater number of teeth so it is slightly larger.

![](./assets/images/basic-engagement-gn.png)

Note the following,

 * Gear objects are **always** created so that the tooth is aligned along the
   positive X axis.
 * The second gear needed the `half pitch rotation` option ticked to allow the
 meshing to be correct.
 * The reference pitch radii of both gears are added and applied as an
   X-offset.

## Smoothing

Not all of the examples will be top views. This release actually reduced
geometry for the sole purpose of putting the final condition of the edges on
the user.
Below is a viewport rendering of a helical gear using a shiny matcap and all
smoothing methods masked.

![](./assets/images/smoothing-none.png)

Compare that to the node with some beveling and subsurf.

![](./assets/images/smoothing-bevel-plus.png)

Here is the node tree that gets that done.

![](./assets/images/smoothing-gn.png)

The `Bevel Mesh Basic` node used in this network is from an extension by
[cartesian caramel](https://extensions.blender.org/asset-libraries/cartesian-caramel-everyday-nodes/?utm_source=blender-5.3.1).
My only tweaks to this node are,

 * The `Bevel max` output of the gear is fed into its `Width` input.
 * The `Factor` slider is then used to adjust that to a desired look.
 * The `Angle Threshold` is changed to focus the beveling on sharp edges.
 * `Segments` has been set to 2.

The `Subdivision Surface` node needs just a `Level` of 1 to soften the
bevelled edges. In addition, a `Weighted Normal` modifier has been added
to the stack as well.
