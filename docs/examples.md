---
title: Examples
layout: default
nav_order: 3
math: mathjax
permalink: /examples
---

# Examples

All circular gears are created with the origin in the center and a
tooth aligned on the X-axis. This is apparent on straight spur gears,
on helical and herringbone gears this tooth is at the lowest Z-axis of
the gear. I've tried to be as consistent as possible so that all gears
can be meshed using the same method.

## Basic engagement

This first example is an engaged set of spur gears which shows the basic idea
of alignment.

 1. Join both gears in the geometry.
 2. Add the `Ref. Pitch Radius` from each gear with a math node.
 3. Use a `Set Position` node to move one gear that
    distance. This will align the two gears along their respctive pitch circles.
 4. Use the `Half pitch rotation` option if necessary to align teeth.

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

This release has reduced geometry for the sole purpose of putting the final
condition of the edges in the hands of the user. Below is a viewport rendering
of a helical gear using a shiny matcap and all smoothing methods masked.

![](./assets/images/smoothing-none.png)

Compare that to the node with some beveling and subsurf.

![](./assets/images/smoothing-bevel-plus.png)

Here is the node tree that gets that done.

![](./assets/images/smoothing-gn.png)

The `Bevel Mesh Basic` node used in this network is from an extension by
[cartesian caramel](https://extensions.blender.org/asset-libraries/cartesian-caramel-everyday-nodes/?utm_source=blender-5.3.1).
My only tweaks to this node are,

 * `Angle Threshold` is changed to focus the beveling on sharp edges.
 * The `Bevel max` output of the gear is fed into its `Width` input.
 * The `Factor` slider is then used to adjust that to a desired look.
 * `Segments` has been set to 2.

The `Subdivision Surface` node needs just a `Level` of 1 to soften the
bevelled edges. In addition, a `Weighted Normal` modifier has been added
to the stack as well.

## Fitting a gear to a diameter {#diameter-fitting}

This is perhaps an odd thing to in reality but is interesting for modeling. It
would be good to do this with any number of teeth. Let's do the math first to
figure out how to determine the module we'll need,

$$
\begin{align}
D_\text{tip} &= D_\text{pitch} + 2m \\
&= mz + 2m \\
&= m\left(z + 2\right) \\
m &= \frac{D_{tip}}{z + 2}
\end{align}
$$

Here are the geometry nodes for a mythical node group in which you input a
size and the number of teeth on a gear and output a gear fitting on a plane of
that size.

![](./assets/images/fit-gear-to-diameter-gn.png)

And the results in the viewport.

![](./assets/images/fit-gear-to-diameter-vp.png)

## Bevel gears

The geometry of bevel gears prevent a simple solution to alignment and sizing.

 * Instead of a pitch radius, bevel gears employ a pitch cone.
 * The side length of a pitch cone, commonly referred to as $$R$$, is used to
   limit the length of the faces.
 * If the number of teeth is different for each gear, then each gear will have
   a different pitch cone.

Bevel gears are always matched pairs so they are presented as a set with two
geometry outputs that, when joined, will mesh properly.

![](./assets/images/bevel-gn-combo.png)

The *pinion* is generally the smaller, driving gear of a meshed pair. The
gear image above is what is known as miter gear since both gears have the same
number of teeth and are set at an angle of $$90^\circ$$.

## Racks

Where gears have a pitch radius, racks _unfurled_ gears that result in a pitch
line and flatter tooth flanks. The alignment process is similar in that the
`Pitch Radius` is used to move the gear rack into position.

![](./assets/images/basic-rack-gn.png)

I've used a material viewport render with simple materials to show the
alignment of the gear and rack.

![](./assets/images/basic-rack-vp.png)

Helix gears and racks are also supported. The `Helix Angle` must match as well
as the `Module` and `Pressure Angle`.

![](./assets/images/helix-rack-gn.png)

Note that the pitch has to be adjusted either on the gear or the rack.

![](./assets/images/helix-rack-vp.png)
