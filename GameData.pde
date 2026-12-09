public class GameData
{
  private int score;
  private int lives;

  public GameData()
  {
    score=0;
    lives=Game.INITIAL_LIVES;
  }
 
  public int getScore()
  {
    return score;
  }

  public int getLives()
  {
    return lives;
  }

  public void setScore(int score)
  {
    this.score = score;
  }

  public void setLives(int lives)
  {
    this.lives = lives;
  }

  public void incScore(int amount)
  {
    score += amount;
  }


  public void addLife()
  {
    lives++;
  }

  public void loseLife()
  {
    lives--;
  }

 public String toString() {
  return "[GameData:score=" + score + ", lives=" + lives + "]";
}

  /////////////////////////////////////////////////////////////////////////////////////////////

  //
  // Add your code ABOVE this method
  //

  public void display()
  {
    // data area colour bar
    fill(14, 0, 189);
    rect(0, height-100,width, height);

    textSize(28);
    fill(255);    
    // display lives and score
    text("SCORE: " + score, 5, height-10); 
    text("LIVES: " + lives, width-110, height-10);

    // display minature pacman icons here
    // display minature pacman icons here
fill(Game.YELLOW);
stroke(Game.YELLOW);
for (int i = 0; i < lives-1; i++)
{
  arc(width/2 - 7 + (i*42), height-18, 32, 32, QUARTER_PI, PI+HALF_PI+QUARTER_PI, PIE);
}
  }
}
