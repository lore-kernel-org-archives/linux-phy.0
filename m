Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C23606A338
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 10:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0enIVDF8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFZG3sCU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lQD1c8iCEtXTn6t1HplEFr7C/E1Km1WWyUaEiVWG8SE=; b=0enIVDF8jsi7SOpyoPaDpSoYJs
	IMl0diXVENbZL5AQR/aGXKD6fgAN0fOLyS5s1KlK/WuXk+YmnkGD6/K4G4ZW3EIUo0eh48p9S8CIt
	Pk0aaQLNbPFkt+Ho/cFt3zjF/puOZVOZCwrZ8BuiL0vMsMExVdOR4YB/appWYrO3roFAN/NXSCBic
	5fRtYMn7VtEvE2T00duwtHz0FhRoIoJ+Wh+0V40iVKY/fKP6GmJJrt01G+VhYP8drDur152wPWfev
	JZUHGFze1EzxOwjNm+bBQO6y3G711dU+v8je9P98acmZ7mgKg7LAjS1smgMdeyE0uDC6ya2LH/3uP
	IKCM/biw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJQz-0000000Cxgk-1jvM;
	Wed, 23 Dec 2026 10:19:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJQx-0000000Cxfs-3KMW;
	Wed, 23 Dec 2026 10:19:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 276F7605DD;
	Wed, 23 Dec 2026 10:18:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82EC51F000DE;
	Wed, 23 Dec 2026 10:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021138;
	bh=B+lmamW/Tckl0Fel9uf2L28ZlXTEw/MHqeVY7T9luPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LFZG3sCUh0nrYYHsRpnrG0NpCW/Sf7O+W8jfUE+uupILt70JjCm/qX4ubLpdipQdh
	 Bv54QwVkcWbvbXBT1QkICgQPcjIHGehB2A3U55wlGOSR6MPUEAfi99Zpo9+Xafrc/h
	 Tq6QudQxfYl4U/VLzmcoae6/dYGXvlgasQGACEbotEYDouE4BI4WmOPQjzozrw8MQB
	 tSgCgJTiAcEBFD+XrUzbQbLB2xgseKKU6RnRdoUaAORN1BNbj++hf1gnMWRCM4oIkX
	 E79jaFmg9H/3m4c9nGDKSbeAdmxbzW7UFxQAa6w5o6zWvcnLOR+MFzJe4Vtc4e4slX
	 +PDSxRGltmpOw==
Date: Wed, 23 Dec 2026 15:48:47 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: David Virag <virag.david003@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v4 2/2] phy: exynos5-usbdrd: support Exynos7885 USB PHY
Message-ID: <ayueoyAUjCIiJjFq@debian>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
 <20261217-linux-phy-next-7885_usb_phy-v4-2-ffd69bd78024@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-2-ffd69bd78024@gmail.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMDI6MzA6MzNBTSArMDEwMCwgRGF2aWQgVmlyYWcgd3Jv
dGU6Cj4gVGhlIEV4eW5vczc4ODUgU29DIGhhcyBhbiBFeHlub3MgVVNCIFBIWSB0aGF0IHRoZW9y
ZXRpY2FsbHkgc3VwcG9ydHMKPiBVU0IzIFN1cGVyU3BlZWQsIGJ1dCBhbGwga25vd24gZGV2aWNl
cyB1c2luZyBpdCBvbmx5IGhhdmUgVVNCMiBhbmQgdGhlCj4gdmVuZG9yIGRyaXZlciBoYXMgVVNC
MyBmdW5jdGlvbiBzdHViYmVkIG91dCwgc28gd2UnbGwgb25seSBzdXBwb3J0IFVTQjIuCj4gCj4g
QXBhcnQgZnJvbSB0aGlzIG15c3RlcmlvdXMgVVNCMyBjYXBhYmlsaXR5LCBpdCdzIHRoZSBjbG9z
ZXN0IHRvIEV4eW5vczg1MAo+IG91dCBvZiB0aG9zZSBzdXBwb3J0ZWQuIFVubGlrZSBvdGhlciBT
b0NzIHRob3VnaCwgdGhpcyBvbmUgZG9lc24ndCBzZXQKPiB0aGUgcmVmZXJlbmNlIGNsb2NrIGJ5
IGRlZmF1bHQsIHNvIHdlIGhhdmUgdG8gc2V0IGl0IG1hbnVhbGx5Lgo+IEZvciB0aGlzLCBjcmVh
dGUgYSBzZXRfcmVmX2Nsa19yYXRlIHByb3BlcnR5IGluIGRydmRhdGEgdGhhdCBjYW4gYmUgc2V0
Cj4gdG8gYSBwcmVkZWZpbmVkIHZhbHVlIHRvIHNldCB0aGUgY2xvY2tyYXRlIHRvLgo+IAoKUmV3
b3JkIHRoZSBjb21taXQgbWVzc2FnZSBpbiBpbXBlcmF0aXZlIHRvbmUsIHBsZWFzZS4KCj4gQ28t
ZGV2ZWxvcGVkLWJ5OiBVbWVyIFVkZGluIDx1bWVyLnVkZGluQG1lbnRhbGx5c2FuZW1haW5saW5l
cnMub3JnPgo+IFNpZ25lZC1vZmYtYnk6IFVtZXIgVWRkaW4gPHVtZXIudWRkaW5AbWVudGFsbHlz
YW5lbWFpbmxpbmVycy5vcmc+Cj4gU2lnbmVkLW9mZi1ieTogRGF2aWQgVmlyYWcgPHZpcmFnLmRh
dmlkMDAzQGdtYWlsLmNvbT4KPiBUZXN0ZWQtYnk6IFVtZXIgVWRkaW4gPHVtZXIudWRkaW5AbWVu
dGFsbHlzYW5lbWFpbmxpbmVycy5vcmc+Cj4gQWNrZWQtYnk6IEtyenlzenRvZiBLb3psb3dza2kg
PGtyenlzenRvZi5rb3psb3dza2lAb3NzLnF1YWxjb21tLmNvbT4KPiBUZXN0ZWQtYnk6IFBhdWwg
TWVuemVsIDxwbWVuemVsQG1vbGdlbi5tcGcuZGU+Cj4gLS0tCj4gQ2hhbmdlcyBpbiB2MjoKPiAg
LSBVc2UgdW5zaWduZWQgbG9uZyBmb3Igc2V0X3JlZl9jbGtfcmF0ZQo+ICAtIChmcm9tIFVtZXIg
VWRkaW46KSBFcnJvci1jaGVjayBjbGtfc2V0X3JhdGUsIGFuZCBmYWlsIGlmIHJldHVybnMgYW4K
PiAgICBlcnJvci4KPiAgLSBBZGQgVW1lciBVZGRpbidzIENvLWRldmVsb3BlZC1ieTogdGFnIGZv
ciBoaXMgaW1wcm92ZW1lbnQuCj4gCj4gQ2hhbmdlcyBpbiB2MzoKPiAgLSBBZGQgVGVzdGVkLWJ5
IGFuZCBBY2tlZC1ieSB0YWdzCj4gCj4gQ2hhbmdlcyBpbiB2NDoKPiAgLSBSZWJhc2Ugb24sIGFu
ZCBmaXggY29tcGF0aWJpbGl0eSB3aXRoIGN1cnJlbnQgbGludXgtcGh5IG5leHQgdHJlZSwKPiAg
ICBhbmQgZml4IHR5cG8gaW4gY29tbWl0IG1lc3NhZ2UgYXMgc3VnZ2VzdGVkIGJ5IFBhdWwgTWVu
emVsCj4gIC0gQWRkIFRlc3RlZC1ieSB0YWcKPiAtLS0KPiAgZHJpdmVycy9waHkvc2Ftc3VuZy9w
aHktZXh5bm9zNS11c2JkcmQuYyAgICB8IDI3ICsrKysrKysrKysrKysrKysrKysrKysrKysrKwo+
ICBpbmNsdWRlL2xpbnV4L3NvYy9zYW1zdW5nL2V4eW5vcy1yZWdzLXBtdS5oIHwgIDMgKysrCj4g
IDIgZmlsZXMgY2hhbmdlZCwgMzAgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jIGIvZHJpdmVycy9waHkvc2Ftc3Vu
Zy9waHktZXh5bm9zNS11c2JkcmQuYwo+IGluZGV4IDg3MThlOGYwMWU0Ni4uMWI2YzNlNGNhYzBl
IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMK
PiArKysgYi9kcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jCj4gQEAgLTQ4
NCw2ICs0ODQsNyBAQCBzdHJ1Y3QgZXh5bm9zNV91c2JkcmRfcGh5X2RydmRhdGEgewo+ICAJaW50
IG5fY2xrczsKPiAgCWNvbnN0IGNoYXIgKiBjb25zdCAqY29yZV9jbGtfbmFtZXM7Cj4gIAlpbnQg
bl9jb3JlX2Nsa3M7Cj4gKwl1bnNpZ25lZCBsb25nIHNldF9yZWZfY2xrX3JhdGU7CgpUaGlzIHNo
b3VsZCBiZSByZXdvcmRlZCB0byAncmVmX2Nsa19yYXRlJy4KCldpdGggdGhlc2UgY2hhbmdlcyBp
bmNvcnBvcmF0ZWQsCgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5pdmFu
bmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+Cu
teCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIApsaW51eC1waHkg
bWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
