class Nube{
  float x = random(width);
  float y = random(10, 100);
  float z = random(0, 20);
  float largo = map(z, 0, 20, 10, 20);
  float yvel = map(z, 0, 20, 1, 20);
  float scale = random(0.1, 1.0);
  
  /*
  *  Metodo que simula el desplazamiento de la nube
  *  desplaza la nube por el ancho de la pantalla
  *  con velocidad aleatoria ente 0.01 a 1
  */
  void mover() {
    x = x + yvel;
    if (x > width) {//se ocupa todo el ancho
      x = random(-100, -50);
      yvel = random(0.01, 1);
    }
  }
  /*
  *  Metodo que dibuja la nube en pantalla
  */
  void dibujaNube() {
    noStroke();//figura sin borde
    fill(150);//color
    ellipse(x, y, 100 * scale, 100 * scale);
    ellipse(x + 50 * scale, y - 30 * scale, 100 * scale, 100 * scale);
    ellipse(x + 100 * scale, y, 100 * scale, 100 * scale);
    ellipse(x + 50 * scale, y + 20 * scale, 100 * scale, 100 * scale);
    ellipse(x + 25 * scale, y + 30 * scale, 80 * scale, 80 * scale);
    ellipse(x + 75 * scale, y + 30 * scale, 80 * scale, 80 * scale);
  }
}
