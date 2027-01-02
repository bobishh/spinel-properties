# targets: RSS::ITunesItemModel.append_features RSS::ImageFaviconModel.append_features RSS::ImageItemModel.append_features RSS::Maker::AtomPersonConstructBase.append_features RSS::Maker::AtomTextConstructBase.append_features RSS::Maker::ContentModel.append_features RSS::Maker::DublinCoreModel.append_features RSS::Maker::ITunesChannelModel.append_features RSS::Maker::ITunesItemModel.append_features RSS::Maker::ImageFaviconModel.append_features
require "rss"
class FeedFixture0 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::ITunesItemModel.append_features(FeedFixture0)
p [RSS::ITunesItemModel, FeedFixture0.include?(RSS::ITunesItemModel), FeedFixture0.need_initialize_variables.size, FeedFixture0.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture1 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::ImageFaviconModel.append_features(FeedFixture1)
p [RSS::ImageFaviconModel, FeedFixture1.include?(RSS::ImageFaviconModel), FeedFixture1.need_initialize_variables.size, FeedFixture1.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture2 < RSS::Element
  ELEMENTS = []
  NSPOOL = {}
end
RSS::ImageItemModel.append_features(FeedFixture2)
p [RSS::ImageItemModel, FeedFixture2.include?(RSS::ImageItemModel), FeedFixture2.need_initialize_variables.size, FeedFixture2.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture3 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::AtomPersonConstructBase.append_features(FeedFixture3)
p [RSS::Maker::AtomPersonConstructBase, FeedFixture3.include?(RSS::Maker::AtomPersonConstructBase), FeedFixture3.need_initialize_variables.size, FeedFixture3.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture4 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::AtomTextConstructBase.append_features(FeedFixture4)
p [RSS::Maker::AtomTextConstructBase, FeedFixture4.include?(RSS::Maker::AtomTextConstructBase), FeedFixture4.need_initialize_variables.size, FeedFixture4.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture5 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::ContentModel.append_features(FeedFixture5)
p [RSS::Maker::ContentModel, FeedFixture5.include?(RSS::Maker::ContentModel), FeedFixture5.need_initialize_variables.size, FeedFixture5.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture6 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::DublinCoreModel.append_features(FeedFixture6)
p [RSS::Maker::DublinCoreModel, FeedFixture6.include?(RSS::Maker::DublinCoreModel), FeedFixture6.need_initialize_variables.size, FeedFixture6.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture7 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::ITunesChannelModel.append_features(FeedFixture7)
p [RSS::Maker::ITunesChannelModel, FeedFixture7.include?(RSS::Maker::ITunesChannelModel), FeedFixture7.need_initialize_variables.size, FeedFixture7.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture8 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::ITunesItemModel.append_features(FeedFixture8)
p [RSS::Maker::ITunesItemModel, FeedFixture8.include?(RSS::Maker::ITunesItemModel), FeedFixture8.need_initialize_variables.size, FeedFixture8.instance_methods(false).map(&:to_s).sort.take(4)]
class FeedFixture9 < RSS::Maker::Base
  ELEMENTS = []
  NSPOOL = {}
end
RSS::Maker::ImageFaviconModel.append_features(FeedFixture9)
p [RSS::Maker::ImageFaviconModel, FeedFixture9.include?(RSS::Maker::ImageFaviconModel), FeedFixture9.need_initialize_variables.size, FeedFixture9.instance_methods(false).map(&:to_s).sort.take(4)]
