Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A53A606A31F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UNzCVRaA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFITb/wv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EnfQSnZPQqy2aLAcKtFEi29JgzMhBjtt1EKgE7RTKi0=; b=UNzCVRaALSgJUpvyHGyzLUV40d
	admE5a/65exp44HeWoBOhhltSIYzafevVK2zgfSMiOjf3dFsB74jyJiF2S5UI5GZL3Baq7v0CS8RP
	Y3Kn4xIJzxEyoY4XUftOXu7YOV7hO1UHvaYDiQ4oigzXxyWBljwMbXFeKVzuRQ8LSdqjAqSMcD18P
	O3VfFxV6Ql39u5LuDoOH/hzkO7qowku77TNnf83FQ6v6H11/IDk4Y+xR4DhZBhRdoD3goQ/ek7Q+T
	rpxKWdLGwO95kIPXcKg/3W1xNWDYsr5KVIgDAEiRbxiG5ksvHpEOYYvXxTAdwbKgau04PQhrmw2FQ
	K4CBHQLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRL4-00000004f3y-0Uyx;
	Mon, 07 Dec 2026 05:32:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRL2-00000004f3h-42tN
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:32:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 08612600F4;
	Mon,  7 Dec 2026 05:32:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C86E1F00936;
	Mon,  7 Dec 2026 05:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621555;
	bh=Oj4qngPxMA7ywLGPieuXBYgmPwToIpXLR0bUehSzkHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RFITb/wvJbY753wy4Sp7/d8S8MBO9kN57o2tNLpUGwH/9NulivUd35ujOUGT8Bl1u
	 x2NTCOEMge8rW6kNrWgyoxK1i9MQXSNhxefuQ3/RfrtmZ6zZroXM9tMuxyyW9H04Vt
	 M6dwdQXWVwWPG3dcxYu1jljN8pwfKIhQEy1/A+ylEl7FawzG5r7xrMfe5Hqhk2ykla
	 N0Bed8gwuDsHvYUNnMGC8xFh3bWT/Bh4nwogX4ojGliU3k38O1fxFpFCmSsuUQpYEu
	 owfqtwg3mplXs1ZSqxAOM9s9T8Uq4nMe48ofH/6JPRqkcQ8MR4Zes5E7dBNelU7bYA
	 EHbdPrG0pm+Qw==
Message-ID: <sashiko-outbox-253366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 05:32:33 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGFybTY0OiBkdHM6IHFj
b206IGVsaXphOiBtZHNzX2hkbWlfb3BwX3RhYmxlIGNhcHMgSERNSSBtb2RlcwogIGF0IDMwMCBN
SHoKLSBbTG93XSBhcm02NDogZHRzOiBxY29tOiBlbGl6YTogbWlzbmFtZWQgZHB1X2ludGY0X291
dCBsYWJlbCBmb3IKICBJTlRGXzExIEhETUkKLS0KCmNvbW1pdCAyMDE4YzM2MjQ4YWZkNWM1NDAy
YTc4ODRmOWM3MmFmNDZlNTJjY2IxCkF1dGhvcjogS3J6eXN6dG9mIEtvemxvd3NraSA8a3J6eXN6
dG9mLmtvemxvd3NraUBvc3MucXVhbGNvbW0uY29tPgoKYXJtNjQ6IGR0czogcWNvbTogZWxpemE6
IEFkZCBIRE1JIGRpc3BsYXkgd2l0aCBIRE1JIFBIWQoKVGhpcyBjb21taXQgYWRkcyB0aGUgSERN
SSBjb250cm9sbGVyIGFuZCBIRE1JIFBIWSBkZXZpY2Ugbm9kZXMgdG8KZWxpemEuZHRzaSwgY29u
bmVjdHMgdGhlIERQVSBvdXRwdXQgZW5kcG9pbnQgdG8gdGhlIEhETUkgaW5wdXQsIGFuZAp3aXJl
cyB0aGUgSERNSSBQSFkgY2xvY2sgdG8gZGlzcGNjLgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02
NC9ib290L2R0cy9xY29tL2VsaXphLmR0c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vZWxp
emEuZHRzaQo+IGluZGV4IDRhMTI1ZWYzODZjMDIuLjI4OTIxMmMwMWMwMTcgMTAwNjQ0Cj4gLS0t
IGEvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL2VsaXphLmR0c2kKPiArKysgYi9hcmNoL2FybTY0
L2Jvb3QvZHRzL3Fjb20vZWxpemEuZHRzaQo+IEBAIC0zMDUxLDcgKzMwNTEsMTQgQEAgZHB1X2lu
dGYwX291dDogZW5kcG9pbnQgewo+ICAJCQkJCQkJcmVtb3RlLWVuZHBvaW50ID0gPCZtZHNzX2Rw
MF9pbj47Cj4gIAkJCQkJCX07Cj4gIAkJCQkJfTsKPiAtCQkJCQkvKiBUT0RPOiBIRE1JICovCj4g
Kwo+ICsJCQkJCXBvcnRAMyB7Cj4gKwkJCQkJCXJlZyA9IDwzPjsKPiArCj4gKwkJCQkJCWRwdV9p
bnRmNF9vdXQ6IGVuZHBvaW50IHsKPiArCQkJCQkJCXJlbW90ZS1lbmRwb2ludCA9IDwmbWRzc19o
ZG1pX2luPjsKPiArCQkJCQkJfTsKPiArCQkJCQl9OwoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0
aGlzIGxhYmVsIGJlIGRwdV9pbnRmMTFfb3V0IGluc3RlYWQgb2YgZHB1X2ludGY0X291dD8KCklu
IGRyaXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUxL2NhdGFsb2cvZHB1XzEyXzRfZWxpemEuaCwg
ZWxpemFfaW50ZltdCmhhcyBubyBJTlRGXzQgYW5kIG1hcHMgSU5URl9IRE1JIHRvIElOVEZfMTEs
IHdoaWxlIHRoZSBzaWJsaW5nIG1kc3NfbWRwCm91dHB1dCBlbmRwb2ludHMgKGRwdV9pbnRmMV9v
dXQsIGRwdV9pbnRmMl9vdXQsIGRwdV9pbnRmMF9vdXQpIGZvbGxvdwp0aGUgaGFyZHdhcmUgSU5U
Rl88Tj4gbnVtYmVyaW5nLgoKVGhpcyBkb2VzIG5vdCBhZmZlY3QgcnVudGltZSBiaW5kaW5nLCBz
aW5jZSB0aGUgZHJpdmVyIG1hdGNoZXMgYnkKcGhhbmRsZSBhbmQgSU5URl9IRE1JLCBidXQgaXQg
bWlzaWRlbnRpZmllcyB0aGUgaGFyZHdhcmUgaW50ZXJmYWNlCmJsb2NrLgoKWyAuLi4gXQoKPiAr
CQkJCW1kc3NfaGRtaV9vcHBfdGFibGU6IG9wcC10YWJsZSB7Cj4gKwkJCQkJY29tcGF0aWJsZSA9
ICJvcGVyYXRpbmctcG9pbnRzLXYyIjsKPiArCj4gKwkJCQkJb3BwLTE1MDAwMDAwMCB7Cj4gKwkJ
CQkJCW9wcC1oeiA9IC9iaXRzLyA2NCA8MTUwMDAwMDAwPjsKPiArCQkJCQkJcmVxdWlyZWQtb3Bw
cyA9IDwmcnBtaHBkX29wcF9sb3dfc3ZzX2QxPjsKPiArCQkJCQl9Owo+ICsKPiArCQkJCQlvcHAt
MzAwMDAwMDAwIHsKPiArCQkJCQkJb3BwLWh6ID0gL2JpdHMvIDY0IDwzMDAwMDAwMDA+Owo+ICsJ
CQkJCQlyZXF1aXJlZC1vcHBzID0gPCZycG1ocGRfb3BwX3N2cz47Cj4gKwkJCQkJfTsKPiArCQkJ
CX07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBjYXBwaW5nIG1kc3NfaGRtaV9vcHBfdGFibGUg
YXQgMzAwIE1IeiBibG9jayBhbGwgSERNSSBtb2RlcyBhYm92ZQozMDAgTUh6LCBpbmNsdWRpbmcg
NEtANjBIeiBhdCA1OTQgTUh6PwoKbXNtX2hkbWlfZGV2X3Byb2JlKCkgYmluZHMgdGhpcyBPUFAg
dGFibGUgdG8gdGhlIGV4dHAgY2xvY2sKKERJU1BfQ0NfTURTU19IRE1JX1BDTEtfQ0xLKS4gIG1z
bV9oZG1pX2JyaWRnZV90bWRzX2NoYXJfcmF0ZV92YWxpZCgpCnZhbGlkYXRlcyB0aGUgZnVsbCBU
TURTIHJhdGUgdXAgdG8gNjAwIE1IeiB3aXRoCmRldl9wbV9vcHBfZmluZF9mcmVxX2NlaWwoKSBh
bmQgcmV0dXJucyBNT0RFX0NMT0NLX1JBTkdFIG9uIC1FUkFOR0UuCgptc21faGRtaV9jbGtfcHJl
cGFyZSgpIGFsc28gcGFzc2VzIHRoZSBmdWxsIHBpeGNsb2NrIHRvCmRldl9wbV9vcHBfc2V0X3Jh
dGUoKSB3aGlsZSBkaXZpZGluZyBwaHlfaWZhY2UgYnkgMi4gIEluCmRyaXZlcnMvZ3B1L2RybS9t
c20vaGRtaS9oZG1pX3BoeV9lbGl6YS5jLCBIRE1JX1BMTF9NQVhfRlJFUSBpcyA2MDAgTUh6CmFu
ZCBtcGxsX2x1dFtdIGdvZXMgdXAgdG8gNTk0IE1IeiwgbWFraW5nIHRob3NlIG1vZGVzIHVucmVh
Y2hhYmxlLgoKU2luY2UgMTUwIE1IeiBhbmQgMzAwIE1IeiBtYXRjaCB0aGUgZGl2aWRlZCBwaHlf
aWZhY2UgcmF0ZXMKKHBpeGNsb2NrIC8gMiksIHNob3VsZCB0aGlzIHRhYmxlIGxpc3QgdGhlIGZ1
bGwgZXh0cCByYXRlcyB1cCB0bwo2MDAgTUh6IGluc3RlYWQ/CgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA3LWRybS1tc20taGRt
aS1lbGl6YS12Mi0wLTg0NGZhZDNkOTU4ZEBvc3MucXVhbGNvbW0uY29tP3BhcnQ9NwoKLS0gCmxp
bnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
