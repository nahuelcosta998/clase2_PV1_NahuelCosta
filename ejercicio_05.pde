
private int tiempoInicial ;
private boolean teclaAbajoPresionada;
private boolean teclaEspacioPresionada;
private Circulo circulo ;
void setup ()
{
  size(600,600);
  tiempoInicial = millis() ;    
  
  circulo = new Circulo (new PVector (width/2, height/2) , random(100,200),random(100,300), 50, color (#36FF0F) );     // inicializa el objeto circulo 
  
}


void draw() {

  float deltaTime ;               
  int tiempoActual = millis();                   
  deltaTime = (tiempoActual - tiempoInicial ) /1000.0 ; //cálculo del deltaTime
  tiempoInicial = tiempoActual ;    
  
  background(0);
            
  circulo.display();                          // llamo las operaciones de circulo para que lo dibuje y lo mueva
  circulo.mover(deltaTime);
  
  if(teclaEspacioPresionada) {circulo.reguladorVelocidad ( 0 , deltaTime ) ; } // si teclaEspacioPresionada es verdadero, acelera la velocidad y cambia el color con el metodo de Circulo ( envía el parametro 0 al switch del metodo)
  if(teclaAbajoPresionada) { circulo.reguladorVelocidad (1,deltaTime) ;
 circulo.reestablecerColor();} // lo mismo para aquí , pero para la teclaAbajoPresionada y envía el parametro 1 para que el switch baje la velocidad. Tambien, reestablece el color al disminuir la velocidad.
}

void keyPressed(){
  if (key == ' ' ) {
    teclaEspacioPresionada = true ; }     
   
 if ( keyCode == DOWN ) {
   teclaAbajoPresionada = true; } 
}
  
  void keyReleased(){   
  if (key == ' ' ) {                        
    teclaEspacioPresionada = false ;
 }
   
 if ( keyCode == DOWN ) {
   teclaAbajoPresionada = false;
 }
  
}
  
  
  
