Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BD8606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uLD0VQ0W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4Q30arw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ySgphxnsv9MJkWesFcrWFXzOX2FXTbT0WBPNuTgs6zo=; b=uLD0VQ0Wkr8ZoClNkuK1+GMd07
	ExMsje8Q/yUwq41baUXe2G3sxlHVcdaJUdvyv4NiE77OrGGBj6Ncn4Q9vw0L7zComF6GND1TO4+Wm
	xl+4LWIX4f3V3SOkRBWGXgggKaZBZgJdNO9Blgb2KNKBGpnEG9voZgjuRQ73m72HeIW4i6hpTaMa+
	JTZUJKfArAY5DAA6Y33w0lfOYfYGTWjRiilW2/qtq2FSF9Rmja4hETk5IkEFlAcOfo7MsA9hiAsv+
	kAW4CGgMTdvOubNRjapK5n+Pg5Bu++aS1UFvkW0zDZHSWS7abN/L9UmKq3+O7wRGIi7cm5TrtAvuw
	2vhGNqOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfKT-0000000EoJV-3B9D;
	Thu, 24 Dec 2026 09:41:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfKS-0000000EoJA-1fI1
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:41:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3B28436D6;
	Thu, 24 Dec 2026 09:41:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0041F000D9;
	Thu, 24 Dec 2026 09:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105303;
	bh=H3uuRN10phaCmhZSH/Rdr4eFWy1sqxqVSD3XfsUmoWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f4Q30arwNiQL/KgoE0YREa2dho1lnz4JXRK3mtkGwzuuwFkWERda7U5rcxGQsmTaJ
	 AosPlBZ25cwyCncKFZALbgy3iT51AG+vfWtwJzN0Fe9i3zPw4YOYcIyMXbgCqhX99f
	 ikQ2Pqj595xB8SN2W3qja5CuApLh6VBYzpFlt/Adly4YJZ1a6OnX7vAEXKkjrcVXPE
	 d10/zL30c8+QRbdw9rSDaPTU7mq22KyILwd4NwULnr2eRLLR0AyCmflsdkpO6zSY3r
	 O+tua+rTnWjKTvh/XQRTvG6Nodef0bzDtRmIGJq31JzmTuWDNKXD/4DuKuXxsyT3TC
	 bks1wRY1jLtYg==
Message-ID: <sashiko-outbox-287149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/10] phy: rockchip-samsung-dcphy: Add MIPI D-PHY
 receiver support
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-dcphy-rx-v1-v10-9-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
 <20261224-dcphy-rx-v1-v10-9-cbec238464e8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:41:42 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiByb2NrY2hpcC1z
YW1zdW5nLWRjcGh5OiBzYW1zdW5nX21pcGlfZGNwaHlfaW5pdCgpIHBpbnMKICBydW50aW1lIFBN
IG9uIFJYCi0tCgpjb21taXQgNjAxNjM3MDM5NTczMTI4NTFlNjFkN2Y0OWEyMGI5MmU3NGJiODk5
ZQpBdXRob3I6IEphc29uIFlhbmcgPGphc29uOTgxNjZAZ21haWwuY29tPgoKcGh5OiByb2NrY2hp
cC1zYW1zdW5nLWRjcGh5OiBBZGQgTUlQSSBELVBIWSByZWNlaXZlciBzdXBwb3J0CgpUaGlzIGNv
bW1pdCBhZGRzIE1JUEkgRC1QSFkgcmVjZWl2ZXIgc3VwcG9ydCB0byB0aGUgUm9ja2NoaXAgU2Ft
c3VuZyBNSVBJCkRDLVBIWSBkcml2ZXIgc28gYSBNSVBJIENTSS0yIGNhbWVyYSBjYW4gc2hhcmUg
dGhlIFBIWSBibG9jayB3aXRoIGEgTUlQSQpEU0kgb3V0cHV0IG9uIFJLMzU4OC4KCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zYW1zdW5nLWRjcGh5LmMg
Yi9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc2Ftc3VuZy1kY3BoeS5jCj4gaW5k
ZXggMDFiMmM4MWE3OGE0NC4uYTVlZDA0MWJmM2YxMSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3Bo
eS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc2Ftc3VuZy1kY3BoeS5jCj4gKysrIGIvZHJpdmVycy9w
aHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctZGNwaHkuYwoKWyAuLi4gXQoKPiBAQCAt
MTU0Myw2ICsxOTE5LDE1IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgcGh5X29wcyBzYW1zdW5nX21p
cGlfZGNwaHlfdHhfb3BzID0gewo+ICAJLm93bmVyCSAgID0gVEhJU19NT0RVTEUsCj4gIH07Cj4g
IAo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IHBoeV9vcHMgc2Ftc3VuZ19taXBpX2RjcGh5X3J4X29w
cyA9IHsKPiArCS5jb25maWd1cmUgPSBzYW1zdW5nX21pcGlfZGNwaHlfcnhfY29uZmlndXJlLAo+
ICsJLnBvd2VyX29uID0gc2Ftc3VuZ19taXBpX2RjcGh5X3J4X3Bvd2VyX29uLAo+ICsJLnBvd2Vy
X29mZiA9IHNhbXN1bmdfbWlwaV9kY3BoeV9yeF9wb3dlcl9vZmYsCj4gKwkuaW5pdCA9IHNhbXN1
bmdfbWlwaV9kY3BoeV9pbml0LAo+ICsJLmV4aXQgPSBzYW1zdW5nX21pcGlfZGNwaHlfZXhpdCwK
PiArCS5vd25lciA9IFRISVNfTU9EVUxFLAo+ICt9OwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMg
d2lyaW5nIHNhbXN1bmdfbWlwaV9kY3BoeV9pbml0KCkgYW5kIHNhbXN1bmdfbWlwaV9kY3BoeV9l
eGl0KCkgaW50bwpzYW1zdW5nX21pcGlfZGNwaHlfcnhfb3BzIHByZXZlbnQgc2Ftc3VuZy0+ZGV2
IGZyb20gcnVudGltZS1zdXNwZW5kaW5nIHdoaWxlCmEgQ1NJLTIgcmVjZWl2ZXIgaXMgYm91bmQ/
Cgpkd19taXBpX2NzaTJyeF9wcm9iZSgpIGNhbGxzIHBoeV9pbml0KCkgYXQgcHJvYmUgYW5kIG9u
bHkgY2FsbHMgcGh5X2V4aXQoKSBvbgpyZW1vdmUsIHVzaW5nIHBoeV9wb3dlcl9vbigpIGFuZCBw
aHlfcG93ZXJfb2ZmKCkgZm9yIHN0cmVhbWluZy4gIFNpbmNlCnNhbXN1bmdfbWlwaV9kY3BoeV9p
bml0KCkgaG9sZHMgYSBwbV9ydW50aW1lX3Jlc3VtZV9hbmRfZ2V0KHNhbXN1bmctPmRldikKcmVm
ZXJlbmNlLCBwY2xrLCByZWZfY2xrLCBhbmQgdGhlIEJJQVMgYmxvY2sgc3RheSBwb3dlcmVkIGV2
ZW4gd2hlbiBpZGxlLgoKZGV2bV9wbV9ydW50aW1lX2VuYWJsZSgpIHJ1bnMgYmVmb3JlIGRldm1f
cGh5X2NyZWF0ZSgpLCBzbyB0aGUgUEhZIGNvcmUKYWxyZWFkeSBtYW5hZ2VzIHJ1bnRpbWUgUE0g
b24gc2Ftc3VuZy0+ZGV2IGFjcm9zcyBwaHlfcG93ZXJfb24oKSBhbmQKcGh5X3Bvd2VyX29mZigp
LiAgU2luY2Ugc2Ftc3VuZ19taXBpX2RjcGh5X3J4X2NvbmZpZ3VyZSgpIGRvZXMgbm8gcmVnaXN0
ZXIKSS9PLCBvbWl0dGluZyAuaW5pdCBhbmQgLmV4aXQgaGVyZSB3b3VsZCBsZXQgdGhlIFBIWSBz
dXNwZW5kIHdoZW4gaWRsZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjQtZGNwaHktcngtdjEtdjEwLTAtY2JlYzIzODQ2NGU4
QGdtYWlsLmNvbT9wYXJ0PTkKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXBoeQo=
