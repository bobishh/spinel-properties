# targets: RSS::Atom::CommonModel.append_features RSS::Atom::ContentModel.append_features RSS::Atom::DateConstruct.append_features RSS::Atom::PersonConstruct.append_features RSS::Atom::TextConstruct.append_features RSS::Atom::URIContentModel.append_features RSS::BaseDublinCoreModel#append_features RSS::BaseTrackBackModel#append_features RSS::ContentModel.append_features RSS::ITunesChannelModel.append_features
require "rss"
class FeedFixture0 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Atom::CommonModel.append_features(FeedFixture0)
p [RSS::Atom::CommonModel, FeedFixture0.include?(RSS::Atom::CommonModel), FeedFixture0.need_initialize_variables.size, FeedFixture0.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture1 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Atom::ContentModel.append_features(FeedFixture1)
p [RSS::Atom::ContentModel, FeedFixture1.include?(RSS::Atom::ContentModel), FeedFixture1.need_initialize_variables.size, FeedFixture1.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture2 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Atom::DateConstruct.append_features(FeedFixture2)
p [RSS::Atom::DateConstruct, FeedFixture2.include?(RSS::Atom::DateConstruct), FeedFixture2.need_initialize_variables.size, FeedFixture2.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture3 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Atom::PersonConstruct.append_features(FeedFixture3)
p [RSS::Atom::PersonConstruct, FeedFixture3.include?(RSS::Atom::PersonConstruct), FeedFixture3.need_initialize_variables.size, FeedFixture3.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture4 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Atom::TextConstruct.append_features(FeedFixture4)
p [RSS::Atom::TextConstruct, FeedFixture4.include?(RSS::Atom::TextConstruct), FeedFixture4.need_initialize_variables.size, FeedFixture4.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture5 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Atom::URIContentModel.append_features(FeedFixture5)
p [RSS::Atom::URIContentModel, FeedFixture5.include?(RSS::Atom::URIContentModel), FeedFixture5.need_initialize_variables.size, FeedFixture5.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture6 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::DublinCoreModel.append_features(FeedFixture6)
p [RSS::DublinCoreModel, FeedFixture6.include?(RSS::DublinCoreModel), FeedFixture6.need_initialize_variables.size, FeedFixture6.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture7 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::TrackBackModel20.append_features(FeedFixture7)
p [RSS::TrackBackModel20, FeedFixture7.include?(RSS::TrackBackModel20), FeedFixture7.need_initialize_variables.size, FeedFixture7.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture8 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::ContentModel.append_features(FeedFixture8)
p [RSS::ContentModel, FeedFixture8.include?(RSS::ContentModel), FeedFixture8.need_initialize_variables.size, FeedFixture8.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture9 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::ITunesChannelModel.append_features(FeedFixture9)
p [RSS::ITunesChannelModel, FeedFixture9.include?(RSS::ITunesChannelModel), FeedFixture9.need_initialize_variables.size, FeedFixture9.instance_methods(false).map(&:to_s).sort.take(4)]
