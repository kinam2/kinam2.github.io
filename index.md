---
layout: landing
title: 성자의 옛길
---

<p class="hub-tagline">PD 탐구 자료를 공유하는 허브입니다.{% include hub-search.html part="bar" %}</p>

{% include hub-search.html part="results" sections="pali,waharaka,puredhamma,inquiry,reflections" hide=".hub-sections" %}

<style>
  .hub-tagline { display: flex; align-items: center; gap: .15rem; flex-wrap: wrap; }
  .hub-sections > details > summary { min-height: 44px; padding: .6rem .25rem; font-size: 18px; font-weight: 600; cursor: pointer; }
  .hub-sections > details > summary > a { color: inherit; text-decoration: none; }
  .hub-sections > details > summary > a:hover, .hub-sections > details > summary > a:focus-visible { text-decoration: underline; }
  .hub-sections ul, .hub-page ul { margin-top: .3rem; }
  .hub-sections .library-topics summary, .hub-page .library-topics summary { font-size: 16px; font-weight: 500; padding: .4rem .25rem; cursor: pointer; }
  .hub-pending { font-size: 13px; opacity: .65; }
  .hub-sections li > details > summary, .hub-page li > details > summary { cursor: pointer; }
</style>

<div class="hub-sections">
  <details name="hub-section">
    <summary><a href="{{ '/pali/' | relative_url }}" target="_blank" rel="noopener" title="빠알리 문법 새 창으로 열기">빠알리 문법</a></summary>
    {% include hub-section.html name="pali" %}
  </details>
  <details name="hub-section">
    <summary><a href="{{ '/waharaka/' | relative_url }}" target="_blank" rel="noopener" title="와하라까 테로 법문 새 창으로 열기">와하라까 테로 법문</a></summary>
    {% include hub-section.html name="waharaka" %}
  </details>
  <details name="hub-section">
    <summary><a href="{{ '/puredhamma/' | relative_url }}" target="_blank" rel="noopener" title="퓨어담마 새 창으로 열기">퓨어담마</a></summary>
    {% include hub-section.html name="puredhamma" %}
  </details>
  <details name="hub-section">
    <summary><a href="{{ '/inquiry/' | relative_url }}" target="_blank" rel="noopener" title="탐구 새 창으로 열기">탐구</a></summary>
    {% include hub-section.html name="inquiry" %}
  </details>
  <details name="hub-section">
    <summary><a href="{{ '/reflections/' | relative_url }}" target="_blank" rel="noopener" title="비유 새 창으로 열기">비유</a></summary>
    {% include hub-section.html name="reflections" %}
  </details>
</div>

