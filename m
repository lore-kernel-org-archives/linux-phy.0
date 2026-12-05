Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CBB606A31F
	for <linux-phy@archiver.kernel.org>; Sat,  5 Dec 2026 22:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wsW+5FU9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZoYLU1M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J1fX1u+8CwX6cBm48xwfHd/H1JIjJ4eOVYIfgdR0+Cc=; b=wsW+5FU9/L2gWuguxWDpZBRe02
	ENLmwHmw+J+vAhub6qjNE6n7W2FJxxIaf+A4yLruYWFAtZVnH03VyL0wOqv5Gq4oSMuyVQzUWPy9S
	8aEJeBXp5no9uyyHCovTH1QekbmMamKOT3ljAqYf5l3Zq2w4ac9q3c5NQjyxP18Z/EOLbXjxYVND6
	bSP4ivtXP30LsEJRsmrdp3XTzfXUsly5sFX7ZijvDlyKnphtwfZH7OeXeaHecfR8kJu7HZhiP7tBj
	z5ZLOyNl3Q9XGCIqwd9CgYV9zlJerCuaQmNPMHGKSx75375T691HxulL2Nigz8gnQ91er7+HXOle8
	6R67+2ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxpA-00000002vIm-3vq5;
	Sat, 05 Dec 2026 22:01:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxpA-00000002vIf-0BJI
	for linux-phy@lists.infradead.org;
	Sat, 05 Dec 2026 22:01:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7DED24072F;
	Sat,  5 Dec 2026 22:01:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E691F00A07;
	Sat,  5 Dec 2026 22:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508103;
	bh=aS2YATsGv+yghdE5kk0/rI0/i2n+w3BMyeaam5J2BOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LZoYLU1MLG1cNny30dyhEmgO3iFVnpK5kiu/HSPvBS0zzZIKbTDz9g5RiVAe1qAZg
	 Hos4xZx0MiJMhCHIUckpOIqW0fdRs5F5BNDPGSPD1nftJ/OZji7h0t0AQ/fCBVJGIs
	 AOlBFQ3HiFGYrB6g/TXIE36SmkTYbWgDQ2xpY3ncy3er76eZ2dZyyO3SpvX2XK1Fpp
	 jX37IZXzv1FA/fGCT5alMnkMEOQEQFPhkzuGxeGDYN/ir8YhKcb/Y6aR4j3ziTJBtO
	 oYGbLxzAr/FVhfISIhcrRxcPbKB/ovD4h7C4zV0DTcfpSIIAk3K3/C3yPrR18YLw34
	 ijY0LQjNLYrsg==
Message-ID: <sashiko-outbox-251933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: marvell: comphy: use PHY_MODE_USB_HOST/DEVICE
 instead of _SS variants
To: "Krishna Kurapati" <krishna.kurapati@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
References: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 22:01:42 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogbWFydmVsbDog
c3B1cmlvdXMgZGV2X2VycigpIGluCiAgbXZlYnVfYTM3MDBfY29tcGh5X3NldF9tb2RlKCkKLSBb
TG93XSBwaHk6IG1hcnZlbGw6IGNvbW1pdCBtZXNzYWdlIG1pc3N0YXRlcyBfU1MgcmVwbGFjZW1l
bnQgYW5kIFhIQ0kKICBjb21wYXRpYmxlCi0tCgpjb21taXQgOTIyNzMxNjMwYmE1NDAwNTczZmZm
MjUxZTA0OWVmY2FjNGQwMTJlMwpBdXRob3I6IEtyaXNobmEgS3VyYXBhdGkgPGtyaXNobmEua3Vy
YXBhdGlAb3NzLnF1YWxjb21tLmNvbT4KCnBoeTogbWFydmVsbDogY29tcGh5OiB1c2UgUEhZX01P
REVfVVNCX0hPU1QvREVWSUNFIGluc3RlYWQgb2YgX1NTIHZhcmlhbnRzCgpUaGlzIGNvbW1pdCBy
ZXBsYWNlcyBQSFlfTU9ERV9VU0JfSE9TVF9TUyBhbmQgUEhZX01PREVfVVNCX0RFVklDRV9TUyB3
aXRoClBIWV9NT0RFX1VTQl9IT1NUIGFuZCBQSFlfTU9ERV9VU0JfREVWSUNFIGluIHRoZSBBcm1h
ZGEgMzcwMCBhbmQgQ1AxMTAKY29tcGh5IGxhbmUgdGFibGVzIGFuZCBtb2RlIHN3aXRjaGVzLgoK
PiBUaGUgVVNCIGNvbnRyb2xsZXJzIG9uIHRoZXNlIHBsYXRmb3JtcyBhcmUgWEhDSS1iYXNlZCAo
bWFydmVsbCxhcm1hZGEtCj4gMzcwMC14aGNpIC8gbWFydmVsbCxhcm1hZGEtOGsteGhjaSAvIGdl
bmVyaWMteGhjaSkuCgpbIC4uLiBdCgo+IEFzIGEgcHJlcmVxdWlzaXRlIHRvIHJlbW92aW5nIHRo
ZSBlaWdodCBzcGVlZC1zdWZmaXhlZCBlbnVtIHBoeSBtb2RlczoKPiBQSFlfTU9ERV9VU0Jfe0hP
U1QsREVWSUNFfV97TFMsRlMsSFMsU1N9IGluIGZhdm91ciBvZiBjb21tdW5pY2F0aW5nIGxpbmsK
PiBzcGVlZCB0aHJvdWdoIHBoeV9jb25maWd1cmUoKSwgcmVtb3ZlIHRoZSBkZWFkIF9TUyBhcm1z
IGhlcmUuCgpbU2V2ZXJpdHk6IExvd10KVGhlIGNvbW1pdCBtZXNzYWdlIHNheXMgInJlbW92ZSB0
aGUgZGVhZCBfU1MgYXJtcyBoZXJlIiwgd2hlcmVhcyB0aGUgcGF0Y2gKY29udmVydHMgdGhvc2Ug
dGFibGUgZW50cmllcyBhbmQgc3dpdGNoIGNhc2VzIHRvIFBIWV9NT0RFX1VTQl9IT1NUIGFuZApQ
SFlfTU9ERV9VU0JfREVWSUNFLCBhbmQgdXNiX2FkZF9oY2QoKSBzdGlsbCBjYWxscyBQSFlfTU9E
RV9VU0JfSE9TVF9TUwpmaXJzdCBhdCBydW50aW1lLgoKQWxzbywgdGhlIEFybWFkYSAzNzAwIHhI
Q0kgY29tcGF0aWJsZSBzdHJpbmcgaXMgbWFydmVsbCxhcm1hZGEzNzAwLXhoY2kKd2l0aG91dCBh
IGh5cGhlbiBiZXR3ZWVuIGFybWFkYSBhbmQgMzcwMC4KClsgLi4uIF0KCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvcGh5L21hcnZlbGwvcGh5LW12ZWJ1LWEzNzAwLWNvbXBoeS5jIGIvZHJpdmVycy9w
aHkvbWFydmVsbC9waHktbXZlYnUtYTM3MDAtY29tcGh5LmMKPiBpbmRleCBkMTlmMGZhOWJhN2M3
Li45NmJiZTZhY2Y4NTRkIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L21hcnZlbGwvcGh5LW12
ZWJ1LWEzNzAwLWNvbXBoeS5jCj4gKysrIGIvZHJpdmVycy9waHkvbWFydmVsbC9waHktbXZlYnUt
YTM3MDAtY29tcGh5LmMKPiBAQCAtMjQ0LDcgKzI0NCw3IEBAIHN0cnVjdCBtdmVidV9hMzcwMF9j
b21waHlfY29uZiB7Cj4gIAo+ICBzdGF0aWMgY29uc3Qgc3RydWN0IG12ZWJ1X2EzNzAwX2NvbXBo
eV9jb25mIG12ZWJ1X2EzNzAwX2NvbXBoeV9tb2Rlc1tdID0gewo+ICAJLyogbGFuZSAwICovCj4g
LQlNVkVCVV9BMzcwMF9DT01QSFlfQ09ORl9HRU4oMCwgUEhZX01PREVfVVNCX0hPU1RfU1MpLAo+
ICsJTVZFQlVfQTM3MDBfQ09NUEhZX0NPTkZfR0VOKDAsIFBIWV9NT0RFX1VTQl9IT1NUKSwKPiAg
CU1WRUJVX0EzNzAwX0NPTVBIWV9DT05GX0VUSCgwLCBQSFlfSU5URVJGQUNFX01PREVfU0dNSUkp
LAo+ICAJTVZFQlVfQTM3MDBfQ09NUEhZX0NPTkZfRVRIKDAsIFBIWV9JTlRFUkZBQ0VfTU9ERV8x
MDAwQkFTRVgpLAo+ICAJTVZFQlVfQTM3MDBfQ09NUEhZX0NPTkZfRVRIKDAsIFBIWV9JTlRFUkZB
Q0VfTU9ERV8yNTAwQkFTRVgpLAo+IEBAIC0yNTUsNyArMjU1LDcgQEAgc3RhdGljIGNvbnN0IHN0
cnVjdCBtdmVidV9hMzcwMF9jb21waHlfY29uZiBtdmVidV9hMzcwMF9jb21waHlfbW9kZXNbXSA9
IHsKPiAgCU1WRUJVX0EzNzAwX0NPTVBIWV9DT05GX0VUSCgxLCBQSFlfSU5URVJGQUNFX01PREVf
MjUwMEJBU0VYKSwKPiAgCS8qIGxhbmUgMiAqLwo+ICAJTVZFQlVfQTM3MDBfQ09NUEhZX0NPTkZf
R0VOKDIsIFBIWV9NT0RFX1NBVEEpLAo+IC0JTVZFQlVfQTM3MDBfQ09NUEhZX0NPTkZfR0VOKDIs
IFBIWV9NT0RFX1VTQl9IT1NUX1NTKSwKPiArCU1WRUJVX0EzNzAwX0NPTVBIWV9DT05GX0dFTigy
LCBQSFlfTU9ERV9VU0JfSE9TVCksCj4gIH07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KV2lsbCB0aGlz
IGNhdXNlIG12ZWJ1X2EzNzAwX2NvbXBoeV9zZXRfbW9kZSgpIHRvIGxvZyBhIHNwdXJpb3VzIGVy
cm9yIG9uCmV2ZXJ5IEFybWFkYSAzNzAwIFVTQjMgcHJvYmU/CgpCZWNhdXNlIHVzYl9hZGRfaGNk
KCkgdHJpZXMgUEhZX01PREVfVVNCX0hPU1RfU1MgYmVmb3JlIGZhbGxpbmcgYmFjayB0bwpQSFlf
TU9ERV9VU0JfSE9TVCwgbXZlYnVfYTM3MDBfY29tcGh5X2NoZWNrX21vZGUoKSB3aWxsIG5vdyBy
ZWplY3QgdGhlCmZpcnN0IGNhbGwgYW5kIGhpdCBkZXZfZXJyKCkgb24gZXZlcnkgYm9vdDoKCmRy
aXZlcnMvcGh5L21hcnZlbGwvcGh5LW12ZWJ1LWEzNzAwLWNvbXBoeS5jOm12ZWJ1X2EzNzAwX2Nv
bXBoeV9zZXRfbW9kZSgpIHsKCWlmICghbXZlYnVfYTM3MDBfY29tcGh5X2NoZWNrX21vZGUobGFu
ZS0+aWQsIG1vZGUsIHN1Ym1vZGUpKSB7CgkJZGV2X2VycihsYW5lLT5kZXYsICJpbnZhbGlkIENP
TVBIWSBtb2RlXG4iKTsKCQlyZXR1cm4gLUVJTlZBTDsKCX0KfQoKVW5saWtlIG12ZWJ1X2NvbXBo
eV9zZXRfbW9kZSgpIGluIHBoeS1tdmVidS1jcDExMC1jb21waHkuYywgd2hpY2ggcmV0dXJucwot
RUlOVkFMIHNpbGVudGx5LCB0aGlzIGFkZHMgYm9vdC10aW1lIGVycm9yIGxvZyBub2lzZSBldmVu
IHRob3VnaCB0aGUKZmFsbGJhY2sgc3VjY2VlZHMuICBEb3duZ3JhZGluZyB0aGF0IGxvZyB0byBk
ZXZfZGJnKCkgKG9yIHJlbW92aW5nIGl0IHRvCm1hdGNoIENQMTEwKSB3b3VsZCBhdm9pZCB0aGUg
cmVncmVzc2lvbi4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2
LyMvcGF0Y2hzZXQvMjAyNjEyMDYtbWFydmVsbC1jb21waHktcGh5LW1vZGlmeS12MS0xLWI5Mzkw
ZmJiZTgzOEBvc3MucXVhbGNvbW0uY29tP3BhcnQ9MQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxp
c3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
