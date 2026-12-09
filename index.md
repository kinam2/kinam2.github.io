---
layout: landing
title: 성자의 옛길
---

<p class="hub-tagline">PD 탐구 자료를 공유하는 <span class="hub-nowrap">허브입니다.{% include hub-search.html part="button" %}</span>{% include hub-search.html part="input" %}</p>

{% include hub-search.html part="results" sections="pali,waharaka,puredhamma,inquiry,reflections" hide=".hub-sections" %}

{% include hub-style.html %}
<style>
  .hub-tagline .hub-nowrap { white-space: nowrap; }
  .hub-tagline .hub-search-input { margin-left: .2rem; }
</style>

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
