---
title: Gear Basics
layout: default
nav_order: 2
math: mathjax
permalink: /gear-basics
---

# Gear Basics

A little trigonometry is required to assemble gears into a drivetrain. But
first, some definitions.

Module
: is the basic sizing value for a gear.

Tooth
: is a single gear element or cog. Each tooth has a height of 2 modules.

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
For two gears to mesh they must have the same module, pressure angle, and
helix angle.

## Gear sizing

The size of a gear depends entirely on the module and the number of teeth.
For $$z$$ gears on a tooth with a module of $$m$$, the reference diameter of a
gear is,

$$
D_{pitch} = zm
$$

The diameter at the tip will be,

$$
D_{tip} = D_{pitch} + 2m
$$

The center distance between two meshed gears with teeth counts $$z_1$$ and
$$z_2$$ is,

$$
\frac{\left(z_1 + z_2\right)\times{m}}{2}
$$

Except for the bevel gear, all gear nodes will provide a pitch radius to
facilitate modeling sets of gears. This pitch radius value bisects the gear at
its halfway point so the gear itself will have a radius of
$$r_\text{pitch}+m$$.

![](./assets/images/circular-bounds-gn.png)

Resulting with this in the viewport.

![](./assets/images/circular-bounds-vp.png)

If you want to determine the module from the size, take a look at
[this example](examples#diameter-fitting).
