
class Star
{
  private double x;
  private double y;
  
  public Star()
  {
    x = Math.random() * width;
    y = Math.random() * height;
  }
  
  public void show()
  {
    fill(255);
    noStroke();
    ellipse((float)x, (float)y, (int)(Math.random()*3)+3, (int)(Math.random()*3)+3);
  }
}
