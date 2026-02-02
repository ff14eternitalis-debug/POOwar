# Classe Game - Version 3.0
# Gère l'ensemble du jeu : joueur humain, ennemis, et déroulement

class Game
  attr_accessor :human_player, :enemies_in_sight, :players_left

  def initialize(name)
    @human_player = HumanPlayer.new(name)
    @enemies_in_sight = []
    @players_left = 10
  end

  def kill_player(player)
    @enemies_in_sight.delete(player)
    @players_left -= 1
  end

  def is_still_ongoing?
    @human_player.life_points > 0 && @players_left > 0
  end

  def show_players
    @human_player.show_state
    puts "Il reste #{@players_left} ennemis à éliminer."
    puts "#{@enemies_in_sight.length} ennemi(s) en vue."
  end

  def menu
    puts ""
    puts "Quelle action veux-tu effectuer ?"
    puts "a - chercher une meilleure arme"
    puts "s - chercher à se soigner"
    puts ""
    puts "attaquer un joueur en vue :"

    @enemies_in_sight.each_with_index do |enemy, index|
      if enemy.life_points > 0
        print "#{index} - "
        enemy.show_state
      end
    end
  end

  def menu_choice(choice)
    if choice == "a"
      @human_player.search_weapon
    elsif choice == "s"
      @human_player.search_health_pack
    else
      # Essayer de convertir en index pour attaquer
      index = choice.to_i
      if index >= 0 && index < @enemies_in_sight.length
        target = @enemies_in_sight[index]
        if target.life_points > 0
          @human_player.attacks(target)
          # Si l'ennemi est mort, on le supprime
          if target.life_points <= 0
            kill_player(target)
          end
        else
          puts "Cet ennemi est déjà mort !"
        end
      else
        puts "Choix invalide !"
      end
    end
  end

  def enemies_attack
    puts ""
    puts "Les ennemis t'attaquent !"
    puts ""

    @enemies_in_sight.each do |enemy|
      if enemy.life_points > 0
        enemy.attacks(@human_player)
      end
    end
  end

  def game_end
    puts "----------------------------"
    puts "La partie est finie"
    puts ""

    if @human_player.life_points > 0
      puts "BRAVO ! TU AS GAGNE !"
    else
      puts "Loser ! Tu as perdu !"
    end
  end

  def new_players_in_sight
    # Si tous les ennemis sont déjà en vue
    if @enemies_in_sight.length >= @players_left
      puts "Tous les joueurs sont déjà en vue."
      return
    end

    dice = rand(1..6)

    if dice == 1
      puts "Aucun nouvel ennemi en vue..."
    elsif dice >= 2 && dice <= 4
      # 1 nouvel ennemi arrive
      add_enemy
      puts "Un nouvel ennemi arrive !"
    else # dice == 5 ou 6
      # 2 nouveaux ennemis arrivent (si possible)
      enemies_to_add = [2, @players_left - @enemies_in_sight.length].min
      enemies_to_add.times { add_enemy }
      puts "#{enemies_to_add} nouveaux ennemis arrivent !"
    end
  end

  private

  def add_enemy
    random_id = rand(1000..9999)
    new_enemy = Player.new("joueur_#{random_id}")
    @enemies_in_sight << new_enemy
  end
end
