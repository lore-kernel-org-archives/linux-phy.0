Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA85D606A337
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 17:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BPs+Z86p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vitawgWV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JXZoWqPqQFqzwpTxL/lGZ3wa3YmvtOEHR01SIAYYy+Y=; b=BPs+Z86pJ22QIqlIjCH3K8Kviq
	NH6WKOtEqXx1d5XFjun7bNUmtKgePr0UDjeSrWsbTjpD9yqMxN1ZAt2ZZq9yl1iz+M7cgFFGTuUGp
	UOKDFZIABjxr+GJ9jBzMu1u96VFRqRbJR21fGaD8fNbW2/KKTxjLFJOGXWD6m1sDkZV8FCPX+N3Uk
	PUlIo1cFLo2AMZ1w1VN9xzrJsivuf1r3XSRgVrRFhb47VmQRCmuGE+A5fDjm0YpS/gJAOmeZP6twp
	lDIZAbVROSMprFNdo9uz2BTnW7/9l1OaXw8Zn3G1NSE55IAZOM0wO9eQOFZdLkXy0gVQa6xI1Kmku
	nyTMIXDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgr0-00000008d5H-273z;
	Mon, 21 Dec 2026 17:07:18 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgqx-00000008d4a-2oQn
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 17:07:17 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CFE461A1B86;
	Mon, 21 Dec 2026 17:07:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 99FC660360;
	Mon, 21 Dec 2026 17:07:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA0CF103C1A6A;
	Mon, 21 Dec 2026 18:07:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797872829; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vWrclpEu6uFlHSOI8Gjgw/Cv3jarEL+2c1rfvxmt0sQ=;
	b=vitawgWVkypUSO6WVIf970ukjPqwunVoUsoP+UoGYpTj5lf5eX3JR2WXJNVl3CPriaz+ki
	LINXQ0a1eelzazwTOIT/fY+i0ezXvd8uR7IlJeP54lzaSQUrs78bPWIrZzEUr8PxHfvDhN
	Dk/mYmcBxM6Mt4htaALODhkdM+HzXVpPPJe/uY0gQXVCmrgc8B65lJ3+AlXwtPf8+jjqf+
	VhT32jiaxEnfpCGGl7TYpoen4ocDju8PuMNg8czjpzQ1xyr1bX62eLxVyCVumRApsy2gGx
	eWFCXL5fEuc/F/gNtdbsaOy7Rnd2qltikrtCikQCl6TVeS4+gGBUQRD6efXPdg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 20/21] phy: cadence-torrent: support 8 lanes on the sd0801 PHY
Date: Mon, 21 Dec 2026 18:07:05 +0100
Message-ID: <MzdiUXo9QHOrQIcK_qEBlg@bootlin.com>
In-Reply-To: <sashiko-outbox-261917@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-20-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261917@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_090715_851911_924EBF7E 
X-CRM114-Status: GOOD (  18.63  )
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

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDg6MjXigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVudGlhbAo+IGlzc3VlcyB0byBjb25zaWRlcjoKPiAt
IFtNZWRpdW1dIHBoeTogY2FkZW5jZS10b3JyZW50OiA4LWxhbmUgTUFYX05VTV9MQU5FUyBicmVh
a3MgNC1sYW5lIERQVFgKPiAgIGhlbHBlcnMKPiAtIFtNZWRpdW1dIHBoeTogY2FkZW5jZS10b3Jy
ZW50OiB1MzIgYWRkaXRpb24gb3ZlcmZsb3cgaW4KPiAgIHRwX3NldF91c2VkX2xhbmVzKCkgYnlw
YXNzZXMgYm91bmRzCj4gLS0KPiAKPiBjb21taXQgZmE5MzVhMTU5YTM2MDY1N2ZiNjE3YTk1ZDBm
YzdmYjdkMmU0ZDBlZgo+IEF1dGhvcjogQmVuamFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmluQGJv
b3RsaW4uY29tPgo+IAo+IHBoeTogY2FkZW5jZS10b3JyZW50OiBzdXBwb3J0IDggbGFuZXMgb24g
dGhlIHNkMDgwMSBQSFkKPiAKPiBUaGlzIGNvbW1pdCByYWlzZXMgTUFYX05VTV9MQU5FUyBmcm9t
IDQgdG8gOCBpbiB0aGUgQ2FkZW5jZSBUb3JyZW50IFBIWQo+IGRyaXZlciB0byBlbmxhcmdlIHRo
ZSBsaW5rcyBhbmQgcGVyLWxhbmUgcmVnaXN0ZXIgYmFzZSBhcnJheXMgZm9yIDgtbGFuZQo+IHNk
MDgwMSBzdXBwb3J0Lgo+IAo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jIGIvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3Jy
ZW50LmMKPiA+IGluZGV4IGVlY2RjNGI0OWM0NzMuLmZiNWJhY2RkYTNhZmEgMTAwNjQ0Cj4gPiAt
LS0gYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ID4gKysrIGIv
ZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiA+IEBAIC0yMiw3ICsy
Miw3IEBACj4gPiAgI2luY2x1ZGUgPGxpbnV4L3Jlc2V0Lmg+Cj4gPgo+ID4gICNkZWZpbmUgREVG
QVVMVF9OVU1fTEFORVMJNAo+ID4gLSNkZWZpbmUgTUFYX05VTV9MQU5FUwkJNAo+ID4gKyNkZWZp
bmUgTUFYX05VTV9MQU5FUwkJOAo+ID4gICNkZWZpbmUgREVGQVVMVF9NQVhfQklUX1JBVEUJODEw
MCAvKiBpbiBNYnBzICovCj4gPgo+ID4gICNkZWZpbmUgUE9MTF9USU1FT1VUX1VTCQk1MDAwCj4g
Cj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gRG9lcyByYWlzaW5nIE1BWF9OVU1fTEFORVMgdG8gOCBi
cmVhayB0aGUgRGlzcGxheVBvcnQgaGVscGVycyB3aGVuIGEKPiBQSFlfVFlQRV9EUCBsaW5rIHVz
ZXMgbGFuZXMgNC4uNz8KPiAKPiB0cF9zZXRfdXNlZF9sYW5lcygpIGlzIHRoZSBvbmx5IHVwcGVy
LWJvdW5kIGNoZWNrIG9uIG1sYW5lICsgbnVtX2xhbmVzLAo+IGFuZCB0cF9hZGRfcGh5X2Zyb21f
b2Zfc3Vibm9kZSgpIG9ubHkgY2hlY2tzIHRoYXQgbnVtX2xhbmVzIGlzIDEsIDIsIG9yCj4gNCBm
b3IgUEhZX1RZUEVfRFAuCj4gCj4gSWYgYSBEaXNwbGF5UG9ydCBzdWJub2RlIHVzZXMgbGFuZXMg
NC4uNyBvbiBhbiA4LWxhbmUgY29tcGF0aWJsZSwKPiB0cF9kcHR4X3NldF9wb3dlcl9zdGF0ZSgp
IGlnbm9yZXMgdGhlbSAocmVzZXRfbXNrID0gMHgwRikgYW5kIHNoaWZ0cwo+IHRoZSAzMi1iaXQg
UE1BX1hDVlJfUE9XRVJfU1RBVEVfUkVRX0xOX01BU0sgYnkgPj0gMzIgYml0cywgY2F1c2luZwo+
IHNoaWZ0LW91dC1vZi1ib3VuZHMgdW5kZWZpbmVkIGJlaGF2aW9yLgo+IAo+IEluIHRwX2RwX3Nl
dF9sYW5lcygpLCBsYW5lIHJlc2V0IG1hc2tzIHNwaWxsIGludG8gVFggZWxlY3RyaWNhbC1pZGxl
Cj4gYml0cyA0Li43IG9mIFBIWV9SRVNFVCwgcG1hX3R4X2VsZWNfaWRsZV9tYXNrIGNsb2JiZXJz
IGNvbW1vbiBQSFkgcmVzZXQKPiBiaXQgOCAoMHgwMTAwKSwgYW5kIGNsZWFyaW5nIFBIWV9QTUFf
WENWUl9QT1dFUl9TVEFURV9SRVEgaGl0cyB0aGUgc2FtZQo+ID49IDMyLWJpdCBzaGlmdC4KPiAK
PiB0cF9kcF9maW5kX3VzZWRfbGFuZXMoKSBhbHNvIG1pc2NvbXB1dGVzIGxpbmstPm51bV9sYW5l
cyBmcm9tIHRob3NlCj4gb3ZlcmxhcHBpbmcgUEhZX1JFU0VUIGJpdHMsIGFuZCB0cF9kcHR4X3Nl
dF9wbGxfZW4oKSB3cml0ZXMgYml0cyA0Li43Cj4gb2YgUEhZX1BNQV9YQ1ZSX1BMTENMS19FTi4g
IFNob3VsZCB0cF9hZGRfcGh5X2Zyb21fb2Zfc3Vibm9kZSgpIHJlamVjdAo+IG1sYW5lICsgbnVt
X2xhbmVzID4gNCBmb3IgUEhZX1RZUEVfRFAsIG9yIHVwZGF0ZSB0aGUgRFBUWCBoZWxwZXJzPwoK
U2luY2UgdGhlcmUgaXMgY3VycmVudGx5IG5vIGJvYXJkIHVzaW5nIDggbGFuZXMsIHRoaXMgcGF0
Y2ggd2lsbCBiZQpkcm9wcGVkLiBUaGlzIGNvdWxkIGJlIGNoYW5nZSBsYXR0ZXIgaW4gYW5vdGhl
ciBzZXJpZXMuCgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IENhbiAzMi1iaXQgdW5zaWduZWQgb3Zl
cmZsb3cgaW4gdHBfc2V0X3VzZWRfbGFuZXMoKSBieXBhc3MgdGhlIGxhbmUKPiBib3VuZHMgY2hl
Y2sgYW5kIGNhdXNlIG91dC1vZi1ib3VuZHMgYWNjZXNzZXMgaW4gcmVnX2Jhc2VbXT8KPiAKPiB0
cF9hZGRfcGh5X2Zyb21fb2Zfc3Vibm9kZSgpIHJlYWRzIHVuY29uc3RyYWluZWQgdTMyIHZhbHVl
cyBmb3IgbWxhbmUKPiBhbmQgbnVtX2xhbmVzIGZyb20gRFQgYW5kIHBhc3NlcyB0aGVtIHRvIHRw
X3NldF91c2VkX2xhbmVzKCk6Cj4gCj4gZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10
b3JyZW50LmM6dHBfc2V0X3VzZWRfbGFuZXMoKSB7Cj4gCS4uLgo+IAlpZiAoKChtbGFuZSArIG51
bV9sYW5lcykgPiBNQVhfTlVNX0xBTkVTKSB8fCBudW1fbGFuZXMgPT0gMCkKPiAJCWdvdG8gaW52
YWxpZF9sYW5lczsKPiAKPiAJbWFza19sYW5lcyA9IEdFTk1BU0tfVTgobWxhbmUgKyBudW1fbGFu
ZXMgLSAxLCBtbGFuZSk7Cj4gCS4uLgo+IH0KPiAKPiBXaXRoIG1hbGZvcm1lZCBEVCB2YWx1ZXMg
c3VjaCBhcyBtbGFuZSA9IDIgYW5kIG51bV9sYW5lcyA9IDB4RkZGRkZGRkYsCj4gbWxhbmUgKyBu
dW1fbGFuZXMgd3JhcHMgdG8gMSAoPD0gTUFYX05VTV9MQU5FUykgYW5kIEdFTk1BU0tfVTgoMCwg
MikKPiBldmFsdWF0ZXMgdG8gMCwgcGFzc2luZyBib3RoIHRoZSBhdmFpbGFibGUtbGFuZXMgYW5k
IHVzZWQtbGFuZXMgY2hlY2tzLgo+IAo+IHRwX2FkZF9waHlfZnJvbV9vZl9zdWJub2RlKCkgdGhl
biB0cnVuY2F0ZXMgbnVtX2xhbmVzIGludG8gdGhlIHU4IGZpZWxkCj4gbGluay0+bnVtX2xhbmVz
ICgyNTUpLCBzbyB0cF9jb25maWd1cmVfbGlua3MoKSAtPiB0cF93cml0ZV9sYW5lc19yZWcoKQo+
IGluZGV4ZXMgcmVnX2Jhc2VbbWxhbmUgKyBpXSBwYXN0IE1BWF9OVU1fTEFORVMgYW5kIHdyaXRl
cyB0byBpbnZhbGlkCj4gaW9tZW0gcG9pbnRlcnMgZHVyaW5nIHByb2JlLgo+IAo+IENoZWNraW5n
IG1sYW5lID49IE1BWF9OVU1fTEFORVMgfHwgbnVtX2xhbmVzID09IDAgfHwKPiBudW1fbGFuZXMg
PiBNQVhfTlVNX0xBTkVTIC0gbWxhbmUgcHJldmVudHMgdGhlIDMyLWJpdCB3cmFwLWFyb3VuZC4K
ClRoZSB1c2VyIHJlYWxseSBzaG91bGQgbm90IHB1dCB0aGF0IGluIHRoZSBEVFMsIGhvd2V2ZXIg
c2luY2UgdGhlIGZpeAppdCBxdWl0ZSBzaW1wbGUsIHRoaXMgd2lsbCBiZSBmaXggaW4gdjQuCgoK
LS0gCkJlbmphbWluIFJvYmluLCBCb290bGluCkVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5n
aW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxp
c3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
