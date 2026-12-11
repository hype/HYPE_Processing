import hype.*;
import hype.extended.behavior.HFollow;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect      d1;
HFollow    follow;
HColorPool colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HCanvas    canvas;

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);
	background(clrBg);

	w = stageW/2;
	h = stageH/2;

	d1 = new HRect(100);
	d1.rounding(40).strokeWeight(5).stroke(0).fill(0).loc(w, h).anchorAt(H.CENTER).rotation(45);

	canvas = new HCanvas(P3D).autoClear(false).fade(2).background(clrBg, 0).clearDepth(true);
	canvas.add(d1);

	follow = new HFollow().loc(w, h).ease(0.01).spring(0.95).goal( new HVector(140, 140, 0) );
}

void draw() {
	background(clrBg);

	follow.run();
	d1.loc( follow.x(), follow.y(), follow.z() );
	d1.stroke( 0, 55 ).fill( colors.getColor(), 255 );

	canvas.draw(this.g);

	if (frameCount % 20 == 0) follow.goal( new HVector( (int)random(stageW), (int)random(stageH), (int)random(-700, 280) ) );

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	stroke(#666666);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// visualize the x,y,z of the goal the object is following
	// the depth test is switched off while it is drawn, so the canvas can not hide it

	hint(DISABLE_DEPTH_TEST);

	push();
		translate( follow.goal().x(), follow.goal().y(), follow.goal().z() );
		strokeWeight(3);
		stroke(#237D26);
		fill(#80C41C);
		ellipse(0, 0, 10, 10);
	pop();

	hint(ENABLE_DEPTH_TEST);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
