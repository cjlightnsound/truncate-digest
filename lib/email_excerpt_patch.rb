# frozen_string_literal: true

module UserNotificationsHelper
  def email_excerpt(html_arg, post = nil)
    html = (first_paragraphs_from(html_arg) || html_arg).to_s
    result = PrettyText.format_for_email(html, post).html_safe
    max_length = SiteSetting.digest_post_truncation_length
    ActionController::Base.helpers.strip_tags(result).truncate(max_length, separator: ' ', omission: '...').html_safe
  end
end