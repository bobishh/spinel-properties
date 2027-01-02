# targets: RSS::BaseListener.available_tags RSS::BaseListener.class_name RSS::BaseListener.getter RSS::BaseListener.install_class_name RSS::BaseListener.install_get_text_element RSS::BaseListener.raise_for_undefined_entity? RSS::BaseListener.register_uri RSS::BaseListener.setter RSS::BaseListener.uri_registered?
require "rss"
l = RSS::BaseListener
uri = "urn:fixture"
p [:empty, l.available_tags(uri), l.getter(uri, "sample"), l.setter(uri, "sample"), l.class_name(uri, "some-name")]
l.register_uri(uri, "sample")
l.install_class_name(uri, "sample", "CustomLabel")
l.install_get_text_element(uri, "sample", "fixture_sample")
p [:registered, l.uri_registered?(uri, "sample"), l.available_tags(uri), l.getter(uri, "sample"), l.setter(uri, "sample")]
p [:custom, l.class_name(uri, "sample"), l.raise_for_undefined_entity?]
