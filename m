Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E23B606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 05:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GKbGdnB/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDqYVsXr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iM8Bb6F6GilvAowvcMmrxjNfwUL2xuuDVIBR6DL/RgA=; b=GKbGdnB/ZH5FVbyQ5tlLbwds/3
	VTZmlAgqso04ZuGHbLogJ9o4J4pbY7qEZizJ0jYoZPStYL86i5/d84sW6huZR6VNvLOs+sWScI9lN
	/Zi8SMGmmhU/QDhD3+nGzUoFGdR8LinDnjLBOA+twzOJU+/jRa54dR9JnzgYm6cfetExO9mMpQdB9
	ezuYmaFAu1bUk0gW7U71clM7xAbLVcJeQ8MkqZzIQhwaxAk02ZHwDEEPHirsfqnFPNGzPhSa32hD5
	tnAEGJxp9HJZsSR96o+Jwa1z49+1f2LkivCV4+1xss7q4Uq8zfie+72i+QxNo8WtVsHLVKKdM/EPo
	GczVIvqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanSY-00000008DGD-1d4F;
	Tue, 08 Dec 2026 05:09:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanSW-00000008DFi-3ngi
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 05:09:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 249BF61E5B;
	Tue,  8 Dec 2026 05:09:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 805F11F00936;
	Tue,  8 Dec 2026 05:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706587;
	bh=EoGppkUWFCU+nP2tnW/FyOJGqz2z2ZeUA+FQB++auMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GDqYVsXrMseOIDLmJ9NJTNodpePRtR++KqWiKZDQrZ4nRl94x+HRWymrqU5+xvBin
	 U2SIZBh8drCh27TpHUPup4fCcxjlMfJmWoYihY3RUtbHg5ChcN/rwmzIvKbKSIh//e
	 w4MFQK9+pX+fBkwck5uHR6dX9SJkQU/q4CiRxgfmDWK89/wCV7zXyC2CqjaVidaq6c
	 pxp35dGqgPF82w91zcdqhNGywoU2EUvTsjINwbB7CAyFIif1KxfHKOEalF/xgYpCcK
	 kNmYMVePV4DjROuTP0VLrswc1c8jkS4gaW0NDU43vh67bW7MbWcvSCEbAQRUkdLlvA
	 rR81TdyRSASrg==
Message-ID: <sashiko-outbox-255779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] phy: qcom: usb: Keep the PHY GDSC ON during host
 bus suspend
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-8-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-8-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:09:47 +0000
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBxY29tLXFtcC11
c2I6IGdlbnBkIGh3bW9kZSBsZWFrZWQgYWNyb3NzIHJlc3VtZSBhbmQKICB1bmJpbmQvcmViaW5k
Ci0tCgpjb21taXQgMjI5NzllMzYyYTY5NjYzZTQzNGFjZWFiNjlkMzI5MmZmNGNlYTlhYwpBdXRo
b3I6IFByYXNoYW50aCBLIDxwcmFzaGFudGgua0Bvc3MucXVhbGNvbW0uY29tPgoKcGh5OiBxY29t
OiB1c2I6IEtlZXAgdGhlIFBIWSBHRFNDIE9OIGR1cmluZyBob3N0IGJ1cyBzdXNwZW5kCgpUaGlz
IGNvbW1pdCBhZGRzIGEgdG9nZ2xlX2dkc2MgZmxhZyB0byBxbXBfcGh5X2NmZywgZW5hYmxlcyBp
dCBmb3IKZ2x5bXVyX3VzYjNfdW5pcGh5X2NmZywgYW5kIHRvZ2dsZXMgZ2VucGQgaHdtb2RlIGlu
CnFtcF91c2JfcnVudGltZV9zdXNwZW5kKCkgdG8ga2VlcCB0aGUgUEhZIEdEU0Mgb24gZHVyaW5n
IHN1c3BlbmQgd2hlbgp0aGUgUEhZIGlzIGluaXRpYWxpemVkLgoKPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLXVzYi5jIGIvZHJpdmVycy9waHkvcXVhbGNv
bW0vcGh5LXFjb20tcW1wLXVzYi5jCj4gaW5kZXggNmQ0YTQ3MmZlZGZlOC4uNTc3NDEwNTE1Y2Vi
YyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtdXNiLmMK
PiArKysgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtdXNiLmMKClsgLi4uIF0K
Cj4gQEAgLTIxOTcsMTQgKzIyMDIsMjQgQEAgc3RhdGljIHZvaWQgcW1wX3VzYl9kaXNhYmxlX2F1
dG9ub21vdXNfbW9kZShzdHJ1Y3QgcW1wX3VzYiAqcW1wKQo+ICBzdGF0aWMgaW50IF9fbWF5YmVf
dW51c2VkIHFtcF91c2JfcnVudGltZV9zdXNwZW5kKHN0cnVjdCBkZXZpY2UgKmRldikKPiAgewo+
ICAJc3RydWN0IHFtcF91c2IgKnFtcCA9IGRldl9nZXRfZHJ2ZGF0YShkZXYpOwo+ICsJY29uc3Qg
c3RydWN0IHFtcF9waHlfY2ZnICpjZmcgPSBxbXAtPmNmZzsKPiAgCj4gIAlkZXZfdmRiZyhkZXYs
ICJTdXNwZW5kaW5nIFFNUCBwaHksIG1vZGU6JWRcbiIsIHFtcC0+bW9kZSk7Cj4gIAo+ICsJZGV2
X3BtX2dlbnBkX3NldF9od21vZGUoZGV2LCBmYWxzZSk7Cj4gKwo+ICAJaWYgKCFxbXAtPnBoeV9p
bml0aWFsaXplZCkgewo+ICAJCWRldl92ZGJnKGRldiwgIlBIWSBub3QgaW5pdGlhbGl6ZWQsIGJh
aWxpbmcgb3V0XG4iKTsKPiAgCQlyZXR1cm4gMDsKPiAgCX0KPiAgCj4gKwkvKgo+ICsJICogS2Vl
cCB0aGUgUEhZIEdEU0MgT04gZHVyaW5nIHN1c3BlbmQsIHNvIHRoYXQgcGh5IGNhbiByZXN1bWUK
PiArCSAqIHdpdGhvdXQgbG9zaW5nIGl0cyBzdGF0ZSBhZnRlciBob3N0IG1vZGUgYnVzIHN1c3Bl
bmQuCj4gKwkgKi8KPiArCWlmIChjZmctPnRvZ2dsZV9nZHNjKQo+ICsJCWRldl9wbV9nZW5wZF9z
ZXRfaHdtb2RlKGRldiwgdHJ1ZSk7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHRoaXMgbGVhayB0
aGUgUEhZIEdEU0MgaW4gaHdfc3RheV9vbiBzdGF0ZSBhY3Jvc3MgcmVzdW1lIGFuZCBkcml2ZXIK
dW5iaW5kPwoKcW1wX3VzYl9ydW50aW1lX3Jlc3VtZSgpIG5ldmVyIGNsZWFycyBod21vZGUgYW5k
IHFtcF91c2JfZHJpdmVyIGhhcyBubwoucmVtb3ZlIGNhbGxiYWNrLiAgQmVjYXVzZSBxbXBfdXNi
X3Byb2JlKCkgY2FsbHMgcG1fcnVudGltZV9mb3JiaWQoKSwKdW5iaW5kaW5nIGFmdGVyIGEgc3Vz
cGVuZC9yZXN1bWUgY3ljbGUgc2tpcHMgcW1wX3VzYl9ydW50aW1lX3N1c3BlbmQoKQpiZWZvcmUg
Z2VucGRfZGV2X3BtX2RldGFjaCgpIGZyZWVzIGdwZF9kYXRhIGFuZCBxdWV1ZXMgcG93ZXItb2Zm
LgoKZ2RzY19kaXNhYmxlKCkgdGhlbiBzZWVzIHNjLT5od19zdGF5X29uIHN0aWxsIHNldCBhbmQg
bGVhdmVzIHRoZSBHRFNDCnBvd2VyZWQgb24uICBPbiByZWJpbmQsIGdlbnBkX2FkZF9kZXZpY2Uo
KSByZXNldHMgZ3BkX2RhdGEtPmh3X21vZGUgdG8KZmFsc2UgKEdseW11ciBQSFkgR0RTQ3MgbGFj
ayBnZXRfaHdtb2RlX2RldiksIHNvIGxhdGVyIGNhbGxzIHRvIGNsZWFyCmh3bW9kZSBoaXQgdGhl
IGNhY2hlZCBod19tb2RlIGNoZWNrIGFuZCBuZXZlciBjbGVhciBzYy0+aHdfc3RheV9vbi4KCk1v
dmluZyBkZXZfcG1fZ2VucGRfc2V0X2h3bW9kZShkZXYsIGZhbHNlKSB0byBxbXBfdXNiX3J1bnRp
bWVfcmVzdW1lKCkgKGFzCmluIGNvbW1pdCAidXNiOiBkd2MzOiBxY29tOiBBZGQgc3VwcG9ydCB0
byBrZWVwIEdEU0MgT24gZHVyaW5nIGhvc3QgbW9kZQpidXMgc3VzcGVuZCIpIHdvdWxkIGNsZWFy
IGh3X3N0YXlfb24gb24gcmVzdW1lLCBpbmNsdWRpbmcgZHVyaW5nIHVuYmluZCdzCnBtX3J1bnRp
bWVfZ2V0X3N5bmMoKS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDgtdXNiLXBjaWUtZ2RzYy1zdXNwZW5kLXYyLTAtOWQ5ZWYy
ZTQ4NDM0QG9zcy5xdWFsY29tbS5jb20/cGFydD04CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlz
dApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
