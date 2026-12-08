Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41420606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 05:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=znWJjwkc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhFoUOCA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1khct4qrpbQZEcl0r/Dsk+QEgs9fzADgwWEFtIy7yCY=; b=znWJjwkctsV9nDTELqqJY3YpmR
	9Wi67om0hAtJRAQ9iEABEi4xffCVCm142NWaeuGpJu9M//RWqK5TmZ1ThaPQnZ4aUSbmUDRnN32Ft
	wz2a+6yTQG/kC6it9m1m3UJ6Dv7QQ7G5xClZuqXlHTS08pcz7KaI+kfaQwKm+lHs3ldxdaNDky8y4
	t4GrwQSCv7iypwNk2+b95L8aq2zlewamG02ru1W4vfeZgohiXyBlKsFi5OM5QZkRqoZ7mbnrI2eZ8
	i4481mIeiJT8hCimB5BWfe3oBTb4abdNUa4EvrahEdCIx2fOJvDix+Y+c9eN4e27jgoYtIE+nIxUk
	4EanBBqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanRR-00000008DCe-48wS;
	Tue, 08 Dec 2026 05:08:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanRQ-00000008DCO-41Mg
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 05:08:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0FCC6611A2;
	Tue,  8 Dec 2026 05:08:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6871F0092B;
	Tue,  8 Dec 2026 05:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706519;
	bh=ml7o0Wxt5fDG5qgHpEEpwouHI20d3iR8+4PnVLGO42c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QhFoUOCABbBmkLegk3CNd7DWReqnLly68ECUW+Ozm3A45EE5wRCm4RSn7cHxnERSI
	 YfYlltYwhofMV0X934s6eA+Z3oCRBTSeSEF4kevVKRyjGtzlQ8qHOpBditJCu9iBv0
	 01VWNEv6WycQOIeWhvVyV6KLF/0BdpnXkQpNQrcdbixDe//7XdDly51Jqy6FvWjDJP
	 QybYIsRqZ3AeRQrhig+OYumGHOeCUSLeXtcYg2OoAexYKrieh2Nl+X8QFXZu8zLJdN
	 XLFJ2VcKRQawmr6Tyo1zcT0gH+CDvVuOfrKgvVzVArnwg1y5vumx+keksPta0dsrLg
	 V7VRpTjxI28fw==
Message-ID: <sashiko-outbox-255777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] PCI: qcom: Keep GDSC enabled during non-D3cold
 suspend
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-9-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-9-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:08:39 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIFBDSTogcWNvbTogaHdt
b2RlIG5vdCBjbGVhcmVkIGluIHFjb21fcGNpZV9yZXN1bWVfbm9pcnEoKSBvcgogIHNodXRkb3du
Ci0gW01lZGl1bV0gUENJOiBxY29tOiBtaXNzaW5nIGh3bW9kZSByb2xsYmFjayBvbiBlcnJvciBp
bgogIHFjb21fcGNpZV9zdXNwZW5kX25vaXJxKCkKLS0KCmNvbW1pdCBhODkyNTFmZDYxYWFmMjJm
YzU2M2YwZGRmOWVkNTM5Mjc0OGZiZjllCkF1dGhvcjogS3Jpc2huYSBDaGFpdGFueWEgQ2h1bmRy
dSA8a3Jpc2huYS5jaHVuZHJ1QG9zcy5xdWFsY29tbS5jb20+CgpQQ0k6IHFjb206IEtlZXAgR0RT
QyBlbmFibGVkIGR1cmluZyBub24tRDNjb2xkIHN1c3BlbmQKClRoaXMgY29tbWl0IHRvZ2dsZXMg
R2VuUEQgaHdtb2RlIGluIHFjb21fcGNpZV9zdXNwZW5kX25vaXJxKCksIGRpc2FibGluZyBpdApv
biB0aGUgRDNjb2xkIHBhdGggYW5kIGVuYWJsaW5nIGl0IG9uIHRoZSBub24tRDNjb2xkIHBhdGgg
dG8ga2VlcCB0aGUgUENJZQpHRFNDIHBvd2VyZWQgb24gZHVyaW5nIHN1c3BlbmQuCgo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLXFjb20uYyBiL2RyaXZlcnMv
cGNpL2NvbnRyb2xsZXIvZHdjL3BjaWUtcWNvbS5jCj4gaW5kZXggYTg5MGFjZDNkZGIxOS4uOGZi
YTkzYzkxYmE2NSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2ll
LXFjb20uYwo+ICsrKyBiL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaWUtcWNvbS5jCgpb
IC4uLiBdCgo+IEBAIC0yNTI3LDcgKzI1MjgsMTIgQEAgc3RhdGljIGludCBxY29tX3BjaWVfc3Vz
cGVuZF9ub2lycShzdHJ1Y3QgZGV2aWNlICpkZXYpCj4gIAo+ICAJCWlmIChwY2llLT51c2VfcG1f
b3BwKQo+ICAJCQlkZXZfcG1fb3BwX3NldF9vcHAocGNpZS0+cGNpLT5kZXYsIE5VTEwpOwo+ICsK
PiArCQlkZXZfcG1fZ2VucGRfc2V0X2h3bW9kZShkZXYsIGZhbHNlKTsKPiAgCX0gZWxzZSB7Cj4g
KwkJLyogS2VlcCB0aGUgR0RTQyBPTiBpbiBub24tRDMgY29sZCB1c2VjYXNlLiAqLwo+ICsJCWRl
dl9wbV9nZW5wZF9zZXRfaHdtb2RlKGRldiwgdHJ1ZSk7Cj4gKwo+ICAJCS8qCj4gIAkJICogU2V0
IG1pbmltdW0gYmFuZHdpZHRoIHJlcXVpcmVkIHRvIGtlZXAgZGF0YSBwYXRoCj4gIAkJICogZnVu
Y3Rpb25hbCBkdXJpbmcgc3VzcGVuZC4KCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgcWNvbV9w
Y2llX3Jlc3VtZV9ub2lycSgpIGNsZWFyIGh3bW9kZSB3aXRoCmRldl9wbV9nZW5wZF9zZXRfaHdt
b2RlKGRldiwgZmFsc2UpPwoKQWZ0ZXIgYSBub24tRDNjb2xkIHN1c3BlbmQgYW5kIHJlc3VtZSwg
c2MtPmh3X3N0YXlfb24gcmVtYWlucyBzZXQgZHVyaW5nCnJ1bnRpbWUuICBPbiBhIGxhdGVyIHNo
dXRkb3duIG9yIHJlYm9vdCwgcWNvbV9wY2llX3NodXRkb3duKCkgZHJvcHMgcnVudGltZQpQTSB2
aWEgcG1fcnVudGltZV9wdXRfc3luYygpIHdpdGhvdXQgY2xlYXJpbmcgaHdtb2RlLCBzbyBnZHNj
X2Rpc2FibGUoKQpyZXR1cm5zIGVhcmx5IGFuZCBsZWF2ZXMgdGhlIFBDSWUgR0RTQyBwb3dlcmVk
IG9uLgoKQ2xlYXJpbmcgaHdtb2RlIGluIHFjb21fcGNpZV9yZXN1bWVfbm9pcnEoKSBhbmQgYmVm
b3JlIHBtX3J1bnRpbWVfcHV0X3N5bmMoKQppbiBxY29tX3BjaWVfc2h1dGRvd24oKSBhdm9pZHMg
bGVhdmluZyB0aGUgR0RTQyBvbiBhY3Jvc3Mgc2h1dGRvd24uCgpbU2V2ZXJpdHk6IE1lZGl1bV0K
Q2FuIGFuIGludGVyY29ubmVjdCBlcnJvciBoZXJlIGxlYXZlIGh3bW9kZSBlbmFibGVkIGFmdGVy
IHN1c3BlbmQgYWJvcnRzPwoKSW4gdGhlIG5vbi1EM2NvbGQgYnJhbmNoLCBkZXZfcG1fZ2VucGRf
c2V0X2h3bW9kZShkZXYsIHRydWUpIHJ1bnMgYmVmb3JlCmljY19zZXRfYncoKSBhbmQgaWNjX2Rp
c2FibGUoKS4gIElmIGVpdGhlciBmYWlscywgcWNvbV9wY2llX3N1c3BlbmRfbm9pcnEoKQpyZXR1
cm5zIHdpdGhvdXQgcm9sbGluZyBiYWNrIGh3bW9kZSwgYW5kIGRldmljZV9yZXN1bWVfbm9pcnEo
KSBza2lwcwpxY29tX3BjaWVfcmVzdW1lX25vaXJxKCkgYmVjYXVzZSBpc19ub2lycV9zdXNwZW5k
ZWQgaXMgbm90IHNldC4KClRoYXQgbGVhdmVzIHNjLT5od19zdGF5X29uIGxhdGNoZWQgdG8gdHJ1
ZSBldmVuIGlmIHJlc3VtZSBjbGVhcnMgaHdtb2RlLCBzbwpsYXRlciBnZHNjX2Rpc2FibGUoKSBj
YWxscyBza2lwIHBvd2VyaW5nIG9mZiB0aGUgR0RTQy4gIE1vdmluZwpkZXZfcG1fZ2VucGRfc2V0
X2h3bW9kZShkZXYsIHRydWUpIGFmdGVyIHRoZSBpbnRlcmNvbm5lY3QgY2FsbHMgc3VjY2VlZCwg
YXMKaW4gdGhlIEQzY29sZCBicmFuY2gsIGF2b2lkcyBsZWFraW5nIGh3bW9kZSBvbiBlcnJvci4K
Ci0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjEyMDgtdXNiLXBjaWUtZ2RzYy1zdXNwZW5kLXYyLTAtOWQ5ZWYyZTQ4NDM0QG9zcy5xdWFs
Y29tbS5jb20/cGFydD05CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1waHkK
