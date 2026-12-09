Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FABC606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iDM3IvqZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHowYvXk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tH8O8HeTin5tRkPws6gbtcz2Ru3WMN0TZbFGOiv85s4=; b=iDM3IvqZfflhNzDCf8D55LtHQy
	ujCJAjNsqdpiPnh2hiZ7pIJGKKFlXsucqtGUIYs/DOLZOToVRT1JKiIFc3MvcqnM5Dh79K+00fds2
	TegixtCjX1opspbd52WWu85j2WGZb0CTaSTRm8PKcrr3VBokqCPWhs+w8ZPXjc7tq46CEjdysa6+5
	ic0ijls4Ziq2UI8ElRrZEfwW+eZteGiugcElW4c3YQa9hae6gSO2nezYPL7Si/wA3GnQx7HG/0EOE
	uU3J0KmPOwtkZXdrWrn8tjONSC1DaZN4dlZirVsyOrx2PZBKJzKW4jWHWjpGnOjrEunTndZkl6p1V
	2nSaCD9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG13-0000000Bt5l-1e0B;
	Wed, 09 Dec 2026 11:39:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG12-0000000Bt5c-18ph
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:39:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9899862266;
	Wed,  9 Dec 2026 11:39:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36E21F00A04;
	Wed,  9 Dec 2026 11:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816359;
	bh=RmQ3Km4Bosp3Ehz4BbZfqb3ue26QMMnfFWeDIIgbLC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DHowYvXk5RDfEcDjFE02M2Vf3Jj/CaNhIMUSqXgxrynUvHRD/wKrXQm/Qv8yIHeab
	 /K3zmo0Yl89oOLl0o9ewGfVIU/c3/hwu7X+5ur9FqgOKBrIepVqS8TqyHFygtHlqR4
	 702xLgmkrzDQR7xj70M3wPqJKGGTSems1xIKXxm7B82zcinUSsg2i86FRjQNuUNyg5
	 qA+6S9NaLCNeJru8HOvcfmviEOupuZwiyz4ZsEFbcyxSNVbh9FCIL8PJYhmELuS/sW
	 +ddC2YRtvijPBM7T+vBVSBeybG7Z9Hsy6LA9D1nU8l3jZ4FZC97KBX4ZGv9Yor4n9g
	 iJMynVZzMpJFw==
Message-ID: <sashiko-outbox-258604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] phy: qcom: qmp-pcie: Add qref and refgen
 regulator vote for QCS8300 and SA8775p PHY
To: "Qiang Yu" <qiang.yu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-2-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-2-5ec36ece6dc6@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:39:18 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogcWNvbTogbWlz
YXBwbGllZCBodW5rIGFsdGVycwogIHNjODI4MHhwX3FtcF9nZW4zeDFfcGNpZXBoeV9jZmcgc3Vw
cGxpZXMKLSBbTG93XSBwaHk6IHFjb206IG92ZXJsb2FkaW5nIHNtODU1MF9xbXBfcGh5X3ZyZWdf
bCB3YXJucyBvbgogIFNNODU1MC9TTTg2NTAvU0E4Nzc1cAotLQoKY29tbWl0IDgwNzI2ODQxZjc2
NmZkODExZWZjOTQyMzY0MmUwNTJiZDg1MDUxOWMKQXV0aG9yOiBaaXl1ZSBaaGFuZyA8eml5dWUu
emhhbmdAb3NzLnF1YWxjb21tLmNvbT4KCnBoeTogcWNvbTogcW1wLXBjaWU6IEFkZCBxcmVmIGFu
ZCByZWZnZW4gcmVndWxhdG9yIHZvdGUgZm9yIFFDUzgzMDAgYW5kIFNBODc3NXAgUEhZCgpUaGlz
IGNvbW1pdCBhZGRzIHZkZGEtcmVmZ2VuMHA5LCB2ZGRhLXJlZmdlbjFwMiwgYW5kIHJlZmdlbiB0
bwpzbTg1NTBfcW1wX3BoeV92cmVnX2wgYW5kIHN3aXRjaGVzIHNldmVyYWwgUU1QIFBDSWUgUEhZ
IGNvbmZpZ3VyYXRpb25zCmZyb20gcW1wX3BoeV92cmVnX2wgdG8gc204NTUwX3FtcF9waHlfdnJl
Z19sLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLXBj
aWUuYyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1wY2llLmMKPiBpbmRleCA4
NWMwNGM1MDY3NDM5Li42YzY1ODM0YzdlYzIzIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3F1
YWxjb21tL3BoeS1xY29tLXFtcC1wY2llLmMKPiArKysgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9w
aHktcWNvbS1xbXAtcGNpZS5jCj4gQEAgLTQxMDMsNyArNDEwMyw3IEBAIHN0YXRpYyBjb25zdCBj
aGFyICogY29uc3QgaXBxOTY1MF9xbXBfcGh5X3ZyZWdfbFtdID0gewo+ICB9Owo+ICAKPiAgc3Rh
dGljIGNvbnN0IGNoYXIgKiBjb25zdCBzbTg1NTBfcW1wX3BoeV92cmVnX2xbXSA9IHsKPiAtCSJ2
ZGRhLXBoeSIsICJ2ZGRhLXBsbCIsICJ2ZGRhLXFyZWYiLAo+ICsJInZkZGEtcGh5IiwgInZkZGEt
cGxsIiwgInZkZGEtcXJlZiIsICJ2ZGRhLXJlZmdlbjBwOSIsICJ2ZGRhLXJlZmdlbjFwMiIsICJy
ZWZnZW4iLAo+ICB9OwoKW1NldmVyaXR5OiBMb3ddCldpbGwgYWRkaW5nIHRoZXNlIHRocmVlIHN1
cHBsaWVzIHRvIHNtODU1MF9xbXBfcGh5X3ZyZWdfbCBjYXVzZSBib290LXRpbWUKZHVtbXktcmVn
dWxhdG9yIHdhcm5pbmdzIG9uIFNNODU1MCwgU004NjUwLCBhbmQgU0E4Nzc1cD8KCnFtcF9wY2ll
X3ZyZWdfaW5pdCgpIGFjcXVpcmVzIGV2ZXJ5IGVudHJ5IHZpYSBub24tb3B0aW9uYWwKZGV2bV9y
ZWd1bGF0b3JfYnVsa19nZXQoKSwgc28gU004NTUwIGFuZCBTTTg2NTAgd2lsbCBsb2cgdGhyZWUg
ZGV2X3dhcm4oKQptZXNzYWdlcyBmb3IgdmRkYS1yZWZnZW4wcDksIHZkZGEtcmVmZ2VuMXAyLCBh
bmQgcmVmZ2VuLCBhbmQgU0E4Nzc1cCB3aWxsCmxvZyBvbmUgZm9yIHJlZmdlbiAod2hpY2ggaXMg
UUNTODMwMC1zcGVjaWZpYyBpbiB0aGUgYmluZGluZykuCgpDb21taXQgMDMxYjQ2YjQ3MjliICgi
cGh5OiBxY29tOiBxbXAtcGNpZTogZHJvcCBib2d1cyB4MWU4MDEwMCBxcmVmCnN1cHBsaWVzIikg
cHJldmlvdXNseSBzcGxpdCBzdXBwbHkgbGlzdHMgdG8gYXZvaWQgdGhlc2Ugd2FybmluZ3MuICBV
c2luZwpkZWRpY2F0ZWQgcGVyLXBsYXRmb3JtIHN1cHBseSBsaXN0cyBpbnN0ZWFkIG9mIG92ZXJs
b2FkaW5nCnNtODU1MF9xbXBfcGh5X3ZyZWdfbCB3b3VsZCBrZWVwIHRob3NlIHBsYXRmb3JtcyBx
dWlldC4KClsgLi4uIF0KCj4gQEAgLTQ4NzcsOCArNDg3Nyw4IEBAIHN0YXRpYyBjb25zdCBzdHJ1
Y3QgcW1wX3BoeV9jZmcgc2M4MjgweHBfcW1wX2dlbjN4MV9wY2llcGh5X2NmZyA9IHsKPiAgCj4g
IAkucmVzZXRfbGlzdAkJPSBzZG04NDVfcGNpZXBoeV9yZXNldF9sLAo+ICAJLm51bV9yZXNldHMJ
CT0gQVJSQVlfU0laRShzZG04NDVfcGNpZXBoeV9yZXNldF9sKSwKPiAtCS52cmVnX2xpc3QJCT0g
cW1wX3BoeV92cmVnX2wsCj4gLQkubnVtX3ZyZWdzCQk9IEFSUkFZX1NJWkUocW1wX3BoeV92cmVn
X2wpLAo+ICsJLnZyZWdfbGlzdAkJPSBzbTg1NTBfcW1wX3BoeV92cmVnX2wsCj4gKwkubnVtX3Zy
ZWdzCQk9IEFSUkFZX1NJWkUoc204NTUwX3FtcF9waHlfdnJlZ19sKSwKPiAgCS5yZWdzCQkJPSBw
Y2llcGh5X3Y1X3JlZ3NfbGF5b3V0LAo+ICAKPiAgCS5wd3Jkbl9jdHJsCQk9IFNXX1BXUkROIHwg
UkVGQ0xLX0RSVl9EU0JMLAoKW1NldmVyaXR5OiBNZWRpdW1dCldhcyB0aGlzIGh1bmsgbWlzYXBw
bGllZCBvbnRvIHNjODI4MHhwX3FtcF9nZW4zeDFfcGNpZXBoeV9jZmcgaW5zdGVhZCBvZiB0aGUK
UUNTODMwMCBjb25maWd1cmF0aW9uIGZyb20gdGhlIHVubWVyZ2VkIGRlcGVuZGVuY3kgcGF0Y2g/
CgpzYzgyODB4cF9xbXBfZ2VuM3gxX3BjaWVwaHlfY2ZnIGlzIG9ubHkgdXNlZCBieSBTQzgyODBY
UCBhbmQgU0E4Mjk1UCwgd2hvc2UKcGNpZTRfcGh5IERUIG5vZGVzIG9ubHkgZGVmaW5lIHZkZGEt
cGh5IGFuZCB2ZGRhLXBsbC4gIFN3aXRjaGluZyBpdCBjYXVzZXMKcW1wX3BjaWVfdnJlZ19pbml0
KCkgdG8gbG9nIGZvdXIgc3B1cmlvdXMgZHVtbXktcmVndWxhdG9yIHdhcm5pbmdzIGF0IGJvb3QK
YW5kIGxlYXZlcyB0aGUgaW50ZW5kZWQgUUNTODMwMCB0YXJnZXQgdW5jaGFuZ2VkLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIw
OS04MzAwXzg3NzVfcmVmZ2VuXzEyMDgtdjMtMC01ZWMzNmVjZTZkYzZAb3NzLnF1YWxjb21tLmNv
bT9wYXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXBoeQo=
