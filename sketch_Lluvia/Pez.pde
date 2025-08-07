class Pez {
  Ojo ojo = new Ojo();// intancia de la clase Ojo
  float x = random(width); //movimiento aleatorio de las figuras en horizontal
  float y = random(380, height);//rango de movimiento de las figuras en vertical
  float z  = random(0, 20); // pocicion en profundidad
  float largo = map(z, 0, 20, 10, 20); //se mapean las figuras en un rango determinado
  float xvel = map(z, 0, 20, 1, 20); //se mapea la velocidad para un efecto similar al de las gotas
  //colores de los peces en aleatorio
  float r = random(0, 255);
  float g = random(0, 255);
  float b = random(0, 255);
  
  /*
  *  Metodo que simula el desplazamiento del pez
  *  desplaza el pez por el ancho de la pantalla
  *  con velocidad aleatoria ente 1 a 10
  */
  void nadar() {
    x = x + xvel;
    if (x > width) {
      x = random(-220, -360);
      xvel = random(1, 10);
    }
  }
  /*
  *  Metodo que dibuja el pez en pantalla
  *  Llama los metodos de la clase Ojo
  */
  void dibujaPez() {
    noStroke();
    fill(r, g, b, 250);
    triangle(x-20, y, x-77, y+10, x-77, y-10); //cola
    ellipse(x, y, 80, 30);//cuerpo del pez
  
    ojo.dibujaEsclerotica(x, y);
    ojo.dibujaPupila(x, y);
  }
}
