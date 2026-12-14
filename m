Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F301606A693
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 11:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vcf8P9yu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dj1vaMaz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IN3Tqrc5Da3wpGLlcC0iKZCDopRE+NHlmg4XHGpWkT4=; b=vcf8P9yuSkl2fQEp4eGR8ido0o
	HDVCVsYFCLZDBNyF4irOwhQNfUOtYBYv2fVaJX9zAZh2PIs0EutsPlX++KrTFC2x6bv0aViS73xSl
	gA+eUutXAzTfBU1hCinD6IPxrtQdKC79wRMQlwVfmVFjuVo4t5eyJOUBDxiRX9m6a9X6JeovnffPF
	sNE/hqh8Yro4agN1GcqjaGy5zgKagKPHRMNBN9ZS/OxIx+X+e70OcR0Kp72sJGKOmF3hUKJ3Eau7c
	iICdK+3mjxiBsUmj7b/DQ+TQm5YoZsUt8M1hNHcXkdrQujjDRLhJ+w2a0lOLS9o6eIYXMtVOJ+GQ5
	tN10K2jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4AG-00000007L3x-3hxz;
	Mon, 14 Dec 2026 11:24:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4AF-00000007L3o-3UHC
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 11:24:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 44D6E61CEF;
	Mon, 14 Dec 2026 11:24:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576CF1F00936;
	Mon, 14 Dec 2026 11:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247459;
	bh=LqvgkdCVkoL4RjaWTbizOmt5d8mC3u/1nknD12cgUwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dj1vaMaz/fj5QjpSwrUIZD66TmkvW9Y1h4PtUcU76U2roIkM6GQ/9G2e19q3GwL8m
	 IIxrQ9g8fzOjfpb9o1xaS7hfttC4wElU7+mQEAlAjufb2olJTOtsrpRPaxKiacGcBl
	 e1H3xs6AWaTWwuZW//yOK3JjIARIZ0DrJruYYNnptqGjtTznQ1x8XWFS3A2VfFnQD1
	 F5Ua5n07lY8av5qtuy461LmZ9Z2rv1QrJZlCopk126GATqqobW/0rnIFAuOU+wUH+L
	 CWQ9Y4Ye3Lo+pyxRU9MefVq+X12XBd7b4GoF+vBPnP+oISeiGn5fah2ADAsXABoT6O
	 l8KFwwXdWeYmA==
Message-ID: <sashiko-outbox-268429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 22/22] arm64: dts: qcom: Add OnePlus Nord CE 4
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
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, olteanv@gmail.com
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-22-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-22-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:24:16 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGFybTY0OiBkdHM6IHFj
b206IFBNODAxMCB2ZGQtbDUtc3VwcGx5IHZvbHRhZ2UgYmVsb3cKICB2cmVnX2w1bV8ycDggb3V0
cHV0Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogcWNvbTogUE03NTUwIHZkZC1sMS1zdXBwbHkgbWF4
IHZvbHRhZ2UgYmVsb3cKICB2cmVnX2wxYiBtYXgKLSBbTWVkaXVtXSBhcm02NDogZHRzOiBxY29t
OiBQTTg1NTBWUyBOTERPIHN1cHBsaWVzIHdpcmVkIHRvIHZwaF9wd3IKICBpbnN0ZWFkIG9mIFNN
UFMKLS0KCmNvbW1pdCA5OGM4NDZmN2M5NThiZWE5YTg3ZjgyMzIxOWVmOTEzMGYzMTMyMDYxCkF1
dGhvcjogQWRpdHlhIENob3VkaHVyeSA8bWFpbEBpbmZlcm5vMDIzMC5pbj4KCmFybTY0OiBkdHM6
IHFjb206IEFkZCBPbmVQbHVzIE5vcmQgQ0UgNAoKVGhpcyBjb21taXQgYWRkcyBkZXZpY2V0cmVl
IHN1cHBvcnQgYW5kIHRoZSBNYWtlZmlsZSBlbnRyeSBmb3IgdGhlIE9uZVBsdXMKTm9yZCBDRSA0
IHNtYXJ0cGhvbmUgYmFzZWQgb24gdGhlIFF1YWxjb21tIENhbWFuby9TTTc1NTAgU29DLgoKPiBk
aWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL2NhbWFuby1vbmVwbHVzLWJlbnou
ZHRzIGIvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL2NhbWFuby1vbmVwbHVzLWJlbnouZHRzCj4g
bmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi43Y2ZhOWFmOTFlZGM5
Cj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9jYW1hbm8t
b25lcGx1cy1iZW56LmR0cwoKWyAuLi4gXQoKPiArJmFwcHNfcnNjIHsKPiArCXJlZ3VsYXRvcnMt
MCB7Cj4gKwkJY29tcGF0aWJsZSA9ICJxY29tLHBtNzU1MC1ycG1oLXJlZ3VsYXRvcnMiOwoKWyAu
Li4gXQoKPiArCQl2ZGQtbDEtc3VwcGx5ID0gPCZ2cmVnX3MzYl8wcDg4PjsKClsgLi4uIF0KCj4g
KwkJdnJlZ19sMWI6IGxkbzEgewo+ICsJCQlyZWd1bGF0b3ItbmFtZSA9ICJ2cmVnX2wxYiI7Cj4g
KwkJCXJlZ3VsYXRvci1taW4tbWljcm92b2x0ID0gPDg4MDAwMD47Cj4gKwkJCXJlZ3VsYXRvci1t
YXgtbWljcm92b2x0ID0gPDEyMDAwMDA+Owo+ICsJCQlyZWd1bGF0b3ItaW5pdGlhbC1tb2RlID0g
PFJQTUhfUkVHVUxBVE9SX01PREVfSFBNPjsKPiArCQl9OwoKW1NldmVyaXR5OiBNZWRpdW1dCkNh
biB2cmVnX2wxYiByZWd1bGF0ZSB1cCB0byAxLjIwViB3aGVuIGl0cyBwYXJlbnQgdmRkLWwxLXN1
cHBseSBpcwp2cmVnX3MzYl8wcDg4IChjYXBwZWQgYXQgMS4wNFYpPwoKUE03NTUwIGxkbzEgaXMg
YSBwbWljNV9ubGRvNTE1IGxpbmVhciBzdGVwLWRvd24gTERPIGFuZCBjYW5ub3QgYm9vc3QgYQow
Ljg4Vi0xLjA0ViBpbnB1dCB0byAxLjIwVi4gIElmIHZkZC1sMS1zdXBwbHkgaXMgcGh5c2ljYWxs
eSBmZWQgYnkgYQpoaWdoZXItdm9sdGFnZSBTTVBTLCBlbmFibGluZyB2cmVnX2wxYiB3aWxsIHZv
dGUgb24gdnJlZ19zM2JfMHA4OCBpbnN0ZWFkCm9mIHRoZSByZWFsIHBhcmVudCByYWlsIGFuZCBy
aXNrIGEgYnJvd25vdXQ7IG90aGVyd2lzZSB0aGUgMS4yMFYgbWF4IGlzIHdyb25nLgoKWyAuLi4g
XQoKPiArCXJlZ3VsYXRvcnMtMSB7Cj4gKwkJY29tcGF0aWJsZSA9ICJxY29tLHBtODU1MHZzLXJw
bWgtcmVndWxhdG9ycyI7Cj4gKwkJdmRkLXMxLXN1cHBseSA9IDwmdnBoX3B3cj47Cj4gKwo+ICsJ
CXZkZC1zMy1zdXBwbHkgPSA8JnZwaF9wd3I+Owo+ICsJCXZkZC1zNC1zdXBwbHkgPSA8JnZwaF9w
d3I+Owo+ICsJCXZkZC1zNi1zdXBwbHkgPSA8JnZwaF9wd3I+Owo+ICsJCXZkZC1sMS1zdXBwbHkg
PSA8JnZwaF9wd3I+Owo+ICsJCXFjb20scG1pYy1pZCA9ICJjIjsKClsgLi4uIF0KCj4gKwlyZWd1
bGF0b3JzLTIgewo+ICsJCWNvbXBhdGlibGUgPSAicWNvbSxwbTg1NTB2cy1ycG1oLXJlZ3VsYXRv
cnMiOwo+ICsJCXZkZC1zMS1zdXBwbHkgPSA8JnZwaF9wd3I+Owo+ICsKPiArCQl2ZGQtczMtc3Vw
cGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQtczYtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2
ZGQtbDEtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQtbDItc3VwcGx5ID0gPCZ2cGhfcHdy
PjsKPiArCQl2ZGQtbDMtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQlxY29tLHBtaWMtaWQgPSAi
ZCI7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHZkZC1sMS1zdXBwbHksIHZkZC1sMi1zdXBw
bHksIGFuZCB2ZGQtbDMtc3VwcGx5IG9uIHRoZSBQTTg1NTBWUwpyZWd1bGF0b3JzIGJlIHdpcmVk
IHRvIHRoZWlyIHVwc3RyZWFtIFNNUFMgcmFpbHMgcmF0aGVyIHRoYW4gdnBoX3B3cj8KClBNODU1
MFZTIGxkbzEtbGRvMyBhcmUgcG1pYzVfbmxkbzUxNSBsb3ctdm9sdGFnZSBOTU9TIExET3MuICBX
aXJpbmcgdGhlaXIKc3VwcGxpZXMgdG8gdGhlIGFsd2F5cy1vbiAzLjdWIHZwaF9wd3IgcmFpbCBi
eXBhc3NlcyBlbmFibGUgdm90aW5nIG9uIHRoZWlyCnJlYWwgdXBzdHJlYW0gU01QUyByYWlscywg
cmlza2luZyBhIFVGUyBWQ0NRIGJyb3dub3V0IG9uIHVmc19tZW1faGMKKHZyZWdfbDJkKSBpZiBv
dGhlciBjb25zdW1lcnMgZHJvcCB0aGVpciB2b3RlcyBkdXJpbmcgcnVudGltZSBQTSBvciBzdXNw
ZW5kLgoKWyAuLi4gXQoKPiArCXJlZ3VsYXRvcnMtNCB7Cj4gKwkJY29tcGF0aWJsZSA9ICJxY29t
LHBtODAxMC1ycG1oLXJlZ3VsYXRvcnMiOwo+ICsJCXZkZC1sMS1sMi1zdXBwbHkgPSA8JnZyZWdf
czFiXzFwOD47Cj4gKwo+ICsJCXZkZC1sMy1sNC1zdXBwbHkgPSA8JnZyZWdfYm9iMT47Cj4gKwkJ
dmRkLWw1LXN1cHBseSA9IDwmdnJlZ19zMWJfMXA4PjsKPiArCQl2ZGQtbDYtc3VwcGx5ID0gPCZ2
cmVnX2JvYjE+Owo+ICsJCXZkZC1sNy1zdXBwbHkgPSA8JnZyZWdfYm9iMT47Cj4gKwkJcWNvbSxw
bWljLWlkID0gIm0iOwoKWyAuLi4gXQoKPiArCQl2cmVnX2w1bV8ycDg6IGxkbzUgewo+ICsJCQly
ZWd1bGF0b3ItbmFtZSA9ICJ2cmVnX2w1bV8ycDgiOwo+ICsJCQlyZWd1bGF0b3ItbWluLW1pY3Jv
dm9sdCA9IDwyNzAwMDAwPjsKPiArCQkJcmVndWxhdG9yLW1heC1taWNyb3ZvbHQgPSA8MjkwMDAw
MD47Cj4gKwkJCXJlZ3VsYXRvci1pbml0aWFsLW1vZGUgPSA8UlBNSF9SRUdVTEFUT1JfTU9ERV9I
UE0+Owo+ICsJCX07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHZyZWdfbDVtXzJwOCBvdXRwdXQg
Mi43MFYtMi45MFYgd2hlbiB2ZGQtbDUtc3VwcGx5IGlzIHdpcmVkIHRvCnZyZWdfczFiXzFwOCAo
MS44MFYtMi4wNFYpPwoKUE04MDEwIGxkbzUgaXMgYSBwbWljNV9wbGRvNTAyIGxpbmVhciBzdGVw
LWRvd24gTERPIGFuZCBjYW5ub3QgYm9vc3QgYQoxLjgwVi0yLjA0ViBpbnB1dCB0byAyLjhWLiAg
RW5hYmxpbmcgdnJlZ19sNW1fMnA4IHdpbGwgdm90ZSBvbiB2cmVnX3MxYl8xcDgKaW5zdGVhZCBv
ZiBhID49My4wViBzdXBwbHkgc3VjaCBhcyB2cmVnX2JvYjEgKGxpa2UgbGRvMy80LzYvNyksIHJp
c2tpbmcgYQpyYWlsIGJyb3dub3V0IHdoZW4gdnJlZ19ib2IxIGhhcyBubyBvdGhlciBhY3RpdmUg
Y29uc3VtZXJzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC8yMDI2MTIxNC1zbTc1NTAtc29jLWlkLXYxLXYyLTAtMDVjZjE1N2JmNDU0QGlu
ZmVybm8wMjMwLmluP3BhcnQ9MjIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBo
eUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXBoeQo=
