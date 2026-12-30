Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF01C606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uKvtASCD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTYeNcQY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2gxzkS12mOeDFbk0rKtgggoSr5mS+t7xk//nqaDWWcs=; b=uKvtASCD/6Tr3o4kHf8x9LymrU
	wcX3sEiE7T4QWxRwYeGI2JAEZxyQw5IPA/G6S0U8k4LNeC0TTppCSEdeht22+1T+t+W+fvANK2In5
	5hRh1IqEqv0aK8K7NkNYtcb1tjdsBisxH1Eyi6mmJAuF/0jWJXKBkguJefSaHii8pQUW5Kt6ODEew
	CY6zUn6OfydVLT33CJ2Q/tALYdCo/BKWCD5KGlWYfVZPpFuf/TEXEGpNv7yb6fAfjQ7cGQQhzxrOc
	NN9+dWXgmcRGeICXrIrYnaeh20cBimwMB83hU1JoLCQqEujKXn4eaDaMwiGmnoIKrUXB3h/iKTYLK
	hrr/YbIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipf9-00000005Jna-1hBZ;
	Wed, 30 Dec 2026 09:08:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipf7-00000005JnS-3iFA
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 09:08:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1958660DFF;
	Wed, 30 Dec 2026 09:08:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A949F1F000D9;
	Wed, 30 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621680;
	bh=0WmoGu/O/QmS9dS/e3sOdD2eBgS0I74k1Cnf35Kgo3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kTYeNcQYndcg+/dgCFVjjhdUxMOsMDpuSUg0flgQoIQ0rsTY1OOuHMmzVy8jHN0vB
	 KV7/qaDOeoS0tbsMVJXYE9RZfY8V4/UEdS+4gmXI2zeI4RTyqg9qcge3CBB0HNlKYS
	 GNpZ1/c+BHP598/xEQ76MAl5EesgwYNNm10jeNVmcCkLc1neoIX9Izj6gYgqRmUV3Q
	 nM6DcYx40qgw4xHey/U/ZGeQrVDxJe5sZyt8T0CRRzHJNfzbtAnoOtKf6oY9W00ejq
	 OOfZyIUsRHcnRbHxhzcwgebIJefb35IDhqE7mA4S718oSkZvx/IiRl5mOvWnzUfC/R
	 pBsRKIS/qpJBA==
Message-ID: <sashiko-outbox-292548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] dt-bindings: phy: rockchip: usbdp: Add
 rockchip,dp-lane-polarity-inverse
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261230090012.347079-2-damon.ding@rock-chips.com>
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
 <20261230090012.347079-2-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:07:58 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogcm9ja2NoaXA6IGR1cGxpY2F0ZXMgZ2VuZXJpYyB0eC1wb2xhcml0eQogIGJpbmRpbmcKLS0K
CmNvbW1pdCBhYTM1YjE4ZGU3YWFhMzE5ZTc1YWM2NGI1NWRmN2E0NjY1MDBhOTA1CkF1dGhvcjog
RGFtb24gRGluZyA8ZGFtb24uZGluZ0Byb2NrLWNoaXBzLmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6
IHJvY2tjaGlwOiB1c2JkcDogQWRkIHJvY2tjaGlwLGRwLWxhbmUtcG9sYXJpdHktaW52ZXJzZQoK
VGhpcyBjb21taXQgYWRkcyB0aGUgcm9ja2NoaXAsZHAtbGFuZS1wb2xhcml0eS1pbnZlcnNlIGJv
b2xlYW4gcHJvcGVydHkKdG8gdGhlIFJvY2tjaGlwIFVTQkRQIFBIWSBiaW5kaW5nIHRvIGludmVy
dCBEaXNwbGF5UG9ydCBUWCBsYW5lCnBvbGFyaXR5LgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9waHktcm9ja2NoaXAtdXNiZHAueWFtbCBiL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcGh5LXJvY2tjaGlwLXVzYmRwLnlh
bWwKPiBpbmRleCA4OWVmYWYwMDVhN2IwLi4yNTEyM2I5ZWNiMTZmIDEwMDY0NAo+IC0tLSBhL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcGh5LXJvY2tjaGlwLXVzYmRwLnlh
bWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3BoeS1yb2Nr
Y2hpcC11c2JkcC55YW1sCj4gQEAgLTY3LDYgKzY3LDExIEBAIHByb3BlcnRpZXM6Cj4gICAgICAg
IHBoeSBsYW5lMSwgRFAgbGFuZTIgb24gVHlwZS1DIHBoeSBsYW5lMiwgRFAgbGFuZTMgb24gVHlw
ZS1DIHBoeSBsYW5lMy4gSWYKPiAgICAgICAgRFAgbGFuZXMgYXJlIG1hcHBlZCBieSBEaXNwbGF5
UG9ydCBBbHQgbW9kZSwgdGhpcyBwcm9wZXJ0eSBpcyBub3QgbmVlZGVkLgo+Cj4gKyAgcm9ja2No
aXAsZHAtbGFuZS1wb2xhcml0eS1pbnZlcnNlOgo+ICsgICAgdHlwZTogYm9vbGVhbgo+ICsgICAg
ZGVzY3JpcHRpb246Cj4gKyAgICAgIEludmVydCB0aGUgcG9sYXJpdHkgb2YgdGhlIERpc3BsYXlQ
b3J0IFRYIGxhbmVzLgo+ICsKPiAgICByb2NrY2hpcCx1MnBoeS1ncmY6Cj4gICAgICAkcmVmOiAv
c2NoZW1hcy90eXBlcy55YW1sIy9kZWZpbml0aW9ucy9waGFuZGxlCj4gICAgICBkZXNjcmlwdGlv
bjoKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gdGhpcyB1c2UgdGhlIGdlbmVyaWMgdHgtcG9sYXJp
dHkgYW5kIHR4LXBvbGFyaXR5LW5hbWVzIHByb3BlcnRpZXMKZnJvbSBEb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvcGh5L3BoeS1jb21tb24tcHJvcHMueWFtbCBpbnN0ZWFkCm9mIGFk
ZGluZyBhIFJvY2tjaGlwLXNwZWNpZmljIGJvb2xlYW4/CgpDb21taXQgZmNlYjE3YWMwNWU3ICgi
ZHQtYmluZGluZ3M6IHBoeS1jb21tb24tcHJvcHM6IFJYIGFuZCBUWCBsYW5lCnBvbGFyaXR5IGlu
dmVyc2lvbiIpIGFkZGVkIHR4LXBvbGFyaXR5IGFuZCB0eC1wb2xhcml0eS1uYW1lcyAoaW5jbHVk
aW5nCiJkcCIpIHdpdGggcGh5X2dldF90eF9wb2xhcml0eSgpIGluIGRyaXZlcnMvcGh5L3BoeS1j
b21tb24tcHJvcHMuYy4KQWRkaW5nIGEgdmVuZG9yIHByb3BlcnR5IGR1cGxpY2F0ZXMgaXQgYW5k
IGNyZWF0ZXMgYSBwZXJtYW5lbnQgRFQgQUJJLgoKUmVmZXJlbmNpbmcgL3NjaGVtYXMvcGh5L3Bo
eS1jb21tb24tcHJvcHMueWFtbCMgaGVyZSAod2l0aAp1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZh
bHNlKSB3b3VsZCBsZXQgYm9hcmRzIHVzZSB0eC1wb2xhcml0eSA9CjxQSFlfUE9MX0lOVkVSVD4g
YW5kIHR4LXBvbGFyaXR5LW5hbWVzID0gImRwIiBpbnN0ZWFkLgoKLS0gClNhc2hpa28gQUkgcmV2
aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIzMDA5MDAxMi4zNDcw
NzktMS1kYW1vbi5kaW5nQHJvY2stY2hpcHMuY29tP3BhcnQ9MQoKLS0gCmxpbnV4LXBoeSBtYWls
aW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
