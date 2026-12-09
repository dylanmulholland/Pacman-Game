public abstract class GameCharacter
{
  private Location location;

  
  public  GameCharacter(Location location)
  {
    this.location = location;
  }
  
   public void setLocation(Location location)
  {
    this.location = location;
  }
  
  public Location getLocation()
  {
    return location;
  }
  
  public abstract void display();
  
  public String toString()
  {
    return "[GameCharacter:location=" + location + "]";
  }
  

}
