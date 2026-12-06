require "app/entities/entity"
require "app/entities/mixins/fighter"
module App
  module Entities
    class Player < Entity
      include Mixins::Fighter

      attr_accessor :type, :entity_type, :viewed

      def initialize(...)
        super(...)
        @primitive_marker = :sprite
        @w ||= 1
        @h ||= 1

        @health = 5
        @max_health = 5
        @power = 400
        @defense = 2
        @speed = 1

        @entity_type = :player
        @type = :player
        @viewed = true
        @movement_cost = 0
        @max_inventory_size = 25
        @inventory = Array.new(@max_inventory_size)
        set_sprite
      end

      def attack(entity:)
        if entity.is_a?(Enemy)
          damage = entity.take_damage(self, @power, type: :normal)

          entity = @engine.scale_for_screen(entity.serialize)
          @engine.floating_text.add("#{damage}", entity: entity, color: {r: 255, g: 255, b: 255, a: 255})

          puts entity
          if damage > 0
            @engine.game_log.log("You hit #{entity.type} for #{damage}", type: :enemy_hit)
          else
            @engine.game_log.log("You hit #{entity.type}, but it does no damage.", type: :enemy_hit)
          end

          true
        else
          false
        end
      end

      def health=(val)
        super(val)
        set_sprite
      end

      def set_sprite
        if dead?
          @source_x = 391
          @source_y = 204
        else
          @source_x = 306
          @source_y = 204
        end

        @source_h = 16
        @source_w = 16
        @path = App::SPRITESHEET_PATH
      end
    end
  end
end
