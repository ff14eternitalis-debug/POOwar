require 'bundler'
Bundler.require

require_relative 'lib/game'
require_relative 'lib/player'

# Message de bienvenue
puts "------------------------------------------------"
puts "|Bienvenue sur 'ILS VEULENT TOUS MA POO' !      |"
puts "|Le but du jeu est d'être le dernier survivant !|"
puts "|         Version 3.0 - 10 ennemis !            |"
puts "------------------------------------------------"
puts ""

# Initialisation du joueur humain
puts "Quel est ton prénom ?"
print "> "
name = gets.chomp

# Création de la partie
my_game = Game.new(name)

puts ""
puts "Prépare-toi #{my_game.human_player.name}, tu vas affronter 10 ennemis !"
puts "Ils vont arriver petit à petit... Bonne chance !"
puts ""

# Boucle de jeu
while my_game.is_still_ongoing?
  puts "=============================="

  # Arrivée de nouveaux ennemis
  my_game.new_players_in_sight

  puts ""

  # Afficher l'état du jeu
  my_game.show_players

  # Afficher le menu
  my_game.menu

  puts ""
  print "> "
  choice = gets.chomp

  puts ""

  # Exécuter l'action choisie
  my_game.menu_choice(choice)

  # Les ennemis ripostent (seulement s'il y en a en vue)
  if my_game.enemies_in_sight.length > 0
    my_game.enemies_attack
  end

  puts ""
end

# Fin du jeu
my_game.game_end
