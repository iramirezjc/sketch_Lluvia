//Variables de referencias a objetos gota, pez, nube
Gota[] gotas = new Gota[2000];
Pez[] peces = new Pez[15];
Nube[] nubes = new Nube[20];

void setup() {
  size(720, 640);//tamaño de la ventana
  /**
  * Se crean y asignan las referencias a los objetos
  * Gota, Pez, 
  */
  for (int i = 0; i < gotas.length; i ++) {
    gotas[i] = new Gota();
  }
  for (int i = 0; i < peces.length; i ++) {
    peces[i] = new Pez();
  }
  for (int i = 0; i < nubes.length; i ++) {
    nubes[i] = new Nube();
  }
}

void draw() {
  //Variables predefinidas que se utilizan
  int x = 0;
  int y = 360;
  int a = width;
  int al = 360;
  
  background(230, 230, 250);//color del fondo
  fill(255, 190, 59, 150);//color de rectangulo superior
  stroke(23, 35, 164, 30); //color del borde las figuras
  /**
  * Se llama a los metodos de cada objeto para dibujarlos
  * Gota, Pez, Nube
  */
  for (int i = 0; i < gotas.length; i ++) {
    gotas[i].caer();
    gotas[i].dibujaGota();
  }

  for (int i = 0; i < peces.length; i ++) {
    peces[i].nadar();
    peces[i].dibujaPez();
  }
  
  for (int i = 0; i < nubes.length; i ++) {
    nubes[i].mover();
    nubes[i].dibujaNube();
  }
  
  noStroke();//sin bordes
  fill(22, 183, 251, 80); //color del mar
  rect(x, y, a, al);//el mar
}
