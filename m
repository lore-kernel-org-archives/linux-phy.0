Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69056606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 05:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RQjwyzK+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg0duDC9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4uhTjB/2n5baFJepVal+FXK8jEbYvfw29WKj/T5qHpc=; b=RQjwyzK+i+NHWwDRHr0K+UbhEs
	yovHoVrcjdyL87WtaTimHSBXSqiXq6qdxDhOIdDdOr3RT032g3sAyi3gJaTbTrJWq5PDrz+AdKQKn
	01+0h2RE5tYPDlj9wffEECDgkKNPyzse9gDASbNxPfOmN++uPyhI6pmpBYd+1g7ge4Ru2P8euSvzN
	0iKxhynaHktnGvJJIP8taytsGAmC6gG2i5ghO9BoV849NXPBxVsW7K8IVkIWpg3SdFsWuVmdIqaAP
	VWWNUooOR0QBEnKfkQjouWA2l1oeAtEyJpjRpaUu1v6s0/Sji987RYsN7dA3UOaov0qOiNpFfswYW
	deDvG2fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xantb-00000008FAa-3MkI;
	Tue, 08 Dec 2026 05:37:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xantZ-00000008FAU-3vS7
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 05:37:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D83942E4E;
	Tue,  8 Dec 2026 05:37:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81001F0092B;
	Tue,  8 Dec 2026 05:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708265;
	bh=ecXlNxm+hllEiYnZNakTqwgNnruoXNKaXQmsjM/lXzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kg0duDC9C+y86H32t0hYxhTAc2WBXueOX7RM3xYE4QIKE+BWkyvzGL67aLd+IS3hB
	 Dkkb62h04bgm3KsgO5OCjmByaYo9yrx33ZjxQ8k2QC62f+1w/nib3I/AfNZ8jZRgCa
	 nvnT3w4EW+u+dNNpn9S7Wt/yD5gi4mqbw/NStorhqoJLlicizkHss1yqkstlNoAcgY
	 /ddeFj/5JWRtH2BzhwlYfAtkCHhhxQAmGnzYw/SJ2K+V/OxFXR99aXbbrtc7kfxLHm
	 C3/ib2970Bz9DlD0ZYMekz+Cb1bXsBvux2m9ODx+DfqmRv6f5CAJ9cNJQlcly5cE5X
	 U2zf/nW9tYPQQ==
Message-ID: <sashiko-outbox-255811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:37:44 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHVzYjogZHdjMzogcWNv
bTogR0RTQyBzdGF5cyBvbiBpbiBub24td2FrZXVwIHN1c3BlbmQgYWZ0ZXIKICBydW50aW1lIHN1
c3BlbmQKLSBbTWVkaXVtXSB1c2I6IGR3YzM6IHFjb206IGR3YzNfcWNvbV9yZXN1bWUoKSBjbGVh
cnMgR0RTQyBod21vZGUgYmVmb3JlCiAgY2xrIGVuYWJsZQotLQoKY29tbWl0IGQwM2ZjYjM1N2M0
OGFhODVjYmY4M2I2NWE1NTZlY2VmZTFlZGVlNjEKQXV0aG9yOiBLcmlzaG5hIEt1cmFwYXRpIDxr
cmlzaG5hLmt1cmFwYXRpQG9zcy5xdWFsY29tbS5jb20+Cgp1c2I6IGR3YzM6IHFjb206IEFkZCBz
dXBwb3J0IHRvIGtlZXAgR0RTQyBPbiBkdXJpbmcgaG9zdCBtb2RlIGJ1cyBzdXNwZW5kCgpUaGlz
IGNvbW1pdCBlbmFibGVzIGdlbnBkIGhhcmR3YXJlIG1vZGUgaW4gZHdjM19xY29tX3N1c3BlbmQo
KSB3aGVuCnN1c3BlbmRpbmcgaW4gaG9zdCBtb2RlIHdpdGggd2FrZXVwIGVuYWJsZWQsIGFuZCBj
bGVhcnMgaXQgaW4KZHdjM19xY29tX3Jlc3VtZSgpLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy91
c2IvZHdjMy9kd2MzLXFjb20uYyBiL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1xY29tLmMKPiBpbmRl
eCA4NTBlMzc3YWFhYjZiLi4wYjUxNGE2YjI4NjkxIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvdXNi
L2R3YzMvZHdjMy1xY29tLmMKPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtcWNvbS5jCgpb
IC4uLiBdCgo+IEBAIC00MTAsNiArNDExLDcgQEAgc3RhdGljIGludCBkd2MzX3Fjb21fc3VzcGVu
ZChzdHJ1Y3QgZHdjM19xY29tICpxY29tLCBwbV9tZXNzYWdlX3QgbXNnKQo+ICAJCWZvciAoaSA9
IDA7IGkgPCBxY29tLT5udW1fcG9ydHM7IGkrKykKPiAgCQkJcWNvbS0+cG9ydHNbaV0udXNiMl9z
cGVlZCA9IGR3YzNfcWNvbV9yZWFkX3VzYjJfc3BlZWQocWNvbSwgaSk7Cj4gIAkJZHdjM19xY29t
X2VuYWJsZV9pbnRlcnJ1cHRzKHFjb20pOwo+ICsJCWRldl9wbV9nZW5wZF9zZXRfaHdtb2RlKHFj
b20tPmRldiwgdHJ1ZSk7Cj4gIAl9Cj4gIAo+ICAJcWNvbS0+aXNfc3VzcGVuZGVkID0gdHJ1ZTsK
CltTZXZlcml0eTogTWVkaXVtXQpDYW4gdGhpcyBsZWF2ZSB0aGUgR0RTQyBwb3dlcmVkIG9uIGR1
cmluZyBhIG5vbi13YWtldXAgc3lzdGVtIHN1c3BlbmQKYWZ0ZXIgcnVudGltZSBzdXNwZW5kPwoK
SG9zdC1tb2RlIHJ1bnRpbWUgc3VzcGVuZCBjYWxscyBkd2MzX3Fjb21fc3VzcGVuZCgpIHdpdGgK
UE1TR19BVVRPX1NVU1BFTkQsIHNvIGR3YzNfcWNvbV93YWtldXBfZW5hYmxlZCgpIHJldHVybnMg
dHJ1ZSBldmVuIHdoZW4KZGV2aWNlX21heV93YWtldXAocWNvbS0+ZGV2KSBpcyBmYWxzZS4gIFRo
YXQgc2V0cyBod21vZGUgdG8gdHJ1ZSwgYW5kCmdlbnBkX3J1bnRpbWVfc3VzcGVuZCgpIC0+IGdk
c2NfZGlzYWJsZSgpIHRoZW4gc2tpcHMgY29sbGFwc2luZyB0aGUgR0RTQwp3aGlsZSBzdGlsbCBt
YXJraW5nIGdlbnBkLT5zdGF0dXMgYXMgR0VOUERfU1RBVEVfT0ZGLgoKSWYgc3lzdGVtIHN1c3Bl
bmQgbGF0ZXIgcnVucyB3aXRoIHdha2V1cCBkaXNhYmxlZCB3aGlsZQpxY29tLT5pc19zdXNwZW5k
ZWQgaXMgc3RpbGwgdHJ1ZSwgdGhlIGVhcmx5IHJldHVybiBpbiBkd2MzX3Fjb21fc3VzcGVuZCgp
CmRpc2FybXMgd2FrZXVwIGludGVycnVwdHMgYnV0IGxlYXZlcyBod21vZGUgZW5hYmxlZCwga2Vl
cGluZyB0aGUgR0RTQwpwb3dlcmVkIG9uIGFjcm9zcyBzeXN0ZW0gc2xlZXAuCgpTaW1wbHkgY2xl
YXJpbmcgaHdtb2RlIG9uIHRoYXQgZWFybHkgcmV0dXJuIHdvdWxkIG5vdCBjb2xsYXBzZSB0aGUg
R0RTQwplaXRoZXIsIGJlY2F1c2UgZ2RzY19zZXRfaHdfc3RheV9vbigpIG9ubHkgY2xlYXJzIHNj
LT5od19zdGF5X29uIGFuZApnZW5wZF9zeW5jX3Bvd2VyX29mZigpIHJldHVybnMgZWFybHkgd2hl
biBnZW5wZC0+c3RhdHVzIGlzIGFscmVhZHkKR0VOUERfU1RBVEVfT0ZGLgoKPiBAQCAtNDI2LDYg
KzQyOCw4IEBAIHN0YXRpYyBpbnQgZHdjM19xY29tX3Jlc3VtZShzdHJ1Y3QgZHdjM19xY29tICpx
Y29tLCBwbV9tZXNzYWdlX3QgbXNnKQo+ICAJaWYgKCFxY29tLT5pc19zdXNwZW5kZWQpCj4gIAkJ
cmV0dXJuIDA7Cj4gIAo+ICsJZGV2X3BtX2dlbnBkX3NldF9od21vZGUocWNvbS0+ZGV2LCBmYWxz
ZSk7Cj4gKwo+ICAJaWYgKGR3YzNfcWNvbV9pc19ob3N0KHFjb20pICYmIHdha2V1cCkKPiAgCQlk
d2MzX3Fjb21fZGlzYWJsZV9pbnRlcnJ1cHRzKHFjb20pOwoKW1NldmVyaXR5OiBNZWRpdW1dClNo
b3VsZCBkZXZfcG1fZ2VucGRfc2V0X2h3bW9kZShxY29tLT5kZXYsIGZhbHNlKSB3YWl0IHVudGls
IGFmdGVyCmNsa19idWxrX3ByZXBhcmVfZW5hYmxlKCkgc3VjY2VlZHM/CgpJZiBjbGtfYnVsa19w
cmVwYXJlX2VuYWJsZSgpIGZhaWxzIGR1cmluZyBob3N0LW1vZGUgcnVudGltZSByZXN1bWUsCmdl
bnBkX3J1bnRpbWVfcmVzdW1lKCkgcm9sbHMgYmFjayB2aWEgZ2VucGRfcG93ZXJfb2ZmKCkgLT4g
Z2RzY19kaXNhYmxlKCkuCkJlY2F1c2Ugc2MtPmh3X3N0YXlfb24gd2FzIGFscmVhZHkgY2xlYXJl
ZCwgZ2RzY19kaXNhYmxlKCkgY29sbGFwc2VzIHRoZQpHRFNDIGFuZCB3aXBlcyBEV0MzIGFuZCB4
SENJIHN0YXRlLgoKU2luY2UgcnBtX3Jlc3VtZSgpIHJldmVydHMgdGhlIGRldmljZSB0byBSUE1f
U1VTUEVOREVEIHdpdGhvdXQgc2V0dGluZwpydW50aW1lX2Vycm9yLCBhIGxhdGVyIHJ1bnRpbWUg
cmVzdW1lIHNraXBzIGR3YzNfY29yZV9pbml0X2Zvcl9yZXN1bWUoKQphbmQgcmVzdW1lcyB4SENJ
IHdpdGggZHdjLT54aGNpX3Bvd2VyX2xvc3Qgc3RpbGwgMCBhZ2FpbnN0IHdpcGVkIHN0YXRlLApj
YXVzaW5nIGFuIHhIQ0kgY3Jhc2ggb3IgU01NVSBmYXVsdC4KCi0tIApTYXNoaWtvIEFJIHJldmll
dyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDgtdXNiLXBjaWUtZ2Rz
Yy1zdXNwZW5kLXYyLTAtOWQ5ZWYyZTQ4NDM0QG9zcy5xdWFsY29tbS5jb20/cGFydD02CgotLSAK
bGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
czovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
