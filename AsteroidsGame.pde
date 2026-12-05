Spaceship ship;
Star[] stars;
ArrayList<Asteroid> apples;
ArrayList<Bullet> bullets;
int IQ = 0;

public void setup()
{
  size(800, 600);

  ship = new Spaceship();
  apples = new ArrayList<Asteroid>();
  for (int i = 0; i < (int)(Math.random()*15)+10; i++)
  {
    apples.add(new Asteroid());
  }

  bullets = new ArrayList<Bullet>();

  stars = new Star[50];
  for (int i = 0; i < stars.length; i++)
  {
    stars[i] = new Star();
  }
}
public void keyPressed()
{
  if (key == 'a' || key == 'A')
  {
    ship.turn(-15);
  } else if (key == 'd' || key == 'D')
  {
    ship.turn(15);
  } else if (key == 'w' || key == 'W')
  {
    ship.accelerate(1);
  } else if (key == 's' || key == 'S')
  {
    ship.accelerate(-1);
  } else if (key == 'h' || key == 'H')
  {
    ship.hyperspace();
  } else if (key == ' ')
  {
    bullets.add(new Bullet(ship));
  }
}

public void draw()
{
  background(0);

  for (int i = 0; i < stars.length; i++)
  {
    stars[i].show();
  }

  // move and draw the bullets, dropping the expired ones
  for (int i = bullets.size()-1; i >= 0; i--)
  {
    Bullet b = bullets.get(i);
    b.move();
    b.show();
    if (b.isDead())
    {
      bullets.remove(i);
    }
  }

  // move and draw the apples, then check both kinds of collision
  for (int i = apples.size()-1; i >= 0; i--)
  {
    Asteroid a = apples.get(i);
    a.move();
    a.show();

    boolean shot = false;
    for (int j = bullets.size()-1; j >= 0; j--)
    {
      Bullet b = bullets.get(j);
      if (dist((float)a.getmyCenterX(), (float)a.getmyCenterY(),
               (float)b.getmyCenterX(), (float)b.getmyCenterY()) <= 30)
      {
        apples.remove(i);
        bullets.remove(j);
        shot = true;
        break;
      }
    }
    if (shot)
    {
      continue;   // this apple is gone, don't test it against the ship
    }

    if (a.hitShip())
    {
      if (a.type.equals("Rainbow"))
      {
        IQ += (int)(Math.random()*10)+13;
      } else {
        IQ += (int)(Math.random()*13)+1;
      }
      apples.remove(i);
    }
  }

  ship.move();
  ship.show();

  fill(255);
  textSize(20);
  text("IQ: " + IQ, 20, 35);
}
