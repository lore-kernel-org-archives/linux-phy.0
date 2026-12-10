Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6215606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 16:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ad95DkcD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tinpp1Wx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EqrO7pE9OoJhJuDce9oyyIQZ44PK1pa2lrNZMiOc9hg=; b=ad95DkcDq7MkrfZXj3GVTy520O
	7P6Py2AT22QHPrliOQpcr9ixlDc/i6mHaiplq5zvkuuaAJv8hrLZ+vVlef1UfEd7X4TjYLyD4+fRC
	LyCsgaTvdVT7U9Tlw9u9JKSVYVnNWTQmlJj/noziCqT7w4pNwLrspchJ3yX1d9ttxMJOYMtEfLL9m
	2W48JPMHTw95wLGMuSxMlga+4YS1AZIsHzVvTQ2NYQlKBZ8qClLF0HCuFp6NpNlbk+tV6derJAcph
	MoRvgnEf1ndY+Qtx0QurMQxxwjOmUeLvZii/SpjTRFyuu55B6YuRkVP1j+F79bWb4cuw55/+FeEQL
	fWtynKBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgzs-0000000FyDx-1ua3;
	Thu, 10 Dec 2026 16:27:56 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgzl-0000000Fy63-0arO
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 16:27:54 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 588311A1A1A;
	Thu, 10 Dec 2026 16:27:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2D95160861;
	Thu, 10 Dec 2026 16:27:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 28D4211ED12CB;
	Thu, 10 Dec 2026 17:27:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796920066; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=s6k8OKonJCrw/RHSTaSJ9v12ymw1y1/DYdEl0TSHnAI=;
	b=tinpp1WxV3b0uPVaJ6pmwp40QwyH97ontPuH2FSFD2uaCOWQTKkK1bJvOApDUgQpWxYijY
	QA0eKDHmraoW13NFfNdDpezYOECCRLnJppOkLponE4e74BD4gC5V1GwdVlnkoZxJfLTU9W
	ywR0RCn7f4ENlZK42PC6x82B7Tx/5RSt/2Pu3+k+Q4jdMBK+cwlmPEvsGgElKt/OJDuzkb
	gZV4oP/NM7E4AuwdXTW13W2DonOfXPs7cnday1RMjx7TmI927t/7/UNOIbrBc2DE3RpuBK
	AIhOgtyDIfBcrOdTRWNaGUxBTTQcyzHSsHAlEf8b0BWlC16cqdXlMwzyQLr2Ww==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 06/21] phy: cadence-torrent: replace regmap with readw/writew
Date: Thu, 10 Dec 2026 17:27:43 +0100
Message-ID: <RuOfNt4sQgCv-otUw43b0Q@bootlin.com>
In-Reply-To: <sashiko-outbox-261565@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-6-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261565@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_082749_341404_18C04063 
X-CRM114-Status: GOOD (  23.39  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDU6MTLigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVudGlhbAo+IGlzc3VlcyB0byBjb25zaWRlcjoKPiAt
IFtMb3ddIHBoeTogY2FkZW5jZS10b3JyZW50OiBkZXZfZGJnKCkgaW4gdHBfcmVnX3JlYWQoKSBm
bG9vZHMgcG9sbGluZwo+ICAgbG9vcHMKPiAtIFtMb3ddIHBoeTogY2FkZW5jZS10b3JyZW50OiBj
b21taXQgbWVzc2FnZSBjb250cmFkaWN0cyBwb2xsaW5nIGFuZAo+ICAgZGV2X2RiZyBkaWZmCj4g
LS0KPiAKPiBjb21taXQgMjJjYjk5M2RmOGZhMzhhMGVmODczMjQzNTM0YTFkY2QzMmQyZDQzNQo+
IEF1dGhvcjogQmVuamFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPgo+IAo+
IHBoeTogY2FkZW5jZS10b3JyZW50OiByZXBsYWNlIHJlZ21hcCB3aXRoIHJlYWR3L3dyaXRldwo+
IAo+IFRoaXMgY29tbWl0IHJlcGxhY2VzIHRoZSByZWdtYXAgYW5kIHJlZ21hcF9maWVsZCByZWdp
c3RlciBhY2Nlc3MgbGF5ZXIgaW4KPiB0aGUgQ2FkZW5jZSBUb3JyZW50IFBIWSBkcml2ZXIgd2l0
aCBkaXJlY3QgcmVhZHcvd3JpdGV3IGFuZCByZWFkbC93cml0ZWwKPiBoZWxwZXJzLCBhZGRzIHBl
ci1hY2Nlc3MgZGV2X2RiZygpIHRyYWNpbmcsIGFuZCBlbWJlZHMgdGhlIHJlZmNsayBzdHJ1Y3Rz
Cj4gaW4gc3RydWN0IHRwX2RhdGEuCj4gCj4gPiB1c2UgcmVhZGwoKS93cml0ZWwoKSBmb3IgdGhl
IDMyLWJpdCBEaXNwbGF5UG9ydCByZWdpc3RlcnMuIFJlZ21hcC1iYXNlZAo+ID4gcG9sbGluZyAo
cmVnbWFwX2ZpZWxkX3JlYWRfcG9sbF90aW1lb3V0KSBpcyByZXBsYWNlZCBieQo+ID4gcmVhZGxf
cG9sbF90aW1lb3V0KCkuCj4gPgo+ID4gRWFjaCBhY2Nlc3MgaXMgdHJhY2VkIHdpdGggZGV2X2Ri
ZyB0byBhaWQgdmFsaWRhdGlvbiBvZiB0aGUgZHJpdmVyLgo+IAo+IFtTZXZlcml0eTogTG93XQo+
IERvZXMgdGhpcyBkZXNjcmlwdGlvbiBtYXRjaCB0aGUgZGlmZj8gIFRoZSByZWdtYXBfZmllbGRf
cmVhZF9wb2xsX3RpbWVvdXQoKQo+IGNhbGxzIG9uIDE2LWJpdCBDREIgcmVnaXN0ZXJzIGluIHRw
X2RwX2NvbmZpZ3VyZV9yYXRlKCkgYW5kIHRwX3BoeV9vbigpIGFyZQo+IHJlcGxhY2VkIGJ5IHJl
YWRfcG9sbF90aW1lb3V0KHRwX3JlZ19yZWFkLCAuLi4pLCB3aGlsZSByZWFkbF9wb2xsX3RpbWVv
dXQoKQo+IG9ubHkgcmVwbGFjZXMgcmVnbWFwX3JlYWRfcG9sbF90aW1lb3V0KCkgb24gMzItYml0
IERQVFggcmVnaXN0ZXJzLgoKTWF5YmUgdGhlIGNvbW1pdCBjb3VsZCBiZSBpbXByb3ZlZCBzbGln
aHRseSB0byBpbmRpY2F0ZSB0aGF0IGZvciBwb2xsaW5nCkRQVFggcmVnaXN0ZXJzLCB3ZSBhcmUg
bm90IHVzaW5nIHRoZSBoZWxwZXIgZnVuY3Rpb25zIGFuZCB3ZSBhcmUgZGlyZWN0bHkKdXNpbmcg
cmVhZGxfcG9sbF90aW1lb3V0KCkuCiAKPiBCZWNhdXNlIHRoZSBmb3VyIERQVFggcG9sbGluZyBs
b29wcyBjYWxsIHJlYWRsX3BvbGxfdGltZW91dCgpIGRpcmVjdGx5Cj4gaW5zdGVhZCBvZiB0cF9y
ZWdfZHB0eF9yZWFkKCksIHRob3NlIHJlYWRzIGFyZSBhbHNvIG5vdCB0cmFjZWQgd2l0aAo+IGRl
dl9kYmcoKS4KCldlIGFyZSBub3QgcmVhbGx5IGludGVyZXN0ZWQgb2YgbG9nZ2luZyB0aGUgcG9s
bGluZyBvZiB0aGUgRFBUWCByZWdpc3RlcnMuClNvIHRoaXMgaXMgZmluZS4KCj4gCj4gPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMgYi9kcml2
ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ID4gaW5kZXggNmY0YTM1Nzli
MDU2Ny4uM2FhZjAyOGU4NTM4OSAxMDA2NDQKPiA+IC0tLSBhL2RyaXZlcnMvcGh5L2NhZGVuY2Uv
cGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gPiArKysgYi9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1j
YWRlbmNlLXRvcnJlbnQuYwo+IAo+IFsgLi4uIF0KPiAKPiA+IEBAIC02OTMsNiArNTE5LDEwOSBA
QCBzdGF0aWMgY29uc3Qgc3RydWN0IGNvZWZmaWNpZW50cyB2bHRnX2NvZWZmWzRdWzRdID0gewo+
IAo+IFsgLi4uIF0KPiAKPiA+ICtzdGF0aWMgdm9pZCB0cF9yZWdfd3JpdGUoY29uc3Qgc3RydWN0
IHRwX3JlZ19iYXNlICpjdHgsIHUzMiByZWcsIHUxNiB2YWwpCj4gPiArewo+ID4gKwl1MzIgb2Zm
c2V0ID0gcmVnIDw8IGN0eC0+cmVnX29mZnNldF9zaGlmdDsKPiA+ICsKPiA+ICsJd3JpdGV3KHZh
bCwgY3R4LT5iYXNlICsgb2Zmc2V0KTsKPiA+ICsJZGV2X2RiZyhjdHgtPmRldiwgIndyaXRlOiAw
eCUwOFggPSAweCUwNFgiLCBjdHgtPmJsb2NrX29mZiArIG9mZnNldCwgdmFsKTsKPiA+ICt9Cj4g
PiArCj4gPiArc3RhdGljIHUxNiB0cF9yZWdfcmVhZChjb25zdCBzdHJ1Y3QgdHBfcmVnX2Jhc2Ug
KmN0eCwgdTMyIHJlZykKPiA+ICt7Cj4gPiArCXUzMiBvZmZzZXQgPSByZWcgPDwgY3R4LT5yZWdf
b2Zmc2V0X3NoaWZ0Owo+ID4gKwl1MTYgdmFsID0gcmVhZHcoY3R4LT5iYXNlICsgb2Zmc2V0KTsK
PiA+ICsKPiA+ICsJZGV2X2RiZyhjdHgtPmRldiwgInJlYWQ6IDB4JTA4WCA9IDB4JTA0WCIsIGN0
eC0+YmxvY2tfb2ZmICsgb2Zmc2V0LCB2YWwpOwo+ID4gKwlyZXR1cm4gdmFsOwo+ID4gK30KPiAK
PiBbIC4uLiBdCj4gCj4gPiArc3RhdGljIHZvaWQgdHBfcmVnX2RwdHhfd3JpdGUoY29uc3Qgc3Ry
dWN0IHRwX2RhdGEgKnRwX2RhdGEsIHUzMiByZWcsIHUzMiB2YWwpCj4gPiArewo+ID4gKwl3cml0
ZWwodmFsLCB0cF9kYXRhLT5iYXNlICsgcmVnKTsKPiA+ICsJZGV2X2RiZyh0cF9kYXRhLT5kZXYs
ICJ3cml0ZSAoZHB0eCk6IDB4JTA4WCA9IDB4JTA0WCIsIHJlZywgdmFsKTsKPiA+ICt9Cj4gPiAr
Cj4gPiArc3RhdGljIHUzMiB0cF9yZWdfZHB0eF9yZWFkKGNvbnN0IHN0cnVjdCB0cF9kYXRhICp0
cF9kYXRhLCB1MzIgcmVnKQo+ID4gK3sKPiA+ICsJdTMyIHZhbCA9IHJlYWRsKHRwX2RhdGEtPmJh
c2UgKyByZWcpOwo+ID4gKwo+ID4gKwlkZXZfZGJnKHRwX2RhdGEtPmRldiwgInJlYWQgKGRwdHgp
OiAweCUwOFggPSAweCUwNFgiLCByZWcsIHZhbCk7Cj4gPiArCXJldHVybiB2YWw7Cj4gPiArfQo+
IAo+IFtTZXZlcml0eTogTG93XQo+IENhbiB0aGUgZGV2X2RiZygpIGNhbGwgaW4gdHBfcmVnX3Jl
YWQoKSBmbG9vZCB0aGUgbG9nIGR1cmluZyBwb2xsaW5nPwo+IHRwX2RwX2NvbmZpZ3VyZV9yYXRl
KCkgcGFzc2VzIHRwX3JlZ19yZWFkIHRvIGZvdXIgemVyby1zbGVlcAo+IHJlYWRfcG9sbF90aW1l
b3V0KCkgbG9vcHMgKHVwIHRvIDUgbXMgZWFjaCksIGFuZCB0cF9waHlfb24oKSBwYXNzZXMgaXQg
dG8KPiB0d28gbW9yZS4KPiAKPiBXaXRoIGR5bmFtaWMgZGVidWcgb3IgREVCVUcgZW5hYmxlZCwg
dGhvc2UgdGlnaHQgbG9vcHMgZW1pdCBhbiB1bnRocm90dGxlZAo+IGJ1cnN0IG9mIG1lc3NhZ2Vz
IHRoYXQgY2FuIGV2aWN0IGVhcmxpZXIgdHJhY2VkIHdyaXRlcyBhbmQgZGlzdG9ydCB0aW1pbmcK
PiBpbnRvIHNwdXJpb3VzIC1FVElNRURPVVQgZmFpbHVyZXMgZHVyaW5nIERpc3BsYXlQb3J0IHJh
dGUgY2hhbmdlcy4KCklmIHRoZSB1c2VyIGVuYWJsZSBkZWJ1ZyBmb3IgdGhhdCBkcml2ZXIsIGhl
IGtub3cgd2hhdCBoZSBpcyBkb2luZy4gWWVzCml0IG1pZ2h0IGdlbmVyYXRlIGEgZmV3IGRlYnVn
IG1lc3NhZ2VzIGluIHRoYXQgY2FzZSwgYnV0IGl0IGRpZCBub3QgZ2VuZXJhdGUKYW55IHByYWN0
aWNhbCBpc3N1ZSBkdXJpbmcgdGVzdGluZy4KIAo+IEFsbCBzaXggZGV2X2RiZygpIGZvcm1hdCBz
dHJpbmdzIGFsc28gb21pdCBhIHRyYWlsaW5nIG5ld2xpbmUsIGFuZAo+IHRwX3JlZ19kcHR4X3dy
aXRlKCkvdHBfcmVnX2RwdHhfcmVhZCgpIGZvcm1hdCAzMi1iaXQgdTMyIHZhbHVlcyB3aXRoCj4g
MHglMDRYIGluc3RlYWQgb2YgMHglMDhYLgoKVGhpcyB3aWxsIGJlIGZpeGVkIGluIHY0CiAKPiBT
aW5jZSByZWFkdygpL3dyaXRldygpL3JlYWRsKCkvd3JpdGVsKCkgYWxyZWFkeSBwcm92aWRlIHJ3
bW1pb19yZWFkIGFuZAo+IHJ3bW1pb193cml0ZSB0cmFjZXBvaW50cywgZHJvcHBpbmcgdGhlc2Ug
ZGV2X2RiZygpIGNhbGxzIHdvdWxkIGFsc28gYWxsb3cKPiByZW1vdmluZyB0aGUgZGV2IGFuZCBi
bG9ja19vZmYvcmVnX29mZiBmaWVsZHMgZnJvbSBzdHJ1Y3QgdHBfcmVnX2Jhc2UgYW5kCj4gc3Ry
dWN0IHRwX3JlZ19maWVsZC4KCldlIHJlYWxseSBjYXJlIG9mIGxvZ2dpbmcgdGhlIHRydWUgcmVn
aXN0ZXIgb2Zmc2V0LCBub3QgdGhlIGhhcmR3YXJlIGFkZHJlc3MKd2hpY2ggaXMgbm90IGNvbnZl
bmllbnQgZm9yIGFuYWx5c2luZyBwdXJwb3NlLgpUaGUgYmxvY2tfb2ZmL3JlZ19vZmYgZmllbGRz
IGRvIG5vdCB0YWtlIGFueSBzcGFjZSBpbiB0aGUgc3RydWN0dXJlIChzaW5jZQp0aGVyZSBhcmUg
aG9sZXMgaW4gaXQpLCBhbmQgdGhlIGZpZWxkIGlzIG5vdCBhY2Nlc3NlZCBpZiBERUJVRyBpcyBk
aXNhYmxlZC4KCi0tIApCZW5qYW1pbiBSb2JpbiwgQm9vdGxpbgpFbWJlZGRlZCBMaW51eCBhbmQg
S2VybmVsIGVuZ2luZWVyaW5nCmh0dHBzOi8vYm9vdGxpbi5jb20KCgoKCi0tIApsaW51eC1waHkg
bWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
