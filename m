Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE80606A333
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 18:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xU+Fxh5r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZLwUX2J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UKmses0/ZBs9KFAVubUMBo7+RSxN5UXM5StQdpG8frs=; b=xU+Fxh5rohO4BsGUYNGTILHXm/
	bSXATJECe9gFFCBVhXcMH+WImWAgsDfPRnYxJ+BSvlDtJKVHd1ydsoocGOGtjuUzg3xvpIqLtSSBj
	8gkMmLtrnr4EEW93Ga67z44PxiQGud8H792pUhIgpUZAPXXC+A47qLgCJtQxB7IJFFb4YNwZwiKch
	zGokRHoXhq5qtkDswIK8Wc6gOblRPWaEWhBEI+utwIoZjVigy14ZONsAmQLSA935wI5m1vVJrELQB
	HQVUtYB1Qk6/hLWsnxnKixr1boxLDm/G4ugsZFFqYBsGFVDDtXyCnIkGAoVy+TkE5uW09I7QFPkmY
	npccm2Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4FB-0000000BHbx-06n4;
	Tue, 22 Dec 2026 18:05:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4F9-0000000BHbp-2P4Q
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 18:05:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E94A40A20;
	Tue, 22 Dec 2026 18:05:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C7C1F000D9;
	Tue, 22 Dec 2026 18:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962746;
	bh=IEEfGRY/7NWKtJ7MCHJdd1O5lSGtiJXaJ4e4kR+wWJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZLwUX2J8F1FsnOAT2p0ACMzx/p9IESIQZaqe07p1BdUP4J4S41r37DpFatKCV3Tn
	 Bu1byXLxu6VDOHmXBYWKi10VvdeuKmaV+LoGuVr7Vil2Zx3eKlhjDI5nH+xw6uzu0Q
	 BV4HJAz1qjbfcTBpMpJn7yvrgcb/tdpmloopXBs+IgRsxmFUyXOM7OaRogE8eOOk+7
	 fq/OcXyh79ryT9Udwtjjah6kWliB9klhyCyqsiXwvAvR3owhqYJp0ccddvVuTzBJa3
	 ApKyeH8IaID8TPukyQ9T5mRbwC+h2dDkk0XZZtGuhI20ToWj8Zjcb6AQmaFQUwtzGE
	 PdHdFAD6wehRw==
Message-ID: <sashiko-outbox-284767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 18/22] phy: cadence-torrent: only enable internal SSC
 when no external SSC
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-18-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-18-5319a401a2e0@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:05:46 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBjYWRlbmNlLXRv
cnJlbnQ6IG5vbi1OT19TU0MgbGluay0+c3NjX21vZGUgYnJlYWtzIERQCiAgdGFibGUgbG9va3Vw
cwotLQoKY29tbWl0IGYzMDA1NWMyNmFlMjE1YTA2MjZlYTZhMjZkODM1YzcyNTAyZmFkZDIKQXV0
aG9yOiBCZW5qYW1pbiBSb2JpbiA8YmVuamFtaW4ucm9iaW5AYm9vdGxpbi5jb20+CgpwaHk6IGNh
ZGVuY2UtdG9ycmVudDogb25seSBlbmFibGUgaW50ZXJuYWwgU1NDIHdoZW4gbm8gZXh0ZXJuYWwg
U1NDCgpUaGlzIGNvbW1pdCBtYWtlcyBsaW5rLT5zc2NfbW9kZSB0aGUgc2luZ2xlIHNvdXJjZSBv
ZiB0cnV0aCBmb3IgRGlzcGxheVBvcnQKU1NDIGNvbmZpZ3VyYXRpb24gc28gaW50ZXJuYWwgU1ND
IGlzIG5vdCBlbmFibGVkIHdoZW4gZXh0ZXJuYWwgU1NDIGlzCmNvbmZpZ3VyZWQsIGFuZCByZXN0
b3JlcyBsaW5rLT5zc2NfbW9kZSBpbiB0cF9jb25maWd1cmVfbGlua3MoKSBpbnN0ZWFkIG9mCmFs
d2F5cyBpbml0aWFsaXppbmcgd2l0aG91dCBTU0MuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3Bo
eS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jCj4gaW5kZXggZTY1N2ZkYzBlMWNkMC4uZWI2MGFiOTlhNjc4ZCAx
MDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+
ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gQEAgLTEy
OTYsOCArMTI5NiwxMiBAQCBzdGF0aWMgaW50IHRwX2RwX2NvbmZpZ3VyZV9yYXRlKHN0cnVjdCB0
cF9kYXRhICp0cF9kYXRhLCBzdHJ1Y3QgdHBfbGluayAqbGluaywKPiAgCX0KPiAgCW5kZWxheSgy
MDApOwo+ICAKPiArCS8qIElmIHNwcmVhZCBzcGVjdHJ1bSBjbG9jayAoU1NDKSBpcyBleHRlcm5h
bCwgZG8gbm90IGVuYWJsZSBpbnRlcm5hbCBTU0MgKi8KPiArCWlmIChsaW5rLT5zc2NfbW9kZSAh
PSBFWFRFUk5BTF9TU0MpCj4gKwkJbGluay0+c3NjX21vZGUgPSBkcC0+c3NjID8gSU5URVJOQUxf
U1NDIDogTk9fU1NDOwo+ICsKPiAgCS8qIFJlY29uZmlndXJlIHJlZ2lzdGVycyBhc3NvY2lhdGVk
IHdpdGggbGluayByYXRlICovCj4gLQl0cF9kcF91cGRhdGVfcGxsX2ZyZXEodHBfZGF0YSwgbGlu
aywgZHAtPmxpbmtfcmF0ZSwgZHAtPnNzYyk7Cj4gKwl0cF9kcF91cGRhdGVfcGxsX2ZyZXEodHBf
ZGF0YSwgbGluaywgZHAtPmxpbmtfcmF0ZSwgbGluay0+c3NjX21vZGUgPT0gSU5URVJOQUxfU1ND
KTsKPiAgCXJldHVybiAwOwo+ICB9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHNldHRpbmcgbGlu
ay0+c3NjX21vZGUgdG8gSU5URVJOQUxfU1NDIGhlcmUgYnJlYWsgRGlzcGxheVBvcnQgcmVnaXN0
ZXIKdGFibGUgbG9va3VwcyBvbiByZXN1bWU/CgpXaGVuIHRwX3Jlc3VtZV9ub2lycSgpIGNhbGxz
IHRwX2NvbmZpZ3VyZV9saW5rcygpLAp0cF9jb25maWd1cmVfc2luZ2xlX2xpbmsoKSBhbmQgY2Ru
c190b3JyZW50X3BoeV9jb25maWd1cmVfbXVsdGlsaW5rKCkgcGFzcwpsaW5rLT5zc2NfbW9kZSBk
aXJlY3RseSB0byBjZG5zX3RvcnJlbnRfZ2V0X3RibF92YWxzKCkgd2l0aG91dCBjbGFtcGluZwpU
WVBFX0RQIHRvIE5PX1NTQy4KCkFsbCBUWVBFX0RQIGVudHJpZXMgaW4gdGhlIGRyaXZlcidzIGxv
b2t1cCB0YWJsZXMgYXJlIGtleWVkIG9ubHkgd2l0aApOT19TU0MsIHNvIHRoZSBsb29rdXBzIHJl
dHVybiBOVUxMIGFuZCBzaWxlbnRseSBza2lwIFBNQSBjb21tb24sIFRYIGxhbmUsCmFuZCBSWCBs
YW5lIHJlZ2lzdGVyIGluaXRpYWxpemF0aW9uLiAgVGhlIHNhbWUgbWlzcyBoYXBwZW5zIGF0IHBy
b2JlIHRpbWUKd2hlbiBjZG5zLHNzYy1tb2RlIGlzIHNldCB0byBJTlRFUk5BTF9TU0Mgb3IgRVhU
RVJOQUxfU1NDLgoKVGhpcyBpcyByZXNvbHZlZCBsYXRlciBpbiB0aGUgc2VyaWVzIGJ5IGNvbW1p
dCAicGh5OiBjYWRlbmNlLXRvcnJlbnQ6CnJld3JpdGUgVG9ycmVudCBQSFkgZHJpdmVyIiwgd2hp
Y2ggcmVtb3ZlcyB0aGUgbG9va3VwIHRhYmxlcy4gIE5vcm1hbGl6aW5nCnNzYyB0byBOT19TU0Mg
Zm9yIFRZUEVfRFAgaW4gdHBfY29uZmlndXJlX3NpbmdsZV9saW5rKCkgYW5kCmNkbnNfdG9ycmVu
dF9waHlfY29uZmlndXJlX211bHRpbGluaygpIHdvdWxkIHByZXNlcnZlIGJpc2VjdGFiaWxpdHku
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjIyLXBoeS1jYWRlbmNlLXRvcnJlbnQtbmctdjQtMC01MzE5YTQwMWEyZTBAYm9vdGxp
bi5jb20/cGFydD0xOAoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
