Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB80606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RVtdr9aN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5959Nf7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jtniqOw0VYr9vHAjVWsUk1LGoyno9WcehWxiOrUZU50=; b=RVtdr9aN9y0XM8OcNYpK3KYz7s
	qNdpMAzv8bxLvMxs+nolYPIsn+zNgR01+fHcMozfVtyfgd1IRVzr/XIM3YrvvVq3TRZdzhLmSneRb
	8CaAyZjt1JGg4lVLhhaqneRZfQTmhAPRaKBQPLoU+uewOqSP8Vq99CgvFvr0vF9mjpOmwGPiRXjPf
	W4LqDMGwWwNpn3OnY+6I9VA33/r3YALdOmEzO94vQF4yKOvDKl0quE4VNKXYdsutDc8Lc0UdsP4tT
	eyZfrQONoSidBuGeHvxxDjIPsyjDE5e3aGvcx0x/uiXqI7pBSfDMSFWs9vSLODoEMjuwYBlwX21uG
	Zcfcwddg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMzf-0000000DaXY-3pQN;
	Wed, 23 Dec 2026 14:07:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMze-0000000DaXB-0Pvf;
	Wed, 23 Dec 2026 14:07:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3AA7041167;
	Wed, 23 Dec 2026 14:07:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D6A71F000D9;
	Wed, 23 Dec 2026 14:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034821;
	bh=BWkYKC037fCUgosoGsg4lgjDQwgY17GJaaQmjABBOMo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l5959Nf7QnMWn8GKkg3OHrDEvnCYoasPS4bwtJiDvcQZezh7WzyW/48SOMolXAPur
	 K4Q1Bz9b0UqxA27vgxBMDkGEH4E7KjbNz4KDoLPCW6Ruoh8DVXeR8PlNhHfcFgdc4V
	 ZuKZ5ToTTwmL7f8qMmsHLcp644FCdl48P7eQVJCyrZmh5ox3Itnl+BqFO8edXDsEZJ
	 Q/hFKjGtuhwFddgX9qJvNXy7thkAwjPVUijqPDYxeKMsGkYCIQGAsce1e5lLQyqOSW
	 j7Jy7aaCZ2GSiOXp6M5iKqtzLcGfl16Dzhp47jFqOhhYzWtPKlHL70V1NEOxwAq+Dk
	 b7e75BH/tLdbw==
Date: Wed, 23 Dec 2026 19:36:51 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hongliang Yang <hongliang.yang@cixtech.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Gary Yang <Gary.Yang@cixtech.com>, 
	Fugang Duan <fugang.duan@cixtech.com>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	cix-kernel-upstream@cixtech.com
Subject: Re: [PATCH v9 2/2] phy: cix: Add CIX Sky1 USB3 PHY driver
Message-ID: <ayvT_HXqKt7A2wDk@debian>
References: <20261130013200.2967788-1-hongliang.yang@cixtech.com>
 <20261130013200.2967788-3-hongliang.yang@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130013200.2967788-3-hongliang.yang@cixtech.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDk6MzI6MDBBTSArMDgwMCwgSG9uZ2xpYW5nIFlhbmcg
d3JvdGU6Cj4gQWRkIGEgZHJpdmVyIGZvciB0aGUgQ2FkZW5jZSBTRDA4MDMgVVNCMyBQSFkgaW50
ZWdyYXRlZCBpbiB0aGUgQ0lYCj4gU2t5MSBTb0MuIFRoZSBkcml2ZXIgZW5hYmxlcyB0aGUgQVBC
IGFuZCByZWZlcmVuY2UgY2xvY2tzLCByZWxlYXNlcyB0aGUKPiByZXNldHMsIHByb2dyYW1zIHRo
ZSByZWdpc3RlciBzZXF1ZW5jZSBvZiB0aGUgUEhZLCBhbmQgZXhwb3J0cyBhIHNpbmdsZQo+IFBI
WSBpbnN0YW5jZSBmb3IgdGhlIHR3byBsYW5lcyBvZiB0aGUgYmxvY2suIFRoZSBQSFkgY29yZSBy
ZWZlcmVuY2UKPiBjb3VudHMgcGh5X2luaXQoKSBhbmQgcGh5X2V4aXQoKSwgc28gdGhlIHNlcXVl
bmNlIGlzIHByb2dyYW1tZWQgb25jZSBhbmQKPiB0aGUgYmxvY2sgc3RheXMgcG93ZXJlZCB3aGls
ZSBhbnkgb2YgaXRzIGNvbnN1bWVycyBpcyBhY3RpdmUuCj4gCgpXaGVuIHlvdSBwbGFjZSB0aGUg
Y2xrLHJlc2V0IGhhbmRsaW5nIGluIHRoZSBpbml0L2RlaW5pdCBjYWxsYmFja3MsIHlvdSBjYW5u
b3QKY29udHJvbCB0aGVtIGZyb20gUEhZIGNvbnN1bWVyJ3MgUE0gY2FsbGJhY2tzLiBQSFkgY29u
c3VtZXJzIGFyZSBzdXBwb3NlZCB0bwpjYWxsIG9ubHkgcG93ZXJfb24vb2ZmIGNhbGxiYWNrcyBm
cm9tIHRoZWlyIFBNIGNhbGxiYWNrcywgbm90IGluaXQvZGVpbml0LgpMYXR0ZXIgaXMgb25seSBj
YWxsZWQgb25jZSBkdXJpbmcgY29uc3VtZXIgcHJvYmUvcmVtb3ZlLgoKSWYgdGhhdCBpcyBub3Qg
eW91ciBjb25jZXJuLCB0aGVuIGxlYXZlIGl0IGFzLWlzLgoKPiBTaWduZWQtb2ZmLWJ5OiBIb25n
bGlhbmcgWWFuZyA8aG9uZ2xpYW5nLnlhbmdAY2l4dGVjaC5jb20+CgpEcml2ZXIgbG9va3MgbW9z
dGx5IGdvb2QgdG8gbWUgKGp1c3Qgb25lIGNvbW1lbnQgaW5saW5lKS4gQnV0IHlvdSBuZWVkIHRv
IGdldAp0aGUgYmluZGluZyByZXZpZXdlZCBmaXJzdC4KClsuLi5dCgo+ICtzdGF0aWMgaW50IGNp
eF91M3BoeV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQo+ICt7Cj4gKwlzdHJ1
Y3QgY2l4X3UzcGh5ICp1M3BoeTsKPiArCXN0cnVjdCBkZXZpY2UgKmRldiA9ICZwZGV2LT5kZXY7
Cj4gKwlzdHJ1Y3QgcGh5X3Byb3ZpZGVyICpwaHlfcHJvdmlkZXI7Cj4gKwlzdHJ1Y3QgcGh5ICpw
aHk7Cj4gKwo+ICsJdTNwaHkgPSBkZXZtX2t6YWxsb2MoZGV2LCBzaXplb2YoKnUzcGh5KSwgR0ZQ
X0tFUk5FTCk7Cj4gKwlpZiAoIXUzcGh5KQo+ICsJCXJldHVybiAtRU5PTUVNOwo+ICsJdTNwaHkt
PmRldiA9IGRldjsKPiArCXUzcGh5LT5yZXNldCA9IGRldm1fcmVzZXRfY29udHJvbF9nZXRfZXhj
bHVzaXZlKGRldiwgImNvcmUiKTsKPiArCWlmIChJU19FUlIodTNwaHktPnJlc2V0KSkKPiArCQly
ZXR1cm4gZGV2X2Vycl9wcm9iZShkZXYsIFBUUl9FUlIodTNwaHktPnJlc2V0KSwKPiArCQkJCSAg
ICAgImZhaWxlZCB0byBnZXQgY29yZSByZXNldFxuIik7Cj4gKwl1M3BoeS0+cHJlc2V0ID0gZGV2
bV9yZXNldF9jb250cm9sX2dldF9leGNsdXNpdmUoZGV2LCAiYXBiIik7Cj4gKwlpZiAoSVNfRVJS
KHUzcGh5LT5wcmVzZXQpKQo+ICsJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwgUFRSX0VSUih1
M3BoeS0+cHJlc2V0KSwKPiArCQkJCSAgICAgImZhaWxlZCB0byBnZXQgQVBCIHJlc2V0XG4iKTsK
PiArCXUzcGh5LT5udW1fY2xrcyA9IGRldm1fY2xrX2J1bGtfZ2V0X2FsbChkZXYsICZ1M3BoeS0+
Y2xrcyk7Cj4gKwlpZiAodTNwaHktPm51bV9jbGtzIDwgMCkKPiArCQlyZXR1cm4gZGV2X2Vycl9w
cm9iZShkZXYsIHUzcGh5LT5udW1fY2xrcywKPiArCQkJCSAgICAgImZhaWxlZCB0byBnZXQgdGhl
IFBIWSBjbG9ja3NcbiIpOwo+ICsJaWYgKHUzcGh5LT5udW1fY2xrcyAhPSAyKQo+ICsJCXJldHVy
biBkZXZfZXJyX3Byb2JlKGRldiwgLUVJTlZBTCwgImV4cGVjdGVkIDIgUEhZIGNsb2NrcywgZ290
ICVkXG4iLAo+ICsJCQkJICAgICB1M3BoeS0+bnVtX2Nsa3MpOwoKRHJpdmVyIGlzIG5vdCBhIERU
IHZhbGlkYXRvciwgc28gcGxlYXNlIGRyb3AgdGhlICd1M3BoeS0+bnVtX2Nsa3MgIT0gMiknIGNo
ZWNrLgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCu
muCuv+CuteCuruCvjQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
