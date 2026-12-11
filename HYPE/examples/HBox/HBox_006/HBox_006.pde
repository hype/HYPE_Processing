import hype.*;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

HBox d1;                                                 // declare an HBox object/drawable

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                                        // initialize HYPE library
	background(clrBg);

	w = stageW/2;                                        // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                                        // move the origin (0,0) to the center of the stage / y

	d1 = new HBox();                                     // create an HBox object
	d1.size(250);                                        // set the size of the object
	d1.noStroke();                                       // set no stroke
	d1.fill(#FFFFFF);                                    // set the fill color
	d1.loc(w, h);                                        // set the location (x,y) of the object

	// set the textures for each of the six side of the object

	d1.textureFront(pathToData  + "tex_01.png");
	d1.textureBack(pathToData   + "tex_02.png");
	d1.textureTop(pathToData    + "tex_03.png");
	d1.textureBottom(pathToData + "tex_04.png");
	d1.textureLeft(pathToData   + "tex_05.png");
	d1.textureRight(pathToData  + "tex_06.png");
}

void draw() {
	background(clrBg);

	// Be wary when using these hints, they are there to help with z depth clipping issues.
	// They can have performance issues when there's a lot of overlapping objects on screen.
	// the clipping issues occur because we are painting with transparent PNGs

	hint(DISABLE_DEPTH_TEST);
	hint(ENABLE_DEPTH_SORT);

	pointLight(255,  51,   0,         0, stageH/2, 300); // orange
	pointLight(0,   149, 168,    stageW, stageH/2, 300); // teal
	pointLight(255, 204,   0,  stageW/2, stageH/2, 400); // yellow

	d1.rotationY( map(mouseX, 0, stageW, -180, 180) );   // rotate the object on the Y axis
	d1.rotationX( map(mouseY, 0, stageH, -180, 180) );   // rotate the object on the X axis
	d1.draw(this.g);                                     // object.draw(where to draw) / this.g = processing stage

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

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
