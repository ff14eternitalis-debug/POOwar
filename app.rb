require 'bundler'
Bundler.require

require_relative 'lib/game'
require_relative 'lib/player'

# Création des 2 joueurs
player1 = Player.new("Josiane")
player2 = Player.new("José")

# Boucle de combat
while player1.life_points > 0 && player2.life_points > 0
  # Affichage de l'état des joueurs
  puts ""
  puts "Voici l'état de nos joueurs :"
  player1.show_state
  player2.show_state

  # Phase d'attaque
  puts ""
  puts "Passons à la phase d'attaque :"

  # Josiane attaque José
  player1.attacks(player2)

  # Si José est mort, on sort de la boucle
  if player2.life_points <= 0
    break
  end

  # José attaque Josiane
  player2.attacks(player1)
end
