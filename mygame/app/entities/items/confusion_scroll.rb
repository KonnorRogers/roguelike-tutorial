require "app/entities/items/item"

module App
  module Entities
    module Items
      class ConfusionScroll < Item
        SPRITE = {
          transparent: {
            source_x: 32,
            source_y: 0,
            source_h: 16,
            source_w: 16,
            path: App::SPRITESHEET_EXTENSIONS_PATH
          }
        }.freeze

        NAME = "Confusion Scroll"

        def initialize(engine:, max_turns: 4)
          @engine = engine
          @max_turns = max_turns
        end

        attr_accessor :engine, :max_turns

        def initialize(engine:, max_turns:, **kwargs)
          super(engine: engine, **kwargs)
          @engine = engine
          @max_turns = max_turns
          @name = NAME
          @maximum_range = 6
          @targeting_type = :enemy
          set_sprite
        end

        def set_sprite
          sprite = SPRITE[:transparent]
          @source_x = sprite.source_x
          @source_y = sprite.source_y
          @source_h = sprite.source_h
          @source_w = sprite.source_w
          @path = sprite.path
        end

        def pickup(consumer)
          super(consumer)

          set_sprite
        end

        def drop(consumer)
          super(consumer)
          set_sprite
        end

        def use(consumer, coords)
          closest_distance = @maximum_range + 1.0
          rect = {
            x: (coords.x / TILE_SIZE).floor,
            y: (coords.y / TILE_SIZE).floor,
            w: (coords.w / TILE_SIZE).floor,
            h: (coords.h / TILE_SIZE).floor,
          }

          # @engine.dungeon.visible_entities
          target = Geometry.find_intersect_rect(rect, @engine.dungeon.visible_entities)

          if target
            @engine.game_log.log(
              "Confusion scroll used"
            )
            @engine.game_log.log(
              "#{target.type} is confused!"
            )
            @engine.floating_text.add("Confused!", entity: target, color: {r: 0, g: 0, b: 255, a: 255})
            # target.take_damage(consumer, self.damage)
            return true
          end

          false
        end
      end
    end
  end
end

