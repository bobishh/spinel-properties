# targets: RSS::Maker::ImageItemModel.append_features RSS::Maker::SlashModel.append_features RSS::Maker::SyndicationModel.append_features RSS::Maker::TaxonomyTopicModel.append_features RSS::Maker::TaxonomyTopicsModel.append_features RSS::Maker::TrackBackModel.append_features RSS::RSS09.append_features RSS::RSS10.append_features RSS::SlashModel.append_features RSS::SyndicationModel.append_features
require "rss"
class FeedFixture0 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::ImageItemModel.append_features(FeedFixture0)
p [RSS::Maker::ImageItemModel, FeedFixture0.include?(RSS::Maker::ImageItemModel), FeedFixture0.need_initialize_variables.size, FeedFixture0.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture1 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::SlashModel.append_features(FeedFixture1)
p [RSS::Maker::SlashModel, FeedFixture1.include?(RSS::Maker::SlashModel), FeedFixture1.need_initialize_variables.size, FeedFixture1.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture2 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::SyndicationModel.append_features(FeedFixture2)
p [RSS::Maker::SyndicationModel, FeedFixture2.include?(RSS::Maker::SyndicationModel), FeedFixture2.need_initialize_variables.size, FeedFixture2.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture3 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::TaxonomyTopicModel.append_features(FeedFixture3)
p [RSS::Maker::TaxonomyTopicModel, FeedFixture3.include?(RSS::Maker::TaxonomyTopicModel), FeedFixture3.need_initialize_variables.size, FeedFixture3.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture4 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::TaxonomyTopicsModel.append_features(FeedFixture4)
p [RSS::Maker::TaxonomyTopicsModel, FeedFixture4.include?(RSS::Maker::TaxonomyTopicsModel), FeedFixture4.need_initialize_variables.size, FeedFixture4.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture5 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::TrackBackModel.append_features(FeedFixture5)
p [RSS::Maker::TrackBackModel, FeedFixture5.include?(RSS::Maker::TrackBackModel), FeedFixture5.need_initialize_variables.size, FeedFixture5.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture6 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::RSS09.append_features(FeedFixture6)
p [RSS::RSS09, FeedFixture6.include?(RSS::RSS09), FeedFixture6.need_initialize_variables.size, FeedFixture6.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture7 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::RSS10.append_features(FeedFixture7)
p [RSS::RSS10, FeedFixture7.include?(RSS::RSS10), FeedFixture7.need_initialize_variables.size, FeedFixture7.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture8 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::SlashModel.append_features(FeedFixture8)
p [RSS::SlashModel, FeedFixture8.include?(RSS::SlashModel), FeedFixture8.need_initialize_variables.size, FeedFixture8.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture9 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::SyndicationModel.append_features(FeedFixture9)
p [RSS::SyndicationModel, FeedFixture9.include?(RSS::SyndicationModel), FeedFixture9.need_initialize_variables.size, FeedFixture9.instance_methods(false).map(&:to_s).sort.take(4)]
