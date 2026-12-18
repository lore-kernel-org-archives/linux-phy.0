Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A31606A338
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FAk0AWfZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAemPaEw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pdpihvw8EarAqLrjPjQpZBlXsj/N6PUN73kLqqiqFIE=; b=FAk0AWfZlxoYyhdiheYQ8X7eiG
	FQFbr7DKqfiz65XQyn/0KrsUQ8oFifA6mqsfOpYlzCGunOp7qMYK49BnfRbSCXwH3nf3vjUeDx/ag
	TnlXZccqb6n/xze5328ZLzT2uy1QWzDTgDzIgiRSjOvXLsevHBOmA9JzmdZ/nVJPrAYr1xkCmDpXv
	6exLMyn1Axrftqi2pI5ECvXdATC+65FfL/Ro7KTkZVKaCXP3HSmZYEFGIcIOVkTCdxbAtCL7PjWP2
	2lTdQ8RKYFOkfDncFoduPDbMiFWMgs9f6e64nXwjKol8xqbUFyaZCmSv0qRp0ItFaVxMNSL1TOwtG
	uhOMLTPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXKf-00000002RkV-3hqo;
	Fri, 18 Dec 2026 12:45:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXKe-00000002Rjk-3J2O
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:45:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E5DAB6274B;
	Fri, 18 Dec 2026 12:45:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C7C1F000D9;
	Fri, 18 Dec 2026 12:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597907;
	bh=tE6qQi1qOKozt/8/5R6ifIn99NWrWHsfvytI65TiKCY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gAemPaEwJDA/RzFiMY0b/W1wuIy/iyhltGAwqt5Bhf9f6Uhm9SY62F7Go1UkIrcIr
	 xOEjnnW+wuBJBOH9/iqXqmmyhfM20TjzGg4vpuC0nx3USW2rSMUjcYBcKz0Z+fjCTP
	 ozKG5P2ezXED57DJAVMOlx7SN8lZmg1/sGW7f2mCtZyTQXxmvwuBA8ML4ZH5nGTUb5
	 2r/J3W3zqlMQ+9tq0zI+Owh9XjzXPMSUrae+j2rjVo681cJpLmWd8HKeoz3scTKViW
	 abv8sX8IXW1/sv/KuBIEI77NjKbFlYzx93BEXSd4A/iPcJwy/zJfwZot4n3x31LQ4P
	 7iylFWwRpzvRg==
Message-ID: <sashiko-outbox-277651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 22/23] arm64: dts: qcom: Add initial Camano dtsi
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:45:04 +0000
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
NiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBhcm02NDogZHRzOiBxY29t
OiBjYW1hbm86IG1pc3NpbmcgcnBtaHBkIGJpbmRpbmcgYW5kIGRyaXZlcgogIHN1cHBvcnQKLSBb
SGlnaF0gYXJtNjQ6IGR0czogcWNvbTogY2FtYW5vOiBtaXNzaW5nIHRsbW0gYmluZGluZyBhbmQg
cGluY3RybAogIGRyaXZlcgotIFtIaWdoXSBhcm02NDogZHRzOiBxY29tOiBjYW1hbm86IHJlbW90
ZXByb2NfY2RzcCBsYWNrcyBkcml2ZXIgbWF0Y2gKICBhbmQgYmluZGluZwotIFtNZWRpdW1dIGFy
bTY0OiBkdHM6IHFjb206IGNhbWFubzogcmVtb3RlcHJvYyBQQVMgbm9kZXMgdmlvbGF0ZSBEVAog
IGJpbmRpbmdzCi0gW01lZGl1bV0gYXJtNjQ6IGR0czogcWNvbTogY2FtYW5vOiB0c2VucyB1cGxv
dyBJUlFzIGJ5cGFzcyBQREMgd2FrZXVwCiAgY29udHJvbGxlcgotIFtMb3ddIGFybTY0OiBkdHM6
IHFjb206IGNhbWFubzogaW52YWxpZCB1ZnNfbWVtX2hjIGNvbXBhdGlibGUgYnJlYWtzCiAgZHRi
c19jaGVjawotLQoKY29tbWl0IDljMjZhNjI2NjE1OWI0ZDA1MTMzZmRkY2EzNDc5ZDAwZjdmNWUw
ZjIKQXV0aG9yOiBBZGl0eWEgQ2hvdWRodXJ5IDxtYWlsQGluZmVybm8wMjMwLmluPgoKYXJtNjQ6
IGR0czogcWNvbTogQWRkIGluaXRpYWwgQ2FtYW5vIGR0c2kKClRoaXMgY29tbWl0IGFkZHMgdGhl
IGluaXRpYWwgZGV2aWNldHJlZSBkZXNjcmlwdGlvbiBmb3IgdGhlIFF1YWxjb21tCkNhbWFubyBT
b0MgaW4gYXJjaC9hcm02NC9ib290L2R0cy9xY29tL2NhbWFuby5kdHNpLgoKPiBkaWZmIC0tZ2l0
IGEvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL2NhbWFuby5kdHNpIGIvYXJjaC9hcm02NC9ib290
L2R0cy9xY29tL2NhbWFuby5kdHNpCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAw
MDAwMDAwMDAwLi41ZTU4MTBkMGIzZmNmCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2FyY2gvYXJt
NjQvYm9vdC9kdHMvcWNvbS9jYW1hbm8uZHRzaQoKWyAuLi4gXQoKPiArCQl1ZnNfbWVtX2hjOiB1
ZnNoY0AxZDg0MDAwIHsKPiArCQkJY29tcGF0aWJsZSA9ICJxY29tLGNhbWFuby11ZnNoYyIsICJx
Y29tLG1pbG9zLXVmc2hjIiwKPiArCQkJCSAgICAgInFjb20sdWZzaGMiOwoKW1NldmVyaXR5OiBM
b3ddCldpbGwgdWZzX21lbV9oYyBmYWlsIGR0YnNfY2hlY2sgd2l0aCB0aGlzIGNvbXBhdGlibGUg
bGlzdD8KCkRvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91ZnMvcWNvbSxzYzcxODAt
dWZzaGMueWFtbCBzZWxlY3RzIHRoZQpub2RlIHZpYSBxY29tLG1pbG9zLXVmc2hjLCBidXQgZG9l
cyBub3QgZG9jdW1lbnQgcWNvbSxjYW1hbm8tdWZzaGMsIGRvZXMKbm90IGFsbG93IHByZXBlbmRp
bmcgYSBTb0MgY29tcGF0aWJsZSBiZWZvcmUgcWNvbSxtaWxvcy11ZnNoYywgYW5kCnJlcXVpcmVz
IGplZGVjLHVmcy0yLjAgYXMgdGhlIGZpbmFsIGZhbGxiYWNrLgoKWyAuLi4gXQoKPiArCQlyZW1v
dGVwcm9jX2Fkc3A6IHJlbW90ZXByb2NAMzAwMDAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAicWNv
bSxjYW1hbm8tYWRzcC1wYXMiLCAicWNvbSxzbTg1NTAtYWRzcC1wYXMiOwoKWyAuLi4gXQoKPiAr
CQlyZW1vdGVwcm9jX21wc3M6IHJlbW90ZXByb2NANDA4MDAwMCB7Cj4gKwkJCWNvbXBhdGlibGUg
PSAicWNvbSxjYW1hbm8tbXBzcy1wYXMiLCAicWNvbSxtaWxvcy1tcHNzLXBhcyI7CgpbIC4uLiBd
Cgo+ICsJCXJlbW90ZXByb2Nfd3BzczogcmVtb3RlcHJvY0A4YTAwMDAwIHsKPiArCQkJY29tcGF0
aWJsZSA9ICJxY29tLGNhbWFuby13cHNzLXBhcyIsICJxY29tLG1pbG9zLXdwc3MtcGFzIjsKCltT
ZXZlcml0eTogTWVkaXVtXQpEbyB0aGVzZSB0aHJlZSByZW1vdGVwcm9jIFBBUyBub2RlcyB2aW9s
YXRlIHRoZSBEVCBiaW5kaW5ncyBhbmQgZmFpbApkdGJzX2NoZWNrPwoKcWNvbSxjYW1hbm8tYWRz
cC1wYXMgaXMgbm90IGxpc3RlZCBpbgpEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mv
cmVtb3RlcHJvYy9xY29tLHNtODU1MC1wYXMueWFtbCAoZWl0aGVyCmluIHRoZSBjb21wYXRpYmxl
IGxpc3Qgb3IgaW4gdGhlIDYtaW50ZXJydXB0IHJ1bGUgZm9yIHNodXRkb3duLWFjaykuCgpTaW1p
bGFybHksCkRvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9yZW1vdGVwcm9jL3Fjb20s
bWlsb3MtcGFzLnlhbWwgZGVmaW5lcwpjb21wYXRpYmxlIGFzIGEgc2luZ2xlLXN0cmluZyBlbnVt
IHdpdGhvdXQgcWNvbSxjYW1hbm8tbXBzcy1wYXMgb3IKcWNvbSxjYW1hbm8td3Bzcy1wYXMsIHNv
IGl0IHJlamVjdHMgYm90aCB0d28tZWxlbWVudCBmYWxsYmFjayBsaXN0cy4KClsgLi4uIF0KCj4g
KwkJcGRjOiBpbnRlcnJ1cHQtY29udHJvbGxlckBiMjIwMDAwIHsKPiArCQkJY29tcGF0aWJsZSA9
ICJxY29tLGNhbWFuby1wZGMiLCAicWNvbSxwZGMiOwo+ICsJCQlyZWcgPSA8MCAweDBiMjIwMDAw
IDAgMHgxMDAwMD4sIDwwIDB4MTc0MDAwZjAgMCAweDY0PjsKPiArCQkJI2ludGVycnVwdC1jZWxs
cyA9IDwyPjsKPiArCQkJaW50ZXJydXB0LXBhcmVudCA9IDwmaW50Yz47Cj4gKwkJCWludGVycnVw
dC1jb250cm9sbGVyOwo+ICsJCQlxY29tLHBkYy1yYW5nZXMgPSA8MCA0ODAgOTQ+LAo+ICsJCQkJ
CSAgPDk0IDYwOSAzMT4sCj4gKwkJCQkJICA8MTI1IDYzIDE+LAo+ICsJCQkJCSAgPDEyNiA3MTYg
MTI+LAo+ICsJCQkJCSAgPDEzOCA0NzAgNT47Cj4gKwkJfTsKPiArCj4gKwkJdHNlbnMwOiB0aGVy
bWFsLXNlbnNvckBjMjcxMDAwIHsKPiArCQkJY29tcGF0aWJsZSA9ICJxY29tLGNhbWFuby10c2Vu
cyIsICJxY29tLHRzZW5zLXYyIjsKPiArCQkJcmVnID0gPDAgMHgwYzI3MTAwMCAwIDB4MTAwMD4s
Cj4gKwkJCSAgICAgIDwwIDB4MGMyMjIwMDAgMCAweDEwMDA+Owo+ICsJCQlpbnRlcnJ1cHRzID0g
PEdJQ19TUEkgNTA2IElSUV9UWVBFX0xFVkVMX0hJR0ggMD4sCj4gKwkJCQkgICAgIDxHSUNfU1BJ
IDY0MCBJUlFfVFlQRV9MRVZFTF9ISUdIIDA+Owo+ICsJCQlpbnRlcnJ1cHQtbmFtZXMgPSAidXBs
b3ciLCAiY3JpdGljYWwiOwo+ICsJCQkjdGhlcm1hbC1zZW5zb3ItY2VsbHMgPSA8MT47Cj4gKwkJ
CSNxY29tLHNlbnNvcnMgPSA8MTY+Owo+ICsJCX07Cj4gKwo+ICsJCXRzZW5zMTogdGhlcm1hbC1z
ZW5zb3JAYzI3MjAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAicWNvbSxjYW1hbm8tdHNlbnMiLCAi
cWNvbSx0c2Vucy12MiI7Cj4gKwkJCXJlZyA9IDwwIDB4MGMyNzIwMDAgMCAweDEwMDA+LAo+ICsJ
CQkgICAgICA8MCAweDBjMjIzMDAwIDAgMHgxMDAwPjsKPiArCQkJaW50ZXJydXB0cyA9IDxHSUNf
U1BJIDUwNyBJUlFfVFlQRV9MRVZFTF9ISUdIIDA+LAo+ICsJCQkJICAgICA8R0lDX1NQSSA2NDEg
SVJRX1RZUEVfTEVWRUxfSElHSCAwPjsKPiArCQkJaW50ZXJydXB0LW5hbWVzID0gInVwbG93Iiwg
ImNyaXRpY2FsIjsKPiArCQkJI3RoZXJtYWwtc2Vuc29yLWNlbGxzID0gPDE+Owo+ICsJCQkjcWNv
bSxzZW5zb3JzID0gPDExPjsKPiArCQl9OwoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCB0aGUg
dHNlbnMwIGFuZCB0c2VuczEgdXBsb3cgaW50ZXJydXB0cyByb3V0ZSB0aHJvdWdoICZwZGMgdmlh
CmludGVycnVwdHMtZXh0ZW5kZWQgaW5zdGVhZCBvZiBnb2luZyBkaXJlY3RseSB0byAmaW50Yz8K
CkdJQyBTUElzIDUwNiBhbmQgNTA3IGZhbGwgaW5zaWRlIHRoZSBmaXJzdCBxY29tLHBkYy1yYW5n
ZXMgZW50cnkKPDAgNDgwIDk0PiAoUERDIHBpbnMgMjYgYW5kIDI3KS4gIHBkY19zZXR1cF9waW5f
bWFwcGluZygpIGRpc2FibGVzIGV2ZXJ5Cm1hcHBlZCBQREMgcGluIGF0IHByb2JlLCBzbyBieXBh
c3NpbmcgJnBkYyBtZWFucyBlbmFibGVfaXJxX3dha2UoKSBpbgp0c2Vuc19zdXNwZW5kX2NvbW1v
bigpIG5ldmVyIGFybXMgdGhvc2UgUERDIHBpbnMsIGJyZWFraW5nIHRoZXJtYWwKdGhyZXNob2xk
IHdha2V1cCBmcm9tIHN1c3BlbmQgYW5kIEFQU1MgcG93ZXIgY29sbGFwc2UuCgpbIC4uLiBdCgo+
ICsJCXRsbW06IHBpbmN0cmxAZjEwMDAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAicWNvbSxjYW1h
bm8tdGxtbSI7Cj4gKwkJCXJlZyA9IDwwIDB4MGYxMDAwMDAgMCAweDMwMDAwMD47CgpbU2V2ZXJp
dHk6IEhpZ2hdCklzIHRoZXJlIGEgYmluZGluZyBhbmQgcGluY3RybCBkcml2ZXIgZm9yIHFjb20s
Y2FtYW5vLXRsbW0/CgpObyBiaW5kaW5nIGRvY3VtZW50cyBxY29tLGNhbWFuby10bG1tIGFuZCBu
byBkcml2ZXIgaW4KZHJpdmVycy9waW5jdHJsL3Fjb20vIG1hdGNoZXMgaXQuICBXaXRoIG5vIGZh
bGxiYWNrIGNvbXBhdGlibGUsIHRoaXMKYnJlYWtzIGR0YnNfY2hlY2sgYW5kIGxlYXZlcyB0bG1t
IHVuYm91bmQgYXQgcnVudGltZSwgY2F1c2luZyBjb25zdW1lcnMKbGlrZSB0aGUgdWFydDUgY29u
c29sZSBhbmQgUVVQdjMgZW5naW5lcyB0byBkZWZlciBwcm9iZSBpbmRlZmluaXRlbHkuCgpbIC4u
LiBdCgo+ICsJCQlycG1ocGQ6IHBvd2VyLWNvbnRyb2xsZXIgewo+ICsJCQkJY29tcGF0aWJsZSA9
ICJxY29tLGNhbWFuby1ycG1ocGQiOwo+ICsJCQkJI3Bvd2VyLWRvbWFpbi1jZWxscyA9IDwxPjsK
PiArCQkJCW9wZXJhdGluZy1wb2ludHMtdjIgPSA8JnJwbWhwZF9vcHBfdGFibGU+OwoKW1NldmVy
aXR5OiBIaWdoXQpJcyBxY29tLGNhbWFuby1ycG1ocGQgbWlzc2luZyBib3RoIGl0cyBEVCBiaW5k
aW5nIGFuZCBycG1ocGQgZHJpdmVyCnN1cHBvcnQ/CgpxY29tLGNhbWFuby1ycG1ocGQgaXMgYWJz
ZW50IGZyb20KRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Bvd2VyL3Fjb20scnBt
cGQueWFtbCBhbmQgZnJvbQpycG1ocGRfbWF0Y2hfdGFibGUgaW4gZHJpdmVycy9wbWRvbWFpbi9x
Y29tL3JwbWhwZC5jLCB3aXRoIG5vIGZhbGxiYWNrCmNvbXBhdGlibGUuCgpUaGlzIGZhaWxzIGR0
YnNfY2hlY2sgYW5kIGxlYXZlcyBycG1ocGQgdW5ib3VuZCBhdCBydW50aW1lLCBibG9ja2luZyBn
Y2MKKHdoaWNoIGRlcGVuZHMgb24gJnJwbWhwZCBSUE1IUERfQ1gpIGFuZCBjYXNjYWRpbmcgaW5k
ZWZpbml0ZSBwcm9iZQpkZWZlcnJhbCBhY3Jvc3MgZG93bnN0cmVhbSBTb0MgcGVyaXBoZXJhbHMu
CgpbIC4uLiBdCgo+ICsJCXJlbW90ZXByb2NfY2RzcDogcmVtb3RlcHJvY0AzMjMwMDAwMCB7Cj4g
KwkJCWNvbXBhdGlibGUgPSAicWNvbSxjYW1hbm8tY2RzcC1wYXMiOwo+ICsJCQlyZWcgPSA8MHgw
IDB4MzIzMDAwMDAgMHgwIDB4MTAwMDA+OwoKW1NldmVyaXR5OiBIaWdoXQpDYW4gcmVtb3RlcHJv
Y19jZHNwIGJpbmQgdG8gYSBkcml2ZXIgb3IgcGFzcyBkdGJzX2NoZWNrIHdpdGggb25seQpjb21w
YXRpYmxlID0gInFjb20sY2FtYW5vLWNkc3AtcGFzIj8KCk5vIGJpbmRpbmcgdW5kZXIgRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3JlbW90ZXByb2MvIGRvY3VtZW50cwpxY29tLGNh
bWFuby1jZHNwLXBhcywgYW5kIHFjb21fcGFzX29mX21hdGNoW10gaW4KZHJpdmVycy9yZW1vdGVw
cm9jL3Fjb21fcTZ2NV9wYXMuYyBoYXMgbm8gZW50cnkgZm9yIGl0LgoKQmVjYXVzZSB0aGlzIG5v
ZGUgaGFzIG5vIGZhbGxiYWNrIGNvbXBhdGlibGUgYW5kIHVzZXMgY3ggYW5kIG14YyBwb3dlcgpk
b21haW5zICh1bmxpa2UgbWlsb3NfY2RzcF9yZXNvdXJjZSwgd2hpY2ggZXhwZWN0cyBjeCBhbmQg
bXgpLCBDRFNQIGZhaWxzCmR0YnNfY2hlY2sgYW5kIG5ldmVyIHByb2JlcyBhdCBydW50aW1lLgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIxOC1zbTc1NTAtc29jLWlkLXYxLXYzLTAtMzM5NzFmMTIxODM1QGluZmVybm8wMjMwLmlu
P3BhcnQ9MjIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXBoeQo=
