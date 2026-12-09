public class Game
{
  //
  public static final int INITIAL_LIVES = 3;
  public static final int GRID_ROWS = 8;
  public static final int GRID_COLS = 7;
  public static final int PACMAN_SIZE = 40;
  public static final int Pacman_STEP = 50;
  public static final float SPEED = 2.0;
  public static final int LEFT = -1;
  public static final int RIGHT = 1;
  public static final int UP = -2;
  public static final int DOWN = 2;
  public static final int DOTSIZE = 10;
  public static final color YELLOW = #FFFF00;  // Pacman
  public static final color CYAN = #21FFD6;  // Inky
  public static final color RED = #FF0000;  // Blinky
  public static final color PINK = #FEA7D6;  // Pinky
  public static final color ORANGE = #FEAA38;  // Clyde
  public static final color BLUE = #0000FF;
  public static final int DOT_SCORE= 10;
  public static final int ENERGIZER_SCORE= 100;
  public static final color GREEN = #00FF00;  // Energizer

  // class variables
  private Pacman pacman;
  private GameData gameData;
  private Energizer energizer;

  private ArrayList<Ghost> ghosts;

  private ArrayList<Dot> dots;


  public Game()
  {
    try
    {
      // create pacman
      pacman = new Pacman(new Location(1, 1));
      println(pacman);

      // create ghosts
      ghosts = new ArrayList<Ghost>();
      ghosts.add(new Blinky(new Location(3, 6)));
      ghosts.add(new Pinky(new Location(3, 6)));
      ghosts.add(new Inky(new Location(3, 6)));
      ghosts.add(new Clyde(new Location(3, 6)));

      for (Ghost ghost : ghosts)
        println(ghost);

      // create 56 dots
      dots = new ArrayList<Dot>();
      for (int i = 0; i < Game.GRID_COLS; i++)
        for (int j = 0; j < Game.GRID_ROWS; j++)
          dots.add(new Dot(new Location(i, j)));
      // create energizer at (3,6)
      energizer = new Energizer(new Location(3, 6));
      println(energizer);
    }
    catch (InvalidLocationException e)
    {
      println(e.getMessage());
      exit();
    }

    // create game data
    gameData = new GameData();
  }

  public void action(int value)
  {
    switch(value)
    {
    case Game.LEFT:
    case Game.RIGHT:
    case Game.UP:
    case Game.DOWN:
      if (pacman.validMove(pacman.getLocation(), value))
        pacman.move(true, value);
      break;
    }
  }

  public void update()
  {
    drawGrid();

    // display game data
    gameData.display();

        // draw dots
    for (Dot dot : dots)
      dot.display();

    // draw energizer
    if (energizer != null)
      energizer.display();

    // move & display ghost(s)
    for (Ghost ghost : ghosts)
    {
      if (!ghost.moving())
        ghost.move(true);
      ghost.display();
    }

    // display pacman
    pacman.display();

    // check for pacman eating dot(s)
    Dot dotEaten=null;
    for (Dot dot : dots)
    {
      if (pacman.eats(dot))
      {
        background(255, 255, 0);
        dotEaten=dot;  // store dot eaten
        break;
      }
    }
        if (dotEaten!=null)
    {
      dots.remove(dotEaten);  // remove the dot eaten

      int points = Game.DOT_SCORE;
      if (!pacman.isEdible())
        points = points * 2;      // doubled while Pacman is inedible
      gameData.incScore(points);
    }
        // check for pacman eating the energizer
       if (energizer != null && pacman.eats(energizer))
    {
      background(0, 255, 0);        // green flash
      energizer = null;             // remove the energizer once eaten

      gameData.incScore(Game.ENERGIZER_SCORE);   // +100

      pacman.edible(false);         // Pacman becomes inedible to ghosts

      for (Ghost ghost : ghosts)    // ghosts turn blue
        ghost.setColour(Game.BLUE);
    }
    // check for any ghost eating Pacman (only if Pacman is edible)
        // check for any ghost eating Pacman (only if Pacman is edible)
    if (pacman.isEdible())
    {
      for (Ghost ghost : ghosts)
      {
        if (ghost.eats(pacman))
        {
          gameData.loseLife();

          // game ends immediately at 0 lives
          if (gameData.getLives() == 0)
          {
            exit();
            return;
          }

          // redisplay Pacman at (1,1)
          try
          {
            pacman = new Pacman(new Location(1, 1));
          }
          catch (InvalidLocationException e)
          {
            println(e.getMessage());
            exit();
          }

          break;   // only lose one life per hit
        }
      }
    }
    }
  }

  public void drawGrid()
  {
    // blue outline
    fill(38, 38, 38);
    stroke(0, 0, 255);
    strokeWeight(5);
    rect(0, 0, width, height-100);

    // draw dots locations
    ellipseMode(CENTER);
    strokeWeight(1);
    fill(135, 135, 135);
    stroke(135, 135, 135);
    for (int i=0; i<Game.GRID_COLS; i++)
      for (int j=0; j<Game.GRID_ROWS; j++)
        ellipse((100*i)+(Game.PACMAN_SIZE/2), (100*j)+(Game.PACMAN_SIZE/2), Game.DOTSIZE/2, Game.DOTSIZE/2);
  }
