Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B67606A333
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 17:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xn1hVrZ7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqLrBJbI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nM6GEKS9DY0r4puF4zweCJuiO2BXvZR85GqpoCOK1lc=; b=Xn1hVrZ7TJK2kaQHNIbvXtEFa4
	KhzgO/y4ol2fpc5EAygMXT8ZL6dspdLEH6r+qOY3anNnnve5MLw9j82khU6nyYDm2Grx72FY/lM0E
	mQNm+9FRXSlVLI/NUDN1vVQ0jE0FfNLuX0pG7r5GSsUwW3HjHnOsbAZ5NaYOGRkJ1TmSW6Qk7dnrq
	7xzozMQAtMaqT/CuQZuv2leTrflFZSwoG3ERigWL2AydzmL6O704sG9c3TUCDkyU9J2huI4vqmHz3
	4IMyPnkHJ6zQMQ2S/5y1Ahpr5FklrBSXqd/ADNW3DJLDIWap2KLBNahhUW+tj/E94n0n7fj2ZfcsN
	Vo4KwjaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3TU-0000000BBZp-3fIG;
	Tue, 22 Dec 2026 17:16:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3TT-0000000BBYg-2nno
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 17:16:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A834F6145C;
	Tue, 22 Dec 2026 17:16:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095601F000DA;
	Tue, 22 Dec 2026 17:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959790;
	bh=n383YIYlSIbQxQhBxL54LqpJS4YJPlXjycpyebqokvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hqLrBJbI79HyfP1JwP6VdaeMseihu62TBuk7vWoE+98WqjjtxNNqLAEfzPF6yskvn
	 YGKW/LsiF+bhdPJ3BLpjsKHIKF1T2S3+/NHtZF5AkkdfmjGBGk7nGeRN2hg8tlP+0V
	 LwFujQ8i/TQjwAeKetCbKZLieGuPEaKyByrR4IeAUo/n/YDFQ85yDjMzWoofesdHuG
	 mLxsagW+fkR2mp2Uhj8Eta7nNdgxhE9xQcDlw5/ElmaQBt1tixDa57lEEBv7MV+tR5
	 zujbjWpeyyWFFyoUkbtegCEhLB0z9Oh9CUua2Ejx898r0dhEuAj/9GlKNLSRI4ex6z
	 gAObmdaHsYo+g==
Message-ID: <sashiko-outbox-284698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/22] phy: cadence-torrent: replace regmap with
 readw/writew
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-6-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-6-5319a401a2e0@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:16:29 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBjYWRlbmNlLXRvcnJl
bnQ6IGRldl9kYmcoKSBpbiB0cF9yZWdfcmVhZCgpIGZsb29kcyBwb2xsaW5nCiAgbG9vcHMKLS0K
CmNvbW1pdCA3NzdjZTczM2UzODhlZjkyOWM1ODBmYTMwYmYzN2M0NjdmMmRhYjRlCkF1dGhvcjog
QmVuamFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPgoKcGh5OiBjYWRlbmNl
LXRvcnJlbnQ6IHJlcGxhY2UgcmVnbWFwIHdpdGggcmVhZHcvd3JpdGV3CgpUaGlzIGNvbW1pdCBy
ZW1vdmVzIHRoZSByZWdtYXAgYW5kIHJlZ21hcF9maWVsZCBhYnN0cmFjdGlvbnMgZnJvbSB0aGUg
Q2FkZW5jZQpUb3JyZW50IFBIWSBkcml2ZXIgaW4gZmF2b3Igb2YgZGlyZWN0IHJlYWR3KCkvd3Jp
dGV3KCkgYW5kIHJlYWRsKCkvd3JpdGVsKCkKaGVscGVycywgYW5kIGFkZHMgZGV2X2RiZygpIHRy
YWNpbmcgb24gZWFjaCByZWdpc3RlciBhY2Nlc3MuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3Bo
eS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jCj4gaW5kZXggMzMxMjY5ODM0ZDE3Zi4uM2M2NWY4ZTM1YTJmMiAx
MDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+
ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCgpbIC4uLiBd
Cgo+ICtzdGF0aWMgdTE2IHRwX3JlZ19yZWFkKGNvbnN0IHN0cnVjdCB0cF9yZWdfYmFzZSAqY3R4
LCB1MzIgcmVnKQo+ICt7Cj4gKwl1MzIgb2Zmc2V0ID0gcmVnIDw8IGN0eC0+cmVnX29mZnNldF9z
aGlmdDsKPiArCXUxNiB2YWwgPSByZWFkdyhjdHgtPmJhc2UgKyBvZmZzZXQpOwo+ICsKPiArCWRl
dl9kYmcoY3R4LT5kZXYsICJyZWFkOiAweCUwOFggPSAweCUwNFhcbiIsIGN0eC0+YmxvY2tfb2Zm
ICsgb2Zmc2V0LCB2YWwpOwo+ICsJcmV0dXJuIHZhbDsKPiArfQoKW1NldmVyaXR5OiBMb3ddCldp
bGwgdGhpcyBkZXZfZGJnKCkgZmxvb2QgdGhlIGtlcm5lbCBsb2cgd2hlbiB0cF9yZWdfcmVhZCgp
IGlzIHBhc3NlZCB0bwpyZWFkX3BvbGxfdGltZW91dCgpPwoKSW4gdHBfZHBfY29uZmlndXJlX3Jh
dGUoKSwgZm91ciByZWFkX3BvbGxfdGltZW91dCgpIGxvb3BzIHBhc3Mgc2xlZXBfdXMgPSAwCndp
dGggYSA1IG1zIFBPTExfVElNRU9VVF9VUywgc28gd2l0aCBkeW5hbWljIGRlYnVnIGVuYWJsZWQg
dGhleSBjYWxsCmRldl9kYmcoKSBvbiBldmVyeSBidXN5LXdhaXQgaXRlcmF0aW9uLiAgVGhhdCBl
dmljdHMgZWFybGllciByZWdpc3RlciB0cmFjZXMKYW5kLCBvbiBhIHNsb3cgY29uc29sZSwgY2Fu
IGNhdXNlIHNwdXJpb3VzIC1FVElNRURPVVQgZmFpbHVyZXMuCgp0cF9waHlfb24oKSBhbHNvIHBv
bGxzIHdpdGggdHBfcmVnX3JlYWQoKSBmb3IgdXAgdG8gMTAwIG1zLiAgVXNpbmcgYSBxdWlldApy
ZWFkIGhlbHBlciBmb3IgcG9sbGluZyAobGlrZSB0aGUgcmVhZGxfcG9sbF90aW1lb3V0KCkgbG9v
cHMgZm9yIERQVFgpIGFuZApsb2dnaW5nIG9uY2UgYWZ0ZXIgdGhlIHdhaXQgY29tcGxldGVzIHdv
dWxkIGF2b2lkIHRoaXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtv
LmRldi8jL3BhdGNoc2V0LzIwMjYxMjIyLXBoeS1jYWRlbmNlLXRvcnJlbnQtbmctdjQtMC01MzE5
YTQwMWEyZTBAYm9vdGxpbi5jb20/cGFydD02CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdAps
aW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
