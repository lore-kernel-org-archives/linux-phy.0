Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71E8606A334
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=geQnJ4Hj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWAotUvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7+er/la9T4OAp26pXCbDLC6T4HpPZl5NxQ1/U6Do0oc=; b=geQnJ4Hjj1coz+n7EblBgsgntX
	MDblUC3gQZ5H2RxMRXpt3kFXcAM5V7PGGzGxv/iSwwY28Y/aexwfEarfMKn3ymMj5U717W7G3Jaeo
	dy42sTNpfb/CaxuICuzU6vpMs+qBr8rFuccqtQBo2RgkGnEnQevKhfIqkSjS7rhXvdtK6w380cGpf
	g38LZP7YF7S17YwnTCX5POi6CFRpSCfZzLdPVYGrPI4JKioT7XsH7mRMazQx8AEZfBaL3hPj0NeGi
	9RbPa7WwTwxEHat9+TKUslqH2AezNhakwWIhkpxMrEok9AtHlf3MzZQ09GaijyrJtjLWVutjv3bkA
	cc8VFZww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP30-0000000DnHy-1n5u;
	Wed, 23 Dec 2026 16:18:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP2z-0000000DnHf-28Hm;
	Wed, 23 Dec 2026 16:18:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 158A1433AB;
	Wed, 23 Dec 2026 16:18:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157511F000D9;
	Wed, 23 Dec 2026 16:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042717;
	bh=TRriIocoKmX85JJcTtmw1bCo2lRiujJAuFSh4xU7zIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VWAotUvRv6hqKL52OYBXN3e7ETn9WyutEiX5XMazxi0IJ7+9qO4+tH3weXJXRAqaq
	 RUx3KyF4BGNRAIayLUdSOqVnGcB76nWWYAQOppWOzkwaxWSu3dt87VTRFZWGBS+NWi
	 SXFmyqbSDae2E59tetjIdn4F8k38JeO7+Vxy/fdeb1fzSjb3q3k+12+qrW0wTNwB6U
	 CzIfWT0egwDuO/rnxE0I8AXqn1yRNiWJkalARfeffYUHNUA1b3pCgkPPNZlL/4w8uZ
	 YY7FEqCR6hhgO4uJSmC+v7bq9cRGOKqQCmMS/UyfdPvCQnpRsfXEWqKJ7KZ/TFLcc3
	 0sDfQ04shQ/CA==
Date: Wed, 23 Dec 2026 21:48:29 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Xia Yan <yanxia@cmss.chinamobile.com>
Cc: vkoul@kernel.org, linux-phy@lists.infradead.org, 
	neil.armstrong@linaro.org, heiko@sntech.de, p.zabel@pengutronix.de, ayaka@soulik.info, 
	kishon@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, yana06070@163.com, 
	sebastian.reichel@collabora.com
Subject: Re: [PATCH v3] phy: rockchip-usb: fix reset control leak
Message-ID: <ayv0Tl-22gRC86c0@debian>
References: <20261202073210.a9da63275a6d9eff.patch@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202073210.a9da63275a6d9eff.patch@cmss.chinamobile.com>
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

T24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMDM6MzI6MTBQTSArMDgwMCwgWGlhIFlhbiB3cm90ZToK
PiByb2NrY2hpcF91c2JfcGh5X2luaXQoKSBhY3F1aXJlcyBhIHJlc2V0IGNvbnRyb2wgZnJvbSBl
YWNoIFBIWSBjaGlsZAo+IG5vZGUgYnV0IG5ldmVyIHJlbGVhc2VzIGl0IG9uIHByb2JlIGZhaWx1
cmUgb3IgZHJpdmVyIGRldGFjaC4KPiAKPiBUaGUgbGVha2VkIGV4Y2x1c2l2ZSBjb250cm9sIHBy
ZXZlbnRzIGEgbGF0ZXIgcHJvYmUgZnJvbSBhY3F1aXJpbmcKPiB0aGUgc2FtZSByZXNldC4gU2lu
Y2UgbG9va3VwIGVycm9ycyBhcmUgY29udmVydGVkIHRvIE5VTEwsIHN1YnNlcXVlbnQKPiBQSFkg
cmVzZXQgY2FsbHMgc2lsZW50bHkgc2tpcCB0aGUgaGFyZHdhcmUgcmVzZXQuCj4gCj4gTW92ZSB0
aGUgbG9va3VwIGFmdGVyIGRldm1fcGh5X2NyZWF0ZSgpIGFuZCB1c2UKPiBkZXZtX3Jlc2V0X2Nv
bnRyb2xfZ2V0X2V4Y2x1c2l2ZSgpIHdpdGggdGhlIFBIWSBkZXZpY2UuIEl0cyBmaXJtd2FyZQo+
IG5vZGUgaXMgdGhlIG9yaWdpbmFsIFBIWSBjaGlsZCBub2RlLAo+IHNvIHRoaXMga2VlcHMgdGhl
IGxvb2t1cCBvbiB0aGUgc2FtZSBub2RlIGFuZCByZWxlYXNlcyB0aGUgY29udHJvbAo+IHdoZW4g
dGhlIFBIWSBkZXZpY2UgaXMgcmVsZWFzZWQuIEtlZXAgdGhlIGV4aXN0aW5nIGhhbmRsaW5nIG9m
IGxvb2t1cAo+IGVycm9ycy4KPiAKPiBGb3VuZCBkdXJpbmcgcmV2aWV3IG9mIHJlc2V0LWNvbnRy
b2wgbGlmZXRpbWVzLgo+IAo+IEJ1aWxkLXRlc3RlZCB0aGUgZHJpdmVyIG9iamVjdCBkaXJlY3Rs
eSBvbiB4ODZfNjQgd2l0aCBXPTEgYW5kIHJlc2V0Cj4gc3VwcG9ydCBlbmFibGVkLiBObyBBUk0g
b3IgaGFyZHdhcmUgdGVzdGluZy4KPiAKPiBGaXhlczogMGY3NGFiNTljZTg3ICgicGh5OiByb2Nr
Y2hpcC11c2I6IHVzZSByb2NrY2hpcF91c2JfcGh5X3Jlc2V0IHRvIHJlc2V0IHBoeSBkdXJpbmcg
d2FrZXVwIikKPiBTaWduZWQtb2ZmLWJ5OiBYaWEgWWFuIDx5YW54aWFAY21zcy5jaGluYW1vYmls
ZS5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNh
ZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+Cv
jeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
