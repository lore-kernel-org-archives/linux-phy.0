Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3BB606C8B5
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 17:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aQhDDK5P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jBrP/7e2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q6tEZzkFaZcTt9zjM9PTjkWLrtNws5j80FfknNPiI5c=; b=aQhDDK5P3OWkLum6KCbFoMlGdg
	MHw/4fBAc8iNzdk4Hhu2CtU1BPeG4Qo9wtVKKfHxsiYcoD0/81Sgdl/acKpLP+w29RIkyZ/BNh+vn
	pCUbh7T1Vc9cAN+LEm7fF8MOdLN0VsNVk2bCrZk67rXCw8QUjWVemWn5cwRfws30lh5gqSfKbCjUs
	hw9R5mfB7wOqSHF7rfI30uOYlslCSjPHWyOkNLHURqBNNw+J3Eb/qcpGMlOt7W9+adoMUODYc3V6E
	E66MIao60iXsMtQVBFnz6rm74y+MhL6hakQI9U2ZUm8qm+hiqiVLxNtQJ6ld/ftPDI5g9qx7Mv3ro
	63tOVLLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhaM-00000008rkd-0SXi;
	Mon, 21 Dec 2026 17:54:11 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhaE-00000008ri8-2djD
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 17:54:08 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 96FE54E41A76;
	Mon, 21 Dec 2026 17:53:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6448C60360;
	Mon, 21 Dec 2026 17:53:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 81197103C1A6A;
	Mon, 21 Dec 2026 18:53:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797875634; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HT7MHSSSMkRg1WT+oqI3yGkI0j8wQhc0Ip+OcSjYbzg=;
	b=jBrP/7e2OzybRYhwiuH1C+kcBecGJm75jTWSihYrrBvVcFconKF8dXRIDIpN6WMJnrDRiW
	xsWVFqYb+II3muA69n3hukPHTYIjXTOXEK3ZPpRQdDtwre4JxCj2f8a98mhJvq/rj1lzTJ
	zShD2Y/J8AHuMWrrjFU68mPLaBt53+77Dbdu+ZYg31iFL5COBENxXTb6asxFpmjsjU1ylc
	peI2vR1DMjAy5co+hmpxHUQCPseErkjazaVIfVZ3OedblnVA1HUDAY2zOcx61VUVj9xVFI
	F89tht3HBJK4VmPMnSXi8CMtyEmwX2hI2cyF1XDHIh0WFXNwsQ1+G8LBoWx1TA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 21/21] phy: cadence-torrent: allow forcing a PHY
 re-configuration
Date: Mon, 21 Dec 2026 18:53:51 +0100
Message-ID: <sCwBGuwJRw2lwIhtKVr5hw@bootlin.com>
In-Reply-To: <sashiko-outbox-261937@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261937@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095402_814640_D5EC9800 
X-CRM114-Status: GOOD (  20.49  )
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDg6MzjigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W01lZGl1bV0gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IGZvcmNlX3JlY29uZmlndXJlIG9taXRzIEFQ
Qi9DREIgYW5kIFdJWgo+ICAgcmVzZXQKPiAtLQo+IAo+IGNvbW1pdCAxNWI5NjQxYzgxZmE4YTFk
Y2I5YmNmYTk5N2VkNDEwNzQzZWM0NDM5Cj4gQXV0aG9yOiBCZW5qYW1pbiBSb2JpbiA8YmVuamFt
aW4ucm9iaW5AYm9vdGxpbi5jb20+Cj4gCj4gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IGFsbG93IGZv
cmNpbmcgYSBQSFkgcmUtY29uZmlndXJhdGlvbgo+IAo+IFRoaXMgY29tbWl0IGFkZHMgYSBmb3Jj
ZV9yZWNvbmZpZ3VyZSBtb2R1bGUgcGFyYW1ldGVyIHRvCj4gcGh5LWNhZGVuY2UtdG9ycmVudCBz
byBjZG5zX3RvcnJlbnRfcGh5X3Byb2JlKCkgaWdub3JlcyB0aGUKPiBhbHJlYWR5LWNvbmZpZ3Vy
ZWQgc3RhdGUgYW5kIHJ1bnMgdGhlIGNvbmZpZ3VyYXRpb24gcGF0aCBldmVuIHdoZW4gdGhlCj4g
Ym9vdGxvYWRlciBoYXMgYWxyZWFkeSBjb25maWd1cmVkIHRoZSBQSFkuCj4gCj4gPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMgYi9kcml2ZXJz
L3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ID4gaW5kZXggZmI1YmFjZGRhM2Fm
YS4uOTg0ZDg5YjM0ZGY1NyAxMDA2NDQKPiA+IC0tLSBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jCj4gPiArKysgYi9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRl
bmNlLXRvcnJlbnQuYwo+IAo+IFsgLi4uIF0KPiAKPiA+IEBAIC01MTMyLDcgKzUxMzcsMTIgQEAg
c3RhdGljIGludCBjZG5zX3RvcnJlbnRfcGh5X3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2Ug
KnBkZXYpCj4gPiAgCWlmIChyZXQpCj4gPiAgCQlnb3RvIGNsZWFudXA7Cj4gPiAgCj4gPiAtCXRw
X2RhdGEtPmFscmVhZHlfY29uZmlndXJlZCA9IHRwX2lzX2FscmVhZHlfY29uZmlndXJlZCh0cF9k
YXRhKTsKPiA+ICsJLyogV2hlbiBmb3JjZWQsIGlnbm9yZSBhIGNvbmZpZ3VyYXRpb24gbGVmdCBi
eSB0aGUgYm9vdGxvYWRlciBhbmQgYWx3YXlzCj4gPiArCSAqIHJlLWNvbmZpZ3VyZSB0aGUgUEhZ
IGZyb20gc2NyYXRjaC4KPiA+ICsJICovCj4gPiArCWlmICghdHBfZm9yY2VfcmVjb25maWd1cmUp
Cj4gPiArCQl0cF9kYXRhLT5hbHJlYWR5X2NvbmZpZ3VyZWQgPSB0cF9pc19hbHJlYWR5X2NvbmZp
Z3VyZWQodHBfZGF0YSk7Cj4gPiArCj4gPiAgCWlmICghdHBfZGF0YS0+YWxyZWFkeV9jb25maWd1
cmVkKSB7Cj4gPiAgCQlib29sIHJlZl9jbGtfY2hhbmdlZCA9IGZhbHNlOwo+ID4gIAo+IAo+IFtT
ZXZlcml0eTogTWVkaXVtXQo+IERvZXMgZm9yY2luZyBhbHJlYWR5X2NvbmZpZ3VyZWQgdG8gZmFs
c2UgYWN0dWFsbHkgcmVzZXQgdGhlIENEQiByZWdpc3RlcnMKPiBiYWNrIHRvIGhhcmR3YXJlIGRl
ZmF1bHRzPwo+IAo+IFdoZW4gdHBfZm9yY2VfcmVjb25maWd1cmUgaXMgc2V0LCBjZG5zX3RvcnJl
bnRfcGh5X3Byb2JlKCkgYXNzZXJ0cyBsbmtfcnN0Cj4gYW5kIHBoeV9yc3QgYmVmb3JlIHRwX2Nv
bmZpZ3VyZV9saW5rcygpLCB3aXRob3V0IHB1bHNpbmcgYXBiX3JzdC4gIFRob3NlCj4gcmVzZXRz
IGRvIG5vdCBjbGVhciB0aGUgQ0RCIHJlZ2lzdGVyIGJhbmsgKHRwX3BoeV9vZmYoKSBhc3NlcnRz
IGJvdGggYW5kCj4gdHBfcGh5X29uKCkgZGVhc3NlcnRzIHRoZW0gd2l0aG91dCByZXByb2dyYW1t
aW5nIENEQiByZWdpc3RlcnMpLgoKSW5kZWVkLCB0aGUgQVBCIHJlc2V0IHdpbGwgYmUgcHVsc2Vk
IGluIHY0IHRvIGNsZWFyIHRoZSBDREIgcmVnaXN0ZXIgYmFuay4KIAo+IHRwX2NvbmZpZ3VyZV9s
aW5rcygpIHJlbGllcyBvbiBwb3dlci1vbiBkZWZhdWx0cyBhbmQgc2tpcHMgcmVnaXN0ZXJzIG5v
dAo+IHVzZWQgYnkgdGhlIHRhcmdldCBzZXR1cCwgc3VjaCBhcyB1bm1hdGNoZWQgbGFuZSByZWdp
c3RlcnMgaW4KPiB0cF9maW5kX2NmZ193cml0ZV9sYW5lc19yZWcoKSBhbmQgdW51c2VkIFBMTHMu
ICBJZiB0aGUgYm9vdGxvYWRlciBwcm9ncmFtbWVkCj4gYSBkaWZmZXJlbnQgcHJvdG9jb2wgb3Ig
UExMIG1hcHBpbmcsIHN0YWxlIHZhbHVlcyByZW1haW4gaW4gdGhvc2UgcmVnaXN0ZXJzLgoKVGhh
dCBpcyBjb3JyZWN0LiBJZiB0aGUgQVBCIHJlc2V0IGlzIG5vdCBwcm92aWRlZCBpbiB0aGUgZGV2
aWNlIHRyZWUgYW5kIHRoZQpib290bG9hZGVyIHByb2dyYW1tZWQgYSBkaWZmZXJlbnQgcHJvdG9j
b2wsIHRoaXMgYXBwcm9hY2ggd2lsbCBub3Qgd29yay4gSXQKb25seSB3b3JrcyB3aGVuIHRoZSBi
b290bG9hZGVyIGhhcyBwcm9ncmFtbWVkIHRoZSBzYW1lIHJlZ2lzdGVycywgb3IgYSBzdWJzZXQK
b2YgdGhlbS4KIAo+IE9uIFRJIEszIHBsYXRmb3JtcywgZHJpdmVycy9waHkvdGkvcGh5LWo3MjFl
LXdpei5jOndpel9wcm9iZSgpIGFsc28gY2hlY2tzCj4gUF9FTkFCTEUgYW5kIFBfRU5BQkxFX0ZP
UkNFIGluZGVwZW5kZW50bHkgYW5kIHNraXBzIHdpel9pbml0KCkgKGluY2x1ZGluZwo+IHRoZSBw
b3JfZW4gcmVzZXQgYW5kIGxhbmUgbW9kZSBzZXR1cCksIHNvIGZvcmNlX3JlY29uZmlndXJlIGxl
YXZlcyB0aGUKPiBwYXJlbnQgV0laIHdyYXBwZXIgdW5yZXNldCBhcyB3ZWxsLgoKVGhpcyBzaG91
bGQgbm90IGJlIGFuIGlzc3VlLiBBZ2FpbiwgdGhpcyBvcHRpb24gaXMgbWFpbmx5IGludGVuZGVk
IGZvcgpkZWJ1Z2dpbmcgcHVycG9zZXMsIGFuZCBpbiB0aGF0IGNvbnRleHQgdGhlIFdJWiB3cmFw
cGVyIGlzIGV4cGVjdGVkIHRvIHJlbWFpbgppbiBpdHMgYm9vdGxvYWRlci1jb25maWd1cmVkIHN0
YXRlLgoKLS0gCkJlbmphbWluIFJvYmluLCBCb290bGluCkVtYmVkZGVkIExpbnV4IGFuZCBLZXJu
ZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoKLS0gCmxpbnV4LXBoeSBtYWls
aW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
