---
layout: landing
title: 성자의 옛길
subtitle: 붓다 담마 지혜로운 탐구 여정
search_sections: pali,waharaka,puredhamma,sutta,inquiry,reflections
---

{% include hub-search.html part="results" sections=page.search_sections hide=".hub-sections" %}

{% include hub-style.html %}

<div class="hub-sections hub-tree">
  <details name="hub-section">
    <summary><a href="{{ '/pali/' | relative_url }}">빠알리 문법</a></summary>
    <div class="hub-branch">
    {% include hub-section.html name="pali" %}
    </div>
  </details>
  <details name="hub-section">
    <summary><a href="{{ '/waharaka/' | relative_url }}">와하라까 테로 법문</a></summary>
    <div class="hub-branch">
    {% include hub-section.html name="waharaka" %}
    </div>
  </details>
  <details name="hub-section">
    <summary><a href="{{ '/puredhamma/' | relative_url }}">퓨어담마</a></summary>
    <div class="hub-branch">
    {% include hub-section.html name="puredhamma" %}
    </div>
  </details>
  <details name="hub-section">
    <summary><a href="{{ '/sutta/' | relative_url }}">경전해설</a></summary>
    <div class="hub-branch">
    {% include hub-section.html name="sutta" %}
    </div>
  </details>
  <details name="hub-section">
    <summary><a href="{{ '/inquiry/' | relative_url }}">탐구</a></summary>
    <div class="hub-branch">
    {% include hub-section.html name="inquiry" %}
    </div>
  </details>
  <details name="hub-section">
    <summary><a href="{{ '/reflections/' | relative_url }}">비유</a></summary>
    <div class="hub-branch">
    {% include hub-section.html name="reflections" %}
    </div>
  </details>
</div>
