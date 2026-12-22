Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC80606A684
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 04:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lug628py;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlPSqNKm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NRUNWzalG34ayDA5/J1Gt2yfKvk05DHYaU2A+dzKPjU=; b=Lug628pyMTiWx4fbmDZQvdflmK
	rsTOTvndypSgF6mJOgzliLZKUHqsrDq2YqofST5aRo3ZZBZTIRCuVyMRbLSWYF1+j4K+GZuNdAzVI
	/bKplSvoHv729cHy/AIEoNvTUEpgvlQo7i5A3iZvhgodvxOOYveWjxM4Y8aE53mgnkinK0Y0z0S/l
	HPtS2hxYI+dkIH5Doha5IiJii29/XvNevnhsVEIBnDkKO7ajxDf4SW6LzRJ4KcYK7Bju7ckKlkJLi
	F1qD9u8u8r4k0fSIaUzwbZwFJxixBFrkcHeHK3rDeMn0e6/zKFmRVMFBY2Qhst8D4+9s+RNe/F0hI
	bF+5GuhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrRu-00000009f3O-3DZE;
	Tue, 22 Dec 2026 04:26:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrRt-00000009f3F-19x3
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 04:26:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 88BFB403ED;
	Tue, 22 Dec 2026 04:26:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBCA1F000D9;
	Tue, 22 Dec 2026 04:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913563;
	bh=oWgqkhtgmnb72Jpc4j0oMkDmaQ3gscifDgq0Yjs56OE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UlPSqNKmG78xQb22w9m2FB88V007w3b+c9IsJxFi0LoJbFLPkR+vxNN2SzwWtcU3C
	 bT4xcFGrz5NjkJ9EHuC7tqDT6ASxTuugrjkRsqwfBLb/v92LRhJmYQsbXP8YuL7Wt6
	 HRSw5CDSbegvWKXXPowQ7Ee8ygWmGolN1hNdX1FW8UyP0iaS6l1uJ9ehVgt6kKY8C2
	 m3dz7zKriOsenqrsRV48uZvAjaNXAl8vMrxeU5jben1PD+yyjMhDL6znmm5ykG53pj
	 kbkKQU6rFK88XIrowt/RbbkkS6iug3cLu7JDVbmaGfQpX2BvBLNhsZbJFOlpnPcEkS
	 P3m7NZtGcfTFA==
Message-ID: <sashiko-outbox-283761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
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
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 04:26:01 +0000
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
NiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBhcm02NDogZHRzOiBxY29t
OiBjYW1hbm86IG1pc3NpbmcgcnBtaHBkIGJpbmRpbmcgYW5kIGRyaXZlcgogIHN1cHBvcnQKLSBb
SGlnaF0gYXJtNjQ6IGR0czogcWNvbTogY2FtYW5vOiBtaXNzaW5nIHRsbW0gYmluZGluZyBhbmQg
cGluY3RybAogIGRyaXZlcgotIFtIaWdoXSBhcm02NDogZHRzOiBxY29tOiBjYW1hbm86IHJlbW90
ZXByb2NfY2RzcCBsYWNrcyBiaW5kaW5nIGFuZAogIGRyaXZlciBtYXRjaAotIFtNZWRpdW1dIGFy
bTY0OiBkdHM6IHFjb206IGNhbWFubzogYXBwc19zbW11IG1pc3NpbmcgZnJvbSBTTU1VLTUwMAog
IFRMQklWQUwgZXJyYXRhCi0gW0xvd10gYXJtNjQ6IGR0czogcWNvbTogY2FtYW5vOiByZW1vdGVw
cm9jIFBBUyBub2RlcyB2aW9sYXRlIERUCiAgYmluZGluZ3MKLSBbTG93XSBhcm02NDogZHRzOiBx
Y29tOiBjYW1hbm86IGludmFsaWQgdWZzX21lbV9oYyBjb21wYXRpYmxlIGJyZWFrcwogIGR0YnNf
Y2hlY2sKLS0KCmNvbW1pdCBmZGJjMzU3NjQ5ODZiOTZlN2Y0NjAyODEzNDU0ZTM5YzllODMxOWVi
CkF1dGhvcjogQWRpdHlhIENob3VkaHVyeSA8bWFpbEBpbmZlcm5vMDIzMC5pbj4KCmFybTY0OiBk
dHM6IHFjb206IEFkZCBpbml0aWFsIENhbWFubyBkdHNpCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBp
bml0aWFsIGRldmljZXRyZWUgaW5jbHVkZSBmaWxlIGRlc2NyaWJpbmcgdGhlIFF1YWxjb21tCkNh
bWFubyBTb0MsIGluY2x1ZGluZyBDUFVzLCBjYWNoZXMsIGludGVyY29ubmVjdHMsIGNsb2Nrcywg
cG93ZXIgZG9tYWlucywKcmVtb3RlcHJvY3MsIGFuZCBwZXJpcGhlcmFsIGNvbnRyb2xsZXJzLgoK
PiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL2NhbWFuby5kdHNpIGIvYXJj
aC9hcm02NC9ib290L2R0cy9xY29tL2NhbWFuby5kdHNpCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQK
PiBpbmRleCAwMDAwMDAwMDAwMDAwLi4xODA0MjE2MmVkYzczCj4gLS0tIC9kZXYvbnVsbAo+ICsr
KyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9jYW1hbm8uZHRzaQoKWyAuLi4gXQoKPiArCQl1
ZnNfbWVtX2hjOiB1ZnNoY0AxZDg0MDAwIHsKPiArCQkJY29tcGF0aWJsZSA9ICJxY29tLGNhbWFu
by11ZnNoYyIsICJxY29tLG1pbG9zLXVmc2hjIiwKPiArCQkJCSAgICAgInFjb20sdWZzaGMiOwo+
ICsJCQlyZWcgPSA8MHgwIDB4MDFkODQwMDAgMHgwIDB4MzAwMD47CgpbU2V2ZXJpdHk6IExvd10K
RG9lcyB0aGlzIGNvbXBhdGlibGUgbGlzdCBwYXNzIG1ha2UgZHRic19jaGVjaz8KCkRvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvcWNvbSxzYzcxODAtdWZzaGMueWFtbCBzZWxl
Y3RzIHRoaXMKbm9kZSB2aWEgcWNvbSxtaWxvcy11ZnNoYywgYnV0IGRvZXMgbm90IGRvY3VtZW50
IHFjb20sY2FtYW5vLXVmc2hjLCBkb2VzIG5vdAphbGxvdyBwcmVwZW5kaW5nIGFub3RoZXIgY29t
cGF0aWJsZSBhaGVhZCBvZiBxY29tLG1pbG9zLXVmc2hjLCBhbmQgcmVxdWlyZXMKamVkZWMsdWZz
LTIuMCBhcyBhIGZhbGxiYWNrLgoKWyAuLi4gXQoKPiArCQlyZW1vdGVwcm9jX2Fkc3A6IHJlbW90
ZXByb2NAMzAwMDAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAicWNvbSxjYW1hbm8tYWRzcC1wYXMi
LCAicWNvbSxzbTg1NTAtYWRzcC1wYXMiOwo+ICsJCQlyZWcgPSA8MHgwIDB4MDMwMDAwMDAgMHgw
IDB4MTAwMDA+OwoKWyAuLi4gXQoKPiArCQlyZW1vdGVwcm9jX21wc3M6IHJlbW90ZXByb2NANDA4
MDAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAicWNvbSxjYW1hbm8tbXBzcy1wYXMiLCAicWNvbSxt
aWxvcy1tcHNzLXBhcyI7Cj4gKwkJCXJlZyA9IDwweDAgMHgwNDA4MDAwMCAweDAgMHgxMDAwMD47
CgpbIC4uLiBdCgo+ICsJCXJlbW90ZXByb2Nfd3BzczogcmVtb3RlcHJvY0A4YTAwMDAwIHsKPiAr
CQkJY29tcGF0aWJsZSA9ICJxY29tLGNhbWFuby13cHNzLXBhcyIsICJxY29tLG1pbG9zLXdwc3Mt
cGFzIjsKPiArCQkJcmVnID0gPDB4MCAweDA4YTAwMDAwIDB4MCAweDEwMDAwPjsKCltTZXZlcml0
eTogTG93XQpBcmUgdGhlIENhbWFubyBQQVMgY29tcGF0aWJsZXMgZm9yIHJlbW90ZXByb2NfYWRz
cCwgcmVtb3RlcHJvY19tcHNzLCBhbmQKcmVtb3RlcHJvY193cHNzIG1pc3NpbmcgZnJvbSB0aGUg
RFQgYmluZGluZ3M/CgpEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcmVtb3RlcHJv
Yy9xY29tLHNtODU1MC1wYXMueWFtbCBvbWl0cwpxY29tLGNhbWFuby1hZHNwLXBhcyBmcm9tIGJv
dGggY29tcGF0aWJsZSBhbmQgdGhlIDYtaW50ZXJydXB0IGFsbE9mIGJyYW5jaApmb3Igc2h1dGRv
d24tYWNrLiAgU2ltaWxhcmx5LCBxY29tLG1pbG9zLXBhcy55YW1sIGRlZmluZXMgY29tcGF0aWJs
ZSBhcyBhCnNpbmdsZS1zdHJpbmcgZW51bSwgcmVqZWN0aW5nIHRoZSB0d28tZWxlbWVudCBmYWxs
YmFjayBsaXN0cyBhbmQgb21pdHRpbmcKcWNvbSxjYW1hbm8tbXBzcy1wYXMgYW5kIHFjb20sY2Ft
YW5vLXdwc3MtcGFzLCBzbyBhbGwgdGhyZWUgbm9kZXMgZmFpbAptYWtlIGR0YnNfY2hlY2suCgpb
IC4uLiBdCgo+ICsJCXRsbW06IHBpbmN0cmxAZjEwMDAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAi
cWNvbSxjYW1hbm8tdGxtbSI7Cj4gKwkJCXJlZyA9IDwweDAgMHgwZjEwMDAwMCAweDAgMHgzMDAw
MDA+OwoKW1NldmVyaXR5OiBIaWdoXQpJcyBkcml2ZXIgYW5kIGJpbmRpbmcgc3VwcG9ydCBmb3Ig
cWNvbSxjYW1hbm8tdGxtbSBtaXNzaW5nIGZyb20gdGhlIHRyZWU/CgpXaXRoIG5vIGRyaXZlciBt
YXRjaGluZyBxY29tLGNhbWFuby10bG1tIGFuZCBubyBmYWxsYmFjayBjb21wYXRpYmxlLCB0bG1t
Cm5ldmVyIGJpbmRzIGF0IHJ1bnRpbWUsIGxlYXZpbmcgYWxsIHBpbmN0cmwgYW5kIEdQSU8gY29u
c3VtZXJzIHN1Y2ggYXMKdWFydDUsIHNkaGNfMiwgYW5kIHVmc19tZW1faGMgaW4gaW5kZWZpbml0
ZSBwcm9iZSBkZWZlcnJhbC4gIFRoZSBtaXNzaW5nCmJpbmRpbmcgYWxzbyBjYXVzZXMgbWFrZSBk
dGJzX2NoZWNrIHRvIGZhaWwuCgpbIC4uLiBdCgo+ICsJCWFwcHNfc21tdTogaW9tbXVAMTUwMDAw
MDAgewo+ICsJCQljb21wYXRpYmxlID0gInFjb20sY2FtYW5vLXNtbXUtNTAwIiwgInFjb20sc21t
dS01MDAiLAo+ICsJCQkJICAgICAiYXJtLG1tdS01MDAiOwo+ICsJCQlyZWcgPSA8MHgwIDB4MTUw
MDAwMDAgMHgwIDB4MTAwMDAwPjsKCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIHFjb20sY2FtYW5v
LXNtbXUtNTAwIG5lZWQgdG8gYmUgYWRkZWQgdG8gcWNvbV9zbW11XzUwMF90bGJpdmFsX2VycmF0
YVtdCmluIGRyaXZlcnMvaW9tbXUvYXJtL2FybS1zbW11L2FybS1zbW11LXFjb20uYz8KCkFsbCBv
dGhlciBTTTg1NTAtZ2VuZXJhdGlvbiBhbmQgbmV3ZXIgUXVhbGNvbW0gU01NVS01MDAgY29tcGF0
aWJsZXMgYXJlCmxpc3RlZCB0aGVyZSBmb2xsb3dpbmcgY29tbWl0IGUxZmM0N2Q3ZTY2NSAoImlv
bW11L2FybS1zbW11OiBXb3JrIGFyb3VuZApRdWFsY29tbSBTTU1VLTUwMCBUTEJJVkFMIGdyYW51
bGUgaXNzdWUiKS4gIElmIENhbWFubyBzaWxpY29uIHNoYXJlcyB0aGlzCmVycmF0dW0sIG9taXR0
aW5nIGl0IGxlYXZlcyBmb3JjZV9taW5fdGxiaXZhbF9ncmFudWxlIHVuc2V0IGluCmFybV9zbW11
X3RsYl9pbnZfcmFuZ2VfczEoKSwgc28gbGFyZ2UgSU9NTVUgdW5tYXBzIHN1Y2ggYXMKZG1hX2Zy
ZWVfY29oZXJlbnQoKSB3aWxsIGxlYXZlIHN0YWxlIFRMQiBlbnRyaWVzIHBvaW50aW5nIHRvIGZy
ZWVkIHBhZ2VzCmFuZCByaXNrIERNQSB1c2UtYWZ0ZXItZnJlZS4KClsgLi4uIF0KCj4gKwkJCXJw
bWhwZDogcG93ZXItY29udHJvbGxlciB7Cj4gKwkJCQljb21wYXRpYmxlID0gInFjb20sY2FtYW5v
LXJwbWhwZCI7Cj4gKwkJCQkjcG93ZXItZG9tYWluLWNlbGxzID0gPDE+Owo+ICsJCQkJb3BlcmF0
aW5nLXBvaW50cy12MiA9IDwmcnBtaHBkX29wcF90YWJsZT47CgpbU2V2ZXJpdHk6IEhpZ2hdCklz
IHFjb20sY2FtYW5vLXJwbWhwZCBtaXNzaW5nIGZyb20gYm90aCB0aGUgRFQgYmluZGluZyBhbmQg
cnBtaHBkIGRyaXZlcj8KCnFjb20sY2FtYW5vLXJwbWhwZCBpcyBhYnNlbnQgZnJvbQpEb2N1bWVu
dGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcG93ZXIvcWNvbSxycG1wZC55YW1sIGFuZCBmcm9t
CnJwbWhwZF9tYXRjaF90YWJsZVtdIGluIGRyaXZlcnMvcG1kb21haW4vcWNvbS9ycG1ocGQuYywg
d2l0aCBubyBmYWxsYmFjawpjb21wYXRpYmxlLiAgVGhpcyBicmVha3MgbWFrZSBkdGJzX2NoZWNr
IGFuZCBsZWF2ZXMgcnBtaHBkIHVuYm91bmQsIHdoaWNoCmJsb2NrcyBnY2MgKHZpYSBSUE1IUERf
Q1gpIGFuZCBjYXNjYWRlcyBpbmRlZmluaXRlIHByb2JlIGRlZmVycmFsIGFjcm9zcwpkZXBlbmRl
bnQgU29DIHBlcmlwaGVyYWxzLgoKWyAuLi4gXQoKPiArCQlyZW1vdGVwcm9jX2Nkc3A6IHJlbW90
ZXByb2NAMzIzMDAwMDAgewo+ICsJCQljb21wYXRpYmxlID0gInFjb20sY2FtYW5vLWNkc3AtcGFz
IjsKPiArCQkJcmVnID0gPDB4MCAweDMyMzAwMDAwIDB4MCAweDEwMDAwPjsKCltTZXZlcml0eTog
SGlnaF0KQ2FuIHJlbW90ZXByb2NfY2RzcCBiaW5kIHRvIGFueSBkcml2ZXIgd2l0aCBjb21wYXRp
YmxlIHFjb20sY2FtYW5vLWNkc3AtcGFzPwoKcWNvbV9wYXNfb2ZfbWF0Y2hbXSBpbiBkcml2ZXJz
L3JlbW90ZXByb2MvcWNvbV9xNnY1X3Bhcy5jIGhhcyBubyBlbnRyeSBmb3IKcWNvbSxjYW1hbm8t
Y2RzcC1wYXMgYW5kIHRoZXJlIGlzIG5vIGZhbGxiYWNrIGNvbXBhdGlibGUgb3IgRFQgYmluZGlu
ZyBmb3IKaXQsIHNvIENEU1AgbmV2ZXIgcHJvYmVzIGFuZCBtYWtlIGR0YnNfY2hlY2sgZmFpbHMu
ICBCZWNhdXNlIHRoaXMgbm9kZSB1c2VzCnBvd2VyLWRvbWFpbi1uYW1lcyAiY3giIGFuZCAibXhj
Iiwgd2hpY2ggZGlmZmVycyBmcm9tIGJvdGgKbWlsb3NfY2RzcF9yZXNvdXJjZSBhbmQgc204NTUw
X2Nkc3BfcmVzb3VyY2UsIGl0IG5lZWRzIGl0cyBvd24gZHJpdmVyCnJlc291cmNlIGVudHJ5IGFu
ZCBiaW5kaW5nIGRvY3VtZW50YXRpb24uCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6
Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIyLXNtNzU1MC1zb2MtaWQtdjEtdjQtMC02
OTMzM2ZiYzMyMzBAaW5mZXJubzAyMzAuaW4/cGFydD0yMAoKLS0gCmxpbnV4LXBoeSBtYWlsaW5n
IGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
