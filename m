Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1145606A336
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u5x6dwiS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nz4aXIdZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iyu0vbiyamq/r+L43aWUmag7ves8y8tfjX6Vmz5fJ0c=; b=u5x6dwiS3KuUAd6FUmewG+SIDS
	kerWBvNt08tPG/x/kUI/gjh1UhNxe026nUX1sxnPM9/JdBdspmoM7bWummJ6UB7JO95fKN8vF6n24
	OUFww8weESTutVeYvNL6a4jUZSSBguSGlE7Xh/EDt9oZ3N7muNWHyBDfDaU5I6HD09RA6zrGwp3I3
	GhSu68k+OMw4YKA1C3EP+jJLB/UTx2ehPyqHY3ONghMaWGxaFQn/u2em6I2s0sgW0TA9Ej9+vBxAv
	wDXSW7tO3dQXQ4K6ZHaH2K4t4UIzWoFGMjVSKKb+iLhhE2766ouBH9mjLRlh4CbPVRMc/lct61DAB
	RuR//umQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPaZ-0000000DrWh-2CK0;
	Wed, 23 Dec 2026 16:53:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPaX-0000000DrWb-3M6w
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 16:53:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D8B8601CF;
	Wed, 23 Dec 2026 16:53:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9379F1F000D9;
	Wed, 23 Dec 2026 16:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044796;
	bh=s6/jvqbk5x1I8TkxvVtFxR50pYG/1cXvD+wBKMyQ3P8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nz4aXIdZ/CTQD1wxbYntPQWdcjeNp0y7zEWomV26VGhuTaPe54rRDNdnWCsXs+9Rp
	 QWpBJcyN4/O2wFb5KQkbIB5jHL7ZW4JBKxTduMzxZyS+mnNrNiTNWv3ZvHMvnR82zZ
	 sI12ufPAt/CpaCXNh21aoV8eikgA4XcGlo3worMHEgKIITR+I3u59QwOUK+eM37fTG
	 XLt7aq6bc0XZj1PQwtTGT4Y5SZiIRU4dYQhhcznzUSwo2UHy2vwYoXMfqRfHlRJhzs
	 oREZdu84GeHCuycAOQVcPkBEOIVLydVnlkTSeTYZ6q7rMrFNSWMdK7KjONGNVJ3uL2
	 0FgFtNGNxuorQ==
Date: Wed, 23 Dec 2026 22:23:10 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: marvell: comphy: use PHY_MODE_USB_HOST/DEVICE
 instead of _SS variants
Message-ID: <ayv8MXlbyGlLOawz@debian>
References: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBEZWMgMDYsIDIwMjYgYXQgMDM6MTg6MDBBTSArMDUzMCwgS3Jpc2huYSBLdXJhcGF0
aSB3cm90ZToKPiBCb3RoIHRoZSBBMzcwMCBhbmQgQ1AxMTAgY29tcGh5IGRyaXZlcnMgdXNlZCBQ
SFlfTU9ERV9VU0JfSE9TVF9TUyBhbmQKPiBQSFlfTU9ERV9VU0JfREVWSUNFX1NTIGluIHRoZWly
IGxhbmUgY29uZmlndXJhdGlvbiB0YWJsZXMgYW5kIGRpc3BhdGNoCj4gc3dpdGNoZXMuIFRoZXNl
IF9TUyAoU3VwZXJTcGVlZCkgdmFyaWFudHMgd2VyZSB1c2VkIHB1cmVseSBhcyBzdHJ1Y3R1cmFs
Cj4gbWFya2VycyBtZWFuaW5nICd0aGlzIGNvbXBoeSBsYW5lIGNhcnJpZXMgVVNCMycsIGJ1dCB0
aGUgVVNCMy12cy1VU0IyCj4gZGlzdGluY3Rpb24gaXMgYWxyZWFkeSBjb252ZXllZCB0aHJvdWdo
IGEgc2VwYXJhdGUgbWVjaGFuaXNtIGluIGVhY2gKPiBkcml2ZXI6Cj4gCj4gICAtIENQMTEwOiB0
aGUgZmlybXdhcmUgbW9kZSBmaWVsZCAoQ09NUEhZX0ZXX01PREVfVVNCM0ggLwo+ICAgICBDT01Q
SFlfRldfTU9ERV9VU0IzRCkgaW4gdGhlIHNhbWUgY29uZmlndXJhdGlvbiB0YWJsZSByb3cgdGVs
bHMKPiAgICAgZmlybXdhcmUgdGhlIGxhbmUgaXMgVVNCMy4KPiAgIC0gQTM3MDA6IHRoZSBsYW5l
IGhhcmR3YXJlIGlzIGluaGVyZW50bHkgVVNCMzsgVVNCMiBpcyBoYW5kbGVkIGJ5IGEKPiAgICAg
c2VwYXJhdGUgVVRNSSBQSFkgZHJpdmVyLgo+IAo+IFRoZSBVU0IgY29udHJvbGxlcnMgb24gdGhl
c2UgcGxhdGZvcm1zIGFyZSBYSENJLWJhc2VkIChtYXJ2ZWxsLGFybWFkYS0KPiAzNzAwLXhoY2kg
LyBtYXJ2ZWxsLGFybWFkYS04ay14aGNpIC8gZ2VuZXJpYy14aGNpKS4gVGhlIGdlbmVyaWMgSENE
IGxheWVyCj4gaW4gdXNiX2FkZF9oY2QoKSAoZHJpdmVycy91c2IvY29yZS9oY2QuYykgZmlyc3Qg
YXR0ZW1wdHMgcGh5X3NldF9tb2RlCj4gKFBIWV9NT0RFX1VTQl9IT1NUX1NTKSwgYW5kIGlmIHRo
YXQgZmFpbHMgaXQgZmFsbHMgYmFjayB0byBwaHlfc2V0X21vZGUKPiAoUEhZX01PREVfVVNCX0hP
U1QpLiAgQWZ0ZXIgdGhpcyBjaGFuZ2UgdGhlIF9TUyBjYWxsIHJldHVybnMgLUVJTlZBTCBhbmQK
PiB0aGUgZmFsbGJhY2sgdG8gUEhZX01PREVfVVNCX0hPU1Qgc3VjY2VlZHMsIHNvIHRoZXJlIGlz
IG5vIGZ1bmN0aW9uYWwKPiByZWdyZXNzaW9uLgo+IAo+IFBIWV9NT0RFX1VTQl9ERVZJQ0VfU1Mg
d2FzIG5ldmVyIGNhbGxlZCBieSBhbnkgdXBzdHJlYW0gY29uc3VtZXIgZm9yCj4gdGhlc2UgUEhZ
czogdGhlIFhIQ0kgaG9zdCBjb250cm9sbGVyIG9ubHkgc2V0cyBob3N0LW1vZGUsIGFuZCB0aGVy
ZSBpcwo+IG5vIGdhZGdldC9kZXZpY2UtbW9kZSBjYWxsZXIgdGhhdCB1c2VzIHRoZSBjb21waHkg
X1NTIHZhcmlhbnQuCj4gCj4gQXMgYSBwcmVyZXF1aXNpdGUgdG8gcmVtb3ZpbmcgdGhlIGVpZ2h0
IHNwZWVkLXN1ZmZpeGVkIGVudW0gcGh5IG1vZGVzOgo+IFBIWV9NT0RFX1VTQl97SE9TVCxERVZJ
Q0V9X3tMUyxGUyxIUyxTU30gaW4gZmF2b3VyIG9mIGNvbW11bmljYXRpbmcgbGluawo+IHNwZWVk
IHRocm91Z2ggcGh5X2NvbmZpZ3VyZSgpLCByZW1vdmUgdGhlIGRlYWQgX1NTIGFybXMgaGVyZS4K
PiAKPiBTaWduZWQtb2ZmLWJ5OiBLcmlzaG5hIEt1cmFwYXRpIDxrcmlzaG5hLmt1cmFwYXRpQG9z
cy5xdWFsY29tbS5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5p
dmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cu
v+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIApsaW51eC1w
aHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
