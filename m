Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CB7606A6BB
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ytvdtmX6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhXugEFf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YRYCzWWJgBkjj9XZONqdQeqDjMTywuKtxbmEoJApqis=; b=ytvdtmX6lBilAVIj1K8VPytaMy
	awR4C7uDMO+OSNHAkA0uqE6/ntFwkuDSideA/ZVim6VhLtWw6ictR2/bpqhuMocBoQU1Nfc1HRJdD
	qK+iavkJBdorJBz2w+jmjp5tjMvqDYsj3ag1eZURe5wyjuPiwf6KUAl3BHe1a+kPh4uWVc3k9DYGj
	r8AY4Au/ArwkZlLPTU3WLgsJSEvmmC6CVIPwIPssA88uTewrGAv2L9vi+8NBUMvmgzoA6LcXvX0ck
	ba3BWIfAT9A5QYSKhgAKDbfdMshBmr1UX0xj2P7YPyvtD2/k1cuh3F27h4plcLyFc++g6TP3jnToY
	+QqFGXpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXNH-00000002SAh-3gxU;
	Fri, 18 Dec 2026 12:47:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXNE-00000002SAZ-4Brc
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:47:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79BEC44885;
	Fri, 18 Dec 2026 12:47:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030321F000D9;
	Fri, 18 Dec 2026 12:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598068;
	bh=0AF8j3BTkdGdgsOGrQrfJtBBKgIJpSBVjz95+l79SrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dhXugEFf3VauZ5ESyrYSHcT3VILZ6vYAvXKxnvK9zGh0PdzBE1UrIncb8hYH8gQqd
	 lyPszWHGNdzVxk0APH1K4EzHu5ChYXvY3o7YktDaB5uoXkFloTgAGUkQt+sGR37n1N
	 cqeKZu2D7tHZR+5BPTZ1GALnuyAHHknJej7/d3o//6fG2lufmZtWXLCYHnnGQUiTuN
	 Jk/yBOHpRGtgkm2pp2ze/79oxjiux663QdZhqpj1KJa7HLF3VPYR3uBEYT8uFy0iQW
	 Fp0pvN/Ypa2OdIc+T4I5Zl5E2haL+Fp+sqCjLF7+CLu+HwxrRScTeCSkSxR9EDppjQ
	 HSb7+chBOpt0A==
Message-ID: <sashiko-outbox-277663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 04/10] dt-bindings: display/msm: Document Nord MDSS
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v6-4-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-4-ee40272a9c80@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:47:47 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGRpc3Bs
YXkvbXNtOiBub24tY2Fub25pY2FsIHByb3BlcnR5IG9yZGVyIGluIE5vcmQKICBNRFNTIGV4YW1w
bGUKLS0KCmNvbW1pdCBkMzdlODZjZDJhMGY3N2NiMTdlN2I1ZTcyZDU3MzBjMjk5ZjEwYzYyCkF1
dGhvcjogTWFoYWRldmFuIFAgPG1haGFkZXZhbi5wQG9zcy5xdWFsY29tbS5jb20+CgpkdC1iaW5k
aW5nczogZGlzcGxheS9tc206IERvY3VtZW50IE5vcmQgTURTUwoKVGhpcyBjb21taXQgYWRkcyB0
aGUgRGV2aWNlIFRyZWUgYmluZGluZyBzY2hlbWEgZm9yIHRoZSBRdWFsY29tbSBOb3JkCmRpc3Bs
YXkgc3Vic3lzdGVtIChNRFNTKSwgaW5jbHVkaW5nIGFuIGV4YW1wbGUgY292ZXJpbmcgdGhlIE1E
U1MsIERQVSwKRGlzcGxheVBvcnQgY29udHJvbGxlcnMsIGFuZCBQSFlzLgoKPiBkaWZmIC0tZ2l0
IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbXNtL3Fjb20sbm9y
ZC1tZHNzLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9t
c20vcWNvbSxub3JkLW1kc3MueWFtbAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAw
MDAwMDAwMDAwMC4uZGI0Mzc5MDA4YzU4YQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9Eb2N1bWVu
dGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9tc20vcWNvbSxub3JkLW1kc3MueWFt
bAo+IEBAIC0wLDAgKzEsNDA5IEBACgpbIC4uLiBdCgo+ICsgICAgZGlzcGxheS1zdWJzeXN0ZW1A
YWUwMDAwMCB7Cj4gKyAgICAgICAgY29tcGF0aWJsZSA9ICJxY29tLG5vcmQtbWRzcyI7Cj4gKyAg
ICAgICAgcmVnID0gPDB4MGFlMDAwMDAgMHgxMDAwPjsKPiArICAgICAgICByZWctbmFtZXMgPSAi
bWRzcyI7CgpbIC4uLiBdCgo+ICsgICAgICAgICNhZGRyZXNzLWNlbGxzID0gPDE+Owo+ICsgICAg
ICAgICNzaXplLWNlbGxzID0gPDE+Owo+ICsgICAgICAgIHJhbmdlczsKPiArCj4gKyAgICAgICAg
ZGlzcGxheS1jb250cm9sbGVyQGFlMDEwMDAgewo+ICsgICAgICAgICAgICBjb21wYXRpYmxlID0g
InFjb20sbm9yZC1kcHUiOwo+ICsgICAgICAgICAgICByZWcgPSA8MHgwYWUwMTAwMCAweDhmMDAw
PiwKPiArICAgICAgICAgICAgICAgICAgPDB4MGFlYjAwMDAgMHgzMDAwPjsKPiArICAgICAgICAg
ICAgcmVnLW5hbWVzID0gIm1kcCIsICJ2YmlmIjsKPiArCj4gKyAgICAgICAgICAgIGludGVycnVw
dC1wYXJlbnQgPSA8Jm1kc3M+Owo+ICsgICAgICAgICAgICBpbnRlcnJ1cHRzID0gPDA+Owo+ICsK
PiArICAgICAgICAgICAgY2xvY2tzID0gPCZud2djYyBOV19HQ0NfRElTUF8wX0hGX0FYSV9DTEs+
LAo+ICsgICAgICAgICAgICAgICAgICAgICA8JmRpc3BjYzAgTURTU19ESVNQX0NDX01EU1NfQUhC
X0NMSz4sCj4gKyAgICAgICAgICAgICAgICAgICAgIDwmZGlzcGNjMCBNRFNTX0RJU1BfQ0NfTURT
U19NRFBfTFVUX0NMSz4sCj4gKyAgICAgICAgICAgICAgICAgICAgIDwmZGlzcGNjMCBNRFNTX0RJ
U1BfQ0NfTURTU19NRFBfQ0xLPiwKPiArICAgICAgICAgICAgICAgICAgICAgPCZkaXNwY2MwIE1E
U1NfRElTUF9DQ19NRFNTX1ZTWU5DX0NMSz47Cj4gKyAgICAgICAgICAgIGNsb2NrLW5hbWVzID0g
Im5ydF9idXMiLCAiaWZhY2UiLCAibHV0IiwgImNvcmUiLCAidnN5bmMiOwo+ICsKPiArICAgICAg
ICAgICAgYXNzaWduZWQtY2xvY2tzID0gPCZkaXNwY2MwIE1EU1NfRElTUF9DQ19NRFNTX1ZTWU5D
X0NMSz47Cj4gKyAgICAgICAgICAgIGFzc2lnbmVkLWNsb2NrLXJhdGVzID0gPDE5MjAwMDAwPjsK
PiArCj4gKyAgICAgICAgICAgIG9wZXJhdGluZy1wb2ludHMtdjIgPSA8Jm1kcF9vcHBfdGFibGU+
Owo+ICsgICAgICAgICAgICBwb3dlci1kb21haW5zID0gPCZycG1ocGQgUlBNSFBEX01NQ1g+OwoK
W1NldmVyaXR5OiBMb3ddClNob3VsZCBpbnRlcnJ1cHQtcGFyZW50IGFuZCBpbnRlcnJ1cHRzIGlu
IGRpc3BsYXktY29udHJvbGxlckBhZTAxMDAwIGJlCm1vdmVkIGFmdGVyIGNsb2NrcywgY2xvY2st
bmFtZXMsIGFzc2lnbmVkLWNsb2NrcywgYW5kCmFzc2lnbmVkLWNsb2NrLXJhdGVzIChhbmQgYmVm
b3JlIHBvd2VyLWRvbWFpbnMpIHRvIG1hdGNoIHRoZSBjYW5vbmljYWwKRFQgcHJvcGVydHkgb3Jk
ZXJpbmc/CgpBbHNvLCBpbiBkaXNwbGF5LXN1YnN5c3RlbUBhZTAwMDAwLCByYW5nZXMgc2hvdWxk
IGJlIHBsYWNlZCByaWdodCBhZnRlcgpyZWcgYW5kIHJlZy1uYW1lcyByYXRoZXIgdGhhbiBhZnRl
ciB0aGUgc3RhbmRhcmQgcHJvcGVydGllcywgcGVyCkRvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy9kdHMtY29kaW5nLXN0eWxlLnJzdC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgtbm9yZC1kcnYtZHQtdjYtMC1l
ZTQwMjcyYTljODBAb3NzLnF1YWxjb21tLmNvbT9wYXJ0PTQKCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
