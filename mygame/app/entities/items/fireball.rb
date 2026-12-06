require "app/entities/items/item"

module App
  module Entities
    module Items
      class Fireball < Item
        SPRITE = {
          transparent: {
            source_x: 255,
            source_y: 187,
            source_h: 16,
            source_w: 16,
            path: "sprites/kenney_1-bit-pack/tilesheet/colored-transparent.png",
          }
        }.freeze

        NAME = "Fireball"

        def initialize(engine:)
          @engine = engine
        end

        attr_accessor :engine, :radius

        def initialize(engine:, **kwargs)
          super(engine: engine, **kwargs)
          @engine = engine
          @name = NAME
          @maximum_range = 8
          @targeting_type = :coordinate
          @damage = 2
          @radius = 1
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

        def can_use?(consumer, target)
          return false if !target

          distance = consumer.distance_from(x: target.x, y: target.y)

          return false if distance > @maximum_range

          true
        end

        def use(consumer, target)
          return false if !can_use?(consumer, target)

          if target
            @engine.game_log.log(
              "Used #{@name}!"
            )

            # entity = @engine.scale_for_screen(target.serialize)
            # @engine.floating_text.add("Confused!!", entity: entity, color: {r: 0, g: 0, b: 255, a: 255})
            # Look for entities hit by fireball
            rect = target.merge({
              x: target.x - @radius,
              y: target.y - @radius,
              w: target.w + (@radius * 2),
              h: target.h + (@radius * 2),
            })
            entities = Geometry.find_all_intersect_rect(rect, @engine.dungeon.visible_entities)

            entities.each do |e|
              next if e.dead?
              next if e.item?

              damage = e.take_damage(consumer, @damage, type: :fire)
              if @engine.player == e
                @engine.game_log.log(
                  "You are engulfed in a fiery explosion, taking #{damage} damage!"
                )
              else
                @engine.game_log.log(
                  "The #{e.type} is engulfed in a fiery explosion, taking #{damage} damage!"
                )
              end
            end


            return true
          end

          false
        end
      end
    end
  end
end

