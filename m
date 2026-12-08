Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4743D606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 04:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p31phg5v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBp13AqE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u5EqHpjxC/B9KwLPYVaFToCRy0vZts18KdjUWjPSeQI=; b=p31phg5v1dcsh0wCVbr/d5NPZ0
	bu94yUwwFdPCmyauUc/jzY2oBG4VBKyFOvi49PtjSRHt2oygmRpY4m40WBNgTmBOEJ+4DxEHHUSvX
	z4sPaxGEA01cOurHem/07Rc4h0jjHW4gE9+dtbV8rrQKxPITT3jNF54PY4imeOmXfXma08V5N9wOu
	ch/dPSUsVn37TKoCrMSzdcLzop7gIsQCjMMUXJr/MzLZ5p44e/h/FO/GsSI/zL3pLyVehs2eJCfE9
	LDhRAQdNbQPR338tQ6dtXjePszTDq0Z/bfmKYGaTjThlcwB0Ty2MlT49x6nU1xfttmcjhl4MeCK1s
	W5o46EfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamld-000000089mg-3U9s;
	Tue, 08 Dec 2026 04:25:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamlb-000000089mU-3zpi
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 04:25:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DAE6560F2C;
	Tue,  8 Dec 2026 04:25:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439A01F00936;
	Tue,  8 Dec 2026 04:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703926;
	bh=qRvidA7nNPiqkf8GostArzkBiDD+HIU93uqbeDrnOCE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBp13AqEk3txz82/S55y9JSJ+lUWr7Jyuu42pvaseRCT42XVGinaSSv1FCMHly5oi
	 e9+yNUMunXKVjOVn2g/jlaZbqoybDrKo4FaG6EN57gsFTg7ASFKVP1LPNye3y8AQfh
	 r8ANCqeYMP3DyvwSUj29fQHU4yHg3To+cswY+Rk99f/6tZel5Z+XKZYt4eC1jDfNWb
	 s7QqIQ8yKpLQblldwHyM18Ikjfti/qrHwR3jF0AkKX0y+BylZzhKgejYJdwd95sO5z
	 DLfDJTYgJ0qPIo584A7bXVe7yx9PKOU37UrY9dgVkeq7OGoWVc5J85h6UVzofWyOfj
	 CxYQQsDVDCzYA==
Message-ID: <sashiko-outbox-255736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 04:25:25 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGNsazogcWNvbTogZ2Rz
Yzogc3RhbGUgaHdfc3RheV9vbiBhY3Jvc3MgZGV2aWNlIGRldGFjaCBhbmQKICBwcm92aWRlciBy
ZWJpbmQKLSBbTG93XSBjbGs6IHFjb206IGdkc2M6IG1pc3Npbmcga2VybmVsLWRvYyBmb3IgaHdf
c3RheV9vbiBpbiBzdHJ1Y3QKICBnZHNjCi0tCgpjb21taXQgZjVjMjgyY2Y2YWNjYWQ2OTdmYzBi
Y2YzZjAwZTc0MTNkYjYyODkzOApBdXRob3I6IEphZ2FkZWVzaCBLb25hIDxqYWdhZGVlc2gua29u
YUBvc3MucXVhbGNvbW0uY29tPgoKY2xrOiBxY29tOiBnZHNjOiBVc2UgR2VuUEQgaHdtb2RlIHRv
IGtlZXAgR0RTQyBlbmFibGVkIGFjcm9zcyBzdXNwZW5kCgpUaGlzIGNvbW1pdCBhZGRzIGEgaHdf
c3RheV9vbiBmbGFnIHRvIHN0cnVjdCBnZHNjIGFuZCBleHBvcnRzCmdkc2Nfc2V0X2h3X3N0YXlf
b24oKSBhcyBhIEdlblBEIHNldF9od21vZGVfZGV2IGNhbGxiYWNrIHNvIGNvbnN1bWVycyBjYW4K
cmVxdWVzdCB0aGF0IGdkc2NfZGlzYWJsZSgpIHNraXAgcG93ZXJpbmcgZG93biB0aGUgR0RTQyBh
Y3Jvc3Mgc3VzcGVuZC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL3Fjb20vZ2RzYy5jIGIv
ZHJpdmVycy9jbGsvcWNvbS9nZHNjLmMKPiBpbmRleCBiZTljMTRlYjdiMDY0Li43YjJiOWFkMDQ4
NWU2IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY2xrL3Fjb20vZ2RzYy5jCj4gKysrIGIvZHJpdmVy
cy9jbGsvcWNvbS9nZHNjLmMKClsgLi4uIF0KCj4gQEAgLTc0NiwzICs3NTMsMTcgQEAgaW50IGdk
c2NfZ3hfZGlzYWJsZShzdHJ1Y3QgZ2VuZXJpY19wbV9kb21haW4gKmRvbWFpbikKPiAgCXJldHVy
biAwOwo+ICB9Cj4gIEVYUE9SVF9TWU1CT0xfR1BMKGdkc2NfZ3hfZGlzYWJsZSk7Cj4gKwo+ICsv
Kgo+ICsgKiBzZXRfaHdtb2RlX2RldiBjYWxsYmFjayBmb3IgR0RTQ3MgdGhhdCBsZXQgYSBjb25z
dW1lciByZXF1ZXN0IHRoYXQgdGhlCj4gKyAqIEdEU0Mgc3RheSBwb3dlcmVkIGluIEhXIGFjcm9z
cyBzdXNwZW5kLCBpbnN0ZWFkIG9mIGJlaW5nIHRvcm4gZG93bi4KPiArICovCj4gK2ludCBnZHNj
X3NldF9od19zdGF5X29uKHN0cnVjdCBnZW5lcmljX3BtX2RvbWFpbiAqZG9tYWluLCBzdHJ1Y3Qg
ZGV2aWNlICpkZXYsIGJvb2wgZW5hYmxlKQo+ICt7Cj4gKwlzdHJ1Y3QgZ2RzYyAqc2MgPSBkb21h
aW5fdG9fZ2RzYyhkb21haW4pOwo+ICsKPiArCXNjLT5od19zdGF5X29uID0gZW5hYmxlOwo+ICsK
PiArCXJldHVybiAwOwo+ICt9Cj4gK0VYUE9SVF9TWU1CT0xfR1BMKGdkc2Nfc2V0X2h3X3N0YXlf
b24pOwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBzYy0+aHdfc3RheV9vbiBzdGF5IHN0dWNrIHRy
dWUgYWNyb3NzIGEgY29uc3VtZXIgdW5iaW5kL3JlYmluZD8KCmdlbnBkX3JlbW92ZV9kZXZpY2Uo
KSBkb2VzIG5vdCBjYWxsIHNldF9od21vZGVfZGV2KGdlbnBkLCBkZXYsIGZhbHNlKSBvbgpkZXRh
Y2gsIHNvIHVuYmluZGluZyBhIGNvbnN1bWVyIHdoaWxlIGh3X3N0YXlfb24gaXMgc2V0IGxlYXZl
cwpzYy0+aHdfc3RheV9vbiB0cnVlLgoKV2hlbiB0aGUgZGV2aWNlIGxhdGVyIHJlLWF0dGFjaGVz
LCBnZW5wZF9hZGRfZGV2aWNlKCkgaW5pdGlhbGl6ZXMKZ3BkX2RhdGEtPmh3X21vZGUgdG8gZmFs
c2UgYmVjYXVzZSBnZXRfaHdtb2RlX2RldiBpcyB1bnNldC4gIFN1YnNlcXVlbnQKZGV2X3BtX2dl
bnBkX3NldF9od21vZGUoZGV2LCBmYWxzZSkgY2FsbHMgdGhlbiBzaG9ydC1jaXJjdWl0LCBsZWF2
aW5nIHRoZQpHRFNDIHVuYWJsZSB0byBwb3dlciBvZmYgd2hlbiB1bnVzZWQuCgpTaW1pbGFybHks
IGdkc2NfaW5pdCgpIGRvZXMgbm90IHJlc2V0IHNjLT5od19zdGF5X29uLCBzbyByZWJpbmRpbmcg
YSBjbG9jawpwcm92aWRlciB3aXRoIHN0YXRpYyBzdHJ1Y3QgZ2RzYyBpbnN0YW5jZXMgaW5oZXJp
dHMgYSBzdGFsZSB0cnVlIHZhbHVlLgpDbGVhcmluZyBod19zdGF5X29uIG9uIGRldGFjaCAob3Ig
cHJvdmlkaW5nIGdldF9od21vZGVfZGV2KSBhbmQgcmVzZXR0aW5nCml0IGluIGdkc2NfaW5pdCgp
IHdvdWxkIGtlZXAgdGhlIHN0YXRlIGluIHN5bmMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Ns
ay9xY29tL2dkc2MuaCBiL2RyaXZlcnMvY2xrL3Fjb20vZ2RzYy5oCj4gaW5kZXggMmY5NjY1YjY2
NGU2MC4uMTJiZjc0YTFiMmE0MyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Nsay9xY29tL2dkc2Mu
aAo+ICsrKyBiL2RyaXZlcnMvY2xrL3Fjb20vZ2RzYy5oCj4gQEAgLTc5LDYgKzc5LDcgQEAgc3Ry
dWN0IGdkc2Mgewo+ICAJYm9vbAkJCQluZWVkc19pY2M7Cj4gIAl1bnNpZ25lZCBpbnQJCQlpY2Nf
cGF0aF9pbmRleDsKPiAgCXN0cnVjdCBpY2NfcGF0aAkJCSppY2NfcGF0aDsKPiArCWJvb2wJCQkJ
aHdfc3RheV9vbjsKPiAgfTsKCltTZXZlcml0eTogTG93XQpzdHJ1Y3QgZ2RzYyBoYXMgYSBrZXJu
ZWwtZG9jIGNvbW1lbnQgYmxvY2sgYWJvdmUgaXQsIHNvIGFkZGluZyBod19zdGF5X29uCndpdGhv
dXQgYW4gQGh3X3N0YXlfb24gZGVzY3JpcHRpb24gdHJpZ2dlcnMgYSBXPTEgLyBzY3JpcHRzL2tl
cm5lbC1kb2MKd2FybmluZy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDgtdXNiLXBjaWUtZ2RzYy1zdXNwZW5kLXYyLTAtOWQ5
ZWYyZTQ4NDM0QG9zcy5xdWFsY29tbS5jb20/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxpbmcg
bGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
