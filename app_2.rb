require 'bundler'
Bundler.require

require_relative 'lib/game'
require_relative 'lib/player'

# Message de bienvenue
puts "------------------------------------------------"
puts "|Bienvenue sur 'ILS VEULENT TOUS MA POO' !      |"
puts "|Le but du jeu est d'être le dernier survivant !|"
puts "------------------------------------------------"
puts ""

# Initialisation du joueur humain
puts "Quel est ton prénom ?"
print "> "
name = gets.chomp
user = HumanPlayer.new(name)

# Initialisation des ennemis
player1 = Player.new("Josiane")
player2 = Player.new("José")
enemies = [player1, player2]

puts ""
puts "Prépare-toi #{user.name}, tu vas affronter Josiane et José !"
puts ""

# Boucle de combat
while user.life_points > 0 && (player1.life_points > 0 || player2.life_points > 0)
  # Afficher l'état du joueur humain
  puts "----------------------------"
  user.show_state
  puts ""

  # Afficher le menu
  puts "Quelle action veux-tu effectuer ?"
  puts "a - chercher une meilleure arme"
  puts "s - chercher à se soigner"
  puts ""
  puts "attaquer un joueur en vue :"

  enemies.each_with_index do |enemy, index|
    if enemy.life_points > 0
      print "#{index} - "
      enemy.show_state
    end
  end

  puts ""
  print "> "
  choice = gets.chomp

  puts ""

  # Exécuter l'action choisie
  if choice == "a"
    user.search_weapon
  elsif choice == "s"
    user.search_health_pack
  elsif choice == "0" && player1.life_points > 0
    user.attacks(player1)
  elsif choice == "1" && player2.life_points > 0
    user.attacks(player2)
  else
    puts "Choix invalide !"
  end

  # Les ennemis ripostent
  living_enemies = enemies.select { |enemy| enemy.life_points > 0 }

  if living_enemies.any?
    puts ""
    puts "Les autres joueurs t'attaquent !"
    puts ""

    living_enemies.each do |enemy|
      enemy.attacks(user)
    end
  end

  puts ""
end

# Fin du jeu
puts "----------------------------"
puts "La partie est finie"
puts ""

if user.life_points > 0
  puts "BRAVO ! TU AS GAGNE !"
else
  puts "Loser ! Tu as perdu !"
end
