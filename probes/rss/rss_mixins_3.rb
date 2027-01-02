# targets: RSS::TaxonomyTopicModel.append_features RSS::TaxonomyTopicsModel.append_features
require "rss"
class FeedFixture0 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::TaxonomyTopicModel.append_features(FeedFixture0)
p [RSS::TaxonomyTopicModel, FeedFixture0.include?(RSS::TaxonomyTopicModel), FeedFixture0.need_initialize_variables.size, FeedFixture0.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture1 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::TaxonomyTopicsModel.append_features(FeedFixture1)
p [RSS::TaxonomyTopicsModel, FeedFixture1.include?(RSS::TaxonomyTopicsModel), FeedFixture1.need_initialize_variables.size, FeedFixture1.instance_methods(false).map(&:to_s).sort.take(4)]
