{{
  open_graph({
    twitter_id: theme.twitter,
    google_plus: theme.google_plus,
    fb_admins: theme.fb_admins,
    fb_app_id: theme.fb_app_id
  })
}}

{% if theme.rss === '' and config.feed and config.feed.path %}
  {% set theme.rss = config.feed.path %}
{% endif %}
{% if theme.rss %}
  <link rel="alternate" href="{{ url_for(theme.rss) }}" title="{{ title }}" type="application/atom+xml" />
{% endif %}

{# Canonical, good for google search engine (SEO) : https://support.google.com/webmasters/answer/139066 #}
{% if theme.canonical %}
  <link rel="canonical" href="{{ config.url }}/{{ page.canonical_path.replace('index.html', '') }}"/>
{% endif %}

{# Exports some front-matter variables to Front-End #}
<script type="text/javascript" id="page.configurations">
  CONFIG.page = {
    sidebar: {{ page.sidebar | json_encode }},
  };
</script>

{% if page.layout === 'post' %}
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "BlogPosting",
  "headline": {{ page.title | json_encode }},
  "description": {{ page.description | json_encode }},
  "datePublished": {{ page.date.toISOString() | json_encode }},
  "dateModified": {{ page.updated.toISOString() | json_encode }},
  "inLanguage": {{ config.language | json_encode }},
  "author": {
    "@type": "Person",
    "name": {{ config.author | json_encode }},
    "url": {{ (config.url + '/about/') | json_encode }}
  },
  "mainEntityOfPage": {{ (config.url + '/' + page.canonical_path.replace('index.html', '')) | json_encode }}
}
</script>
{% elif is_home() %}
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "WebSite",
  "name": {{ config.title | json_encode }},
  "url": {{ (config.url + '/') | json_encode }},
  "description": {{ config.description | json_encode }},
  "author": {
    "@type": "Person",
    "name": {{ config.author | json_encode }},
    "jobTitle": "Senior Staff Engineer",
    "worksFor": { "@type": "Organization", "name": "Alibaba Cloud" },
    "url": {{ (config.url + '/about/') | json_encode }}
  }
}
</script>
{% elif page.canonical_path === 'about/index.html' %}
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "Person",
  "name": {{ config.author | json_encode }},
  "jobTitle": "Senior Staff Engineer",
  "worksFor": { "@type": "Organization", "name": "Alibaba Cloud" },
  "url": {{ (config.url + '/about/') | json_encode }},
  "sameAs": ["https://github.com/ceshihao"]
}
</script>
{% endif %}
