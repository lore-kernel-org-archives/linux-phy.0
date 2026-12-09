Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E728160A5BE5
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 16:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WDeN3cOX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9xpWsSn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VjSR7L8L89uf+WcFi3+hg0H7Xe49osBhMKbgna/B09E=; b=WDeN3cOXCCBWqumnqE6GYkY3TZ
	d5fUR4z94z3MUeNCaAacmHbxvRi+4n005Qi26KATwicDoEigqpyZpKovIHenE/h8GozzpPZkGTXOz
	rwiYqCyxxslNj/d9FPIyXwp92ad8dSAtZlvVhMGCzhY5DanAoPb7kQXtimK+9Rvm0PkoOCrNk91kl
	Bts90TZPSovAVJx8kegkXzAzPke0YisjmJ7mWw3SKBtsplO4B9wywxsN39MErC+7yMKGeU3gea51n
	Xqs8ahQdEM8ZmydDX+TyHYaZljqUySpQLZjVlkxxTDRZlacC9EWTX945XiZHFzGZTMhWR5290pJTM
	xsud6T0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKjU-0000000CfkE-2HGt;
	Wed, 09 Dec 2026 16:41:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKjR-0000000Cffq-3eTC
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 16:41:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C7714573F
	for <linux-phy@lists.infradead.org>; Wed,  9 Dec 2026 16:41:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47BF21F00ADD
	for <linux-phy@lists.infradead.org>; Wed,  9 Dec 2026 16:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834489;
	bh=qXWixBRXbDaFujgjf0szSWjaJXicb+PmlhI0J/z0Cpw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c9xpWsSnp9acF98Wr1QvSmo6RoGYZZfQr9exYQK6/B5SsB+fJH7HIwhkZz0UQLGdd
	 OSswjcSOHmumqa9HRPbTk9CmUakeQ6g+e1Jv9RrLJWOSwFAiP8Wh2rzoxmma46Wzya
	 SY5E6BbQhk2Sq1YQpdbTVcQWfCSNzVk/0xojRJVQiRQkYfk1ZGEySpPX2Tdqxe+EdH
	 hMi02fn+2Pg8pe82DLJwzm9wO1hbzYUyxDoi0M13zWhF+1TdhEbeEt/ZS/TH4JVKH6
	 Nh8aUopqgCG9dF5LKbQlDrTCudZLrqnyFe45sPh34OPYtzHnPK1Z3YVS1zLWgx1IRT
	 YQ//7UY4jvlXQ==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1538447a12.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 08:41:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGdWze6tHTGcxKRxx3PcgYadd79pdwL3j7PFAdPp8pOsB8un/4wqey15q1Bl3t9JwPUBY1GmWmxxgk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHiMvaC4WbF/TIZqPpkdsWYoQxIh7/1YLugDYYrws7d5kSocJ0B
	692365isFGKXllxhkFLSJIR9qGYkNQXrVou8CQBa8gTrZgvxSKi5UQ5xgFPtQhYiw7bgX1AhF9e
	eQ57vMLyhj0GR5tlfQ/hQ76urCG+//g==
X-Received: by 2002:a05:6402:c4c6:20b0:6bc:9242:fa69 with SMTP id
 4fb4d7f45d1cf-6be65f95e74mr1490904a12.31.1796834487838; Wed, 09 Dec 2026
 08:41:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com> <20261209163901.GA3115511-robh@kernel.org>
In-Reply-To: <20261209163901.GA3115511-robh@kernel.org>
From: Rob Herring <robh@kernel.org>
Date: Wed, 9 Dec 2026 10:41:15 -0600
X-Gmail-Original-Message-ID: <CAL_JsqJOWY2WtVDu6G9QAfKHcMj=KzFfp9jwOdS3LbABzhp3pA@mail.gmail.com>
X-Gm-Features: Aa3M54qD95medveaPUjGFwO6PFiVB8iUvZzV_xQk8PQSuxMX7ObfhBMtjs6nr4Q
Message-ID: <CAL_JsqJOWY2WtVDu6G9QAfKHcMj=KzFfp9jwOdS3LbABzhp3pA@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add
 vdda-refgen and refgen supply properties
To: Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
	Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgOSwgMjAyNiBhdCAxMDozOeKAr0FNIFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5l
bC5vcmc+IHdyb3RlOgo+Cj4gT24gV2VkLCBEZWMgMDksIDIwMjYgYXQgMDM6Mjg6MzRBTSAtMDgw
MCwgUWlhbmcgWXUgd3JvdGU6Cj4gPiBGcm9tOiBaaXl1ZSBaaGFuZyA8eml5dWUuemhhbmdAb3Nz
LnF1YWxjb21tLmNvbT4KPiA+Cj4gPiBRQ1M4MzAwIGFuZCBTQTg3NzVwIFBDSWUgUEhZcyByZXF1
aXJlIGRlZGljYXRlZCB2ZGRhLXJlZmdlbjBwOSwKPiA+IHZkZGEtcmVmZ2VuMXAyIHN1cHBsaWVz
IGZvciBQSFkgYW5kIHJlZmdlbiBzdXBwbGllcyBmb3IgUVJFRiB0byBwcm92aWRlIGEKPiA+IHN0
YWJsZSByZWZlcmVuY2UgY2xvY2suIFdpdGhvdXQgdGhlc2Ugc3VwcGxpZXMsIHRoZSBQQ0llIFBI
WXMgY2Fubm90IHdvcmsKPiA+IHByb3Blcmx5LiBNYXJrIHRoZW0gYXMgcmVxdWlyZWQgZm9yIHRo
ZSBhZmZlY3RlZCBjb21wYXRpYmxlcyBldmVuIHRob3VnaAo+ID4gaXQgYnJlYWtzIEFCSS4KPiA+
Cj4gPiB2ZGRhLXJlZmdlbiotc3VwcGx5IGlzIHJlcXVpcmVkIGZvciBhbGwgdGhyZWUgUUNTODMw
MCBhbmQgU0E4Nzc1cCBQSFkKPiA+IGNvbXBhdGlibGVzLiByZWZnZW4tc3VwcGx5IGlzIHJlcXVp
cmVkIGZvciBRQ1M4MzAwIG9ubHksIGFzIGEgd29ya2Fyb3VuZAo+ID4gZm9yIGEgaGFyZHdhcmUg
aXNzdWUgd2hlcmUgUVJFRiBhY3R1YWxseSBkZXBlbmRzIG9uIHJlZmdlbjMgcmF0aGVyIHRoYW4K
PiA+IHJlZmdlbjIgYXMgZG9jdW1lbnRlZCwgc28gdGhlIFBIWSBkcml2ZXIgdm90ZXMgZm9yIHJl
ZmdlbjMgZGlyZWN0bHkgdmlhCj4gPiB0aGlzIHN1cHBseS4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5
OiBaaXl1ZSBaaGFuZyA8eml5dWUuemhhbmdAb3NzLnF1YWxjb21tLmNvbT4KPiA+IFJldmlld2Vk
LWJ5OiBLcnp5c3p0b2YgS296bG93c2tpIDxrcnp5c3p0b2Yua296bG93c2tpQG9zcy5xdWFsY29t
bS5jb20+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBRaWFuZyBZdSA8cWlhbmcueXVAb3NzLnF1YWxjb21t
LmNvbT4KPiA+IC0tLQo+ID4gVGhpcyBwYXRjaCBkZXBlbmRzIG9uCj4gPiBbUEFUQ0ggdjMgMS82
XSBkdC1iaW5kaW5nczogcGh5OiBxY29tLHNjODI4MHhwLXFtcC1wY2llLXBoeTogQWRkIHFjczgz
MDAgMTYgR1QvcyBQSFkKPiA+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTExNC1t
b25hY29fZXAtdjMtMS03ZmUyMjdjZGZhYzBAb3NzLnF1YWxjb21tLmNvbS8KPgo+IEFsc28sIHBs
ZWFzZSBlbnN1cmUgdGhpcyBwYXRjaCBpcyBlaXRoZXIgbWVyZ2VkIHdpdGggdGhlIC5kdHMgY2hh
bmdlcyBvcgo+IGFmdGVyIHRoZSAuZHRzIGNoYW5nZXMgYXJlIGluIG5leHQuIE90aGVyd2lzZSwg
dHJhbnNjaWVudCB3YXJuaW5ncy4KCkFjdHVhbGx5LCBtZXJnaW5nIHRvZ2V0aGVyIGlzIHRoZSBv
bmx5IHRoaW5nIHRoYXQgd29ya3MgYmVjYXVzZSBpdCdzCm5ldyBwcm9wZXJ0aWVzIGFkZGVkIHRv
by4KClJvYgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcGh5Cg==
