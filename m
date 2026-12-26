Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E89606A31A
	for <linux-phy@archiver.kernel.org>; Sat, 26 Dec 2026 12:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wcemAkuY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdWzHAcM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8uFsC+0ll5TSuOoZ2Bn4+HwJDCuj6PMciY7FmiswnJg=; b=wcemAkuY+T8/t3B01G+Y21xmln
	gaZPl85mhsi8D2/ndiqoVoAtoHJXLoVdXPbD6Fks6K65WWddhAXeCkI7ULlwyI60rjxFeth6thrTc
	Sm659CCQTRe7Sto9qKZ2vTldLzrJK8xZHoLCMJIW8o5xJ2PdHN42BmsBqu+NB4UCTQtNzaWrJVhwv
	R6GSLc4TF979FZ2ED7TzfYHr4eGhK15WHwFbbqK7w12Yx8rzjEURtNCUzzsRurlgH2cmaDmmzCanJ
	B/LDJukykWevR/4HQz7ojGn+2J2RZxl5nOvRtMvLH8thNhOqUZ6hFE+ouA7Yas4CxTi927gjxXy51
	Bm1qOSQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQRv-0000000HQDl-4BTF;
	Sat, 26 Dec 2026 12:00:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQRs-0000000HQDf-3Wvs
	for linux-phy@lists.infradead.org;
	Sat, 26 Dec 2026 12:00:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA5C660605;
	Sat, 26 Dec 2026 12:00:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E38E1F000DB;
	Sat, 26 Dec 2026 12:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286431;
	bh=aKE8Od/6WSbxEhI9wHm81qulnvk7ilBHIerRcr6Q324=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JdWzHAcMouFsZe/hbFZvTVJkcRk3+N6kRUQsQJLTjIJ4q4esgMdvisLcYSmZoJccp
	 d1SbbXYYhZhiVtcN0D7j5+F1OL9BL1e1kE/8ylnJ33Gsf0/0C2Bw/0xa04UoPyB4So
	 pOuLdmxbim0xPqJIqgn8QelkTE50yzY+MUZ/g3QeGIfk+v+8j1JBqva3nX3/cTaSxx
	 1uLDyow+zm1L0yFb2EmfBNrtvx4TkwKHI9r9TdzwMSjVCw57aJaSL9LSvMyI8QjLT0
	 sYYWQgfQzgtqAU/0M8joajGNE/q7gRa+VqZsNBkGA9WUZDvX+u3fhAkSQOFuDGKauH
	 65GBmpI++TPMw==
Message-ID: <sashiko-outbox-288891@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-1-e116e4d745e1@gmail.com>
References: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
 <20261226-phy-samsung-usb2-exynos7420-hsic-v5-1-e116e4d745e1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 12:00:30 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogcHJvdmlzaW9uYWwgaG9zdCBhbmQgYnJpZGdlIGNsb2NrcyBsb2NrZWQKICBpbiBFeHlub3M3
NDIwIEFCSQotLQoKY29tbWl0IDM0ZTRjZDNlZWFkMGRjODBlOGFhYTQ3NDI3OGZlZDViNjQ2YTdk
NmEKQXV0aG9yOiBKaWFuZyBUaWFueW91IDxqaWFuZ3RpYW55b3UxODlAZ21haWwuY29tPgoKZHQt
YmluZGluZ3M6IHBoeTogc2Ftc3VuZyx1c2IyLXBoeTogRGVzY3JpYmUgRXh5bm9zNzQyMCBIU0lD
CgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBzYW1zdW5nLGV4eW5vczc0MjAtdXNiMi1waHkgY29tcGF0
aWJsZSB0byB0aGUgU2Ftc3VuZwpVU0IgMi4wIFBIWSBiaW5kaW5nIHdpdGggbmluZSByZXF1aXJl
ZCBjbG9ja3MsIGFuIGFsbE9mIHJ1bGUgZGlzYWxsb3dpbmcKc2Ftc3VuZyxzeXNyZWctcGhhbmRs
ZSBhbmQgdmJ1cy1zdXBwbHkgb24gRXh5bm9zNzQyMCwgYW5kIGFuIGV4YW1wbGUgbm9kZS4KCj4g
ZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvc2Ftc3Vu
Zyx1c2IyLXBoeS55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9z
YW1zdW5nLHVzYjItcGh5LnlhbWwKPiBpbmRleCA3ZGI3NjA1YTgyZTIxLi41MmFjYjllNDYyMjA4
IDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvc2Ft
c3VuZyx1c2IyLXBoeS55YW1sCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRp
bmdzL3BoeS9zYW1zdW5nLHVzYjItcGh5LnlhbWwKWyAuLi4gXQo+IEBAIC0zMiwxNyArMzMsMzQg
QEAgcHJvcGVydGllczoKPiAgICAgICAgLSBzYW1zdW5nLGV4eW5vczR4MTItdXNiMi1waHkKPiAg
ICAgICAgLSBzYW1zdW5nLGV4eW5vczUyNTAtdXNiMi1waHkKPiAgICAgICAgLSBzYW1zdW5nLGV4
eW5vczU0MjAtdXNiMi1waHkKPiArICAgICAgLSBzYW1zdW5nLGV4eW5vczc0MjAtdXNiMi1waHkK
PiAgICAgICAgLSBzYW1zdW5nLHM1cHYyMTAtdXNiMi1waHkKPiAgCj4gICAgY2xvY2tzOgo+ICsg
ICAgbWluSXRlbXM6IDIKPiAgICAgIGl0ZW1zOgo+IC0gICAgICAtIGRlc2NyaXB0aW9uOiBQSFkg
bW9kdWxlIGdhdGUgY2xvY2suCj4gLSAgICAgIC0gZGVzY3JpcHRpb246IFJlZmVyZW5jZSByYXRl
IGNsb2NrIG9mIFBIWSBtb2R1bGUuCj4gKyAgICAgIC0gZGVzY3JpcHRpb246IFBIWSBtb2R1bGUg
Z2F0ZSBjbG9jawo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBQSFkgcmVmZXJlbmNlIGNsb2NrCj4g
KyAgICAgIC0gZGVzY3JpcHRpb246IFVTQiBoaWdoIHNwZWVkIEFIQiBidXMgY2xvY2sKPiArICAg
ICAgLSBkZXNjcmlwdGlvbjogVVNCIGhpZ2ggc3BlZWQgQUhCIHRvIEFYSSBicmlkZ2UgY2xvY2sK
PiArICAgICAgLSBkZXNjcmlwdGlvbjogVVNCIGhpZ2ggc3BlZWQgQVhJIHVwc2l6ZXIgY2xvY2sK
PiArICAgICAgLSBkZXNjcmlwdGlvbjogSFNJQyBQTEwgb3V0cHV0IGdhdGUgYXQgNDgwIE1Iego+
ICsgICAgICAtIGRlc2NyaXB0aW9uOiBVU0IgaG9zdCBjbG9jayBhdCA0OCBNSHoKPiArICAgICAg
LSBkZXNjcmlwdGlvbjogSFNJQyBmcmVlLXJ1bm5pbmcgY2xvY2sgYXQgNjAgTUh6Cj4gKyAgICAg
IC0gZGVzY3JpcHRpb246IEhTSUMgUEhZIGNsb2NrIGF0IDYwIE1Iego+ICAKPiAgICBjbG9jay1u
YW1lczoKPiArICAgIG1pbkl0ZW1zOiAyCj4gICAgICBpdGVtczoKPiAgICAgICAgLSBjb25zdDog
cGh5Cj4gICAgICAgIC0gY29uc3Q6IHJlZgo+ICsgICAgICAtIGNvbnN0OiBhaGIKPiArICAgICAg
LSBjb25zdDogYWhiMmF4aQo+ICsgICAgICAtIGNvbnN0OiBheGl1cwo+ICsgICAgICAtIGNvbnN0
OiBoc2ljCj4gKyAgICAgIC0gY29uc3Q6IHVzYmhvc3QKPiArICAgICAgLSBjb25zdDogZnJlZQo+
ICsgICAgICAtIGNvbnN0OiBoc2ljX3BoeQpbIC4uLiBdCj4gQEAgLTczLDYgKzkxLDI1IEBAIHJl
cXVpcmVkOgo+ICAgIC0gc2Ftc3VuZyxwbXVyZWctcGhhbmRsZQo+ICAKPiAgYWxsT2Y6Cj4gKyAg
LSBpZjoKPiArICAgICAgcHJvcGVydGllczoKPiArICAgICAgICBjb21wYXRpYmxlOgo+ICsgICAg
ICAgICAgY29uc3Q6IHNhbXN1bmcsZXh5bm9zNzQyMC11c2IyLXBoeQo+ICsgICAgdGhlbjoKPiAr
ICAgICAgcHJvcGVydGllczoKPiArICAgICAgICBjbG9ja3M6Cj4gKyAgICAgICAgICBtaW5JdGVt
czogOQo+ICsgICAgICAgIGNsb2NrLW5hbWVzOgo+ICsgICAgICAgICAgbWluSXRlbXM6IDkKPiAr
ICAgICAgICBzYW1zdW5nLHN5c3JlZy1waGFuZGxlOiBmYWxzZQo+ICsgICAgICAgIHZidXMtc3Vw
cGx5OiBmYWxzZQo+ICsgICAgZWxzZToKPiArICAgICAgcHJvcGVydGllczoKPiArICAgICAgICBj
bG9ja3M6Cj4gKyAgICAgICAgICBtYXhJdGVtczogMgo+ICsgICAgICAgIGNsb2NrLW5hbWVzOgo+
ICsgICAgICAgICAgbWF4SXRlbXM6IDIKCltTZXZlcml0eTogTWVkaXVtXQpBcyByZXBvcnRlZCBi
eSBLcnp5c3p0b2YgS296bG93c2tpIG9uIHYzIFsxXSwgc2hvdWxkIHRoZSBidXMgYnJpZGdlIGNs
b2NrcwooYWhiLCBhaGIyYXhpLCBheGl1cykgYW5kIHRoZSA0OCBNSHogaG9zdCBjbG9jayAodXNi
aG9zdCkgcmVhbGx5IGJlCm1hbmRhdG9yeSBpbnB1dHMgb24gc2Ftc3VuZyxleHlub3M3NDIwLXVz
YjItcGh5PwoKVGhlIGNvbW1pdCBtZXNzYWdlIG5vdGVzIHRoYXQgYWxsIG5pbmUgZ2F0ZXMgY29t
ZSBmcm9tIGRvd25zdHJlYW0KZHVwbGljYXRpb24gYWNyb3NzIHRoZSBFSENJLCBPSENJLCBhbmQg
UEhZIG5vZGVzIHdoaWxlIGNsb2NrIG93bmVyc2hpcCBpcwpzdGlsbCB1bmRlciByZXZpZXcuICBF
bmZvcmNpbmcgbWluSXRlbXM6IDkgbG9ja3MgdGhhdCBwcm92aXNpb25hbCBsaXN0CmludG8gYSBz
dGFibGUgRFQgQUJJLCBicmVha2luZyBEVEIgY29tcGF0aWJpbGl0eSBpZiBjbG9ja3MgbW92ZSBs
YXRlci4KCk9uIEV4eW5vczcgRlNZUzAsIGFyY2gvYXJtNjQvYm9vdC9kdHMvZXh5bm9zL2V4eW5v
czcuZHRzaSBwbGFjZXMgdGhlIEFYSQp1cHNpemVyIGNsb2NrIG9uIHRoZSB1c2JkcmQgY29udHJv
bGxlciByYXRoZXIgdGhhbiB1c2JkcmRfcGh5LCBhbmQKRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3VzYi9zYW1zdW5nLGV4eW5vcy11c2IyLnlhbWwgYXNzaWducwp1c2Job3N0IHRv
IHRoZSBFSENJL09IQ0kgY29udHJvbGxlcnMuCgpDb3VsZCBjbG9jayBvd25lcnNoaXAgYmUgc2V0
dGxlZCBmaXJzdCBzbyB0aGUgUEhZIGJpbmRpbmcgb25seSBsaXN0cwpjbG9ja3MgdGhhdCBhY3R1
YWxseSBmZWVkIHRoZSBQSFkgYmxvY2s/CgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8y
MDI2MTIyMS1lZHVjYXRpb25hbC1zdGlycmluZy1tZWVya2F0LWEwNmFlYUBxdW9sbAoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIy
Ni1waHktc2Ftc3VuZy11c2IyLWV4eW5vczc0MjAtaHNpYy12NS0wLWUxMTZlNGQ3NDVlMUBnbWFp
bC5jb20/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1waHkK
