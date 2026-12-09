public class Energizer extends Dot
{
  public Energizer(Location location) 
  {
    super(location);
  }

    @Override
  public void display()
  {
    fill(Game.GREEN);
    stroke(Game.GREEN);

    pushMatrix();

    translate(getX(), getY());
    ellipse(Game.PACMAN_SIZE/2, Game.PACMAN_SIZE/2, Game.DOTSIZE*2, Game.DOTSIZE*2);

    popMatrix();
  }

  @Override
  public String toString()
  {
    return "[Energizer:location=" + getLocation() +
           ", x=" + getX() +
           ", y=" + getY() + "]";
  }
}
