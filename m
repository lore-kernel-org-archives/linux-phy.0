Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955D4606A33F
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 05:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nIGbF+8v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2mHVjmT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xT6TyL8yLpsXExqu9gES2jvpfzoYA53y1GKvFA0ZB1w=; b=nIGbF+8vSiyd78phdrEybuu9QV
	whCIau+5qZD6XrtbNH3Tt9za9Zhxbjocc0z2UzJKa3evMX+AaJmP1EH+wjickNEuJGOOuztpA9lki
	ooaMQoE7V+UPWmz5xU3i2OIJDvDaQJfzwvJRZCnJPFdQ9JyZC9wHd8Bhp96eDdTW7bQ97hwfqG20V
	UgIcdfSc2vgiyf6soxIGwfgxj2ynDofxiuwQ8P6Z7hS2sP1RBFaCy9pzDupyWSZ+oY2MXr16cLqUd
	VXFyEHQixcLyNRbZ5H9nwHlv4XksDKfIbkuQOcK3QUY91q+jQwxCcYsoqqoYKAPyszg37PRfTYpMa
	Qr/+ND8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanSW-00000008DFj-1UPy;
	Tue, 08 Dec 2026 05:09:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanSV-00000008DFc-2w9F
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 05:09:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C2A84234F;
	Tue,  8 Dec 2026 05:09:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A1E1F0092B;
	Tue,  8 Dec 2026 05:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706587;
	bh=W7lyKcZoaVTIvYVXRDtcltql6pRRysQlrYxIo43xeBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E2mHVjmTRBVCzmqSa/HM7uOpnz5VSPgvZ/avgbMbMahW6yPmfz+4Tt06QIxa/RnTy
	 2PzJHvfVfL+xHUfHwzYqpF+KMUYwBrxq1G/8HQnQvxVpTZTHUbx6ZMn58Exz5BtYhg
	 D20UtS+yjE2pLYyXwB00Kg7ilWzPVyCBvpuzTL+m1dHeUeB+5HIs43JaXg3SzX7oGJ
	 kxkri9wvoxaS/jIA5zUMB64eHaC94d8y89hhnD1d3dXZSEzDJMQ0eWgcHTXFqU7ihb
	 7kLYFeQI67S7sfeo2iR/45ijk1mHelqiVikdwtvC/Z3gEsMTbYVTrOjvmtkova8QuI
	 qZ02u4HijZigw==
Message-ID: <sashiko-outbox-255778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:09:46 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBxY29tOiBnY2Mt
cWNzNjE1OiBnZHNjIGh3X3N0YXlfb24gbm90IHJlc2V0IG9uIGRldGFjaCBvcgogIHJlaW5pdAot
LQoKY29tbWl0IGViMjE2ZTM1OGRhMWQ3ZjU4NDlhZTA0MTRlMDQyZWY3ZDdjY2IzZWMKQXV0aG9y
OiBKYWdhZGVlc2ggS29uYSA8amFnYWRlZXNoLmtvbmFAb3NzLnF1YWxjb21tLmNvbT4KCmNsazog
cWNvbTogZ2NjLXFjczYxNTogUmVnaXN0ZXIgc2V0X2h3bW9kZV9kZXYgY2FsbGJhY2sgZm9yIFVT
QiwgUENJZSBHRFNDcwoKVGhpcyBjb21taXQgcmVnaXN0ZXJzIGdkc2Nfc2V0X2h3X3N0YXlfb24g
YXMgdGhlIHNldF9od21vZGVfZGV2IGNhbGxiYWNrCmZvciB0aGUgcGNpZV8wX2dkc2MsIHVzYjIw
X3NlY19nZHNjLCBhbmQgdXNiMzBfcHJpbV9nZHNjIHBvd2VyIGRvbWFpbnMgaW4KdGhlIFFDUzYx
NSBHQ0MgZHJpdmVyLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9jbGsvcWNvbS9nY2MtcWNzNjE1
LmMgYi9kcml2ZXJzL2Nsay9xY29tL2djYy1xY3M2MTUuYwo+IGluZGV4IDRjN2Q0NDE4N2RhZTQu
LmRiMGQ4ZmEyNTU1ZTIgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvcWNvbS9nY2MtcWNzNjE1
LmMKPiArKysgYi9kcml2ZXJzL2Nsay9xY29tL2djYy1xY3M2MTUuYwo+IEBAIC0yNjU0LDYgKzI2
NTQsNyBAQCBzdGF0aWMgc3RydWN0IGdkc2MgcGNpZV8wX2dkc2MgPSB7Cj4gIAkuY2xrX2Rpc193
YWl0X3ZhbCA9IDB4MiwKPiAgCS5wZCA9IHsKPiAgCQkubmFtZSA9ICJwY2llXzBfZ2RzYyIsCj4g
KwkJLnNldF9od21vZGVfZGV2ID0gZ2RzY19zZXRfaHdfc3RheV9vbiwKPiAgCX0sCj4gIAkucHdy
c3RzID0gUFdSU1RTX09GRl9PTiwKPiAgfTsKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gcGNpZV8w
X2dkc2MuaHdfc3RheV9vbiAoYW5kIHRoZSBzYW1lIGZpZWxkIG9uIHVzYjIwX3NlY19nZHNjIGFu
ZAp1c2IzMF9wcmltX2dkc2MpIGdldCBzdHVjayBzZXQgdG8gdHJ1ZSBhY3Jvc3MgdW5iaW5kL3Jl
YmluZCBvciBkZXRhY2g/CgpEdXJpbmcgYSBub24tRDNjb2xkIHN1c3BlbmQsIHFjb21fcGNpZV9z
dXNwZW5kX25vaXJxKCkgY2FsbHMKZGV2X3BtX2dlbnBkX3NldF9od21vZGUoZGV2LCB0cnVlKSwg
c2V0dGluZyBwY2llXzBfZ2RzYy5od19zdGF5X29uLCBhbmQKcWNvbV9wY2llX3Jlc3VtZV9ub2ly
cSgpIG5ldmVyIGNsZWFycyBpdC4gIElmIGdjYy1xY3M2MTUgaXMgdW5ib3VuZCwKZGV0YWNoX2Rl
diBpcyBOVUxMIGFuZCBnZHNjX3VucmVnaXN0ZXIoKS9nZHNjX2luaXQoKSBkbyBub3QgcmVzZXQg
aXQuCgpPbiByZWF0dGFjaCwgZ2VucGRfYWRkX2RldmljZSgpIGluaXRpYWxpemVzIGdwZF9kYXRh
LT5od19tb2RlIHRvIGZhbHNlCmJlY2F1c2UgZ2V0X2h3bW9kZV9kZXYgaXMgTlVMTCwgb3V0IG9m
IHN5bmMgd2l0aCBod19zdGF5X29uLiAgQSBsYXRlcgpkZXZfcG1fZ2VucGRfc2V0X2h3bW9kZShk
ZXYsIGZhbHNlKSBzaG9ydC1jaXJjdWl0cyBvbiB0aGF0IGNhY2hlZCBzdGF0ZSwKc28gZ2RzY19k
aXNhYmxlKCkgcmV0dXJucyBlYXJseSBhbmQgdGhlIEdEU0MgY2FuIG5vIGxvbmdlciBjb2xsYXBz
ZS4KClByb3ZpZGluZyBhIGdldF9od21vZGVfZGV2IGNhbGxiYWNrIHJldHVybmluZyBzYy0+aHdf
c3RheV9vbiwgY2xlYXJpbmcKc2MtPmh3X3N0YXlfb24gaW4gZGV0YWNoX2RldiwgYW5kIHJlc2V0
dGluZyBpdCBpbiBnZHNjX2luaXQoKSBhbmQKZ2RzY191bnJlZ2lzdGVyKCkgd291bGQgYXZvaWQg
Ym90aCB0aGUgc3RhbGUgc3RhdGUgYW5kIGNhY2hlIG1pc21hdGNoLgoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwOC11c2ItcGNp
ZS1nZHNjLXN1c3BlbmQtdjItMC05ZDllZjJlNDg0MzRAb3NzLnF1YWxjb21tLmNvbT9wYXJ0PTMK
Ci0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
