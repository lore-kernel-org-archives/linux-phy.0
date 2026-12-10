Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53799606A686
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 15:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lc4QmGra;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9nz5O9b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rmdRxfCK78ZX9GmAgH2rsNeJomXKRVe6jm7bfhE1frA=; b=Lc4QmGraB3dpUrxWp9/ZukKW1Y
	jQQfTqvsTjRzgIlaObwix3OPdBcylfuuYum82YU4t04H9ntr5L4XmvXju9ys74PAUIDIEYeD84mrf
	P8pFPgo0Mqb8gbMU5o7ev1uoDlJajzp6ZkHEyMO9JlpGSX3q30WTUsF2tzUTcowee0WFpkTT2SFq4
	r1sBEACgdnsOWjpf3UCaEOSIg8okslwNPE57/cUlO0BSwknQKbQ+ydkms3ZxU/jQgHLOKod8zBGCW
	9bkzPzTvcrEaQakfxwEA7/cbve+Z5wAViQvCt0Vy3OdUMBbUxnAHPCpcMLV7Y4ESGbO9d4u2FSslH
	3GZRruWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgYE-0000000FrHP-3bbE;
	Thu, 10 Dec 2026 15:59:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgYD-0000000FrHE-2HaK
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 15:59:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A870762F94;
	Thu, 10 Dec 2026 15:59:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060F01F0092B;
	Thu, 10 Dec 2026 15:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918360;
	bh=QsdFR5BmmdeJJeZyWtV4Xj5lTEh0NmsNpca8QDkBRSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G9nz5O9bqRt4y1BlO9FrdGUycJG1/B9gpH/VQaMO8P1qBy7NR630S6i2ATqcWzn+H
	 oGE8+IkFCbXgFVD0Nb8InBuBTmReg9UUogbfTbkktF3Kl1tXpAIf3cfavSSxd8lFnI
	 jVbhGSZISpkVNdVy0I3uzrjthLZhxQbrq56G/hM5uzorNoCJg1FLyKgBjPral/ZYIT
	 gAYK7HfCwCJOo09tlHI4KOCMjw4DJDWgXrrnIrF88l/OguytzwSQoM9LLxuFaP19ny
	 BbWS/PwcfyuM0TW2aK+HmQH7TYKSkSTtWthdKxTkKH7699DYDjoznKujpIxK9Pu0ky
	 gR2s3+NKMHphA==
Message-ID: <sashiko-outbox-261530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to
 prepare for rewrite
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:59:19 +0000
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBjYWRlbmNlLXRvcnJl
bnQ6IGNvbW1pdCBtZXNzYWdlIGNvbnRyYWRpY3RzIGRpZmYgb24gbW92ZWQKICBoZWxwZXJzCi0t
Cgpjb21taXQgODI4MjcxMzI0OGE1NTlmNjcxNTU1MWRhYjMzOTliMzk4YmNjMjg2MQpBdXRob3I6
IEJlbmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KCnBoeTogY2FkZW5j
ZS10b3JyZW50OiByZW5hbWUgc3ltYm9scyB0byBwcmVwYXJlIGZvciByZXdyaXRlCgpUaGlzIGNv
bW1pdCByZW5hbWVzIHN0cnVjdHMsIGZpZWxkcywgYW5kIGZ1bmN0aW9ucyBpbiB0aGUgQ2FkZW5j
ZSBUb3JyZW50ClBIWSBkcml2ZXIgdG8gc2hvcnRlciB0cF8gbmFtZXMgYW5kIGFkZHMgc2VjdGlv
bi1oZWFkZXIgYmFubmVycyBpbgpwcmVwYXJhdGlvbiBmb3IgYSBkcml2ZXIgcmV3cml0ZS4KCj4g
TW92ZSBjbG9jay1wcm92aWRlciwgcmVzZXQsIHBvd2VyIG1hbmFnZW1lbnQsIHBvcnQgY29uZmln
dXJhdGlvbiBhbmQKPiBEaXNwbGF5UG9ydCBoZWxwZXJzIGludG8gZnVuY3Rpb25hbCBncm91cHMg
dG8gbWFrZSBzdWJzZXF1ZW50IGNoYW5nZXMKPiBlYXNpZXIgdG8gZm9sbG93LgoKW1NldmVyaXR5
OiBMb3ddCklzIHRoaXMgcGFyYWdyYXBoIGFjY3VyYXRlIGFib3V0IHdoYXQgdGhlIHBhdGNoIG1v
dmVzPwoKTm9uZSBvZiB0aGUgY2xvY2stcHJvdmlkZXIsIHJlc2V0ICh0cF9vZl9nZXRfcmVzZXQo
KSksIHBvd2VyIG1hbmFnZW1lbnQKKHRwX3N1c3BlbmRfbm9pcnEoKSwgdHBfcmVzdW1lX25vaXJx
KCkpLCBvciBwb3J0IGNvbmZpZ3VyYXRpb24KKHRwX3BoeV9pbml0KCksIGNkbnNfdG9ycmVudF9w
aHlfY29uZmlndXJlX211bHRpbGluaygpKSBoZWxwZXJzIGFyZQpyZWxvY2F0ZWQgaW4gdGhpcyBj
b21taXQuCgpUaGUgb25seSBjb2RlIG1vdmVzIGFyZSByZWxvY2F0aW5nIHRoZSB0aHJlZSByZWZj
bGsgc3RydWN0IGRlZmluaXRpb25zCmFuZCBzaGlmdGluZyB0cF9kcHR4X3dhaXRfcG1hX2Ntbl9y
ZWFkeSgpIGFib3ZlIHRwX2RwX3J1bigpLCBhbG9uZ3NpZGUKaW5zZXJ0aW5nIGZvdXIgc2VjdGlv
bi1oZWFkZXIgYmFubmVycy4KCkxhdGVyIHBhdGNoZXMgaW4gdGhlIHNlcmllcyAoY29tbWl0ICJw
aHk6IGNhZGVuY2UtdG9ycmVudDogdW5pZnkgbGluawpjb25maWd1cmF0aW9uIGluIHRoZSBwcm9i
ZSIgYW5kIGNvbW1pdCAicGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHJld3JpdGUKVG9ycmVudCBQSFkg
ZHJpdmVyIikgZmluaXNoIHJlb3JnYW5pemluZyB0aGUgZmlsZSwgc28gdGhpcyBjb21taXQgbWVz
c2FnZQpzaG91bGQgZGVzY3JpYmUgb25seSB3aGF0IHRoaXMgcGF0Y2ggYWN0dWFsbHkgbW92ZXMu
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjEwLXBoeS1jYWRlbmNlLXRvcnJlbnQtbmctdjMtMC0yY2NkZDRiZTQ1ZGRAYm9vdGxp
bi5jb20/cGFydD01CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1waHkK
