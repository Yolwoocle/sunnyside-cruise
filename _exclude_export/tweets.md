Here's how I made this little scene in Godot 👇
(no AI used!)



The inspiration came from the song "Sunnyside Cruise" by Japanese fusion band T-SQUARE. It has this amazing energy and joy which reminded me of my summer bike trips in southern France.

It inspired me to make this drawing. I thought it could be fun to try to recreate it in Godot!




First was the water. 

For this project, I chose to use a limited color palette which meant that I couldn't just do a gradient and had to get a little creative. In the original drawing, I chose to use the water's texture to imitate a gradient.

How would I recreate this in Godot?





To do this, I used a scrolling noise texture combined with a gradient as a base. I also add some highlights to imitate reflections in the sun.

It's then mapped onto the color palette.

I think that it looks great! The pixel filter in the demo helps a lot to make it look crunchy.





Next were the clouds, which were more involved. They took a lot of trial-and-error, but this effect can be split into a couple of main steps: Shape, Shading, and Color.





First, shape!

I start with a base combining 1D and 2D noise textures to get the basic shape.

This is then combined with a weighted Worley noise texture, which gives it a bubbly shape. (This has the fun side effect of creating mini-clouds!)

I then map it all onto two colors.





Next, shading!

The idea is to color depending on the orientation of the surface to the sun.

Taking this previous texture, I treat it as if it represents the depth of the cloud (light = close, dark = far). 

I then compute the slope of the texture. Is it facing up? Left? Right?





This slope vector is then compared with the direction of the sun using a dot product. 

The larger the dot product, the closer the surface is oriented to the direction of the sun, and the brighter it will be.





Combine shape and shading, and you get a lovely cloud!





All that's left to do is to add some color and a background layer, which is the same technique as before but without shading.

Spend way too long endlessly tweaking the values until it feels right, and voilà!





Next up, terrain!

The idea for the shape is pretty straightforward: using a smooth noise function, I generate a polygon, that can be attached to the collision shape of a StaticBody.

In this case, it's rather a chain of multiple StaticBodies to create a large continuous field.





Making the grass seemed daunting at first. How would I render thousands of blades of grass without blowing up my garbage laptop?

I started with a few blades first. I drew some grass and flowers, and with the help of a vertex shader, I had them sway gently in the wind.





But how about rendering a whole field of them now?

Luckily, Godot has a solution just for this: MultiMeshInstance2D.

It can render thousands of meshes at the cost of some flexibility. This seems like dark sorcery to me, so I'm just trusting the smart wizards making Godot here.






One of their aforementioned limitations is that you're more limited in the kind of information you can pass onto a single instance. 

In short, you're limited to (almost) just 4 floats. I decided to store:

- Swaying amount
- Swaying speed
- Texture variant
- Color palette index






And here are 6000 blades of grass running at a smooth 60 FPS! Told you it was dark sorcery.

The color of a blade is random, but weighted by the vertical position of the blade along the hill, so you get this lovely gradient from light to dark.






Finally, arguably the most painful part of this project: the bike and bunny.

Now, I'm sure that there are a dozen different ways to do this in a better way than what I did. But if I always made the best decisions I probably would not have chosen to work in game development, huh?






The basic skeleton for the bike is made using some RigidBodies connected by PinJoints. There's no need to make the rest of the bike, since it will not interact with the world.





The rabbit character is done in a similarly hacky way.
The legs are RigidBodies linked together by PinJoints. I could go on about the countless times where the legs disjointed and the physics completely broke down, but I'll save you from that. Just enjoy this cursed clip instead.





I then cover it all up with a bunch of Sprite2Ds and Line2Ds and while it still looks a tad cursed, I reckon that it looks decent! Here's what it's like under the hood.





And with some final touches, here's the final result again! 

Being the perfectionist that I am, there are a few changes that I would still make, but done is better than perfect!





This is why I still make things by hand. The messy and difficult creative process of translating something that lives in your imagination into something that exists in real life is wonderfully invigorating and addicting. The result, in truth, was never what mattered the most!





You can try the project on itch:
https://yolwoocle.itch.io/sunnyside-cruise

The source code is available on GitHub:
https://github.com/Yolwoocle/sunnyside-cruise