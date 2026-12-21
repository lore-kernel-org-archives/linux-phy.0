Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E218B606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 14:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AyabLFj6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neGgsldr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ntukc8ZXK5Vx7xdidkrdl/Mq3schjce21JTUBT33vls=; b=AyabLFj678yloJeHUlGoxFDq2j
	9ypQltPM6gX/dV6p/fTgYADiTAxCk65QypbRghHU0KfMAbJTP4TxDjnq3ChdPRt8MXYw+CZlB8EkY
	GeLcD2T1w9lLov2F1MkA919i+vetmW+kL/Gp84QIMokg8XIKV4MrfGDVBGyqrXax8XBM2BNz0BQOr
	qnWCwqMiGKQ0GxTl7B/cCcWyQcHsdY6V1mTpozGDug3Xi30RoEJXC2wlO4N8NclQDDTu9uJA45Oyl
	9WU+4EJtWxiM37rnIv4/F7jdDmpBpy6HwHy+20LXhRLCH8QFuNKBBVEyzaf6zWEMZ8DcM1UVeGJ9z
	+Zj9ozcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeDC-00000008GSr-2lKA;
	Mon, 21 Dec 2026 14:18:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeDB-00000008GSF-31J0
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 14:18:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31D4045040;
	Mon, 21 Dec 2026 14:18:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24551F000E4;
	Mon, 21 Dec 2026 14:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862681;
	bh=/7F7Gi8Hr1kdW9WSBpKFimasgPJftoim2Yenh4IP7eg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=neGgsldrhxh1YvoUjcke32dVUvmWw/NMRzgmzzB74dYDhyiK7GeE1E5Kno9OQ3Vuy
	 l1+bTRPBr6afg9SEJNh1rRTCuHhHxPDvdWjTFx2raO6m9GvY20F66huJETlENFERKd
	 hGiupkM9nYLKm8rDzKaH/nTsSqXqHw9Hush2zcGvBk0wSoeBG6Dqz6ZQKsPpRBH+BR
	 JrLsquSrBufQrPFRdbsQXPKNLEUM1ipPNPR1Nd1AcfYQP6Kshr3OJdyvxJ5Z8eU4nk
	 DCdboFTeCJtZMqK6m/ZjN4RFQH1DINg+s3vrv6b+eHzB12LFl5h7vzDw42klyO3Fp2
	 vrT7lq1pDvF+w==
Message-ID: <sashiko-outbox-281789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/9] drm/msm/hdmi: Split PHY init from power up
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-4-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-4-cc003c7f5175@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:17:58 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHJtL21zbS9oZG1pOiBjb21t
aXQgbWVzc2FnZSBjb250cmFkaWN0cyBwcmVfZW5hYmxlKCkgcG93ZXJfb24KICBndWFyZAotLQoK
Y29tbWl0IDEwZDIyMTY4ZmRiYjg2NjNmZGMzOTYyYzI0MzA2Zjc5NTQzMDY4YzgKQXV0aG9yOiBL
cnp5c3p0b2YgS296bG93c2tpIDxrcnp5c3p0b2Yua296bG93c2tpQG9zcy5xdWFsY29tbS5jb20+
Cgo+IGRybS9tc20vaGRtaTogU3BsaXQgUEhZIGluaXQgZnJvbSBwb3dlciB1cAo+Cj4gRnV0dXJl
IEVsaXphIFNvQyBIRE1JIFBIWSBhbmQgSERNSSBibG9jayByZXF1aXJlIGNlcnRhaW4gY2xvY2sK
PiBvcGVyYXRpb25zLCBsaWtlIHJlcGFyZW50aW5nIHBpeGNsb2sgdG8gSERNSSBQSFkgUExMLCBv
bmNlIFBIWSBpcwo+IGluaXRpYWxpemVkLiAgU2ltaWxhcmx5IHRvIHdoYXQgaXMgaGFwcGVuaW5n
IG9uIFF1YWxjb21tIE1TTSBEU0kgYmxvY2tzCj4gc2luY2UgU004NzUwLgo+Cj4gUmV3b3JrIGFu
ZCBzcGxpdCB0aGUgSERNSSBtc21faGRtaV9wb3dlcl9vbigpIGludG8gc21hbGxlciBzdGVwczoK
Pgo+IDEuIExlYXZlIHVudG91Y2hlZCBsb2dpYyByZWxhdGVkIHRvIHJ1bnRpbWUgUE0gKHBvd2Vy
IG9uIHRoZSBkb21haW4pLgo+ICAgIFRoaXMgaXMgZG9uZSBvbmx5IG9uY2UsIGd1YXJkZWQgYnkg
ImlmIChoZG1pLT5wb3dlcl9vbikgeyIgY29uZGl0aW9uLAo+Cj4gMi4gRHVyaW5nIGV2ZXJ5IG1z
bV9oZG1pX2JyaWRnZV9hdG9taWNfcHJlX2VuYWJsZSgpLCBpbml0aWFsaXplIHRoZSBIRE1JCj4g
ICAgUEhZIHdpdGggbmV3IG1zbV9oZG1pX3BoeV9pbml0KCkgYXMgaXQgd2FzIHByZXZpb3VzbHkg
cG93ZXJlZCBkb3duLgo+ICAgIEN1cnJlbnRseSBuby1vcCBmb3IgYWxsIHRoZSBQSFlzLAo+Cj4g
My4gU2ltaWxhcmx5LCBmb3IgZXZlcnkgZW5hYmxlIHByZXBhcmUgYW5kIHNldCByYXRlIG9mIEhE
TUkgcGl4Y2xvY2sKPiAgICAoZXh0cF9jbGspLiAgVGhpcyB3aWxsIGFsc28gcmVwYXJlbnQgdGhl
IHBpeGNsb2NrIHRvIEhETUkgUEhZIFBMTAo+ICAgIGxhdGVyIGFuZCBzaG91bGQgaGFwcGVuIGFm
dGVyIHRoZSBIRE1JIFBIWSBpcyBpbml0aWFsaXplZCAocG9pbnQgMgo+ICAgIGFib3ZlKS4KPgo+
IENvbW1pdCBzaG91bGQgaGF2ZSBubyBwcmFjdGljYWwgaW1wYWN0IG9uIGV4aXN0aW5nIGRldmlj
ZXMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBLcnp5c3p0b2YgS296bG93c2tpIDxrcnp5c3p0b2Yua296
bG93c2tpQG9zcy5xdWFsY29tbS5jb20+CgpbU2V2ZXJpdHk6IExvd10KRG9lcyB0aGUgY29tbWl0
IG1lc3NhZ2UgbWF0Y2ggd2hhdCBtc21faGRtaV9icmlkZ2VfYXRvbWljX3ByZV9lbmFibGUoKQph
Y3R1YWxseSBkb2VzPwoKVGhlIGd1YXJkIGlzIGlmICghaGRtaS0+cG93ZXJfb24pLCBub3QgaWYg
KGhkbWktPnBvd2VyX29uKSwgYW5kIGJvdGgKbXNtX2hkbWlfcGh5X2luaXQoKSBhbmQgbXNtX2hk
bWlfY2xrX3ByZXBhcmUoKSBzdGF5IGluc2lkZSB0aGF0IGJsb2NrCndpdGggbXNtX2hkbWlfcG93
ZXJfb24oKS4gIEJlY2F1c2UgbXNtX2hkbWlfYnJpZGdlX2F0b21pY19wb3N0X2Rpc2FibGUoKQpj
bGVhcnMgaGRtaS0+cG93ZXJfb24sIGFsbCB0aHJlZSBzdGVwcyBydW4gdW5kZXIgdGhlIHNhbWUg
Y29uZGl0aW9uLgoKVGhlIGNvbW1pdCBtZXNzYWdlIGFsc28gb21pdHMgdGhhdCBtc21faGRtaV9i
cmlkZ2VfYXRvbWljX3Bvc3RfZGlzYWJsZSgpCm1vdmVzIG1zbV9oZG1pX3BoeV9wb3dlcmRvd24o
KSBpbnNpZGUgaWYgKGhkbWktPnBvd2VyX29uKS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjEtZHJtLW1zbS1oZG1pLWVsaXph
LXYzLTAtY2MwMDNjN2Y1MTc1QG9zcy5xdWFsY29tbS5jb20/cGFydD00CgotLSAKbGludXgtcGh5
IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
