Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07DC606A31D
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PGKjHfqW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol5KbgdD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O7dnLlAgzCOhsorsZ4yyFP2LAMSXecevEbAm/4QRKQs=; b=PGKjHfqW1cEHYzkDwd6+Qe17ZP
	l5UdV01bSMlaHBQvMi6b8l2yBN7qIcrkS54VPkFj+RizckRqrFJWP51FckVLVjilM0Gp5lJffvMhv
	sdXuQOwECsdBsyuUXLiJR3ARxqT3luCoAr0bM8FNYDL1Nq1Y2/wfXKr5/muZcQ9BIimfYfXs7gAFd
	6MWWvSgRwHVDpm2pv/1eL3SSYHErAZFcN3s/46rMNy0X41Dqv5xPMAYvud/22gZCHN3xQY9pdz3BT
	lfBJkSVKNTHZSutFZhb8z/Ci7wZwh50rW/LBY6V6gqDQ/AFxCo5VKkUgbWEeaf7VXxPQF8tzuiTE0
	azgdayRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddEd-0000000BykU-0pl4;
	Wed, 16 Dec 2026 00:51:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddEc-0000000BykC-0E9t
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:51:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 638D062641;
	Wed, 16 Dec 2026 00:51:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4E21F00936;
	Wed, 16 Dec 2026 00:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382269;
	bh=V3SmFMfQYcSA8mxZn+fdzmX351VUbe+N+/LCg4Pi1gc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ol5KbgdDn8Mov/Y8cWVw9egvOWrBxpPVGizHlBnrDJU6v8NCUxCoKEsCJJD3vO/nW
	 ozTEonDt9XgAkaSQM8iLRZyrxzVUICVRu37Zqo4aLUAVAQg3b5HeiOipC3WP3kYv/E
	 GRNWaIKbCctS389aepoF3tuMOirQNL5oxfQlriqt2tfOcu1ueurGYqfnstn1YGmIEc
	 zx0V1zItwgjXhx4nOl80hyBztSZCFsh+JevqDifXr3mr/nAlaEYVb7FzRaL2fdbKaa
	 U3MRcfRxwH2L26TlUL5TU33Knm4eGpWJ07Ce427rfCsbf8ugtfBAwM3M+mKddNE3UF
	 4Z4EQSPeb2XOg==
Message-ID: <sashiko-outbox-271736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 18/18] ARM: dts: qcom: apq8074-dragonboard: enable
 the USB3 host
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:51:08 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIEFSTTogZHRzOiBxY29t
OiBtaXNzaW5nIHJlZ3VsYXRvci1hbGxvdy1zZXQtbG9hZCBvbiBwbTg5NDEgbDYKICBhbmQgbDI0
Ci0gW01lZGl1bV0gYXJtOiBkdHM6IHFjb206IG1pc3NpbmcgcGluY3RybCBjb25maWcgZm9yIFBN
ODk0MSBVU0IzIHJlc2V0CiAgR1BJT3MKLS0KCmNvbW1pdCA4MDE4YjMxODQ4ZGY1NTVhNDllMzk4
Yjc0NGM1ZTc3NTQ2ZDc4ZmZjCkF1dGhvcjogRG1pdHJ5IEJhcnlzaGtvdiA8ZG1pdHJ5LmJhcnlz
aGtvdkBvc3MucXVhbGNvbW0uY29tPgoKQVJNOiBkdHM6IHFjb206IGFwcTgwNzQtZHJhZ29uYm9h
cmQ6IGVuYWJsZSB0aGUgVVNCMyBob3N0CgpUaGlzIGNvbW1pdCBlbmFibGVzIHRoZSBVU0IzIERX
QzMgY29udHJvbGxlciBpbiBob3N0IG1vZGUgYWxvbmcgd2l0aCBpdHMKSFMgYW5kIFNTIFBIWXMs
IGFuZCBkZXNjcmliZXMgdGhlIG9uYm9hcmQgVFVTQjgwNDBBIGh1YiwgUEwyNzc1IFVTQi1TQVRB
CmJyaWRnZSwgQVg4ODE3OSBHYkUgY29udHJvbGxlciwgYW5kIFR5cGUtQSBjb25uZWN0b3JzLgoK
PiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm0vYm9vdC9kdHMvcWNvbS9xY29tLWFwcTgwNzQtZHJhZ29u
Ym9hcmQuZHRzIGIvYXJjaC9hcm0vYm9vdC9kdHMvcWNvbS9xY29tLWFwcTgwNzQtZHJhZ29uYm9h
cmQuZHRzCj4gaW5kZXggZDNhZTZjNmE2ZjgzZS4uZDI3MmRiZmM4NWM3YyAxMDA2NDQKPiAtLS0g
YS9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tYXBxODA3NC1kcmFnb25ib2FyZC5kdHMKPiAr
KysgYi9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tYXBxODA3NC1kcmFnb25ib2FyZC5kdHMK
ClsgLi4uIF0KCj4gQEAgLTQ3NywzICs1MzYsMTAyIEBAICZ1c2JfaHMyX3BoeSB7Cj4gIAlleHRj
b24gPSA8JnNtYmI+Owo+ICAJcWNvbSxpbml0LXNlcSA9IC9iaXRzLyA4IDwweDEgMHg2Mz47Cj4g
IH07Cj4gKwo+ICsmdXNiMyB7Cj4gKwlkcl9tb2RlID0gImhvc3QiOwo+ICsKPiArCSNhZGRyZXNz
LWNlbGxzID0gPDE+Owo+ICsJI3NpemUtY2VsbHMgPSA8MD47Cj4gKwo+ICsJc3RhdHVzID0gIm9r
YXkiOwo+ICsKPiArCS8qIFRJIFRVU0I4MDQwQSBmb3VyIHBvcnQgaHViICovCj4gKwlodWJfMl8w
OiBodWJAMSB7Cj4gKwkJY29tcGF0aWJsZSA9ICJ1c2I0NTEsODA0MyI7Cj4gKwkJcmVnID0gPDE+
Owo+ICsJCXBlZXItaHViID0gPCZodWJfM18wPjsKPiArCQlyZXNldC1ncGlvcyA9IDwmcG04OTQx
X2dwaW9zIDYgR1BJT19BQ1RJVkVfTE9XPjsKPiArCQl2ZGQtc3VwcGx5ID0gPCZwd3JfY18zcDM+
OwoKWyAuLi4gXQoKPiArCWh1Yl8zXzA6IGh1YkAyIHsKPiArCQljb21wYXRpYmxlID0gInVzYjQ1
MSw4MDQxIjsKPiArCQlyZWcgPSA8Mj47Cj4gKwkJcGVlci1odWIgPSA8Jmh1Yl8yXzA+Owo+ICsJ
CXJlc2V0LWdwaW9zID0gPCZwbTg5NDFfZ3Bpb3MgNiBHUElPX0FDVElWRV9MT1c+Owo+ICsJCXZk
ZC1zdXBwbHkgPSA8JnB3cl9jXzNwMz47Cj4gKwkJI2FkZHJlc3MtY2VsbHMgPSA8MT47Cj4gKwkJ
I3NpemUtY2VsbHMgPSA8MD47Cj4gKwo+ICsJCS8qIFByb2xpZmljIFBMMjc3NSBVU0ItU0FUQSBi
cmlkZ2Ugb24gdGhlIEROMCBwb3J0ICovCj4gKwkJZGV2aWNlQDEgewo+ICsJCQljb21wYXRpYmxl
ID0gInVzYjY3YiwyNzc1IjsKPiArCQkJcmVnID0gPDE+Owo+ICsJCQlyZXNldC1ncGlvcyA9IDwm
cG04OTQxX2dwaW9zIDEwIEdQSU9fQUNUSVZFX0xPVz47Cj4gKwkJCXZkZC1zdXBwbHkgPSA8JnB3
cl9jXzNwMz47Cj4gKwkJfTsKPiArCj4gKwkJLyogQVNJWCBBWDg4MTc5IFVTQi1HYkUgY29udHJv
bGxlciBvbiB0aGUgRE4yIHBvcnQgKi8KPiArCQlldGhlcm5ldEAzIHsKPiArCQkJY29tcGF0aWJs
ZSA9ICJ1c2JiOTUsMTc5MCI7Cj4gKwkJCXJlZyA9IDwzPjsKPiArCQkJcmVzZXQtZ3Bpb3MgPSA8
JnBtODk0MV9ncGlvcyA5IEdQSU9fQUNUSVZFX0xPVz47Cj4gKwkJCXZkZC1zdXBwbHkgPSA8JnB3
cl9jXzNwMz47Cj4gKwkJfTsKCltTZXZlcml0eTogTWVkaXVtXQpEbyBQTTg5NDEgR1BJT3MgNiwg
OSwgYW5kIDEwIG5lZWQgcGluY3RybCBjb25maWd1cmF0aW9uIHVuZGVyICZwbTg5NDFfZ3Bpb3M/
CgpJbiBkcml2ZXJzL3BpbmN0cmwvcWNvbS9waW5jdHJsLXNwbWktZ3Bpby5jLCBwbWljX2dwaW9f
cGlubXV4X29wcyBkb2VzIG5vdAppbXBsZW1lbnQgLmdwaW9fcmVxdWVzdF9lbmFibGUsIGFuZCBw
bWljX2dwaW9fZGlyZWN0aW9uX291dHB1dCgpIG9ubHkKdXBkYXRlcyBpbnB1dCBlbmFibGUgYW5k
IG91dHB1dCBsZXZlbC4gIFRoZSBmdW5jdGlvbiwgcG93ZXIgc291cmNlLCBwdWxsCmJpYXMsIGJ1
ZmZlciB0eXBlLCBhbmQgZHJpdmUgc3RyZW5ndGggcmVtYWluIGF0IHdoYXRldmVyIHZhbHVlcwpw
bWljX2dwaW9fcG9wdWxhdGUoKSByZWFkIGZyb20gaGFyZHdhcmUgYXQgYm9vdC4KCklmIFBNODk0
MSBQT1Igb3IgdGhlIGJvb3Rsb2FkZXIgbGVhdmVzIGFuIGFsdGVybmF0ZSBmdW5jdGlvbiAoc3Vj
aCBhcwpLWVBEX0RSViBvbiBHUElPcyA5IGFuZCAxMCksIHplcm8gZHJpdmUgc3RyZW5ndGgsIG9y
IHRoZSB3cm9uZyBwb3dlci1zb3VyY2UKcmFpbCwgdGhlc2UgcmVzZXQgbGluZXMgY291bGQgZmFp
bCB0byBkcml2ZSBwcm9wZXJseSBvciBiZSBkcml2ZW4gYXQgdGhlCndyb25nIHZvbHRhZ2UsIGJy
ZWFraW5nIGJyaW5nLXVwIG9mIHRoZSBodWIsIFNBVEEgYnJpZGdlLCBvciBFdGhlcm5ldApjb250
cm9sbGVyLgoKWyAuLi4gXQoKPiArJnVzYjNfaHNfcGh5IHsKPiArCXZkZGExcDgtc3VwcGx5ID0g
PCZwbTg5NDFfbDY+Owo+ICsJdmRkYTNwMy1zdXBwbHkgPSA8JnBtODk0MV9sMjQ+Owo+ICsKPiAr
CXN0YXR1cyA9ICJva2F5IjsKPiArfTsKPiArCj4gKyZ1c2IzX3NzX3BoeSB7Cj4gKwl2ZGRhMXA4
LXN1cHBseSA9IDwmcG04OTQxX2w2PjsKPiArCj4gKwlzdGF0dXMgPSAib2theSI7Cj4gK307Cgpb
U2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHBtODk0MV9sNiBhbmQgcG04OTQxX2wyNCBzZXQgcmVn
dWxhdG9yLWFsbG93LXNldC1sb2FkIHNvIHRoZSBVU0IzClBIWSBsb2FkIHZvdGVzIHRha2UgZWZm
ZWN0PwoKQ29tbWl0ICJwaHk6IHFjb20taXBxODA2eC11c2I6IGVuYWJsZSB0aGUgTVNNODk3NCBQ
SFkgc3VwcGxpZXMiIGFkZGVkCmluaXRfbG9hZF91QSB2YWx1ZXMgZm9yIHRoZXNlIFBIWXMgKDQy
IG1BIGNvbWJpbmVkIG9uIHZkZGExcDggYW5kIDE2IG1BIG9uCnZkZGEzcDMpLiAgV2l0aG91dCBy
ZWd1bGF0b3ItYWxsb3ctc2V0LWxvYWQgb24gcG04OTQxX2w2IGFuZCBwbTg5NDFfbDI0LApvZl9n
ZXRfcmVndWxhdGlvbl9jb25zdHJhaW50cygpIGxlYXZlcyBSRUdVTEFUT1JfQ0hBTkdFX0RSTVMg
dW5zZXQgYW5kCmRybXNfdUFfdXBkYXRlKCkgcmV0dXJucyAwIHdpdGhvdXQgY2FsbGluZyBycG1f
cmVnX3NldF9sb2FkKCkuCgpBcyBhIHJlc3VsdCwgcnBtX3JlZ193cml0ZV9hY3RpdmUoKSBuZXZl
ciBzZW5kcyBSUE1fS0VZX01BIHZvdGVzIHRvIFJQTSwKbGVhdmluZyB0aGUgUEhZcyBhdCByaXNr
IG9mIExvdy1Qb3dlciBNb2RlIHZvbHRhZ2UgZHJvb3Agb3IgaW5zdGFiaWxpdHkgb24KdGhlc2Ug
cmFpbHMgd2hlbiBhY3RpdmUuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE2LW1zbTg5NzQtdXNiMy12My0wLTIyZjQyNDE1NWM1
OEBvc3MucXVhbGNvbW0uY29tP3BhcnQ9MTgKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0Cmxp
bnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
