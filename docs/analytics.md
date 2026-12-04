# Google Analytics events and reports

The Hugo theme sends a small set of GA4 events to the measurement property configured for each site. Each site keeps its own GA4 property and reports; the shared theme keeps event names and parameters consistent.

Analytics runs only in production and honors Hugo's Google Analytics privacy settings. With `respectDoNotTrack = true`, the theme follows the browser's Do Not Track signal.

## Event catalog

| Event | Sent when | Parameters |
| --- | --- | --- |
| `navigation_click` | A visitor follows a site navigation link | `interaction_area`, `destination_type`, `destination_path` for internal links, or `destination_domain` for external links |
| `primary_cta_click` | A visitor selects a primary home page call to action | `interaction_area`, `interaction_id`, `destination_type` |
| `contact_email_click` | A visitor selects a `mailto:` link | `interaction_area`; the email address is never sent |
| `mobile_menu_open`, `mobile_menu_close` | The mobile navigation opens or closes | `theme`, `source` |
| `theme_preference_change` | A visitor changes the light/dark/system theme | `theme_mode` |
| `contact_form_start` | A visitor first focuses a contact form field | `form_type`, `form_location` |
| `contact_form_submit` | A visitor submits the contact form | `form_type`, `form_location` |
| `generate_lead` | The contact API confirms a successful submission | `form_type`, `encryption_used` |
| `contact_form_error` | A contact submission fails | `form_type`, `error_category` (`encryption`, `http`, or `network`) |
| `newsletter_form_start` | A visitor first focuses a newsletter form field | `form_type`, `form_location` |
| `newsletter_form_submit` | A visitor submits a newsletter form | `form_type`, `form_location` |
| `site_search` | A visitor searches or changes a search filter | `search_scope`, `search_action`, `result_status`, `active_filter_count` |
| `search_result_click` | A visitor opens a result from on-site search | `interaction_area`, `search_scope` |

`newsletter_form_submit` records a submission attempt. It does not mean the visitor confirmed the subscription. The theme only sends `generate_lead` after the contact API reports success.

GA4 Enhanced Measurement can also collect events such as page views, outbound clicks, downloads, and form interactions when those options are enabled on a web data stream. Avoid creating duplicate custom versions of those events.

## Keep user input out of analytics

The theme does not include search terms, form field values, message text, email addresses, or raw `mailto:` recipients in its custom event parameters. Search terms, selected filters, and pagination are stored in the page URL so search states can be shared and restored with browser back/forward. GA4 page views may therefore include a search term in `page_location`, even though the custom `site_search` event omits it. In each GA4 web stream, redact the `q` query parameter (and any other parameter that could contain personal information) if you do not want it in Analytics.

Search terms may themselves contain personal information. Visitors should avoid entering sensitive information into search. In each GA4 web stream, enable email redaction and configure URL query-parameter redaction for `q` and any other parameter that could contain personal information. Google's [data redaction guide](https://support.google.com/analytics/answer/13544947) explains the setting and its limits. Google's [PII policy](https://support.google.com/analytics/answer/6004245) prohibits sending personally identifiable information to Analytics.

## Register custom definitions

GA4 collects custom event parameters, but it does not make them available as report dimensions or metrics until they are registered. In each property, open **Admin → Custom definitions → Create custom dimension** and register the event-scoped parameters you plan to report on:

- `interaction_area`
- `interaction_id`
- `destination_type`
- `destination_domain`
- `form_type`
- `form_location`
- `error_category`
- `encryption_used`
- `search_scope`
- `search_action`
- `result_status`
- `theme_mode`
- `source`

Register `destination_path` as an event-scoped custom dimension if you want to compare clicked navigation destinations. Register `active_filter_count` as a custom metric if you want to chart the number of selected search filters. Custom definitions do not fill in historical values collected before registration.

## Reports to build

### Contact form funnel

In **Explore → Funnel exploration**, use these steps:

1. `contact_form_start`
2. `contact_form_submit`
3. `generate_lead`

Break down by `form_location` or `encryption_used`, and filter to the contact page using the built-in page path dimension. The gap between submit attempts and `generate_lead` shows requests that did not receive a successful API response. To investigate those failures, compare `contact_form_error` by `error_category`.

Mark `generate_lead` as a key event under **Admin → Events**. GA4 recommends this event for successful form submissions and includes it in lead-generation reporting.

### On-site search quality

In **Explore → Free form**, filter `event_name` to `site_search`, then use rows `search_scope` and `search_action`, columns `result_status`, and metric **Event count**. A high `no_results` count indicates that visitors are not finding matching content. Add `search_result_click` as a second event to compare search use with result selection. The custom `site_search` event omits the search term. Page views may still include `q` in `page_location`; redact it in the GA4 web stream settings if it should not be retained by Analytics.

### Navigation and calls to action

Use **Reports → Engagement → Events** to compare `navigation_click`, `primary_cta_click`, and `contact_email_click`. In an exploration, break down `primary_cta_click` by `interaction_id` and navigation activity by `interaction_area` and `destination_path`.

### Newsletter form activity

Compare `newsletter_form_start` with `newsletter_form_submit`, broken down by `form_location`. Treat this as form activity, not confirmed subscriptions. To report confirmed subscribers, use subscription counts from the newsletter service or add a confirmation event on a confirmation page that the service can reliably identify.

## Check collection

After deploying the theme release to a site, use **Realtime** or **DebugView** to confirm event names and parameter values. Verify the funnel on each separate GA4 property; custom dimensions and key-event settings are property-specific.

Google's documentation: [recommended events](https://support.google.com/analytics/answer/9267735), [event parameters](https://developers.google.com/analytics/devguides/collection/ga4/event-parameters), and [custom detail reports](https://support.google.com/analytics/answer/13844077).
