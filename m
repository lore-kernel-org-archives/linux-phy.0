Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362FC606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cH/KDfWs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVex60gr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KtykaQQP3fIts4sVDWfYpv01ASZtwUS/cRDmj13mUkg=; b=cH/KDfWsXcKVi/7rbivzseJlel
	z3+h4bGsHcsRF1LBJssJ3HtL50xF3QmGFInB/vfOe2qAKj7kJ4hslSztqGfwzZ7NFvdQMgJeUVhxP
	o72Xc305HGE0+VcrW/nS3VgND5quyFVURFQuz3x8dDnwQ3kt5JpFbaCc6KLl4BwFo+3Md9Sp/MEl2
	xAEdAWtTIgNJ5y1nzAJOTvU4tzHcfH4/5lMA71DIu/68AbfyUWxr1zQcBmcjIqJBeIHxW1xu6soiM
	73dXEi/Kg+TJUWEcPXhYu/1os5QAY0fgHnlJQFsUgG9inrVZyL5R/nRmlxp86cLvWq4Di9zkyLp8r
	MGuI4uLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfLO-0000000EoSV-424W;
	Thu, 24 Dec 2026 09:42:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfLO-0000000EoSG-1SP4
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:42:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 90E5260111;
	Thu, 24 Dec 2026 09:42:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1771F000D9;
	Thu, 24 Dec 2026 09:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105361;
	bh=ihnnLb4Z3G0MqCCbgidCKvrVRcMKP215nAW7vJdHhWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gVex60grqXGDyukYrB9RigPBBJeBWzuBKTEiYhvhccBY+lnmsFsjd5CLglaOInAq5
	 i4/egctfUQ+Z3nNVGlj92NyLr0ziaBStCxwyeEF4LLGf2g2eTMEUuJZ7z+6H/io8n2
	 P5EhHNtlV3eLoMU0d74ConUqn/d8ca/Oo36IvNYfy/QDXva3ePU256EDWbIVxlmlBk
	 YJ57m4/rsG9eBTx3OsiT3BcJORYTxwYzFVUx/3sgmRFe3axutPSeX3j4zF/xoL769p
	 cV2rZxeUHsoPbPVj8v/3Q3u8iimx5P1597R/bpLtGAzrBVJO/dKRntTzsNsZOibtPi
	 gy7826X5Neucg==
Message-ID: <sashiko-outbox-287151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-dcphy-rx-v1-v10-5-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
 <20261224-dcphy-rx-v1-v10-5-cbec238464e8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:42:40 +0000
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
YW1zdW5nLWRjcGh5OiBtaXNzaW5nIHNsZWVwIFBNIG9wcyBza2lwcwogIHJlc3VtZSBibG9jayBz
ZXR1cAotLQoKY29tbWl0IDgzMTI4MTgzZGM2ODhmNmQ3MjQ3NGQwYTkzMWU5NDNiNGIyN2E0YmUK
QXV0aG9yOiBKYXNvbiBZYW5nIDxqYXNvbjk4MTY2QGdtYWlsLmNvbT4KCnBoeTogcm9ja2NoaXAt
c2Ftc3VuZy1kY3BoeTogTW92ZSBibG9jay1sZXZlbCBzZXR1cCB0byBydW50aW1lIHJlc3VtZQoK
VGhpcyBjb21taXQgbW92ZXMgdGhlIEFQQiByZXNldCBwdWxzZSBhbmQgQklBUyBibG9jayBzZXR1
cCBvdXQgb2YgdGhlClBIWSBwb3dlci1vbiBwYXRoIGludG8gc2Ftc3VuZ19taXBpX2RjcGh5X3J1
bnRpbWVfcmVzdW1lKCkuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHkt
cm9ja2NoaXAtc2Ftc3VuZy1kY3BoeS5jIGIvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tj
aGlwLXNhbXN1bmctZGNwaHkuYwo+IGluZGV4IDdhMDA5ZDg3YTY2NTYuLmQ2YWNjM2UyZDQ0ODYg
MTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNhbXN1bmct
ZGNwaHkuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zYW1zdW5n
LWRjcGh5LmMKClsgLi4uIF0KCj4gQEAgLTE2NjcsNiArMTY2MiwxMiBAQCBzdGF0aWMgX19tYXli
ZV91bnVzZWQgaW50IHNhbXN1bmdfbWlwaV9kY3BoeV9ydW50aW1lX3Jlc3VtZShzdHJ1Y3QgZGV2
aWNlICpkZXYpCj4gIAkJcmV0dXJuIHJldDsKPiAgCX0KPiAgCj4gKwlyZXNldF9jb250cm9sX2Fz
c2VydChzYW1zdW5nLT5hcGJfcnN0KTsKPiArCXVkZWxheSgxKTsKPiArCXJlc2V0X2NvbnRyb2xf
ZGVhc3NlcnQoc2Ftc3VuZy0+YXBiX3JzdCk7Cj4gKwo+ICsJc2Ftc3VuZ19taXBpX2RjcGh5X2Jp
YXNfYmxvY2tfZW5hYmxlKHNhbXN1bmcpOwo+ICsKPiAgCXJldHVybiAwOwo+ICB9CgpbU2V2ZXJp
dHk6IE1lZGl1bV0KQ2FuIHRoaXMgc2tpcCB0aGUgQVBCIHJlc2V0IGFuZCBCSUFTIHNldHVwIGFj
cm9zcyBzeXN0ZW0gc3VzcGVuZCBhbmQKcmVzdW1lPwoKc2Ftc3VuZ19taXBpX2RjcGh5X3BtX29w
cyBvbmx5IHJlZ2lzdGVycyBydW50aW1lIFBNIGNhbGxiYWNrcy4gIER1cmluZwpzeXN0ZW0gc3Vz
cGVuZCwgZGV2aWNlX3ByZXBhcmUoKSBob2xkcyBhIHJ1bnRpbWUgUE0gcmVmZXJlbmNlLCBzbyBh
bgphY3RpdmUgRFNJMiBkaXNwbGF5IGNhbGxpbmcgcGh5X3Bvd2VyX29mZigpIGZyb20gcm9ja2No
aXBfZHJtX3N5c19zdXNwZW5kKCkKY2Fubm90IHJ1bnRpbWUtc3VzcGVuZCBzYW1zdW5nLT5kZXYs
IGxlYXZpbmcgaXQgUlBNX0FDVElWRSBhY3Jvc3Mgc2xlZXAuCgpPbiByZXN1bWUsIHJvY2tjaGlw
X2RybV9zeXNfcmVzdW1lKCkgY2FsbHMgcGh5X3Bvd2VyX29uKCkgYmVmb3JlCmRldmljZV9jb21w
bGV0ZSgpIGRyb3BzIHRoYXQgcmVmZXJlbmNlLCBzbyBzYW1zdW5nX21pcGlfZGNwaHlfcnVudGlt
ZV9yZXN1bWUoKQppcyBza2lwcGVkLiAgSWYgdGhlIGJsb2NrIGxvc2VzIHBvd2VyIG9yIHJlZ2lz
dGVyIHN0YXRlIGR1cmluZyBzbGVlcCBvcgpoaWJlcm5hdGlvbiByZXN0b3JlLCB0aGUgZGlzcGxh
eSBjYW4gZmFpbCB0byByZWNvdmVyLgoKUmVnaXN0ZXJpbmcgTEFURV9TWVNURU1fU0xFRVBfUE1f
T1BTKHBtX3J1bnRpbWVfZm9yY2Vfc3VzcGVuZCwKcG1fcnVudGltZV9mb3JjZV9yZXN1bWUpIHdv
dWxkIGxldCB0aGUgUEhZIHN1c3BlbmQgYWZ0ZXIgY29uc3VtZXJzIGFuZApyZS1ydW4gdGhpcyBz
ZXR1cCBiZWZvcmUgY29uc3VtZXJzIHBvd2VyIGl0IGJhY2sgb24uCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjI0LWRjcGh5LXJ4
LXYxLXYxMC0wLWNiZWMyMzg0NjRlOEBnbWFpbC5jb20/cGFydD01CgotLSAKbGludXgtcGh5IG1h
aWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
