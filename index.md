---
layout: landing
title: 성자의 옛길
---

PD 탐구 자료를 공유하는 허브입니다.

<style>
  .hub-sections > details { border-bottom: 1px solid rgba(128,128,128,.28); }
  .hub-sections > details > summary { min-height: 44px; padding: .6rem .25rem; font-size: 18px; font-weight: 600; cursor: pointer; }
  .hub-sections ul { margin-top: .3rem; }
  .hub-sections .library-topics summary { font-size: 16px; font-weight: 500; padding: .4rem .25rem; cursor: pointer; }
  .hub-pending { font-size: 13px; opacity: .65; }
  .hub-sections li > details > summary { cursor: pointer; }
</style>

<div class="hub-sections">
  <details name="hub-section">
    <summary>빠알리 문법</summary>
    {% include library-catalog.html only="빠알리 문법" flat=true %}
  </details>
  <details name="hub-section">
    <summary>와하라까 테로 법문</summary>
    <div class="library-topics">
      {% for cd in site.data.hub.waharaka %}
      <details name="hub-waharaka">
        <summary>{{ cd.code }} <span class="hub-pending">({{ cd.items.size }})</span></summary>
        <ul>{% for item in cd.items %}<li><a href="{{ item.url }}">{{ item.title | escape }}</a></li>{% endfor %}</ul>
      </details>
      {% endfor %}
    </div>
  </details>
  <details name="hub-section">
    <summary>퓨어담마</summary>
    <ul>
      {% for part in site.data.hub.pd_parts %}{% if part.items %}<li><details name="hub-pd"><summary>{{ part.code }}({{ part.name }}) <span class="hub-pending">({{ part.items.size }})</span></summary><ul>{% for item in part.items %}<li><a href="{{ item.url }}">{{ item.title | escape }}</a></li>{% endfor %}</ul></details></li>{% else %}<li>{{ part.code }}({{ part.name }}) <span class="hub-pending">준비 중</span></li>{% endif %}{% endfor %}
    </ul>
  </details>
  <details name="hub-section">
    <summary>탐구</summary>
    {% include library-catalog.html skip="빠알리 문법" %}
  </details>
  <details name="hub-section">
    <summary>비유</summary>
    <ul>
      {% assign hub_refl = site.reflections | sort: 'date' | reverse %}
      {% for entry in hub_refl %}<li><a href="{{ entry.url | relative_url }}">{{ entry.title | escape }}</a></li>{% endfor %}
    </ul>
  </details>
</div>

<p><a href="{{ '/library/' | relative_url }}">전체 자료 검색 →</a></p>
