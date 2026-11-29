require "app/entities/entity.rb"

module App
  module Entities
    module Items
      class Item < Entity
        attr_accessor :name, :targeting_type

        def initialize(*args, **kwargs, &block)
          super(*args, **kwargs, &block)
          @item = kwargs.item || true
          @collideable = kwargs.collideable || false
          @targeting_type = kwargs.targeting_type || nil
          @w ||= kwargs.w || 1
          @h ||= kwargs.h || 1
        end

        def pickup(consumer)
          @engine.dungeon.entities.delete(self)

          if consumer == @engine.player
            @engine.game_log.log("You picked up " + self.name)
          end
        end

        def drop(consumer)
          @x = consumer.x
          @y = consumer.y
          @engine.dungeon.entities << self
        end

        def throw(consumer)
        end

        def use(consumer, target = nil)
        end

        def dead?
          false
        end
      end
    end
  end
end
