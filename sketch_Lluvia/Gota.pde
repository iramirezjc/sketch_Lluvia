class Gota {
  float x = random(width);//coordenada x horizontal
  float y = random(-550, 360); //coordenada y vertical
  float z = random(0, 20); // coordenada z para profundicad
  float largo = map(z, 0, 20, 10, 20);//rango del mapeo
  float yvel = map(z, 0, 20, 1, 20);//rango para el mapeo conforme a la velocidad
  /*
  *  Metodo para simular la caida de la gota
  *  desplaza la gota de arriba acia abajo desde -550 a 360px
  *  con velocidad aleatoria entre 4 a 10
  */
  void caer() {
    y = y + yvel;
    if (y > 360) { //Hasta donte llegara la gota
      y = random(-500, -50);
      yvel = random(4, 10);
    }
  }
  /*
  *  Metodo para dibujar la gota en pantalla
  */
  void dibujaGota() {
    float grueso = map(z, 0, 20, 1, 3);
    strokeWeight(grueso);
    line(x, y, x, y + 10);
  }
}
