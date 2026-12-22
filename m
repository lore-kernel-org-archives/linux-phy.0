Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827A9606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 17:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0/7cQA+i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqOnHKsD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e4zkNfaGmoo1igMadCES+QH69O3VcaANkbSYnhr8JhI=; b=0/7cQA+iqtrLhdTTGUO5I+hIxB
	pYSlUNQoYoaDF0qNQd+YGaSMWc/E06CsLFp8qhUoBvMPAlbeFTWTd9SaOeM5iB8GC8UBz1LIrT4iE
	8VUjaD3xQJIIvwviAj0aOeR+0FfmprqCVcd7aFLaZVED/HXaoMSg/XiyWW/PlXt/WCeSEa1XPZmBE
	kchk7gyuppb8lGJ1DelTUaEIgtcUbb5BiaPerZlcsua3PmS6l1pQTQQppnVkN8uo/5mUzNI0KTlUl
	UCFcgo66YQWpoPZsMtTnuaZpgUdDi/xNt1xV6dwrgrbPsx97jnXWtHlSeo540MnSFMK8BqZKdapHg
	mweisQtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg47r-0000000BH55-0Pax;
	Tue, 22 Dec 2026 17:58:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg47p-0000000BH4t-3USf
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 17:58:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CD89660224;
	Tue, 22 Dec 2026 17:58:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD2D1F000D9;
	Tue, 22 Dec 2026 17:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962292;
	bh=ioU5KoMUprooU3T9VOhYtx9uLBsE6BCcvGnNGlOADBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IqOnHKsDthJbe6zXJ4AYR8qOzmkHPRAwaMXJTR553Wf/85HWRMYNV7StBxtonvyEG
	 b6TzA0FKcEgDG6OywCR0JheHohuVFsGVJlFpbNO1KVxzjyDWRX8Ni2I6/EP3G9wVDt
	 oHNznZeJMr/9C7YQTsb94C8OwMVAPXrbmGisBvdjywkVlfl4MrF3bUxW4MUkxFrXjo
	 8JionMuk9GRbmSfo3jraflVpCeRCqC5CGKZ3mh1USXSyIEdg/jlMd2x/zZyUXRBhz6
	 Vn6NkugyWy0DnIXEYy05ZDlvjmD4BGKaMU0+uzUL041ruT5Hy2cXsj/XA2BRx77eKs
	 1u4ZBad8O3v7g==
Message-ID: <sashiko-outbox-284756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/22] phy: cadence-torrent: allow config on an
 already-configured DP link
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-17-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-17-5319a401a2e0@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:58:11 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogY2FkZW5jZS10
b3JyZW50OiB0cF9waHlfb24oKSBlcnJvciByb2xsYmFjayBtaXNoYW5kbGVzCiAgYWxyZWFkeV9j
b25maWd1cmVkCi0gW01lZGl1bV0gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHRwX3BoeV9vbigpIHNr
aXBzIHRwX2RwX3J1bigpIGFmdGVyCiAgZWFybHkgbGFuZSByZWNvbmZpZwotLQoKY29tbWl0IDVh
NmIyZTE5MjVhZmY1YmQ4MzZmYjEyMzMxYzY5MDZjYTAwNmE0OGIKQXV0aG9yOiBCZW5qYW1pbiBS
b2JpbiA8YmVuamFtaW4ucm9iaW5AYm9vdGxpbi5jb20+CgpwaHk6IGNhZGVuY2UtdG9ycmVudDog
YWxsb3cgY29uZmlnIG9uIGFuIGFscmVhZHktY29uZmlndXJlZCBEUCBsaW5rCgpUaGlzIGNvbW1p
dCB0cmFja3MgdGhlIGFscmVhZHktY29uZmlndXJlZCBzdGF0ZSBwZXIgbGluayBpbnN0ZWFkIG9m
IHBlcgpQSFksIHJlY292ZXJzIHRoZSBhY3RpdmUgRFAgbGFuZSBjb3VudCBmcm9tIGhhcmR3YXJl
IGluIHRwX3BoeV9pbml0KCksCmFuZCBhbGxvd3MgY29uZmlndXJpbmcgYWxyZWFkeS1jb25maWd1
cmVkIERpc3BsYXlQb3J0IGxpbmtzLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvY2FkZW5j
ZS9waHktY2FkZW5jZS10b3JyZW50LmMgYi9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNl
LXRvcnJlbnQuYwo+IGluZGV4IGNiZDFkZTcyNDY4ZjQuLmU2NTdmZGMwZTFjZDAgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiArKysgYi9k
cml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwoKWyAuLi4gXQoKPiBAQCAt
MTU3MiwxNyArMTU5MCwxMyBAQCBzdGF0aWMgaW50IHRwX3BoeV9vbihzdHJ1Y3QgcGh5ICpwaHkp
Cj4gIAkJZ290byByZXNldF9saW5rOwo+ICAJfQo+ICAKPiAtCWlmICh0cF9kYXRhLT5hbHJlYWR5
X2NvbmZpZ3VyZWQpIHsKPiAtCQkvKiBHaXZlIDVtcyB0byAxMG1zIGRlbGF5IGZvciB0aGUgUElQ
RSBjbG9jayB0byBiZSBzdGFibGUgKi8KPiAtCQl1c2xlZXBfcmFuZ2UoNTAwMCwgMTAwMDApOwo+
IC0JCWdvdG8gc3RhcnRlZDsKPiAtCX0KPiAtCj4gIAlpZiAobGluay0+cGh5X3R5cGUgPT0gVFlQ
RV9EUCkgewo+IC0JCXJldCA9IHRwX2RwX3J1bih0cF9kYXRhLCBsaW5rKTsKPiAtCQlpZiAocmV0
IDwgMCkgewo+IC0JCQlkZXZfZXJyKHRwX2RhdGEtPmRldiwgIkZhaWxlZCB0byBzdGFydCBEaXNw
bGF5UG9ydCBsaW5rXG4iKTsKPiAtCQkJZ290byByZXNldF9saW5rOwo+ICsJCWlmICghbGluay0+
YWxyZWFkeV9jb25maWd1cmVkKSB7Cj4gKwkJCXJldCA9IHRwX2RwX3J1bih0cF9kYXRhLCBsaW5r
KTsKPiArCQkJaWYgKHJldCA8IDApIHsKPiArCQkJCWRldl9lcnIodHBfZGF0YS0+ZGV2LCAiRmFp
bGVkIHRvIHN0YXJ0IERpc3BsYXlQb3J0IGxpbmtcbiIpOwo+ICsJCQkJZ290byByZXNldF9saW5r
Owo+ICsJCQl9Cj4gIAkJfQo+ICAJfSBlbHNlIGlmIChsaW5rLT5waHlfdHlwZSA9PSBUWVBFX1BD
SUUgfHwgbGluay0+cGh5X3R5cGUgPT0gVFlQRV9VU0IpIHsKCltTZXZlcml0eTogTWVkaXVtXQpD
YW4gdGhpcyBza2lwIHRwX2RwX3J1bigpIGFmdGVyIGFuIGVhcmx5IGxhbmUgY291bnQgcmVjb25m
aWd1cmF0aW9uPwoKSWYgcGh5X2NvbmZpZ3VyZSgpIGNoYW5nZXMgdGhlIGxhbmUgY291bnQgYmVm
b3JlIHRoZSBmaXJzdApwaHlfcG93ZXJfb24oKSwgdHBfZHBfc2V0X2xhbmVzKCkgcmVzZXRzIHRo
ZSBsYW5lcyBhbmQgZGlzYWJsZXMgdGhlaXIKUExMIGNsb2Nrcywgd2hpbGUgdHBfcGh5X2NvbmZp
Z3VyZSgpIGRlZmVycyB0cF9kcF9ydW4oKSBiZWNhdXNlCnBoeS0+cG93ZXJfY291bnQgaXMgMC4K
ClNpbmNlIGxpbmstPmFscmVhZHlfY29uZmlndXJlZCBpcyBzdGlsbCB0cnVlLCB0aGUgbmV4dCB0
cF9waHlfb24oKSBza2lwcwp0cF9kcF9ydW4oKSBhbmQgcmV0dXJucyAwLCBsZWF2aW5nIHRoZSBE
aXNwbGF5UG9ydCBsaW5rIGRpc2FibGVkIGluc3RlYWQKb2YgaW4gUE9XRVJTVEFURV9BMC4gIENs
ZWFyaW5nIGxpbmstPmFscmVhZHlfY29uZmlndXJlZCB3aGVuIHJ1bl9uZWVkZWQKaXMgc2V0IGlu
IHRwX3BoeV9jb25maWd1cmUoKSB3b3VsZCBlbnN1cmUgdHBfcGh5X29uKCkgc3RhcnRzIHRoZSBs
aW5rLgoKWyAuLi4gXQoKPiBAQCAtMTU5NCw5ICsxNjA4LDEzIEBAIHN0YXRpYyBpbnQgdHBfcGh5
X29uKHN0cnVjdCBwaHkgKnBoeSkKPiAgCQkJZGV2X2Vycih0cF9kYXRhLT5kZXYsICJUaW1lb3V0
IHdhaXRpbmcgZm9yIFBIWSBzdGF0dXMgcmVhZHlcbiIpOwo+ICAJCQlnb3RvIHJlc2V0X2xpbms7
Cj4gIAkJfQo+ICsJfSBlbHNlIGlmIChsaW5rLT5hbHJlYWR5X2NvbmZpZ3VyZWQpIHsKPiArCQkv
KiBHaXZlIDVtcyB0byAxMG1zIGRlbGF5IGZvciB0aGUgY2xvY2sgdG8gYmUgc3RhYmxlICovCj4g
KwkJdXNsZWVwX3JhbmdlKDUwMDAsIDEwMDAwKTsKPiAgCX0KPiAgCj4gLXN0YXJ0ZWQ6Cj4gKwkv
KiBBZnRlciB0aGUgZmlyc3QgcG93ZXIgb24sIHVzZSB0aGUgbm9ybWFsIHN0YXJ0dXAgcGF0aCAq
Lwo+ICsJbGluay0+YWxyZWFkeV9jb25maWd1cmVkID0gZmFsc2U7Cj4gIAl0cF9kYXRhLT5uYl9w
aHlfb24rKzsKPiAgCWdvdG8gZG9uZTsKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgdGhlIGVy
cm9yIHBhdGggaW4gdHBfcGh5X29uKCkgYWxzbyBjbGVhciBsaW5rLT5hbHJlYWR5X2NvbmZpZ3Vy
ZWQKYW5kIGF2b2lkIGFzc2VydGluZyB0cF9kYXRhLT5waHlfcnN0IHdoaWxlIHNpYmxpbmcgbGlu
a3MgYXJlIHN0aWxsCmFscmVhZHkgY29uZmlndXJlZD8KCmRyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jOnRwX3BoeV9vbigpIHsKCS4uLgpyZXNldF9saW5rOgoJcmVzZXRf
Y29udHJvbF9hc3NlcnQobGluay0+bG5rX3JzdCk7CnBoeV9yZXNldDoKCWlmICh0cF9kYXRhLT5u
Yl9waHlfb24gPT0gMCkKCQlyZXNldF9jb250cm9sX2Fzc2VydCh0cF9kYXRhLT5waHlfcnN0KTsK
CS4uLgp9CgpPbiBhIG11bHRpbGluayBQSFksIGlmIHRoZSBmaXJzdCB0cF9waHlfb24oKSBmYWls
cyAoZm9yIGV4YW1wbGUsClBIWV9QQ1NfSVNPX0xJTktfQ1RSTCBwb2xsaW5nIHRpbWVzIG91dCks
IHBoeV9yZXNldCBhc3NlcnRzIHRoZSBzaGFyZWQKdHBfZGF0YS0+cGh5X3JzdCBiZWNhdXNlIG5i
X3BoeV9vbiBpcyAwLCBicmluZ2luZyBkb3duIHN0aWxsLXJ1bm5pbmcKYm9vdGxvYWRlci1jb25m
aWd1cmVkIHNpYmxpbmcgbGlua3MuCgpJbiBhZGRpdGlvbiwgcmVzZXRfbGluayBhc3NlcnRzIGxp
bmstPmxua19yc3Qgd2hpbGUgbGVhdmluZwpsaW5rLT5hbHJlYWR5X2NvbmZpZ3VyZWQgc2V0LiAg
VGhhdCBwcmV2ZW50cyB0cF9waHlfb2ZmKCkgb24gc2libGluZwpsaW5rcyBmcm9tIGFzc2VydGlu
ZyB0cF9kYXRhLT5waHlfcnN0IGFuZCBjYXVzZXMgbGF0ZXIgdHBfcGh5X29uKCkgb3IKdHBfcGh5
X2luaXQoKSByZXRyaWVzIG9uIHRoZSByZXNldCBsaW5rIHRvIHNraXAgbm9ybWFsIERQIHN0YXJ0
dXAuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYxMjIyLXBoeS1jYWRlbmNlLXRvcnJlbnQtbmctdjQtMC01MzE5YTQwMWEyZTBAYm9v
dGxpbi5jb20/cGFydD0xNwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcGh5Cg==
