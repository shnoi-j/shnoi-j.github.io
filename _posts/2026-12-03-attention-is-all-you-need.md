---
title: "[논문 요약] Attention Is All You Need"
date: 2026-12-03 22:00:00 +0900
categories: [Paper Review, NLP]
tags: [transformer, attention, seq2seq]
math: true
pin: true
---

> **논문**: [Attention Is All You Need](https://arxiv.org/abs/1706.03762)  
> **저자**: Vaswani et al.  
> **학회**: NeurIPS 2017
{: .prompt-info }

> 이 글은 블로그 형식을 보여주기 위한 **예시 글**입니다. 자유롭게 수정하거나 삭제하세요.
{: .prompt-tip }

## TL;DR

RNN/CNN 없이 **self-attention만으로** 시퀀스 변환 모델(Transformer)을 구성해, 병렬화가 쉬우면서도 기계 번역에서 당시 최고 성능을 달성했다.

## 문제 정의 (Motivation)

- RNN 기반 seq2seq는 순차 계산 때문에 **병렬화가 어렵고**, 긴 문장에서 먼 토큰 간 의존성을 학습하기 어렵다.
- 어텐션은 이미 RNN의 보조 장치로 쓰이고 있었는데, 그렇다면 **어텐션만으로 충분하지 않을까?**

## 핵심 아이디어 (Method)

### Scaled Dot-Product Attention

$$
\mathrm{Attention}(Q, K, V) = \mathrm{softmax}\!\left(\frac{QK^\top}{\sqrt{d_k}}\right) V
$$

- $$\sqrt{d_k}$$로 나누는 이유: $$d_k$$가 크면 내적 값이 커져 softmax 기울기가 매우 작아지기 때문.

### Multi-Head Attention

$$
\mathrm{MultiHead}(Q,K,V) = \mathrm{Concat}(\mathrm{head}_1, \dots, \mathrm{head}_h) W^O
$$

서로 다른 표현 부분공간에서 동시에 정보를 볼 수 있게 한다.

### 기타 구성 요소

- **Positional Encoding**: 순서 정보가 없으므로 sin/cos 기반 위치 인코딩을 더한다.
- **Residual + LayerNorm**, **Position-wise FFN**
- Encoder 6층, Decoder 6층 구조

## 실험 결과 (Experiments)

| 모델 | WMT14 EN-DE (BLEU) | WMT14 EN-FR (BLEU) |
| ---- | :----------------: | :----------------: |
| 기존 최고 (앙상블 포함) | 26.36 | 41.29 |
| **Transformer (big)** | **28.4** | **41.8** |

학습 비용도 기존 모델 대비 크게 줄었다.

## 한계 및 생각 (Thoughts)

- 시퀀스 길이 $$n$$에 대해 self-attention의 연산량이 $$O(n^2)$$ → 긴 입력에 부담 (이후 효율적 어텐션 연구로 이어짐).
- 이후 BERT, GPT 등 거의 모든 대규모 모델의 기반이 된 논문.

## 참고 자료

- [arXiv 1706.03762](https://arxiv.org/abs/1706.03762)
