Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBCA606A690
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 08:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Km4YWoP9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/cuZpmt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/83U9ds5W9XIEHDyZBKLnL8ZM+zgzmbMKOLoxTIugPE=; b=Km4YWoP95AbuHXPNi+EEfdAq3U
	eGNBvF47xRdbmVOoNTjxrUiTIJRDd5GV7dKNISiNujSfXCm9ihWAEOMvbJRa3oxC1Bz0+/pSX+PB8
	otaJSZO9dbRtQPcRZON9lJhiFDSJosyBK35U3ko6au7C7GBDda2ClMVTmKMv8wcguBVNRRjmIRbuR
	iA2yKGkxG2QS4TkeUaUnbpQRWMWYvkOaJkuFgZcQfl0zX/mvaCYjQG4aW5Tb7lQevFvuZ6rpnKGoI
	iSBeWWZHKHIZzs2725ahBfr2ZQejqlqigJBePtZv+SWmbBLnNwSdkExh6FPU30QhT1PlCtrtC723S
	2cMnNnyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZwI-0000000EFN6-0rSq;
	Thu, 10 Dec 2026 08:55:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZwG-0000000EFMM-0oIx
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 08:55:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C7E76244E;
	Thu, 10 Dec 2026 08:55:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2B31F00A2E;
	Thu, 10 Dec 2026 08:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892943;
	bh=DzYp4jrDvnyjoLEekquHs3/4kxU6qNCIFpepEp99vHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C/cuZpmteKqv7DuwQxOBWEJ7N5+J/DcGEiw29kilcXqWEZxuGVVbnLjRwYqw1yzzD
	 dI7qOwpVDDxv+Tg4FOlwZoZyt+wRm1NpXBlmP+g6tcVY1HP3NHb1MG+Vb6kvASq2WQ
	 9l7h/CB1ZF/X59MQR47SLN4HwauHUUX1yv4OS/veTlSRRRFFGMK0JiB/OKimxlrXoj
	 qLKklCg9YOOi2pU0vSysmxGQ5c5895WsHiNX7t4V91E2Uza66c0+Qu1s3Qz6v5J3Gu
	 ul+mrlS88OGqI12s/bwLTF3AU907Q80z1hH08ycENrkDcKnwaqwdDeDQtOTTzge/D+
	 lKeZyaKNAanwQ==
Message-ID: <sashiko-outbox-260587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3 DON'T MERGE] arm64: dts: rockchip: rk3588: add PCIe3
 PHY ref_alt clocks
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210075821.3039234-4-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
 <20261210075821.3039234-4-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:55:42 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogcm9j
a2NoaXA6IHBjaWUzMHBoeSByZWZfYWx0IGNsb2NrcyBlbmFibGVkCiAgdW5jb25kaXRpb25hbGx5
Ci0tCgpjb21taXQgZWExMTZhMzA5NmI5ZTBjYjNmNWNiM2U2ZDFiOGJlZjU3ODQ4NjkwNQpBdXRo
b3I6IFNoYXduIExpbiA8c2hhd24ubGluQHJvY2stY2hpcHMuY29tPgoKYXJtNjQ6IGR0czogcm9j
a2NoaXA6IHJrMzU4ODogYWRkIFBDSWUzIFBIWSByZWZfYWx0IGNsb2NrcwoKVGhpcyBjb21taXQg
c2V0cyBQUExMIHRvIDEwMCBNSHogaW4gcmszNTg4LWJhc2UuZHRzaSBhbmQgYWRkcyB0aGUgZm91
cgpQSFkwL1BIWTEgcmVmX2FsdCBjbG9jayBnYXRlcyB0byB0aGUgcGNpZTMwcGh5IG5vZGUgaW4g
cmszNTg4LWV4dHJhLmR0c2kuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Jv
Y2tjaGlwL3JrMzU4OC1leHRyYS5kdHNpIGIvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9y
azM1ODgtZXh0cmEuZHRzaQo+IGluZGV4IDJiY2YzMGQ4YTMzOGQuLjM0MTcwOGI1YjhjMjMgMTAw
NjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtZXh0cmEuZHRz
aQo+ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LWV4dHJhLmR0c2kK
PiBAQCAtNjYzLDggKzY2MywxMSBAQCBwY2llMzBwaHk6IHBoeUBmZWU4MDAwMCB7Cj4gIAkJY29t
cGF0aWJsZSA9ICJyb2NrY2hpcCxyazM1ODgtcGNpZTMtcGh5IjsKPiAgCQlyZWcgPSA8MHgwIDB4
ZmVlODAwMDAgMHgwIDB4MjAwMDA+Owo+ICAJCSNwaHktY2VsbHMgPSA8MD47Cj4gLQkJY2xvY2tz
ID0gPCZjcnUgUENMS19QQ0lFX0NPTUJPX1BJUEVfUEhZPjsKPiAtCQljbG9jay1uYW1lcyA9ICJw
Y2xrIjsKPiArCQljbG9ja3MgPSA8JmNydSBQQ0xLX1BDSUVfQ09NQk9fUElQRV9QSFk+LAo+ICsJ
CQkgPCZjcnUgQ0xLX1BIWTBfUkVGX0FMVF9QPiwgPCZjcnUgQ0xLX1BIWTBfUkVGX0FMVF9NPiwK
PiArCQkJIDwmY3J1IENMS19QSFkxX1JFRl9BTFRfUD4sIDwmY3J1IENMS19QSFkxX1JFRl9BTFRf
TT47Cj4gKwkJY2xvY2stbmFtZXMgPSAicGNsayIsICJwaHkwX3JlZl9hbHRfcCIsICJwaHkwX3Jl
Zl9hbHRfbSIsCj4gKwkJCSAgICAgICJwaHkxX3JlZl9hbHRfcCIsICJwaHkxX3JlZl9hbHRfbSI7
CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBhZGRpbmcgYWxsIGZvdXIgcmVmX2FsdCBjbG9ja3Mg
dG8gdGhlIFNvQy13aWRlIHBjaWUzMHBoeSBub2RlIGNhdXNlCnBoeS1yb2NrY2hpcC1zbnBzLXBj
aWUzIHRvIGVuYWJsZSB0aGVtIHVuY29uZGl0aW9uYWxseSBvbiBldmVyeSBSSzM1ODgKYm9hcmQ/
CgpJbiBkcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc25wcy1wY2llMy5jLCByb2Nr
Y2hpcF9wM3BoeV9wcm9iZSgpCmNvbGxlY3RzIGFsbCBEVCBjbG9ja3Mgd2l0aCBkZXZtX2Nsa19i
dWxrX2dldF9hbGwoKSwgYW5kCnJvY2tjaGlwX3AzcGh5X2luaXQoKSBlbmFibGVzIHRoZW0gYWxs
IHZpYSBjbGtfYnVsa19wcmVwYXJlX2VuYWJsZSgpCndpdGhvdXQgY2hlY2tpbmcgcG9ydDBfdXNl
X2ludGVybmFsX3JlZmNsayBvciBwb3J0MV91c2VfaW50ZXJuYWxfcmVmY2xrLgoKQm9hcmRzIHVz
aW5nIGV4dGVybmFsIHJlZl9wYWRfY2xrIG9uIG9uZSBvciBib3RoIHBvcnRzIHdpbGwga2VlcCB1
bnVzZWQKMTAwIE1IeiByZWZfYWx0IGdhdGVzIGVuYWJsZWQgYW5kIGhvbGQgYWN0aXZlIHJlZmVy
ZW5jZXMgb24gUExMX1BQTEwgZm9yCnRoZSBQSFkgbGlmZXRpbWUsIGNvbnRyYWRpY3RpbmcgdGhl
IGNvbW1pdCBtZXNzYWdlJ3Mgc3RhdGVtZW50IHRoYXQgdGhlCmRyaXZlciBlbmFibGVzIHRoZW0g
d2hlbiBhIHBvcnQgdXNlcyB0aGUgaW50ZXJuYWwgcmVmZXJlbmNlIGNsb2NrLgoKQ29udmVyc2Vs
eSwgYmVjYXVzZSB0aGUgZHJpdmVyIG5ldmVyIGxvb2tzIHVwIHRoZSByZWZfYWx0IGNsb2NrcyBi
eSBuYW1lLAplbmFibGluZyByb2NrY2hpcCxwb3J0ezAsMX0tdXNlLWludGVybmFsLXJlZmNsayBv
biBhbiBvbGRlciBEVEIgd2l0aCBvbmx5CnBjbGsgc2lsZW50bHkgc2VsZWN0cyBSRUZfVVNFX1BB
RF9ESVMgd2l0aG91dCBlbmFibGluZyBhbnkgcmVmX2FsdCBjbG9jay4KClNob3VsZCBwaHktcm9j
a2NoaXAtc25wcy1wY2llMyByZXF1ZXN0IHBjbGsgc2VwYXJhdGVseSBhbmQgYWNxdWlyZSBhbmQK
ZW5hYmxlIGVhY2ggcG9ydCdzIHJlZl9hbHQgY2xvY2tzIG9ubHkgd2hlbiBpdHMgaW50ZXJuYWwt
cmVmY2xrIHByb3BlcnR5CmlzIGVuYWJsZWQ/CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0
cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEwMDc1ODIxLjMwMzkyMzQtMS1zaGF3
bi5saW5Acm9jay1jaGlwcy5jb20/cGFydD0zCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdAps
aW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
