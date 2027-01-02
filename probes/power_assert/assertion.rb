# targets: PowerAssert.app_caller_locations PowerAssert.app_context? PowerAssert.configuration PowerAssert.configure PowerAssert.start
require "power_assert"
p PowerAssert.configuration.class
PowerAssert.configure { |c| p c.class }
p [PowerAssert.app_context?,PowerAssert.app_caller_locations.class]
PowerAssert.start(-> { 2 + 2 == 4 }) { |pa| p pa.yield }
