Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB67606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 05:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fgh5mNZf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3rTFrPG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZsNsC1auzPyjuMpLepyTOrnRONs8UsRHoPWRQ+bh3e4=; b=Fgh5mNZflow8is8SkOgYzK6ZNc
	fYU19yLWyxKTe68LnHmlVaiZaJPUwdZ9HqqKzMq1Z5zGLk47b0M9a2zULX7Z25EMb1zB3NnVIeh9w
	+uZq5vdVPs7+V4ZjUA2fH/qMTy4BMDvobdYJ4ADGCUZnZ+MXIEwNY6qmtLOWWocAh+eR6xej+did/
	bumClj19kc9z20h/p65P8qJc9lWxhW0pvZEFFdDYvNz0pgn3onYru1qjZrIyUh/cDRU5yplGgonad
	8mKSrht0pN4iQYiq+6y/fypw/ka0FHa4kgp06Jm/mjj3rnYHB2QiXxB5CwhBlzb+MCeloVTOBed8N
	fvUnA+sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanT6-00000008DJe-2CnF;
	Tue, 08 Dec 2026 05:10:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanT5-00000008DJY-2CJY
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 05:10:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F300C61FB6;
	Tue,  8 Dec 2026 05:10:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6126B1F00A11;
	Tue,  8 Dec 2026 05:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706622;
	bh=KohMZ2OPUqfxaYPPvfdLpdu/LAtBohkBUbCpMPi00gw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C3rTFrPGAeTWqfdmQNu4h8CdosEqKKHmrJyRIoeUIdLTnckF6IMCOTxLgE0EQrews
	 9M1c8QtnODm7XLGOtB7mrWfoSgO0qdzxoPM45fcf/LO5VINh57uwtc4IaaD0Syovww
	 fUlia1K13SWkhE5Od0iDzIjatsdoD0rl0/6F4JOue4bIGItkONP2yQgzzzX8CDzotR
	 UZGYvve+JyJlcOQ/B0a8+Yjq+ZecwrCiiJbTnMMFvuRecoPclpdNX8Ifu+RFCOL9sE
	 hrEiUEyZKcgR4zqooxTxXWb44moFaWAC4OtKkTi+CD4TWp10EUuUh1iPkK/am8Utoj
	 QXcpizQiOWjbg==
Message-ID: <sashiko-outbox-255782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:10:22 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBxY29tOiBuZWdj
Yy1ub3JkOiBtaXNzaW5nIGh3bW9kZSBnZXQvZGV0YWNoIGxlYXZlcwogIGh3X3N0YXlfb24gc3Rh
bGUKLS0KCmNvbW1pdCA0ZmMwYzY5ODg4MWU5ZDVmMTc0MGYzYzNhYjRjNTcyNzJhNTUzYmJlCkF1
dGhvcjogS3Jpc2huYSBLdXJhcGF0aSA8a3Jpc2huYS5rdXJhcGF0aUBvc3MucXVhbGNvbW0uY29t
PgoKY2xrOiBxY29tOiBuZWdjYy1ub3JkOiBSZWdpc3RlciBzZXRfaHdtb2RlX2RldiBjYWxsYmFj
ayBmb3IgVVNCIEdEU0NzCgpUaGlzIHBhdGNoIHJlZ2lzdGVycyBnZHNjX3NldF9od19zdGF5X29u
IGFzIHRoZSBzZXRfaHdtb2RlX2RldiBjYWxsYmFjayBmb3IKdGhlIGZpdmUgVVNCIEdEU0NzIGlu
IHRoZSBOb3JkIE5FX0dDQyBkcml2ZXIgc28gVVNCIGNvbnN1bWVycyBjYW4ga2VlcCB0aGVpcgpH
RFNDcyBlbmFibGVkIGluIGhvc3QgbW9kZS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL3Fj
b20vbmVnY2Mtbm9yZC5jIGIvZHJpdmVycy9jbGsvcWNvbS9uZWdjYy1ub3JkLmMKPiBpbmRleCAw
ZTMzNzM3NDc1ZDk4Li43OGI1ZjU1MWQ2MWQ3IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY2xrL3Fj
b20vbmVnY2Mtbm9yZC5jCj4gKysrIGIvZHJpdmVycy9jbGsvcWNvbS9uZWdjYy1ub3JkLmMKPiBA
QCAtMTcxMSw2ICsxNzExLDcgQEAgc3RhdGljIHN0cnVjdCBnZHNjIG5lX2djY191c2IyMF9wcmlt
X2dkc2MgPSB7Cj4gIAkuY2xrX2Rpc193YWl0X3ZhbCA9IDB4ZiwKPiAgCS5wZCA9IHsKPiAgCQku
bmFtZSA9ICJuZV9nY2NfdXNiMjBfcHJpbV9nZHNjIiwKPiArCQkuc2V0X2h3bW9kZV9kZXYgPSBn
ZHNjX3NldF9od19zdGF5X29uLAo+ICAJfSwKPiAgCS5wd3JzdHMgPSBQV1JTVFNfT0ZGX09OLAo+
ICAJLmZsYWdzID0gUE9MTF9DRkdfR0RTQ1IgfCBSRVRBSU5fRkZfRU5BQkxFLAoKW1NldmVyaXR5
OiBNZWRpdW1dCkNhbiByZWdpc3RlcmluZyBzZXRfaHdtb2RlX2RldiB3aXRob3V0IGdldF9od21v
ZGVfZGV2IG9yIGRldGFjaF9kZXYgbGVhdmUKc2MtPmh3X3N0YXlfb24gc3R1Y2sgdHJ1ZSBvbiBu
ZV9nY2NfdXNiMjBfcHJpbV9nZHNjIGFuZCB0aGUgb3RoZXIgZm91ciBVU0IKR0RTQ3M/CgpJZiBh
IGNvbnN1bWVyIGRldGFjaGVzIHdoaWxlIHNjLT5od19zdGF5X29uIGlzIHRydWUgKGZvciBleGFt
cGxlLCB3aGVuCmR3YzNfcWNvbV9yZW1vdmUoKSByZXR1cm5zIGVhcmx5IGFmdGVyIHBtX3J1bnRp
bWVfcmVzdW1lX2FuZF9nZXQoKSBmYWlscyksCmdlbnBkX3JlbW92ZV9kZXZpY2UoKSBmcmVlcyBn
cGRfZGF0YSB3aXRob3V0IGNsZWFyaW5nIGh3X3N0YXlfb24sIHNvCmdkc2NfZGlzYWJsZSgpIGtl
ZXBzIHNraXBwaW5nIHBvd2VyLWRvd24gd2l0aCBubyBjb25zdW1lcnMgYXR0YWNoZWQuCgpXaGVu
IGEgY29uc3VtZXIgbGF0ZXIgcmVhdHRhY2hlcywgZ2VucGRfYWRkX2RldmljZSgpIGluaXRpYWxp
emVzCmdwZF9kYXRhLT5od19tb2RlIHRvIGZhbHNlIGJlY2F1c2UgZ2V0X2h3bW9kZV9kZXYgaXMg
TlVMTC4gIEFueSBsYXRlcgpkZXZfcG1fZ2VucGRfc2V0X2h3bW9kZShkZXYsIGZhbHNlKSB0aGVu
IHJldHVybnMgZWFybHkgd2l0aG91dCBjYWxsaW5nCmdkc2Nfc2V0X2h3X3N0YXlfb24oKSwgbGVh
dmluZyBzYy0+aHdfc3RheV9vbiBzdHVjayB0cnVlLgoKVW5iaW5kaW5nIGFuZCByZWJpbmRpbmcg
bmVfZ2NjX25vcmRfZHJpdmVyIGhhcyB0aGUgc2FtZSBzdGFsZS1zdGF0ZSBwcm9ibGVtCmJlY2F1
c2UgbmVpdGhlciBnZHNjX2luaXQoKSBub3IgZ2RzY191bnJlZ2lzdGVyKCkgcmVzZXRzIHNjLT5o
d19zdGF5X29uLgpSZWdpc3RlcmluZyBtYXRjaGluZyBnZXRfaHdtb2RlX2RldiBhbmQgZGV0YWNo
X2RldiBjYWxsYmFja3MgYW5kIGNsZWFyaW5nCnNjLT5od19zdGF5X29uIGluIGdkc2NfaW5pdCgp
IHdvdWxkIGtlZXAgZ2VucGQgYW5kIGdkc2Mgc3RhdGUgaW4gc3luYy4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDgtdXNiLXBj
aWUtZ2RzYy1zdXNwZW5kLXYyLTAtOWQ5ZWYyZTQ4NDM0QG9zcy5xdWFsY29tbS5jb20/cGFydD01
CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
