Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5D8606A32F
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 17:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hZ28QVlN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhHdER0g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WoSkXuosdKzt0OcqqfnwQ+EJ+Yw/m88wagVP6Iz6S00=; b=hZ28QVlNxTtR1OyAo9V62eS6hl
	MYehpk1wKFTYSVoN3ajK62PVvUh5ednt0DgyxZEJC64y4hpuONFK6DQGyM/rxydGmxUERL1akZGZF
	XXgphTqfoyHWaU13QmvyNCUnZpSVRXausOpF2mtGM3Sjym3l/HuEtIFemH4eOfDX5DGypGCMI6r9d
	js/J52KDb5bcwC7z3hQOTZDsZ5KB3oy2unzZFx57iPgnwskV4xeUo7eGn+JnOhHg74M4C3fVn80Mn
	gk3BWkMop7zSgSGBV6xUEnip/WwCwIMRgBPyj2PO8a/h5DCpy3SzxEpOzJkGJ2jPMXPNEiDVXT2Zr
	Z5D6CyoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmw6-00000005PGJ-27Td;
	Sun, 13 Dec 2026 17:00:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmw5-00000005PGD-1DJO
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 17:00:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 715C961D2F;
	Sun, 13 Dec 2026 17:00:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF101F01562;
	Sun, 13 Dec 2026 17:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181232;
	bh=oHzommMjSv+1iLHziLGtIbMkH1hSSBbDTZs48YgtTbg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FhHdER0gPqJtv4gFPvO4Lccjm2WKccDBLGzr1WUzz32/uZHyvYddbt9m+qb0EoaO+
	 VLrvq6RfCiuaAadVOf5UkKrVgCk85/5kZ26Luq1WGYk3TYEPTSC+nhIPXxVzVlNfAT
	 g9Hn+v6Y/beonGxc1RKHLfOyHjQNHr47M6x7EpXN4A7qIIGw5qarXVPy/Teg+XqAsZ
	 3pe0Ri9Y1/HdQ6I3LIQO0LrRzPxUNr68qwk+KWDPG/igmAg6I0ZMvxz7DOzFmBZ7/e
	 tLHSN25MQqyPcN/dsuOCFebsyO5c/bhEEhy59ACIhun89t0UvlikAIlGIgJGAhvFqC
	 5ydaAlo97v6Fw==
Message-ID: <sashiko-outbox-267013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] dt-bindings: phy: mediatek,xsphy: Add
 mediatek,force-vbus
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 17:00:31 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHBoeTog
bWVkaWF0ZWssZm9yY2UtdmJ1cyBkZXNjcmliZXMgZHJpdmVyIHBvbGljeSwKICBub3QgSFcgd2ly
aW5nCi0tCgpjb21taXQgMzQ0YzBiNWIzMmE4YzI2Yzk5ZTYyMjc0NmU4NmQ4OTE2YTRkNGM5MgpB
dXRob3I6IFZlbmthdCBZYWRsYXBhdGkgPHZlbmthdC55YWRsYXBhdGlAeWFob28uY29tPgoKZHQt
YmluZGluZ3M6IHBoeTogbWVkaWF0ZWsseHNwaHk6IEFkZCBtZWRpYXRlayxmb3JjZS12YnVzCgpU
aGlzIGNvbW1pdCBhZGRzIHRoZSBtZWRpYXRlayxmb3JjZS12YnVzIGJvb2xlYW4gcHJvcGVydHkg
dG8gdGhlIE1lZGlhVGVrClhTLVBIWSBVU0IgcG9ydCBzdWJub2RlIGJpbmRpbmcgZm9yIGJvYXJk
cyB3aGVyZSB0aGUgVTIgcG9ydCBWQlVTIGFuZCBJRAppbnB1dHMgYXJlIG5vdCB3aXJlZC4KCj4g
ZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvbWVkaWF0
ZWsseHNwaHkueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvbWVk
aWF0ZWsseHNwaHkueWFtbAo+IGluZGV4IDQzOTAxNWM0ZTg1NGUuLmQ0OTAxMWE4ZGM2OWUgMTAw
NjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9tZWRpYXRl
ayx4c3BoeS55YW1sCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Bo
eS9tZWRpYXRlayx4c3BoeS55YW1sCj4gQEAgLTExNCw2ICsxMTQsMTMgQEAgcGF0dGVyblByb3Bl
cnRpZXM6Cj4gICAgICAgICAgICBlVVNCMiByZXBlYXRlciBQSFkgY29ubmVjdGVkIGJldHdlZW4g
dGhpcyBwb3J0IGFuZCB0aGUgVVNCIGNvbm5lY3Rvci4KPiAgICAgICAgICBtYXhJdGVtczogMQo+
ICAKPiArICAgICAgbWVkaWF0ZWssZm9yY2UtdmJ1czoKPiArICAgICAgICB0eXBlOiBib29sZWFu
Cj4gKyAgICAgICAgZGVzY3JpcHRpb246Cj4gKyAgICAgICAgICBUaGUgVkJVUyBhbmQgSUQgaW5w
dXRzIG9mIHRoZSBVMiBwb3J0IGFyZW4ndCB3aXJlZCwgVkJVUyBpcyBzZW5zZWQKPiArICAgICAg
ICAgIGJ5IGEgUE1JQyBvciBjaGFyZ2VyIGluc3RlYWQuIFRoZSBzZXNzaW9uIHNpZ25hbHMgdGhl
biBmb2xsb3cgdGhlCj4gKyAgICAgICAgICBtb2RlIHRoZSBQSFkgaXMgc2V0IHRvLgoKW1NldmVy
aXR5OiBMb3ddClNob3VsZCB0aGlzIHByb3BlcnR5IGRlc2NyaWJlIHRoZSBwaHlzaWNhbCBib2Fy
ZCB3aXJpbmcgaW5zdGVhZCBvZiBhCnNvZnR3YXJlIG92ZXJyaWRlPwoKVGhlIG5hbWUgbWVkaWF0
ZWssZm9yY2UtdmJ1cyBlbmNvZGVzIGEgZm9yY2luZyBhY3Rpb24gcmF0aGVyIHRoYW4gdW53aXJl
ZApwaW5zLCBhbmQgb25seSBtZW50aW9ucyBWQlVTIGV2ZW4gdGhvdWdoIGJvdGggVkJVUyBhbmQg
SUQgYXJlIHVud2lyZWQuICBUaGUKc2Vjb25kIHNlbnRlbmNlIGFsc28gZGVzY3JpYmVzIGRyaXZl
ciBiZWhhdmlvciByYXRoZXIgdGhhbiBoYXJkd2FyZQp0b3BvbG9neSwgY29udHJhcnkgdG8gd3Jp
dGluZy1iaW5kaW5ncy5yc3QuCgpPbmNlIG1lcmdlZCwgRFQgcHJvcGVydGllcyBhcmUgcGVybWFu
ZW50IEFCSSwgc28gYSBWQlVTLW9ubHkgbmFtZSBmb3IKdW53aXJlZCBWQlVTIGFuZCBJRCBwaW5z
IGlzIGFtYmlndW91cyBpZiBhIGZ1dHVyZSBib2FyZCBsZWF2ZXMgb25seSBvbmUKdW53aXJlZC4g
IE5hbWluZyBpdCBhZnRlciB0aGUgbWlzc2luZyBwaW5zIChsaWtlIHJlbmVzYXMsbm8tb3RnLXBp
bnMpIGFuZApkcm9wcGluZyB0aGUgZHJpdmVyLWJlaGF2aW9yIHNlbnRlbmNlIHdvdWxkIGtlZXAg
aXQgaGFyZHdhcmUtb3JpZW50ZWQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEzLWFyaWVzLXVzYi12Mi0wLTBlZDQ5OTY5OGQy
ZkB5YWhvby5jb20/cGFydD0zCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1waHkK
