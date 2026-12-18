Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500B0606A685
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bK0PFZ7T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oECb0tbK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J9VwL7A1qFToSwHAyO6aSntOnkhRGeQsAnnhj7dTOrI=; b=bK0PFZ7TnW0Kl941oz/q2oOQc0
	rC6qId1bzeAPv+YyMEPbmZO+s/+CcYUE5P7n+ORuY4gfI8q4Jf3q1TYDzOs1DIfR1rz7DWS/B5Ffd
	HMxNgvUyQuw8oatdEv+++DETFCKCWK5LbSw+z//ziPi0wAbNbQzWB5eaYIW9UDyuXBuwPz1F1tIKf
	FJrNdRDLSG4nprmVbBOSF8BhuknbxDbXSXZUzXjK3tBq4VllLSfe2Ahwc4Nv5p+tvOzyVo7pnVq7z
	DkdWf7vlG3/0PdIXeUxjbPMj2QcFYkr/uv/VZViZYro/3ZkVI+C8L3l0BmBtPTcMRA/x/uRWT+HgJ
	qyZLOwpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRRR-00000001KMx-0txM;
	Fri, 18 Dec 2026 06:27:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRRP-00000001KMl-0zan
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:27:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB0B144973;
	Fri, 18 Dec 2026 06:27:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577141F000D9;
	Fri, 18 Dec 2026 06:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575262;
	bh=lOyh6h0mOvj/E1PZlHfI1HpkISSo/pYQXOEgWi6f5Tg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oECb0tbKIeb/SLZ1d1+0V3593Pj9qg7YmYxHetgjH/+vpiL5KHHL27MVYRrPRsZhD
	 kuyNrgs/ukveR0ymWZ0zkiAvxZphQ2Vy2g4KVJ9aHABjJ/AnxedbE+JXyXnISBTNLC
	 LxNDcy52+DoYnAB0MuMW/IEVM47U0okcMAtEpGymKylBU0eHKiQKEKw4qHx6UxiS4N
	 8jHxjgdX2KtCyd+ZJ29Q5rbHwu4NFO3k772aCL8aKlA8gX6DeSlawxYE7ckSRsdtwz
	 at/vkKuGItipWeJzpJjaROnGq0EkI6lWy1vfEouNm+g0ak0xIBLkkp9wN7FdJG4WEV
	 NUmOOoz8jMdvg==
Message-ID: <sashiko-outbox-276833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/17] ARM: dts: qcom: msm8974: add the USB3
 controller and its PHYs
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-msm8974-usb3-v4-16-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-16-c57330e55b5e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 06:27:41 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gQVJNOiBkdHM6IHFjb206
IG1zbTg5NzQ6IFVTQjMgUEhZcyBwZXJtYW5lbnRseSBwaW4gVkREQ1ggYXQKICBOT00gY29ybmVy
Ci0tCgpjb21taXQgZmJjOWFkNGU1M2EyZWQxNGY2M2VmNDhhMzYwOTAxNjhmZGE2NTQ3ZApBdXRo
b3I6IERtaXRyeSBCYXJ5c2hrb3YgPGRtaXRyeS5iYXJ5c2hrb3ZAb3NzLnF1YWxjb21tLmNvbT4K
CkFSTTogZHRzOiBxY29tOiBtc204OTc0OiBhZGQgdGhlIFVTQjMgY29udHJvbGxlciBhbmQgaXRz
IFBIWXMKClRoaXMgY29tbWl0IGFkZHMgdGhlIERXQzMgVVNCMyBjb250cm9sbGVyIG5vZGUgYWxv
bmcgd2l0aCBpdHMgSFMgYW5kIFNTClBIWSBub2RlcyB0byB0aGUgTVNNODk3NCBkZXZpY2UgdHJl
ZSwgaW5jbHVkaW5nIHRoZWlyIGNsb2NrcywgcmVzZXRzLAphbmQgVkREQ1ggcG93ZXIgZG9tYWlu
IHZvdGVzLgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm0vYm9vdC9kdHMvcWNvbS9xY29tLW1zbTg5
NzQuZHRzaSBiL2FyY2gvYXJtL2Jvb3QvZHRzL3Fjb20vcWNvbS1tc204OTc0LmR0c2kKPiBpbmRl
eCBlNDA1Y2Y3NTRjNTdhLi43NWVmMDJmMmE2NzU2IDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtL2Jv
b3QvZHRzL3Fjb20vcWNvbS1tc204OTc0LmR0c2kKPiArKysgYi9hcmNoL2FybS9ib290L2R0cy9x
Y29tL3Fjb20tbXNtODk3NC5kdHNpCj4gQEAgLTQ5Nyw2ICs0OTcsNzkgQEAgc2F3MzogcG93ZXIt
bWFuYWdlckBmOTBiOTAwMCB7CgpbIC4uLiBdCgo+ICsJCXVzYjNfaHNfcGh5OiBwaHlAZjkyZjg4
MDAgewo+ICsJCQljb21wYXRpYmxlID0gInFjb20sbXNtODk3NC11c2ItcGh5LWhzIjsKPiArCQkJ
cmVnID0gPDB4ZjkyZjg4MDAgMHgzMD47Cj4gKwkJCWNsb2NrcyA9IDwmZ2NjIEdDQ19VU0IzMF9N
QVNURVJfQ0xLPiwKPiArCQkJCSA8JnJwbWNjIFJQTV9TTURfWE9fQ0xLX1NSQz47Cj4gKwkJCWNs
b2NrLW5hbWVzID0gImNvcmUiLAo+ICsJCQkJICAgICAgInJlZiI7Cj4gKwo+ICsJCQlwb3dlci1k
b21haW5zID0gPCZycG1wZCBNU004OTc0X1ZERENYPjsKPiArCQkJcmVxdWlyZWQtb3BwcyA9IDwm
cnBtcGRfb3BwX25vbT47Cj4gKwo+ICsJCQkjcGh5LWNlbGxzID0gPDA+Owo+ICsKPiArCQkJc3Rh
dHVzID0gImRpc2FibGVkIjsKPiArCQl9Owo+ICsKPiArCQl1c2IzX3NzX3BoeTogcGh5QGY5MmY4
ODMwIHsKPiArCQkJY29tcGF0aWJsZSA9ICJxY29tLG1zbTg5NzQtdXNiLXBoeS1zcyI7Cj4gKwkJ
CXJlZyA9IDwweGY5MmY4ODMwIDB4MzA+Owo+ICsJCQljbG9ja3MgPSA8JmdjYyBHQ0NfVVNCMzBf
TUFTVEVSX0NMSz4sCj4gKwkJCQkgPCZycG1jYyBSUE1fU01EX0RJRkZfQ0xLPjsKPiArCQkJY2xv
Y2stbmFtZXMgPSAiY29yZSIsCj4gKwkJCQkgICAgICAicmVmIjsKPiArCj4gKwkJCXJlc2V0cyA9
IDwmZ2NjIEdDQ19VU0IzX1BIWV9CQ1I+Owo+ICsKPiArCQkJcG93ZXItZG9tYWlucyA9IDwmcnBt
cGQgTVNNODk3NF9WRERDWD47Cj4gKwkJCXJlcXVpcmVkLW9wcHMgPSA8JnJwbXBkX29wcF9ub20+
OwoKW1NldmVyaXR5OiBNZWRpdW1dCldpbGwgdGhlc2UgcG93ZXItZG9tYWlucyBhbmQgcmVxdWly
ZWQtb3BwcyBwcm9wZXJ0aWVzIHBlcm1hbmVudGx5IHBpbgpNU004OTc0X1ZERENYIGF0IHRoZSBu
b21pbmFsIGNvcm5lciBvbmNlIGEgYm9hcmQgZW5hYmxlcyB0aGUgUEhZcz8KCkR1cmluZyBwbGF0
Zm9ybV9wcm9iZSgpLCBkZXZfcG1fZG9tYWluX2F0dGFjaCgpIGludm9rZXMKZ2VucGRfc2V0X3Jl
cXVpcmVkX29wcCgpIGFuZCB2b3RlcyBycG1wZF9vcHBfbm9tIGltbWVkaWF0ZWx5LiAgQmVjYXVz
ZQpxY29tX2lwcTgwNnhfdXNiX3BoeV9wcm9iZSgpIG5ldmVyIGVuYWJsZXMgcnVudGltZSBQTSwg
cGh5X2NyZWF0ZSgpCmxlYXZlcyBydW50aW1lIFBNIGRpc2FibGVkIG9uIHRoZSBjaGlsZCBQSFkg
ZGV2aWNlIHRvby4KCkFzIGEgcmVzdWx0LCBnZW5wZF9ydW50aW1lX3N1c3BlbmQoKSBuZXZlciBy
dW5zIHRvIGRyb3AgdGhlIHBlcmZvcm1hbmNlCnN0YXRlLCBhbmQgc3lzdGVtIHN1c3BlbmQgZG9l
cyBub3QgZHJvcCBpdCBlaXRoZXIuICBNU004OTc0X1ZERENYIHRoZW4Kc3RheXMgcG93ZXJlZCBv
biBhdCB0aGUgbm9taW5hbCBjb3JuZXIgd2hlbiBVU0IgaXMgaWRsZSBvciBzdXNwZW5kZWQsCnBy
ZXZlbnRpbmcgVkREX0NYIGZyb20gc2NhbGluZyBkb3duIHRvIFNWUyBvciByZXRlbnRpb24gdW50
aWwgdW5iaW5kLgoKRW5hYmxpbmcgcnVudGltZSBQTSBpbiBxY29tX2lwcTgwNnhfdXNiX3BoeV9w
cm9iZSgpIHdvdWxkIGxldCB0aGUgUEhZcwpkcm9wIHRoZWlyIHZvdGUgd2hlbiB1bnVzZWQuCgot
LSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIw
MjYxMjE4LW1zbTg5NzQtdXNiMy12NC0wLWM1NzMzMGU1NWI1ZUBvc3MucXVhbGNvbW0uY29tP3Bh
cnQ9MTYKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
