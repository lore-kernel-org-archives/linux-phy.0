Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2350F606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GElEwAA3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqILzv6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0i6wTN5eUYv73YG/RH+5Ed0FTYC6dDJfTIOaRxp6UMs=; b=GElEwAA3dQczRd2Yil6ZfNYvRD
	oww/VmHPoFNLqYPhvotgBMsh1AK9/9/2deyL7l67bk06jon0Dhzv2/QzYuYA7xncvmLSvUJ8Euo9v
	35kaqdqB5nHwAKqGqNw0cYCHCLk2yXgs15TWPGFfZNkeil6HffQ6JSp7p0PsjXToSJeu9urT+KJv3
	J+XAhJI/h0JkaZhMRxYqRuyKX9vOe13iVeUJBar0xAn2j1Pv5BeZguGpc/t3IHzM79TfGLHWfYbVU
	Xn+Y/VHTbwQXu3KbzpknqOO4lJZUNCz1wjY3S6ja08OX8MpHjUZ5BqLUKDxOXvhjNZ12E3QAOkWpa
	AQH4m7mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwn-00000002a7b-3ewy;
	Fri, 18 Dec 2026 13:24:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwm-00000002a5z-3yOf
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:24:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 957DF43903;
	Fri, 18 Dec 2026 13:24:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417861F000DB;
	Fri, 18 Dec 2026 13:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600272;
	bh=qbwLwxh9PCNxcR3qOkt+/bj1h7C21C5SsfQbDg2x/1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NqILzv6dO9e4OYXqY0g21XWbzvDsApe3inmrcr2r/T0eI8GHLv9sTRXJSotof3wSt
	 xcYcCYRC8G6d4XfbV8Szp1RpGi3+Sa5/3oWlQ0Gl5GVAJE0DV6VhMAJWJEFUX0mjL0
	 OwCuQiV3JslayrnQ/7MOEh04jwaXck1H3TgZ1X45URvlcIwq5yVp9EO+F8azMD4/gS
	 rP+H7q3LKEFtCYSGvm9AiMBqA9UzcJrQf4vD3B09QgPP/0k5Tr6n+lc5jfscaPxe1s
	 s1DRg/mWZ8EuVVv6dxDwQzN9vJVA0F0EqjhBnObWNjSPExpVGFvKxOCtRHLRrQMNNa
	 7BNPqs8IqrBPg==
Message-ID: <sashiko-outbox-277767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/10] dt-bindings: display/msm: Document Nord MDSS
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v7-4-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-4-4c8863a69d98@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:24:29 +0000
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
bGUKLS0KCmNvbW1pdCBjMTdkZWI1ZTA1Njk0MTRiNzIzYzlkZmRlZmMwMmMyN2QwYjdiMWQ4CkF1
dGhvcjogTWFoYWRldmFuIFAgPG1haGFkZXZhbi5wQG9zcy5xdWFsY29tbS5jb20+CgpkdC1iaW5k
aW5nczogZGlzcGxheS9tc206IERvY3VtZW50IE5vcmQgTURTUwoKVGhpcyBjb21taXQgYWRkcyBh
IERldmljZSBUcmVlIGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgUXVhbGNvbW0gTm9yZCBNRFNTIDEy
LjEKZGlzcGxheSBzdWJzeXN0ZW0sIGNvdmVyaW5nIHRoZSBNRFNTIHdyYXBwZXIsIERQVSwgYW5k
IHR3byBEaXNwbGF5UG9ydApjb250cm9sbGVycy4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L21zbS9xY29tLG5vcmQtbWRzcy55YW1sIGIv
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbXNtL3Fjb20sbm9yZC1t
ZHNzLnlhbWwKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLmRi
NDM3OTAwOGM1OGEKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbXNtL3Fjb20sbm9yZC1tZHNzLnlhbWwKPiBAQCAtMCwwICsx
LDQwOSBAQAoKWyAuLi4gXQoKPiArICAgIGRpc3BsYXktc3Vic3lzdGVtQGFlMDAwMDAgewo+ICsg
ICAgICAgIGNvbXBhdGlibGUgPSAicWNvbSxub3JkLW1kc3MiOwo+ICsgICAgICAgIHJlZyA9IDww
eDBhZTAwMDAwIDB4MTAwMD47Cj4gKyAgICAgICAgcmVnLW5hbWVzID0gIm1kc3MiOwoKWyAuLi4g
XQoKPiArICAgICAgICAjYWRkcmVzcy1jZWxscyA9IDwxPjsKPiArICAgICAgICAjc2l6ZS1jZWxs
cyA9IDwxPjsKPiArICAgICAgICByYW5nZXM7Cj4gKwo+ICsgICAgICAgIGRpc3BsYXktY29udHJv
bGxlckBhZTAxMDAwIHsKPiArICAgICAgICAgICAgY29tcGF0aWJsZSA9ICJxY29tLG5vcmQtZHB1
IjsKPiArICAgICAgICAgICAgcmVnID0gPDB4MGFlMDEwMDAgMHg4ZjAwMD4sCj4gKyAgICAgICAg
ICAgICAgICAgIDwweDBhZWIwMDAwIDB4MzAwMD47Cj4gKyAgICAgICAgICAgIHJlZy1uYW1lcyA9
ICJtZHAiLCAidmJpZiI7Cj4gKwo+ICsgICAgICAgICAgICBpbnRlcnJ1cHQtcGFyZW50ID0gPCZt
ZHNzPjsKPiArICAgICAgICAgICAgaW50ZXJydXB0cyA9IDwwPjsKPiArCj4gKyAgICAgICAgICAg
IGNsb2NrcyA9IDwmbndnY2MgTldfR0NDX0RJU1BfMF9IRl9BWElfQ0xLPiwKPiArICAgICAgICAg
ICAgICAgICAgICAgPCZkaXNwY2MwIE1EU1NfRElTUF9DQ19NRFNTX0FIQl9DTEs+LAo+ICsgICAg
ICAgICAgICAgICAgICAgICA8JmRpc3BjYzAgTURTU19ESVNQX0NDX01EU1NfTURQX0xVVF9DTEs+
LAo+ICsgICAgICAgICAgICAgICAgICAgICA8JmRpc3BjYzAgTURTU19ESVNQX0NDX01EU1NfTURQ
X0NMSz4sCj4gKyAgICAgICAgICAgICAgICAgICAgIDwmZGlzcGNjMCBNRFNTX0RJU1BfQ0NfTURT
U19WU1lOQ19DTEs+Owo+ICsgICAgICAgICAgICBjbG9jay1uYW1lcyA9ICJucnRfYnVzIiwgImlm
YWNlIiwgImx1dCIsICJjb3JlIiwgInZzeW5jIjsKPiArCj4gKyAgICAgICAgICAgIGFzc2lnbmVk
LWNsb2NrcyA9IDwmZGlzcGNjMCBNRFNTX0RJU1BfQ0NfTURTU19WU1lOQ19DTEs+Owo+ICsgICAg
ICAgICAgICBhc3NpZ25lZC1jbG9jay1yYXRlcyA9IDwxOTIwMDAwMD47Cj4gKwo+ICsgICAgICAg
ICAgICBvcGVyYXRpbmctcG9pbnRzLXYyID0gPCZtZHBfb3BwX3RhYmxlPjsKPiArICAgICAgICAg
ICAgcG93ZXItZG9tYWlucyA9IDwmcnBtaHBkIFJQTUhQRF9NTUNYPjsKCltTZXZlcml0eTogTG93
XQpTaG91bGQgaW50ZXJydXB0LXBhcmVudCBhbmQgaW50ZXJydXB0cyBpbiBkaXNwbGF5LWNvbnRy
b2xsZXJAYWUwMTAwMCBtb3ZlCmFmdGVyIGNsb2NrcyBhbmQgY2xvY2stbmFtZXMgKGFuZCBhc3Np
Z25lZC1jbG9ja3MvYXNzaWduZWQtY2xvY2stcmF0ZXMpLApiZWZvcmUgcG93ZXItZG9tYWlucz8g
IENhbm9uaWNhbCBEVCBwcm9wZXJ0eSBvcmRlcmluZyBwdXRzIGludGVycnVwdHMgYWZ0ZXIKY2xv
Y2tzLCBtYXRjaGluZyB0aGUgcGFyZW50IG5vZGUgYW5kIHRoZSBzaWJsaW5nIGRpc3BsYXlwb3J0
LWNvbnRyb2xsZXIKbm9kZXMuCgpJbiBkaXNwbGF5LXN1YnN5c3RlbUBhZTAwMDAwLCByYW5nZXMg
c2hvdWxkIGFsc28gbW92ZSBpbW1lZGlhdGVseSBhZnRlciByZWcKYW5kIHJlZy1uYW1lcyBwZXIg
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2R0cy1jb2Rpbmctc3R5bGUucnN0IGFu
ZApzY3JpcHRzL2R0Yy9kdC1jaGVjay1zdHlsZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgtbm9yZC1kcnYtZHQtdjctMC00
Yzg4NjNhNjlkOThAb3NzLnF1YWxjb21tLmNvbT9wYXJ0PTQKCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
