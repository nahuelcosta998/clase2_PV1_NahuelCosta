class Circulo {
  private float velocidadX, velocidadY, velocidadXInicial, velocidadYInicial ;  // las declaro en float y no en PVector para guardar sus velocidades iniciales en otras variables, ya que sino las referencias hacia PVector lo impiden. 
  private float diametro;
  private color colour , colourInicial; // lo mismo para el color
  private PVector posicion;
  
  public Circulo (PVector posicion , float velocidadX, float velocidadY,float diametro, color colour ) {
    this.velocidadX = velocidadX;
    this.velocidadY = velocidadY;
    this.diametro = diametro;
    this.colour = colour ;
    this.colourInicial = colour; // colorInicial para que cuando no acelere, vuelva al original (ver método reestablecerColor de esta clase)
   this.posicion = posicion;
    this.velocidadXInicial = velocidadX;  // velocidades iniciales necesarias para que cuando la velocidad baje, las minimas sean estas. 
      this.velocidadYInicial = velocidadY;
  }
  
 public void display() { //dibuja el objeto 
   fill (this.colour); 
   circle (this.posicion.x, this.posicion.y , this.diametro) ; 
  
}

public void mover(float deltaTime) {    

  this.posicion.x += this.velocidadX * deltaTime ;       //aumento de velocidad en ambas coordenadas
  this.posicion.y += this.velocidadY * deltaTime ;
  
    
  if (posicion.x + diametro/2 >= width) {           // si la pelota toca el lado derecho de la pantalla , le cambia el sentido de la velocidad 
    posicion.x = width - diametro/2;              //y ademas se asegura que quede dentro de los bordes, esto debido a que se generaba un bug en altas velocidades que hacia salir de los bordes al circulo
    velocidadX *= -1;                                    
  } else if (posicion.x - diametro/2 <= 0) {     // lo mismo, pero para el borde izquierdo de la pantalla.
    posicion.x = diametro/2;
    velocidadX *= -1;
  }

  // Colisión vertical
  if (posicion.y + diametro/2 >= height) {    // lo mismo que antes, pero ahora para el borde superior 
    posicion.y = height - diametro/2;
    velocidadY *= -1;
  } else if (posicion.y - diametro/2 <= 0) { //lo mismo que antes, para el borde inferior.
    posicion.y = diametro/2;
    velocidadY *= -1;
  }
}


  public void reguladorVelocidad (int caso, float deltaTime) { // los parametros los mandan en void draw. 
    float cambio = 50 * deltaTime;
    switch(caso) { 
      

  case 0 :{
    
    if (this.velocidadX < 0) { this.velocidadX -= cambio;}        // cuando la velocidad en X es menor a 0 aumenta su magnitud , pero mantiene el signo negativo.
    else { this.velocidadX += cambio;}                // aqui el signo es positivo asi que solo aumenta

    if (this.velocidadY < 0) {this.velocidadY -= cambio;}       // lo mismo para la velodad del eje y
    else {this.velocidadY += cambio;}

    colour = color(#FF0F0F);       // le da el color rojo al acelerar.
    break;
  }

  case 1: {
    
    if (abs(velocidadX) > velocidadXInicial) { //en modulo la veloidad X ya que es negativa y necesito comparar la magnitud contra la velocidad inicial
      if (velocidadX < 0) velocidadX += cambio;      // disminuye la velocidad ya que es negativa
      else velocidadX -= cambio;                //aqui aumenta su magnitud
    }

    if (abs(velocidadY) > velocidadYInicial) { // lo mismo que antes,pero para la velocidad en el eje Y
      if (velocidadY < 0) velocidadY += cambio;
      else velocidadY -= cambio;
    }
    break;
  }
    
    } 
    }
  
    public void reestablecerColor () {     // regresa al color original. Se usa en void key released.            
      this.colour = this.colourInicial ; 
    }
  
  
  
  
  
  
  
  
  
  
}
