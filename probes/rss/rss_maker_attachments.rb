# targets: RSS::Maker::DublinCoreModel.install_dublin_core RSS::Maker::ImageFaviconModel.install_image_favicon RSS::Maker::ImageItemModel.install_image_item RSS::Maker::TaxonomyTopicModel.install_taxo_topic RSS::Maker::TaxonomyTopicsModel.install_taxo_topics
require "rss"
class ChannelFixture < RSS::Maker::ChannelBase; end
class ItemFixture < RSS::Maker::ItemsBase::ItemBase; end
class RootFixture < RSS::Maker::RSSBase; end
RSS::Maker::DublinCoreModel.install_dublin_core(ChannelFixture)
RSS::Maker::ImageFaviconModel.install_image_favicon(ChannelFixture)
RSS::Maker::ImageItemModel.install_image_item(ItemFixture)
RSS::Maker::TaxonomyTopicModel.install_taxo_topic(RootFixture)
RSS::Maker::TaxonomyTopicsModel.install_taxo_topics(ChannelFixture)
p [:channel, ChannelFixture::DublinCoreTitles, ChannelFixture::ImageFavicon, ChannelFixture::TaxonomyTopics]
p [:nested, ItemFixture::ImageItem, RootFixture::TaxonomyTopics]
