class Ojo {
  float pupilX = map(mouseX, 0, width, 215, 265);//para seguir el puntero del mouse en horizontal
  float pupilY = map(mouseY, 0, height, 200, 240);//para seguir el puntero del mouse en vertical
  /**
  *  Metodo para dibujar la parte externa el ojo
  *  @param x e y para posición en el pez
  */
  void dibujaEsclerotica(float x, float y) {
    fill(255);
    ellipse(x + 25, y - 5, 10, 10);
  }
  /**
  *  Metodo para dibujar la pupila
  *  @param x e y para posición en la esclerotica
  */
  void dibujaPupila(float x, float y) {
    pupilX = map(mouseX, 0, width,-5, 5);
    pupilY = map(mouseY, 0, height,-5, 5);
  
    fill(0,255);
    ellipse((x + pupilX) + 25, (y + pupilY) - 5, 5, 5);
  }
}
