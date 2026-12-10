Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7EF606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 19:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S6Ak2d5k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaZ3ZiaW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+KhBVoC1xwftognbwkCMzBJfn7607oDQJct9CEyvAq4=; b=S6Ak2d5kqnslNw5aHpGMftlEss
	9R9/ZbFNIbdJ7wiI7mtA3WatFLpX4E8kb8xveJ3oRzrokghpJyB/Sh94rt15HV+WQ4I/4Ntcd4dcK
	ViYzOXh8wxULLBIFMvP/or9GZr0bt9wQchsChIyD8E28VFC7ooJBevMSftMJ42VHuuiGQHX2mKu5u
	FgkV4MvcVL3xMPJKnNt6v4hDIP28XoV3+JTTWZRkJ4kZ2BFDgAKcAgSR7EjfNDMT2jp/TYPLKzR5f
	XLC1ICO6ilrQrPqcItOjGEKCE2UOzOCouwZWMfT8Gj2gThPs4FQD1CDsjY501O0zfZiQX5EcYS2j1
	Zw/0sDVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjm9-0000000GOeI-3cob;
	Thu, 10 Dec 2026 19:25:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjm8-0000000GOe9-2dl0
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 19:25:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 171E5448B7;
	Thu, 10 Dec 2026 19:25:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 984511F0092B;
	Thu, 10 Dec 2026 19:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930756;
	bh=AIyRQTXsqbZvXmd/HV0Z/Q6HGZzOQtPPYLYXGXWcT1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BaZ3ZiaWYthZP5RopCRcYxRA/vBrMikX/WNDxbR0BrgtHgv+7zQRyBkfGg4bYPJGc
	 jC5EpcCmmfWSih0B2u696YbPMeYLzQd7CT0XuSXZl5WMbj/cyPCAorlhnlG5rFAsTF
	 ADsdD4vMuWRbZo6PgPOnmFL7Siq944Dt1QZ6cwuFtfhmURxeBgtqjvfnOF2g8/vnhY
	 Ndvze46Vg/XTKSetGrXKoXe/HTXhnSMsVJfbKE2lslLcZ/Plfdq7/8y/8FCvwlt9zi
	 4yeK7E3rCj/romSOJkQJmy30Ms4DnndFB3RRCoqV5p915auknscagyQLAcvbBgpbIR
	 l9OP7wVc5IA0A==
Message-ID: <sashiko-outbox-261917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 20/21] phy: cadence-torrent: support 8 lanes on the
 sd0801 PHY
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-20-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-20-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:25:55 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogY2FkZW5jZS10
b3JyZW50OiA4LWxhbmUgTUFYX05VTV9MQU5FUyBicmVha3MgNC1sYW5lIERQVFgKICBoZWxwZXJz
Ci0gW01lZGl1bV0gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHUzMiBhZGRpdGlvbiBvdmVyZmxvdyBp
bgogIHRwX3NldF91c2VkX2xhbmVzKCkgYnlwYXNzZXMgYm91bmRzCi0tCgpjb21taXQgZmE5MzVh
MTU5YTM2MDY1N2ZiNjE3YTk1ZDBmYzdmYjdkMmU0ZDBlZgpBdXRob3I6IEJlbmphbWluIFJvYmlu
IDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KCnBoeTogY2FkZW5jZS10b3JyZW50OiBzdXBw
b3J0IDggbGFuZXMgb24gdGhlIHNkMDgwMSBQSFkKClRoaXMgY29tbWl0IHJhaXNlcyBNQVhfTlVN
X0xBTkVTIGZyb20gNCB0byA4IGluIHRoZSBDYWRlbmNlIFRvcnJlbnQgUEhZCmRyaXZlciB0byBl
bmxhcmdlIHRoZSBsaW5rcyBhbmQgcGVyLWxhbmUgcmVnaXN0ZXIgYmFzZSBhcnJheXMgZm9yIDgt
bGFuZQpzZDA4MDEgc3VwcG9ydC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L2NhZGVuY2Uv
cGh5LWNhZGVuY2UtdG9ycmVudC5jIGIvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10
b3JyZW50LmMKPiBpbmRleCBlZWNkYzRiNDljNDczLi5mYjViYWNkZGEzYWZhIDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gKysrIGIvZHJp
dmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiBAQCAtMjIsNyArMjIsNyBA
QAo+ICAjaW5jbHVkZSA8bGludXgvcmVzZXQuaD4KPgo+ICAjZGVmaW5lIERFRkFVTFRfTlVNX0xB
TkVTCTQKPiAtI2RlZmluZSBNQVhfTlVNX0xBTkVTCQk0Cj4gKyNkZWZpbmUgTUFYX05VTV9MQU5F
UwkJOAo+ICAjZGVmaW5lIERFRkFVTFRfTUFYX0JJVF9SQVRFCTgxMDAgLyogaW4gTWJwcyAqLwo+
Cj4gICNkZWZpbmUgUE9MTF9USU1FT1VUX1VTCQk1MDAwCgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9l
cyByYWlzaW5nIE1BWF9OVU1fTEFORVMgdG8gOCBicmVhayB0aGUgRGlzcGxheVBvcnQgaGVscGVy
cyB3aGVuIGEKUEhZX1RZUEVfRFAgbGluayB1c2VzIGxhbmVzIDQuLjc/Cgp0cF9zZXRfdXNlZF9s
YW5lcygpIGlzIHRoZSBvbmx5IHVwcGVyLWJvdW5kIGNoZWNrIG9uIG1sYW5lICsgbnVtX2xhbmVz
LAphbmQgdHBfYWRkX3BoeV9mcm9tX29mX3N1Ym5vZGUoKSBvbmx5IGNoZWNrcyB0aGF0IG51bV9s
YW5lcyBpcyAxLCAyLCBvcgo0IGZvciBQSFlfVFlQRV9EUC4KCklmIGEgRGlzcGxheVBvcnQgc3Vi
bm9kZSB1c2VzIGxhbmVzIDQuLjcgb24gYW4gOC1sYW5lIGNvbXBhdGlibGUsCnRwX2RwdHhfc2V0
X3Bvd2VyX3N0YXRlKCkgaWdub3JlcyB0aGVtIChyZXNldF9tc2sgPSAweDBGKSBhbmQgc2hpZnRz
CnRoZSAzMi1iaXQgUE1BX1hDVlJfUE9XRVJfU1RBVEVfUkVRX0xOX01BU0sgYnkgPj0gMzIgYml0
cywgY2F1c2luZwpzaGlmdC1vdXQtb2YtYm91bmRzIHVuZGVmaW5lZCBiZWhhdmlvci4KCkluIHRw
X2RwX3NldF9sYW5lcygpLCBsYW5lIHJlc2V0IG1hc2tzIHNwaWxsIGludG8gVFggZWxlY3RyaWNh
bC1pZGxlCmJpdHMgNC4uNyBvZiBQSFlfUkVTRVQsIHBtYV90eF9lbGVjX2lkbGVfbWFzayBjbG9i
YmVycyBjb21tb24gUEhZIHJlc2V0CmJpdCA4ICgweDAxMDApLCBhbmQgY2xlYXJpbmcgUEhZX1BN
QV9YQ1ZSX1BPV0VSX1NUQVRFX1JFUSBoaXRzIHRoZSBzYW1lCj49IDMyLWJpdCBzaGlmdC4KCnRw
X2RwX2ZpbmRfdXNlZF9sYW5lcygpIGFsc28gbWlzY29tcHV0ZXMgbGluay0+bnVtX2xhbmVzIGZy
b20gdGhvc2UKb3ZlcmxhcHBpbmcgUEhZX1JFU0VUIGJpdHMsIGFuZCB0cF9kcHR4X3NldF9wbGxf
ZW4oKSB3cml0ZXMgYml0cyA0Li43Cm9mIFBIWV9QTUFfWENWUl9QTExDTEtfRU4uICBTaG91bGQg
dHBfYWRkX3BoeV9mcm9tX29mX3N1Ym5vZGUoKSByZWplY3QKbWxhbmUgKyBudW1fbGFuZXMgPiA0
IGZvciBQSFlfVFlQRV9EUCwgb3IgdXBkYXRlIHRoZSBEUFRYIGhlbHBlcnM/CgpbU2V2ZXJpdHk6
IE1lZGl1bV0KQ2FuIDMyLWJpdCB1bnNpZ25lZCBvdmVyZmxvdyBpbiB0cF9zZXRfdXNlZF9sYW5l
cygpIGJ5cGFzcyB0aGUgbGFuZQpib3VuZHMgY2hlY2sgYW5kIGNhdXNlIG91dC1vZi1ib3VuZHMg
YWNjZXNzZXMgaW4gcmVnX2Jhc2VbXT8KCnRwX2FkZF9waHlfZnJvbV9vZl9zdWJub2RlKCkgcmVh
ZHMgdW5jb25zdHJhaW5lZCB1MzIgdmFsdWVzIGZvciBtbGFuZQphbmQgbnVtX2xhbmVzIGZyb20g
RFQgYW5kIHBhc3NlcyB0aGVtIHRvIHRwX3NldF91c2VkX2xhbmVzKCk6Cgpkcml2ZXJzL3BoeS9j
YWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYzp0cF9zZXRfdXNlZF9sYW5lcygpIHsKCS4uLgoJ
aWYgKCgobWxhbmUgKyBudW1fbGFuZXMpID4gTUFYX05VTV9MQU5FUykgfHwgbnVtX2xhbmVzID09
IDApCgkJZ290byBpbnZhbGlkX2xhbmVzOwoKCW1hc2tfbGFuZXMgPSBHRU5NQVNLX1U4KG1sYW5l
ICsgbnVtX2xhbmVzIC0gMSwgbWxhbmUpOwoJLi4uCn0KCldpdGggbWFsZm9ybWVkIERUIHZhbHVl
cyBzdWNoIGFzIG1sYW5lID0gMiBhbmQgbnVtX2xhbmVzID0gMHhGRkZGRkZGRiwKbWxhbmUgKyBu
dW1fbGFuZXMgd3JhcHMgdG8gMSAoPD0gTUFYX05VTV9MQU5FUykgYW5kIEdFTk1BU0tfVTgoMCwg
MikKZXZhbHVhdGVzIHRvIDAsIHBhc3NpbmcgYm90aCB0aGUgYXZhaWxhYmxlLWxhbmVzIGFuZCB1
c2VkLWxhbmVzIGNoZWNrcy4KCnRwX2FkZF9waHlfZnJvbV9vZl9zdWJub2RlKCkgdGhlbiB0cnVu
Y2F0ZXMgbnVtX2xhbmVzIGludG8gdGhlIHU4IGZpZWxkCmxpbmstPm51bV9sYW5lcyAoMjU1KSwg
c28gdHBfY29uZmlndXJlX2xpbmtzKCkgLT4gdHBfd3JpdGVfbGFuZXNfcmVnKCkKaW5kZXhlcyBy
ZWdfYmFzZVttbGFuZSArIGldIHBhc3QgTUFYX05VTV9MQU5FUyBhbmQgd3JpdGVzIHRvIGludmFs
aWQKaW9tZW0gcG9pbnRlcnMgZHVyaW5nIHByb2JlLgoKQ2hlY2tpbmcgbWxhbmUgPj0gTUFYX05V
TV9MQU5FUyB8fCBudW1fbGFuZXMgPT0gMCB8fApudW1fbGFuZXMgPiBNQVhfTlVNX0xBTkVTIC0g
bWxhbmUgcHJldmVudHMgdGhlIDMyLWJpdCB3cmFwLWFyb3VuZC4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAtcGh5LWNhZGVu
Y2UtdG9ycmVudC1uZy12My0wLTJjY2RkNGJlNDVkZEBib290bGluLmNvbT9wYXJ0PTIwCgotLSAK
bGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
czovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
