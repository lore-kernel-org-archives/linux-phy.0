Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D8F606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 08:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nx1WRTu1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHahof3j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bhZsVMrEbvFe+gzZxe66nCJ3cXNwmzv3mDWAlcYoXCw=; b=nx1WRTu1DU2Q5kHb/nrArCfLWe
	ibVFCjtacmx6dcsQnJZjeQ7KcvbrtkuHJd3X2qMEVXCLaAp6zZV/Xnk0b/qrqrJni9zKjqdaB45yJ
	MqicLgnBXso9FOxz8EQhvnYxOsheNjLow+/vh2U5yzSyeEUkcucuN40+YyFVEMCkuITJifzBfZhB/
	YgKkbSRATKtGiuIlrPykhmAyQYMn5Ybd1wHZOjYcIXrhaV/kgdrDpv96Dz2xpJ4wUHn2/73oncyTS
	HjfJXx4o+js6XzZGp+BA7bBG03UG2osLJbciopULVtOVwSINT7MIS/eu78eMVgNJfJ6hgY9yIqvpb
	1e9HGD4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYP0-00000007Q18-3LLP;
	Mon, 21 Dec 2026 08:05:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYOy-00000007Q10-3seS
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 08:05:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3EAB060DEB;
	Mon, 21 Dec 2026 08:05:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB691F000DA;
	Mon, 21 Dec 2026 08:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840347;
	bh=7WuEDkPPgQy7N82Gdwud1OSt3iAF6arHUVkOA8OZsbA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NHahof3jc2dbgWbXloLfTuvqeb7YCpDneuY+zyXGDFv5f4cZyAicUaVErz4p5kZPc
	 jtN1Y2PhgYnfNWDfXyYMtvHKlsXDpAkksNYu1IKOMBs5oPhoYHupkMqDB+oxCoMETI
	 xULmckxaV23UDHHNh88iECSfPQHgcVgbfhU1/0W1UvJ6Qo/mF/BlbV1Xf5/b1quuCM
	 ejgQw5fC7ScgJqb+qLr2S20dJ2TvkiPi9bSg7Wla8ZpqGnrU7gLmBTiVsqiAK0joax
	 z5mkD4+qh3/k4d0H3AGvleEZmIFT343buAgenPPzbzuL6wfbXWXBLeqeVcvF55oj/+
	 S6N9kKNRa2TVQ==
Message-ID: <sashiko-outbox-281181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
To: "Jichao Zhu" <jichao.zhu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-2-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-2-f018169fd1ae@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:05:47 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tOiBzeW50aGV0
aWMgaW5jb21wbGV0ZSBkZXZfcG1fZG9tYWluX2xpc3QgaW4gcHJvYmUoKQotLQoKY29tbWl0IDIw
MjJjYWQyZDNmN2FmMjc4Yjg5ZTA1OGQ0YzUzNGJkY2UzMWZkZmQKQXV0aG9yOiBKaWNoYW8gWmh1
IDxqaWNoYW8uemh1QG9zcy5xdWFsY29tbS5jb20+CgpwaHk6IHFjb206IHNnbWlpLWV0aC1zY21p
OiBzd2l0Y2ggZnJvbSBPUFAgdG8gcGVyZm9ybWFuY2UgZG9tYWlucwoKVGhpcyBjb21taXQgcmVw
bGFjZXMgdGhlIE9QUCBBUEkgaW4gdGhlIFF1YWxjb21tIFNDTUkgU0dNSUkgUEhZIGRyaXZlcgp3
aXRoIGdlbnBkIHBlcmZvcm1hbmNlIHN0YXRlcyBhbmQgYWRkcyBwb3dlcl9vbi9wb3dlcl9vZmYg
Y2FsbGJhY2tzIHNvCnRoZSBkcml2ZXIgY2FuIHN1cHBvcnQgU29DcyB3aXRoIG11bHRpcGxlIHBl
cmZvcm1hbmNlIGRvbWFpbnMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9w
aHktcWNvbS1zZ21paS1ldGgtc2NtaS5jIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20t
c2dtaWktZXRoLXNjbWkuYwo+IGluZGV4IDgxYmVkNTcwMmJjMTcuLmJkNGVkMGY4OTZjNjEgMTAw
NjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tc2dtaWktZXRoLXNjbWku
Ywo+ICsrKyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXNnbWlpLWV0aC1zY21pLmMK
ClsgLi4uIF0KCj4gKwlpZiAoY2ZnLT5udW1fcGRzID09IDEpIHsKPiArCQkvKgo+ICsJCSAqIFRo
ZSBkZXZpY2UgY29yZSBoYXMgYWxyZWFkeSBhdHRhY2hlZCB0aGUgc2luZ2xlIHBlcmZvcm1hbmNl
Cj4gKwkJICogZG9tYWluIGJlZm9yZSBwcm9iZS4gV3JhcCBpdCBzbyB0aGUgcmVzdCBvZiB0aGUg
ZHJpdmVyIGNhbgo+ICsJCSAqIGFsd2F5cyBhZGRyZXNzIHRoZSBhY3RpdmUgZG9tYWluIHRocm91
Z2ggcGRzLT5wZF9kZXZzW10uCj4gKwkJICovCj4gKwkJaWYgKCFkZXYtPnBtX2RvbWFpbikKPiAr
CQkJcmV0dXJuIGRldl9lcnJfcHJvYmUoZGV2LCAtRU5PREVWLAo+ICsJCQkJCSAgICAgIm5vIHBl
cmZvcm1hbmNlIGRvbWFpbiBhdHRhY2hlZFxuIik7Cj4gKwo+ICsJCXByaXYtPnBkcyA9IGRldm1f
a3phbGxvYyhkZXYsIHNpemVvZigqcHJpdi0+cGRzKSwgR0ZQX0tFUk5FTCk7Cj4gKwkJaWYgKCFw
cml2LT5wZHMpCj4gKwkJCXJldHVybiAtRU5PTUVNOwo+ICsKPiArCQlwcml2LT5wZHMtPnBkX2Rl
dnMgPSBkZXZtX2tjYWxsb2MoZGV2LCAxLCBzaXplb2YoKnByaXYtPnBkcy0+cGRfZGV2cyksCj4g
KwkJCQkJCSAgR0ZQX0tFUk5FTCk7Cj4gKwkJaWYgKCFwcml2LT5wZHMtPnBkX2RldnMpCj4gKwkJ
CXJldHVybiAtRU5PTUVNOwo+ICAKPiAtCXJldCA9IGRldm1fYWRkX2FjdGlvbl9vcl9yZXNldChk
ZXYsIHFjb21fZHdtYWNfc2dtaWlfcGh5X3NjbWlfZHJvcF9sZXZlbCwgZGV2KTsKPiArCQlwcml2
LT5wZHMtPnBkX2RldnNbMF0gPSBkZXY7Cj4gKwkJcHJpdi0+cGRzLT5udW1fcGRzID0gMTsKPiAr
CX0gZWxzZSB7CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoZSBkcml2ZXIgYmUgbWFudWFsbHkg
YWxsb2NhdGluZyBhbmQgcG9wdWxhdGluZyBhIHBhcnRpYWwKc3RydWN0IGRldl9wbV9kb21haW5f
bGlzdCBoZXJlPwoKc3RydWN0IGRldl9wbV9kb21haW5fbGlzdCBpcyBvd25lZCBieSB0aGUgUE0t
ZG9tYWluIGNvcmUsIHdoaWNoIGJ1aWxkcyBpdAppbiBkZXZfcG1fZG9tYWluX2F0dGFjaF9saXN0
KCkgYW5kIGV4cGVjdHMgdmFsaWQgb3BwX3Rva2VucyBhbmQgcGRfbGlua3MKaW4gZGV2X3BtX2Rv
bWFpbl9kZXRhY2hfbGlzdCgpLiAgVGhlIHNpbmdsZS1kb21haW4gcGF0aCBsZWF2ZXMgYm90aCBO
VUxMCmFuZCBhZGRzIHR3byBleHRyYSBkZXZtIGFsbG9jYXRpb25zIHNvbGVseSB0byBpbmRleCBw
ZF9kZXZzWzBdLgoKT3V0c2lkZSBwcm9iZSgpLCB0aGUgZHJpdmVyIG5ldmVyIHJlYWRzIG51bV9w
ZHMsIHBkX2xpbmtzLCBvciBvcHBfdG9rZW5zLgpVc2luZyBwcml2LT5wZHMgPyBwcml2LT5wZHMt
PnBkX2RldnNbcHJpdi0+YWN0aXZlX3BkX2lkeF0gOiBkZXYgKG9yCnN0b3JpbmcgYSBzdHJ1Y3Qg
ZGV2aWNlICoqcGRfZGV2cyBwb2ludGVyIGluIHByaXYpIGF2b2lkcyBib3RoCmFsbG9jYXRpb25z
IGFuZCBsZWF2ZXMgc3RydWN0IGRldl9wbV9kb21haW5fbGlzdCB0byB0aGUgUE0gY29yZS4KCi0t
IApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAy
NjEyMjEtcWNvbS1zZ21paS1zY21pLXNhODc5N3AtdjItMC1mMDE4MTY5ZmQxYWVAb3NzLnF1YWxj
b21tLmNvbT9wYXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXBoeQo=
