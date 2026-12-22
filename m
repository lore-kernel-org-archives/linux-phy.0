Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13663606A693
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 04:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tBr4Lsy5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrAJ3VXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FgrengJ0Y+iHy8Vmg8J7//6Pw01LAzA1Fj0EoPbQxVI=; b=tBr4Lsy5LZJElMSuzeX3O46NAh
	xjcAD6bb3DxtFphFRhz2sSylx4FC2+TRMNc1/jBMK+OPn6dK8Okwr3qXojQXdWvFb1uCRE2CtUQ8p
	iFuZ30gdCHXUMim8A6UfU5YXckcQ6DExDNa4c6cMeEQpzHoyqQX1i/fTz2vHcgUfgyl8HzvesH80M
	rNPmYGPShP6XWKPoH4Jcc2a9klfc1zQhljrewtvEMQH2DQbiX8IijFdJ/x4euJeCLnZoy8xlv3CBA
	15pVnuB0kl2cvZNaZ/5yuWkXa61F9qogWV2B6kDCTN8vR35C2Y0oqYr/d6xq1GExzS+pRzEY6uVXA
	rHYzcAeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrNJ-00000009eSj-3Qjl;
	Tue, 22 Dec 2026 04:21:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrNI-00000009eSa-128n
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 04:21:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 647CC609F6;
	Tue, 22 Dec 2026 04:21:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44F7B1F000D9;
	Tue, 22 Dec 2026 04:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913279;
	bh=B7xsaYuwYZB/yVogFUWiug3oesm7ReXLOWWqoBkw8CQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HrAJ3VXaWI95MMmlufFRGXbWVAykSr9W6VNmwxf4WYd1+/RMch9TS5VwSq/QFvIpW
	 tklBu/QjNubJZxZRZAMTbcHLFhmCgjl7cNPVIcmbNamrRt0ZOEozrWQbp4ZAw0HjLq
	 7DcpLA1PbWAv8pWMoSigife28TMy/dr5M2GhaA55yHk68yDKDzIcCdmypw31/vJCkE
	 jbcg022wb2XfZHmg7r8XCTrGJeS2cIlt5lFDHI9/8cVIJKGZyiYhsHw5KRh2ajpALQ
	 iUDg3glBmyKNC+iYqnimXQI0n2ptgVarDqm6mgqY+ViCdqds2//85rrL0xCUKlTjS+
	 R22ZMPz+UfAEA==
Message-ID: <sashiko-outbox-283758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/21] arm64: dts: qcom: Add OnePlus Nord CE 4
To: "Aditya Choudhury" <mail@inferno0230.in>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Vinod
 Koul" <vkoul@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Radu Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Jassi
 Brar" <jassisinghbrar@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Amit
 Kucheria" <amitk@kernel.org>, "Thara Gopinath" <thara.gopinath@gmail.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Zhang
 Rui" <rui.zhang@intel.com>, "Lukasz Luba" <lukasz.luba@arm.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Robert
 Marko" <robimarko@gmail.com>, "Guru Das Srinagesh" <linux@gurudas.dev>, "Viresh
 Kumar" <viresh.kumar@linaro.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <quic_wcheng@quicinc.com>, "Frank Li" <Frank.Li@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Georgi
 Djakov" <djakov@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, "Konrad
 Dybcio" <konrad.dybcio@oss.qualcomm.com>, olteanv@gmail.com
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-21-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-21-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 04:21:16 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGFybTY0OiBkdHM6IHFj
b206IFBNODAxMCB2ZGQtbDUtc3VwcGx5IGJlbG93IHZyZWdfbDVtXzJwOAogIG91dHB1dAotIFtN
ZWRpdW1dIGFybTY0OiBkdHM6IHFjb206IFBNNzU1MCB2ZGQtbDEtc3VwcGx5IG1heCBiZWxvdyB2
cmVnX2wxYiBtYXgKLSBbTWVkaXVtXSBhcm02NDogZHRzOiBxY29tOiBQTTg1NTBWUyBOTERPIHN1
cHBsaWVzIHdpcmVkIHRvIHZwaF9wd3IKLS0KCmNvbW1pdCAzZDQ1YTBlYTI2ZDg4YTM0NGE0ZmMx
MWQyMzQzOTlmNTk4OTVlZmRlCkF1dGhvcjogQWRpdHlhIENob3VkaHVyeSA8bWFpbEBpbmZlcm5v
MDIzMC5pbj4KCmFybTY0OiBkdHM6IHFjb206IEFkZCBPbmVQbHVzIE5vcmQgQ0UgNAoKVGhpcyBj
b21taXQgYWRkcyB0aGUgZGV2aWNldHJlZSBmb3IgdGhlIE9uZVBsdXMgTm9yZCBDRSA0IChDUEgy
NjEzLApjb2RlbmFtZSBiZW56KSBzbWFydHBob25lIGJhc2VkIG9uIHRoZSBDYW1hbm8vU003NTUw
IFNvQy4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9jYW1hbm8tb25l
cGx1cy1iZW56LmR0cyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9jYW1hbm8tb25lcGx1cy1i
ZW56LmR0cwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uNWJh
Nzg4OTY3YmY4YQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fj
b20vY2FtYW5vLW9uZXBsdXMtYmVuei5kdHMKPiBAQCAtMCwwICsxLDY4MSBAQAoKWyAuLi4gXQoK
PiArJmFwcHNfcnNjIHsKPiArCXJlZ3VsYXRvcnMtMCB7Cj4gKwkJY29tcGF0aWJsZSA9ICJxY29t
LHBtNzU1MC1ycG1oLXJlZ3VsYXRvcnMiOwo+ICsJCXZkZC1zMS1zdXBwbHkgPSA8JnZwaF9wd3I+
Owo+ICsKPiArCQl2ZGQtczItc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQtczMtc3VwcGx5
ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQtczQtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQt
czUtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQtczYtc3VwcGx5ID0gPCZ2cGhfcHdyPjsK
PiArCQl2ZGQtbDEtc3VwcGx5ID0gPCZ2cmVnX3MzYl8wcDg4PjsKClsgLi4uIF0KCj4gKwkJdnJl
Z19sMWI6IGxkbzEgewo+ICsJCQlyZWd1bGF0b3ItbmFtZSA9ICJ2cmVnX2wxYiI7Cj4gKwkJCXJl
Z3VsYXRvci1taW4tbWljcm92b2x0ID0gPDg4MDAwMD47Cj4gKwkJCXJlZ3VsYXRvci1tYXgtbWlj
cm92b2x0ID0gPDEyMDAwMDA+Owo+ICsJCQlyZWd1bGF0b3ItaW5pdGlhbC1tb2RlID0gPFJQTUhf
UkVHVUxBVE9SX01PREVfSFBNPjsKPiArCQl9OwoKWyAuLi4gXQoKPiArCQl2cmVnX3MzYl8wcDg4
OiBzbXBzMyB7Cj4gKwkJCXJlZ3VsYXRvci1uYW1lID0gInZyZWdfczNiXzBwODgiOwo+ICsJCQly
ZWd1bGF0b3ItbWluLW1pY3Jvdm9sdCA9IDw4ODAwMDA+Owo+ICsJCQlyZWd1bGF0b3ItbWF4LW1p
Y3Jvdm9sdCA9IDwxMDQwMDAwPjsKPiArCQkJcmVndWxhdG9yLWluaXRpYWwtbW9kZSA9IDxSUE1I
X1JFR1VMQVRPUl9NT0RFX0FVVE8+Owo+ICsJCX07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KSXMgdmRk
LWwxLXN1cHBseSBmb3IgUE03NTUwIGxkbzEgd2lyZWQgdG8gdGhlIHJpZ2h0IHBhcmVudCByYWls
LCBvciBpcyB0aGUKdnJlZ19sMWIgdm9sdGFnZSByYW5nZSB0b28gaGlnaD8KClBNNzU1MCBsZG8x
IGlzIGEgbGluZWFyIHN0ZXAtZG93biByZWd1bGF0b3IgKHBtaWM1X25sZG81MTUpLCBzbyBpdCBj
YW5ub3QKZGVsaXZlciB1cCB0byAxLjIwIFYgZnJvbSB2cmVnX3MzYl8wcDg4LCB3aGljaCBpcyBj
YXBwZWQgYXQgMS4wNCBWLiAgSWYKbGRvMSBpcyBwaHlzaWNhbGx5IHN1cHBsaWVkIGJ5IGEgaGln
aGVyLXZvbHRhZ2UgU01QUywgZW5hYmxpbmcgdnJlZ19sMWIKd2lsbCB2b3RlIG9uIHZyZWdfczNi
XzBwODggaW5zdGVhZCBvZiBpdHMgcmVhbCBwYXJlbnQgYW5kIHJpc2sgYSBicm93bm91dC4KClsg
Li4uIF0KCj4gKwlyZWd1bGF0b3JzLTEgewo+ICsJCWNvbXBhdGlibGUgPSAicWNvbSxwbTg1NTB2
cy1ycG1oLXJlZ3VsYXRvcnMiOwo+ICsJCXZkZC1zMS1zdXBwbHkgPSA8JnZwaF9wd3I+Owo+ICsK
PiArCQl2ZGQtczMtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQtczQtc3VwcGx5ID0gPCZ2
cGhfcHdyPjsKPiArCQl2ZGQtczYtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQtbDEtc3Vw
cGx5ID0gPCZ2cGhfcHdyPjsKPiArCQlxY29tLHBtaWMtaWQgPSAiYyI7CgpbIC4uLiBdCgo+ICsJ
cmVndWxhdG9ycy0yIHsKPiArCQljb21wYXRpYmxlID0gInFjb20scG04NTUwdnMtcnBtaC1yZWd1
bGF0b3JzIjsKPiArCQl2ZGQtczEtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCj4gKwkJdmRkLXMz
LXN1cHBseSA9IDwmdnBoX3B3cj47Cj4gKwkJdmRkLXM2LXN1cHBseSA9IDwmdnBoX3B3cj47Cj4g
KwkJdmRkLWwxLXN1cHBseSA9IDwmdnBoX3B3cj47Cj4gKwkJdmRkLWwyLXN1cHBseSA9IDwmdnBo
X3B3cj47Cj4gKwkJdmRkLWwzLXN1cHBseSA9IDwmdnBoX3B3cj47Cj4gKwkJcWNvbSxwbWljLWlk
ID0gImQiOwoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCB0aGUgUE04NTUwVlMgdmRkLWwxL2wy
L2wzLXN1cHBseSBwcm9wZXJ0aWVzIHBvaW50IHRvIHRoZWlyIHVwc3RyZWFtCmxvdy12b2x0YWdl
IFNNUFMgcmFpbHMgaW5zdGVhZCBvZiB2cGhfcHdyPwoKUE04NTUwVlMgbGRvMSwgbGRvMiwgYW5k
IGxkbzMgYXJlIGxvdy12b2x0YWdlIE5NT1MgTERPcyAocG1pYzVfbmxkbzUxNSkuClBvaW50aW5n
IHRoZW0gdG8gdGhlIGZpeGVkIGFsd2F5cy1vbiAzLjcgViB2cGhfcHdyIHJhaWwga2VlcHMgdGhl
CnJlZ3VsYXRvciBmcmFtZXdvcmsgZnJvbSB2b3Rpbmcgb24gdGhlIHJlYWwgdXBzdHJlYW0gU01Q
UyB3aGVuIHVmc19tZW1faGMKZW5hYmxlcyB2cmVnX2wyZCwgcmlza2luZyBVRlMgVkNDUSBicm93
bm91dCBvbiB1bnVzZWQtcmVndWxhdG9yIGNsZWFudXAuCgpbIC4uLiBdCgo+ICsJcmVndWxhdG9y
cy00IHsKPiArCQljb21wYXRpYmxlID0gInFjb20scG04MDEwLXJwbWgtcmVndWxhdG9ycyI7Cj4g
KwkJdmRkLWwxLWwyLXN1cHBseSA9IDwmdnJlZ19zMWJfMXA4PjsKPiArCj4gKwkJdmRkLWwzLWw0
LXN1cHBseSA9IDwmdnJlZ19ib2IxPjsKPiArCQl2ZGQtbDUtc3VwcGx5ID0gPCZ2cmVnX3MxYl8x
cDg+Owo+ICsJCXZkZC1sNi1zdXBwbHkgPSA8JnZyZWdfYm9iMT47Cj4gKwkJdmRkLWw3LXN1cHBs
eSA9IDwmdnJlZ19ib2IxPjsKPiArCQlxY29tLHBtaWMtaWQgPSAibSI7CgpbIC4uLiBdCgo+ICsJ
CXZyZWdfbDVtXzJwODogbGRvNSB7Cj4gKwkJCXJlZ3VsYXRvci1uYW1lID0gInZyZWdfbDVtXzJw
OCI7Cj4gKwkJCXJlZ3VsYXRvci1taW4tbWljcm92b2x0ID0gPDI3MDAwMDA+Owo+ICsJCQlyZWd1
bGF0b3ItbWF4LW1pY3Jvdm9sdCA9IDwyOTAwMDAwPjsKPiArCQkJcmVndWxhdG9yLWluaXRpYWwt
bW9kZSA9IDxSUE1IX1JFR1VMQVRPUl9NT0RFX0hQTT47Cj4gKwkJfTsKCltTZXZlcml0eTogTWVk
aXVtXQpDYW4gdnJlZ19zMWJfMXA4IHN1cHBseSBQTTgwMTAgbGRvNSB3aGVuIHZyZWdfbDVtXzJw
OCBpcyBjb25maWd1cmVkIGZvcgoyLjcwIFYgdG8gMi45MCBWPwoKdnJlZ19zMWJfMXA4IGlzIGNh
cHBlZCBhdCAyLjA0IFYsIGFuZCBQTTgwMTAgbGRvNSBpcyBhIGxpbmVhciBzdGVwLWRvd24KcmVn
dWxhdG9yIChwbWljNV9wbGRvNTAyKSB0aGF0IGNhbm5vdCBib29zdCBpdHMgaW5wdXQuICBMaWtl
IHRoZSBvdGhlcgoyLjggViBQTTgwMTAgTERPcywgdmRkLWw1LXN1cHBseSBsaWtlbHkgbmVlZHMg
YSBoaWdoZXItdm9sdGFnZSBwYXJlbnQgc3VjaAphcyB2cmVnX2JvYjEsIG9yIGVuYWJsaW5nIHZy
ZWdfbDVtXzJwOCB3aWxsIHZvdGUgb24gdGhlIHdyb25nIHN1cHBseSByYWlsLgoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMi1z
bTc1NTAtc29jLWlkLXYxLXY0LTAtNjkzMzNmYmMzMjMwQGluZmVybm8wMjMwLmluP3BhcnQ9MjEK
Ci0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
