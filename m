Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99986606A31A
	for <linux-phy@archiver.kernel.org>; Sun, 20 Dec 2026 09:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=foRJTETF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qarmkp6x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AdfyfguZwELPCO2FEPRgGBYfDkcezP8I29w15MI6eJc=; b=foRJTETFYf8LY5dgDRO53If1ye
	hvwjJpBZXkYaDSGfJxtwELBelHchg+pRi9XD8xckrpY1FPKKeoZxi3fDM8qh0vEtcz0zYu1RhdC3r
	3KVIOOhj3W6acigSIc3QdybhfAoEFYCdbhQ2BtQBW2mToElfMf6Za15dUx6oYcyBzHGGdlttuVXaT
	/MRajKACn4fhgkDKIM1o0j06qfKlDAj3nJ0Axt2xGfNc3i82Gjj9bpcirh+c7BBMv0HtAj97rPsJU
	a6Ytk4XuE89J6DL1AvF8g55Trdwi3BHdKImo2TEXmQQv5x0cui8BonezDFtLvk9kzwPibXh7XwLUz
	/bsi2+Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfD1R-00000005vkc-0vM1;
	Sun, 20 Dec 2026 09:16:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfD1P-00000005vkS-2jqO
	for linux-phy@lists.infradead.org;
	Sun, 20 Dec 2026 09:16:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C8A6D611AB;
	Sun, 20 Dec 2026 09:16:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2372B1F000D9;
	Sun, 20 Dec 2026 09:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758162;
	bh=CMDfsaqLZUrG+s9rzLqBJ6UOGajD5u0YiXssKS6l9mw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qarmkp6xCMm6ktbNBpRHM7wBEnYo+FwZNZsVkpaHOB/bC4FtNkZ5RYPXXYDMnGHBB
	 ONNECHEwMVhq8VpEZQiQlEQNYFelO4yDx4jpj6+ToBbScfWX6I8edcCEtYUHoQA2AF
	 oezslv3RrqcFZZtjStAWIUoAWTpp8hWxKDX00S79nRHNmmoQtFjztj749aiIDspP7W
	 HZTT7G/2O2ktxu9IfolJoYHH1S4qMWT3PrGd1U2gEA+1Va55Bs+zNoi/QxtAHFWWSF
	 DXyUpmZYQ9oVaKB4cEoDs7mjS4Iipjpku0CUVWelomebCWQajvv9YRhOPHmTZFFBvU
	 0UX86kr3vl+kA==
Message-ID: <sashiko-outbox-280208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-3-42e5517ef001@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v1-3-42e5517ef001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 09:16:01 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBw
aHk6IEV4eW5vczc0MjAgVVNCIGhvc3QvYnJpZGdlIGNsb2NrcyBwbGFjZWQgb24KICBQSFkgbm9k
ZQotIFtMb3ddIGR0LWJpbmRpbmdzOiBwaHk6IHJlZHVuZGFudCBjbGsgc3VmZml4IGFuZCBhbWJp
Z3VvdXMgcGh5Y2xrIGluCiAgY2xvY2stbmFtZXMKLS0KCmNvbW1pdCAzMTNmN2YxZDBlNjI3ZDRj
NDM0MjdjNDI3Mjc4MGE2ZjI2Y2Q2MmIwCkF1dGhvcjogSmlhbmcgVGlhbnlvdSA8amlhbmd0aWFu
eW91MTg5QGdtYWlsLmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6IHNhbXN1bmcsdXNiMi1waHk6IERl
c2NyaWJlIEV4eW5vczc0MjAgSFNJQwoKVGhpcyBjb21taXQgYWRkcyB0aGUgc2Ftc3VuZyxleHlu
b3M3NDIwLXVzYjItcGh5IGNvbXBhdGlibGUgdG8gdGhlIFNhbXN1bmcKVVNCIDIuMCBQSFkgRFQg
YmluZGluZyB3aXRoIG5pbmUgbWFuZGF0b3J5IGNsb2NrcyBhbmQgYW4gZXhhbXBsZSBub2RlLCB3
aGlsZQprZWVwaW5nIHRoZSB0d28tY2xvY2sgaW50ZXJmYWNlIGZvciBvbGRlciBTb0NzLgoKPiBk
aWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9zYW1zdW5n
LHVzYjItcGh5LnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3Nh
bXN1bmcsdXNiMi1waHkueWFtbAo+IGluZGV4IDdkYjc2MDVhODJlMjEuLjVhNjc2OGIxZTQwNGMg
MTAwNjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9zYW1z
dW5nLHVzYjItcGh5LnlhbWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvcGh5L3NhbXN1bmcsdXNiMi1waHkueWFtbAoKWyAuLi4gXQoKPiBAQCAtMzIsMTcgKzMzLDM0
IEBAIHByb3BlcnRpZXM6Cj4gICAgICAgIC0gc2Ftc3VuZyxleHlub3M0eDEyLXVzYjItcGh5Cj4g
ICAgICAgIC0gc2Ftc3VuZyxleHlub3M1MjUwLXVzYjItcGh5Cj4gICAgICAgIC0gc2Ftc3VuZyxl
eHlub3M1NDIwLXVzYjItcGh5Cj4gKyAgICAgIC0gc2Ftc3VuZyxleHlub3M3NDIwLXVzYjItcGh5
Cj4gICAgICAgIC0gc2Ftc3VuZyxzNXB2MjEwLXVzYjItcGh5Cj4gIAo+ICAgIGNsb2NrczoKPiAr
ICAgIG1pbkl0ZW1zOiAyCj4gICAgICBpdGVtczoKPiAtICAgICAgLSBkZXNjcmlwdGlvbjogUEhZ
IG1vZHVsZSBnYXRlIGNsb2NrLgo+IC0gICAgICAtIGRlc2NyaXB0aW9uOiBSZWZlcmVuY2UgcmF0
ZSBjbG9jayBvZiBQSFkgbW9kdWxlLgo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBQSFkgbW9kdWxl
IGdhdGUgY2xvY2sKPiArICAgICAgLSBkZXNjcmlwdGlvbjogUEhZIHJlZmVyZW5jZSBjbG9jayAo
MTIgTUh6IG9uIEV4eW5vczc0MjApCj4gKyAgICAgIC0gZGVzY3JpcHRpb246IFVTQiBoaWdoIHNw
ZWVkIEFIQiBidXMgY2xvY2sKPiArICAgICAgLSBkZXNjcmlwdGlvbjogVVNCIGhpZ2ggc3BlZWQg
QUhCIHRvIEFYSSBicmlkZ2UgY2xvY2sKPiArICAgICAgLSBkZXNjcmlwdGlvbjogVVNCIGhpZ2gg
c3BlZWQgQVhJIHVwc2l6ZXIgY2xvY2sKPiArICAgICAgLSBkZXNjcmlwdGlvbjogSFNJQyBQTEwg
b3V0cHV0IGdhdGUgYXQgNDgwIE1Iego+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBVU0IgaG9zdCBj
bG9jayBhdCA0OCBNSHoKPiArICAgICAgLSBkZXNjcmlwdGlvbjogSFNJQyBmcmVlLXJ1bm5pbmcg
Y2xvY2sgYXQgNjAgTUh6Cj4gKyAgICAgIC0gZGVzY3JpcHRpb246IEhTSUMgUEhZIGNsb2NrIGF0
IDYwIE1IegoKW1NldmVyaXR5OiBNZWRpdW1dCkRvIHRoZSBBSEIgYnVzLCBBSEItdG8tQVhJIGJy
aWRnZSwgQVhJIHVwc2l6ZXIsIGFuZCA0OCBNSHogVVNCIGhvc3QgY2xvY2tzCmJlbG9uZyBvbiB0
aGUgVVNCIGhvc3QgY29udHJvbGxlciBvciBpbnRlcmNvbm5lY3QgcmF0aGVyIHRoYW4gdGhlIFBI
WSBub2RlPwoKVGhlIEhTSUMgUEhZIGlzIGEgc21hbGwgTU1JTyBzbGF2ZSB3aXRob3V0IGEgRE1B
IG1hc3Rlciwgc28gdGhlc2UgYnJpZGdlIGFuZApob3N0IGNsb2NrcyBiZWxvbmcgdG8gdGhlIFVT
QiAyLjAgaG9zdCBjb250cm9sbGVyIHBhdGguICBJbiB0aGUgc2FtZSBGU1lTMApibG9jayBpbiBh
cmNoL2FybTY0L2Jvb3QvZHRzL2V4eW5vcy9leHlub3M3LmR0c2ksIHVzYmRyZCBjYXJyaWVzIGl0
cyBBWEkKdXBzaXplciBjbG9jayBvbiB0aGUgY29udHJvbGxlciBub2RlIHdoaWxlIHVzYmRyZF9w
aHkgb25seSBsaXN0cyBQSFkgY2xvY2tzLgoKUGxhY2luZyBob3N0IGNvbnRyb2xsZXIgYW5kIGJ1
cy1icmlkZ2UgY2xvY2tzIGluIHRoZSBQSFkgYmluZGluZyB0byB3b3JrCmFyb3VuZCB0aGUgc2lu
Z2xlLWNsb2NrIGxpbWl0IGluIHNhbXN1bmcsZXh5bm9zLXVzYjIueWFtbCBmcmVlemVzIGFuCmlu
YWNjdXJhdGUgaGFyZHdhcmUgdG9wb2xvZ3kgaW50byB0aGUgRFQgQUJJLiAgU2hvdWxkIHRoZXNl
IGNsb2NrcyBiZQpkZXNjcmliZWQgb24gdGhlIFVTQiBob3N0IGNvbnRyb2xsZXIgYmluZGluZyBp
bnN0ZWFkPwoKPiAgCj4gICAgY2xvY2stbmFtZXM6Cj4gKyAgICBtaW5JdGVtczogMgo+ICAgICAg
aXRlbXM6Cj4gICAgICAgIC0gY29uc3Q6IHBoeQo+ICAgICAgICAtIGNvbnN0OiByZWYKPiArICAg
ICAgLSBjb25zdDogYWhiCj4gKyAgICAgIC0gY29uc3Q6IGFoYjJheGkKPiArICAgICAgLSBjb25z
dDogYXhpdXMKPiArICAgICAgLSBjb25zdDogaHNpYwo+ICsgICAgICAtIGNvbnN0OiB1c2Job3N0
Cj4gKyAgICAgIC0gY29uc3Q6IGZyZWVjbGsKPiArICAgICAgLSBjb25zdDogcGh5Y2xrCgpbU2V2
ZXJpdHk6IExvd10KU2hvdWxkICJmcmVlY2xrIiBhbmQgInBoeWNsayIgZHJvcCB0aGUgcmVkdW5k
YW50ICJjbGsiIHN1ZmZpeD8KCkRvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy93cml0
aW5nLWJpbmRpbmdzLnJzdCBhc2tzIHRvIG9taXQgdHlwZQpzdWZmaXhlcyBpbiBjbG9jay1uYW1l
cy4gIEluIGFkZGl0aW9uLCAicGh5Y2xrIiBvbmx5IGRpZmZlcnMgZnJvbSB0aGUgZmlyc3QKZW50
cnkgInBoeSIgYnkgdGhhdCBzdWZmaXgsIHdoaWNoIG1ha2VzIHRoZSBuZXcgRFQgQUJJIGFtYmln
dW91czsgc3VmZml4LWZyZWUKbmFtZXMgc3VjaCBhcyAiZnJlZSIgYW5kICJoc2ljX3BoeSIgd291
bGQgYmUgY2xlYXJlci4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjAtcGh5LXNhbXN1bmctdXNiMi1leHlub3M3NDIwLWhzaWMt
djEtMC00MmU1NTE3ZWYwMDFAZ21haWwuY29tP3BhcnQ9MwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5n
IGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
