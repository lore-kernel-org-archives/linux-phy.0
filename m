Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EC8606A32F
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 12:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C+JPabg6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVocIzhA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vPYZxuKMxoMgcLzvyZXBE7fuV6Xb7zNEUi07+X2bhrI=; b=C+JPabg66W7QZ78Tj39yJ7jxdR
	K/7nDf9mqcE0aiqgWio6U9lP8rbFuFblEmfkEwvS1fyDRqeuD5LBfEw3IzxeX+yDADNjuYXfFxN3M
	0FKTekUdfNNxD1cPsvXyPs5v055oqfopWilsYgdhkXbJsk4k62OU57pUPok4B39pM0N4GxWNyqPrV
	FDvjxeAAV5G3iZswC4QXmMcCQYW6XmQ5t7E0wTaZVyTbS/8MMk3k4hFxbA0c5biYtjngot0dUVwpF
	qfL0PoNWiuBJskF+6Hsd/Od3Q2gWDq6Y2WmuQZNrEOUm1UzXzeXZRSIqrsSm/dAWl23BA0jMH2hU+
	H9OWVuvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGNc-0000000Bw5e-0xEx;
	Wed, 09 Dec 2026 12:02:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGNa-0000000Bw5H-1ep7
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 12:02:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B1854040B;
	Wed,  9 Dec 2026 12:02:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7C31F0092B;
	Wed,  9 Dec 2026 12:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817756;
	bh=YkxYIuiEG/goakyjxjOsGIc6T8+IAnUVCc+4MkkwgMY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UVocIzhAeyFigTN2R1AX/OxM93YbAGCqk1IYObhe7VsKoJydV8e4tsAOSBsvz17F7
	 XsnmmaOpXVmO9+ObvuQ0P/5PsmWIs6IKWM3bD2TG9H8FpequJBQRxsMJj15LFr6/I5
	 CWZylqUoUVWi0Q7rpmvEbihW6Z7qp0vM/lZpnSDFXrshJ+QP6rmUlqqKRROvQ7J+Js
	 oxVUV7eZx465qLRUdq8QNJKRMrhdjH55DtHqcVg3sc8rCOQV+AGNyjsFplQ1mH8hzk
	 vhLCavygcsSGsvcRwzRa93+lOEAcs9MlleqpDQXLESUo28gd9pH0JzAcVmEeyZ0QfF
	 5DoNz0g/AkFBg==
Message-ID: <sashiko-outbox-258658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] phy: qcom: qmp-combo: Defer orientation changes
 while DP is powered on
To: "Abel Vesa" <abel.vesa@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-2-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
 <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-2-b2df06ac46f1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:02:35 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBxY29tLXFtcC1j
b21ibzogcW1wX2NvbWJvX2RwX3Bvd2VyX29mZigpIGNhbiByZWNvbmZpZ3VyZQogIGludG8gVVNC
NCBtb2RlCi0tCgpjb21taXQgNTY1MGM5ZGQ3OThmM2M2MDI4ZmRjMGZiMjMyZjI3ZmY0YjI2ZWI3
YwpBdXRob3I6IEFiZWwgVmVzYSA8YWJlbC52ZXNhQG9zcy5xdWFsY29tbS5jb20+CgpwaHk6IHFj
b206IHFtcC1jb21ibzogRGVmZXIgb3JpZW50YXRpb24gY2hhbmdlcyB3aGlsZSBEUCBpcyBwb3dl
cmVkIG9uCgpUaGlzIGNvbW1pdCBkZWZlcnMgVHlwZS1DIG9yaWVudGF0aW9uIGNoYW5nZXMgcmVx
dWVzdGVkIHdoaWxlIHRoZSBEUCBQSFkgaXMKcG93ZXJlZCBvbiwgc3RvcmluZyB0aGUgbmV3IG9y
aWVudGF0aW9uIGluIHBlbmRpbmdfb3JpZW50YXRpb24gYW5kIGFwcGx5aW5nCml0IHdoZW4gdGhl
IERQIFBIWSBwb3dlcnMgb2ZmIG9yIGR1cmluZyBhbiBpbnRlcnZlbmluZyBtb2RlIHN3aXRjaC4g
IEl0CmFsc28gbW92ZXMgdGhlIHBoeV9tdXRleCBndWFyZCBpbiBxbXBfY29tYm9fdHlwZWNfc3dp
dGNoX3NldCgpIGFoZWFkIG9mIHRoZQpQSFkgbW9kZSBjaGVjay4KCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jIGIvZHJpdmVycy9waHkvcXVh
bGNvbW0vcGh5LXFjb20tcW1wLWNvbWJvLmMKPiBpbmRleCA4YjRkYmM0ZmYxZGQxLi43NDVkMmM5
ODEwY2YyIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1j
b21iby5jCj4gKysrIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLWNvbWJvLmMK
ClsgLi4uIF0KCj4gQEAgLTQzMjQsNiArNDMyOSwyMiBAQCBzdGF0aWMgaW50IHFtcF9jb21ib19k
cF9wb3dlcl9vZmYoc3RydWN0IHBoeSAqcGh5KQo+ICAKPiAgCXFtcC0+ZHBfcG93ZXJlZF9vbiA9
IGZhbHNlOwo+ICAKPiArCS8qCj4gKwkgKiBBcHBseSBhbiBvcmllbnRhdGlvbiBjaGFuZ2UgdGhh
dCBjYW1lIGluIHdoaWxlIERQIHdhcyBydW5uaW5nLAo+ICsJICogdW5sZXNzIHRoZSBQSFkgZ290
IHN3aXRjaGVkIHRvIFVTQjQgbWVhbndoaWxlLCB3aGljaCBoYXMgbm8KPiArCSAqIG9yaWVudGF0
aW9uIGhhbmRsaW5nIGFuZCBtdXN0IG5vdCBiZSByZXNldCB1bmRlciB0aGUgVVNCNCByb3V0ZXIu
Cj4gKwkgKi8KPiArCWlmIChxbXAtPnBlbmRpbmdfb3JpZW50YXRpb24gIT0gVFlQRUNfT1JJRU5U
QVRJT05fTk9ORSkgewo+ICsJCWlmICghcW1wLT51c2I0X2luaXRfY291bnQpIHsKPiArCQkJcW1w
LT5vcmllbnRhdGlvbiA9IHFtcC0+cGVuZGluZ19vcmllbnRhdGlvbjsKPiArCj4gKwkJCWlmIChx
bXAtPmluaXRfY291bnQpCj4gKwkJCQlxbXBfY29tYm9fcmVjb25maWd1cmVfcGh5KHFtcCwgcW1w
LT5xbXBwaHlfbW9kZSk7Cj4gKwkJfQo+ICsKPiArCQlxbXAtPnBlbmRpbmdfb3JpZW50YXRpb24g
PSBUWVBFQ19PUklFTlRBVElPTl9OT05FOwo+ICsJfQo+ICsKPiAgCW11dGV4X3VubG9jaygmcW1w
LT5waHlfbXV0ZXgpOwo+ICAKPiAgCXJldHVybiAwOwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiB0
aGlzIHJlY29uZmlndXJlIHRoZSBQSFkgaW50byBRTVBQSFlfTU9ERV9VU0I0IGFmdGVyIFVTQjQg
aGFzIGFscmVhZHkKZXhpdGVkPwoKSWYgcW1wX2NvbWJvX3VzYjRfaW5pdCgpIGFuZCBxbXBfY29t
Ym9fdXNiNF9leGl0KCkgcnVuIHdoaWxlIERQIGlzIHN0aWxsCnBvd2VyZWQgb24sIHFtcC0+dXNi
NF9pbml0X2NvdW50IHJldHVybnMgdG8gMCB3aXRoIHAycnIycF9waXBlX2NsayBkaXNhYmxlZAp3
aGlsZSBxbXAtPnFtcHBoeV9tb2RlIHN0YXlzIFFNUFBIWV9NT0RFX1VTQjQgKGFuZCBxbXBfY29t
Ym9fdHlwZWNfbXV4X3NldCgpCnJldHVybnMgZWFybHkgd2hpbGUgZHBfcG93ZXJlZF9vbiBpcyB0
cnVlKS4KCnFtcF9jb21ib19kcF9wb3dlcl9vZmYoKSB0aGVuIGNhbGxzIHFtcF9jb21ib19yZWNv
bmZpZ3VyZV9waHkoKSBpbgpRTVBQSFlfTU9ERV9VU0I0IHdpdGggcDJycjJwX3BpcGVfY2xrIG9m
Zi4gIFRoYXQgc2tpcHMgZHBfYXV4X2luaXQoKSB3aGlsZQpkcF9pbml0X2NvdW50IGlzIG5vbi16
ZXJvIGFuZCwgd2hlbiB1c2JfaW5pdF9jb3VudCBpcyBub24temVybywgY2F1c2VzCnFtcF9jb21i
b191c2JfcG93ZXJfb24oKSB0byB0aW1lIG91dCBhbmQgdW5iYWxhbmNlIHFtcC0+cGlwZV9jbGsu
CgpDaGVja2luZyBxbXAtPnFtcHBoeV9tb2RlICE9IFFNUFBIWV9NT0RFX1VTQjQgaGVyZSBhbmQg
Y2xlYXJpbmcKcW1wLT5wZW5kaW5nX29yaWVudGF0aW9uIGluIHFtcF9jb21ib191c2I0X2luaXQo
KSB3b3VsZCBjbG9zZSB0aGlzIHBhdGguCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6
Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA5LXBoeS1xY29tLXFtcC1jb21iby1vcmll
bnRhdGlvbi1tb2RlLXdpdGgtZHAtdjEtMC1iMmRmMDZhYzQ2ZjFAb3NzLnF1YWxjb21tLmNvbT9w
YXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
