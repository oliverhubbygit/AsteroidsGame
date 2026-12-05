class Bullet extends Floater
{
  private int life;  

  public Bullet(Spaceship theShip)
  {
    myCenterX = theShip.getmyCenterX();
    myCenterY = theShip.getmyCenterY();
    myXspeed = theShip.getmyXspeed();
    myYspeed = theShip.getmyYspeed();
    myPointDirection = theShip.getmyPointDirection();

    myColor = color(255, 255, 100);
    life = 60;

    corners = 1;
    xCorners = new int[corners];
    yCorners = new int[corners];

    accelerate(6.0);
  }

  public void show()
  {
    fill(myColor);
    noStroke();
    ellipse((float)myCenterX, (float)myCenterY, 6, 6);
  }

  public void move()
  {
    super.move();
    life--;
  }

  public boolean isDead()
  {
    return life <= 0;
  }

  public double getmyCenterX(){
    return(myCenterX);
  }
  public double getmyCenterY(){
    return(myCenterY);
  }
}
