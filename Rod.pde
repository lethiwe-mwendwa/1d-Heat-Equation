class Rod{

   float rodLength;
   float thermalDiffusivity;
   int totalPoints;
   float deltaX;
   float deltaT;
   
   float[] points;
  
   public Rod(float rodLength, float thermalDiffusivity, int totalPoints){
     this.rodLength = rodLength;
     this.thermalDiffusivity = thermalDiffusivity;
     this.totalPoints = totalPoints;
     
     // Δx = L / (N-1)
     deltaX = rodLength/(totalPoints-1);
     
     // Δt ≤ 0.5 × Δx² / α
     deltaT = 0.5 * ((deltaX * deltaX) / thermalDiffusivity);
     
     points = new float[totalPoints];
     for (int i = 0 ; i != totalPoints; i++){
       float pos = i * deltaX;
       points[i] = points[i] = 50 + 50 * sin(2 * PI * pos / rodLength);
     }
   }

   void display(){
     beginShape();
     
     for (int i = 0 ; i != totalPoints; i++){
       float x = (i * deltaX) + 20;
       stroke(points[i]/255);
       vertex(x,points[i]);
     }
     endShape();
   }
  
}
