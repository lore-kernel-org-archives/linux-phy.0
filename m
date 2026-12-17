Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043F9606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y24COstF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuCTHvnB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yj4fwm8oabLP8bCrQKDne8ShBgVI+rFgNeHFcH6MLCI=; b=y24COstFS1jmU+eH5tFFxxYJOB
	XIMchLPb/MPKAh3CjNFXi/lAoEDJZIpNEVYdqCCIx7nCuwOsjsFhKSVFknP+EpoVpzQZOnzYBsiUJ
	U+/CIRCAdPQO0egNA1yq6dYRLva8JK/DZVmR/rC0t5tnmNkPfxpWmnFHxbCej/0bqDCim1D8tnXg5
	Nzv3Rf97ZAPQfAMnwi/KnLxW2j0LEZ5+DBQC35d99MD3VgAMYSkg59CcMZjdv+oI2MGgMakCxZqXG
	H2CM5j7NhG39r5ospCk/pG0xiRc3tDfCPWn2nk7y1VOdrjlE1OSOgLeA4twKQhhN0DPurlvIxCQG9
	9znSbm3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Gv-0000000Fsem-2eie;
	Thu, 17 Dec 2026 06:47:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Gt-0000000Fsee-3CLq
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:47:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B5A3408A2;
	Thu, 17 Dec 2026 06:47:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE911F00936;
	Thu, 17 Dec 2026 06:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490043;
	bh=vwkLw6JTiPBIfoZz0czOjpOv8P5cOKw57U4ipGqw3rY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AuCTHvnBunSWcikvAe1ju3g+zHiYKVmY4QcSiwKLuvWgyKS4ZIn8s9Rd5ch0ToevP
	 rklm48ofuEs2R/ced+mWmn0cTPrqlVJan5X2eSoHmXu2imI3EJXGF6LIDI9R08iDT6
	 8OsYL80z3AweTGuZh+T+yDVXQp1AYW8PjEWL5NWzZ2zt1S9PcIEq/woMEDqBMu+c40
	 fGP9ZJTMlUnGVRAOVZ3CVDez/QpB2Wojqrq0SAkXblHXY5K0SUifxWNQber/McHRHR
	 dd3HPtOBgNQZvAewnlQG8g9UXxPIhhH6u+GhyzkyudmbaxaedES40bY0hXqujH1jol
	 HEBM/TTNYGk4A==
Message-ID: <sashiko-outbox-274620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/10] phy: qualcomm: qmp-combo: Extract common DP
 PHY init sequence
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v8-7-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-7-404b959b4d03@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:47:19 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHBoeTogcWNvbTogcW1wLWNv
bWJvOiB3cm9uZyBjYWxsZXIgdXBkYXRlZCBpbgogIHFtcF92NF9jb25maWd1cmVfZHBfcGh5KCkK
LS0KCmNvbW1pdCBhN2Q5NmFlZDFmMjliMjNiN2FlYTVhNWZhYTQ0NzgzMWJjMjAzZGNlCkF1dGhv
cjogUml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJAb3NzLnF1YWxjb21tLmNvbT4KCnBoeTogcXVh
bGNvbW06IHFtcC1jb21ibzogRXh0cmFjdCBjb21tb24gRFAgUEhZIGluaXQgc2VxdWVuY2UKClRo
aXMgY29tbWl0IGV4dHJhY3RzIHRoZSBzaGFyZWQgRGlzcGxheVBvcnQgUEhZIGluaXRpYWxpemF0
aW9uIHNlcXVlbmNlCmludG8gcW1wX2NvbWJvX2NvbmZpZ3VyZV9kcF9waHlfY29tbW9uKCkgYW5k
IHJlZmFjdG9ycwpxbXBfdjQ1Nl9jb25maWd1cmVfZHBfcGh5KCkgdG8gY2FsbCBpdC4KCj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jIGIvZHJp
dmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLWNvbWJvLmMKPiBpbmRleCA5NTQyNzJhNTk4
MDg0Li41NjA0YWJhNzExNDQ2IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3Bo
eS1xY29tLXFtcC1jb21iby5jCj4gKysrIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20t
cW1wLWNvbWJvLmMKClsgLi4uIF0KCj4gQEAgLTM5OTgsNyArNDAxNiw3IEBAIHN0YXRpYyBpbnQg
cW1wX3Y0X2NvbmZpZ3VyZV9kcF9waHkoc3RydWN0IHFtcF9jb21ibyAqcW1wKQo+ICAJdTMyIHN0
YXR1czsKPiAgCWludCByZXQ7Cj4gIAo+IC0JcmV0ID0gcW1wX3Y0NTZfY29uZmlndXJlX2RwX3Bo
eShxbXApOwo+ICsJcmV0ID0gcW1wX2NvbWJvX2NvbmZpZ3VyZV9kcF9waHlfY29tbW9uKHFtcCk7
Cj4gIAlpZiAocmV0IDwgMCkKPiAgCQlyZXR1cm4gcmV0OwoKW1NldmVyaXR5OiBIaWdoXQpXYXMg
dGhpcyBtZWFudCB0byB1cGRhdGUgcW1wX3Y4X2NvbmZpZ3VyZV9kcF9waHkoKSBpbnN0ZWFkIG9m
CnFtcF92NF9jb25maWd1cmVfZHBfcGh5KCk/CgpCeXBhc3NpbmcgcW1wX3Y0NTZfY29uZmlndXJl
X2RwX3BoeSgpIHNraXBzIHdyaXRpbmcgMHgxOSB0bwpRU0VSREVTX0RQX1BIWV9DRkcgYW5kIHBv
bGxpbmcgUVBIWV9EUF9QSFlfU1RBVFVTIGZvciBCSVQoMCkgYW5kIEJJVCgxKS4KT24gdjQvdjUv
djYgcGxhdGZvcm1zLCB0aGF0IHByb2dyYW1zIFFQSFlfVFhfSElHSFpfRFJWUl9FTiBhbmQKUVBI
WV9UWF9UUkFOU0NFSVZFUl9CSUFTX0VOIGJlZm9yZSBlbmFibGluZyB0aGUgbGluayBjbG9jay4K
Ck1lYW53aGlsZSwgcW1wX3Y4X2NvbmZpZ3VyZV9kcF9waHkoKSBzdGlsbCBjYWxscwpxbXBfdjQ1
Nl9jb25maWd1cmVfZHBfcGh5KCkgaW5zdGVhZCBvZiBxbXBfY29tYm9fY29uZmlndXJlX2RwX3Bo
eV9jb21tb24oKQphcyB0aGUgY29tbWl0IG1lc3NhZ2UgZGVzY3JpYmVzLCBydW5uaW5nIHRoZSB2
NC92NS92NiAweDE5IHdyaXRlIGFuZApzdGF0dXMgcG9sbHMgYmVmb3JlIGl0cyBvd24gMHgwOC8w
eDA5IHNlcXVlbmNlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIxNy1nbHltdXItcGh5LXYzLXY4LTAtNDA0Yjk1OWI0ZDAzQG9z
cy5xdWFsY29tbS5jb20/cGFydD03CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1w
aHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1waHkK
