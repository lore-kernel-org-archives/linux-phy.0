Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90283606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AzAqKtc7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mplOkUyN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nuAy4X9WSpP+sC0ce5mhCsiHSmxXdXLQ6pAddBLJfqc=; b=AzAqKtc76Lnp2j0lawaz4zQOCq
	qXq2zA00rYfp1yLR22ueg88RvymfqiWki00DWL1+9nDOt0KcZdxzTYDBESwaCfrJ0yoZrVcFOHknZ
	4ej3RNShGDp9fd9WQ9NRnNZ0PDimClKu1rmMtUNUHng5FjrBvgMevt0jmPUTRF+2CaES94+0Al0k0
	s29pPaClmzvtTZ14mg7U1nop64PA6tA5lqKBVUyfSKDn81T8s/u0RDF8ptAFY3MAmL11V8LRGRCuk
	mTPpJcmHBmVaSWrAO1EYkrQH+jacHu+wbGh1ptqxnIaH18STUApmfvp+1yCi0j7fFoCAksFUSjfIi
	eXWyEuxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFDg-0000000BeBa-1MVe;
	Wed, 09 Dec 2026 10:48:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFDe-0000000BeAs-3xad
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:48:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6432C60ABF;
	Wed,  9 Dec 2026 10:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6DD81F0092B;
	Wed,  9 Dec 2026 10:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813298;
	bh=VvhIXreYetTxaOc0PF3txk+krFiNkpxDZOknOsPlR3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mplOkUyN1Gpsmcpb1Q5ssFNaG26DofEEM0I3gRmxDsv9pryYE/XpPLSaPF8cGbw4l
	 JHhOKIhcISiLx2hDFu85wjrbEXNIDNwaCc+agh4YIDlKz8453i/jzmoNpZnaDKzlDH
	 Dcvj8o7QpeMCtwX/zi6YthlxbJVknirX75sHPdVBLMG5h5yBTNEePCXcyUxR0F4cVt
	 3G/K3kR0qKFmz2vVNwGhSav53aZtlnC9O0zJZxb0y9xjeG3TPirVhm6HWKN5lLsBgn
	 74+jxBoOYgY3GlUUDLgjx4G/jrm2oLC5+4MEBjtCl+mSPmqyrS1ZOsN1lr9r5OCqcB
	 qPbrnLfoQ6J6g==
Message-ID: <sashiko-outbox-258546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733
 USB-2.0 PHY
To: "Vinicius Pedrosa" <vinicius.eduardo.pedrosa@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:48:17 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogaW52YWxpZCBEMSBmYWxsYmFjayBjb21wYXRpYmxlIGZvcgogIEFsbHdpbm5lciBBNzMzIFVT
QiBQSFkKLS0KCmNvbW1pdCA1NDFlOTdkNzFiZmY0YWRmY2RmNzNmYWU5MDJlYzI5MDMyZTIwZDRh
CkF1dGhvcjogVmluaWNpdXMgUGVkcm9zYSA8dmluaWNpdXMuZWR1YXJkby5wZWRyb3NhQGdtYWls
LmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6IGRvY3VtZW50IEFsbHdpbm5lciBBNzMzIFVTQi0yLjAg
UEhZCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBhbGx3aW5uZXIsc3VuNjBpLWE3MzMtdXNiLXBoeSBj
b21wYXRpYmxlIHdpdGggYW4KYWxsd2lubmVyLHN1bjIwaS1kMS11c2ItcGh5IGZhbGxiYWNrIGFu
ZCBhZGRzIGEgdGhpcmQgImJ1cyIgY2xvY2sgcmVxdWlyZWQKb24gdGhlIEE3MzMuCgo+IGRpZmYg
LS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L2FsbHdpbm5lcixz
dW41MGktYTY0LXVzYi1waHkueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5n
cy9waHkvYWxsd2lubmVyLHN1bjUwaS1hNjQtdXNiLXBoeS55YW1sCj4gaW5kZXggNTgwYzMyOTZh
MThkNy4uZDllNDQ4NGMyYTNiNiAxMDA2NDQKPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvcGh5L2FsbHdpbm5lcixzdW41MGktYTY0LXVzYi1waHkueWFtbAo+ICsrKyBi
L0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvYWxsd2lubmVyLHN1bjUwaS1h
NjQtdXNiLXBoeS55YW1sCj4gQEAgLTIzLDYgKzIzLDcgQEAgcHJvcGVydGllczoKPiAgICAgICAg
ICAgIC0gZW51bToKPiAgICAgICAgICAgICAgICAtIGFsbHdpbm5lcixzdW41MGktYTEwMC11c2It
cGh5Cj4gICAgICAgICAgICAgICAgLSBhbGx3aW5uZXIsc3VuNTVpLWE1MjMtdXNiLXBoeQo+ICsg
ICAgICAgICAgICAgIC0gYWxsd2lubmVyLHN1bjYwaS1hNzMzLXVzYi1waHkKPiAgICAgICAgICAg
IC0gY29uc3Q6IGFsbHdpbm5lcixzdW4yMGktZDEtdXNiLXBoeQoKW1NldmVyaXR5OiBNZWRpdW1d
CkFzIHJlcG9ydGVkIGJ5IEtyenlzenRvZiBLb3psb3dza2kgb24gdjEgWzFdLCBpcyBhbGx3aW5u
ZXIsc3VuMjBpLWQxLXVzYi1waHkKYSB2YWxpZCBmYWxsYmFjayBjb21wYXRpYmxlIGZvciBhbGx3
aW5uZXIsc3VuNjBpLWE3MzMtdXNiLXBoeT8KClNvZnR3YXJlIG1hdGNoaW5nIHRoZSBEMSBmYWxs
YmFjayBpbiBzdW40aV91c2JfcGh5X3Byb2JlKCkgbmV2ZXIgZW5hYmxlcwp0aGUgdGhpcmQgImJ1
cyIgY2xvY2sgZ2F0aW5nIHBoeV9jdHJsLCBzbyByZWFkcyByZXR1cm4gemVybyBhbmQgd3JpdGVz
IGFyZQpkcm9wcGVkIHdoZW4gdGhlIE9URyBidXMgZ2F0ZSBpcyBvZmYuICBJbiBhZGRpdGlvbiwg
c3VuNGlfdXNiX3BoeV9pbml0KCkKZGVhc3NlcnRzIFBIWSByZXNldCBiZWZvcmUgY2xlYXJpbmcg
U0lERFEuCgpCZWNhdXNlIHRoZSBEMSBmYWxsYmFjayBjYW5ub3Qgb3BlcmF0ZSB0aGUgQTczMyBQ
SFkgcHJvcGVybHksIHNob3VsZAphbGx3aW5uZXIsc3VuNjBpLWE3MzMtdXNiLXBoeSBiZSBhIHN0
YW5kYWxvbmUgZW50cnkgaW4gdGhlIHRvcC1sZXZlbApjb21wYXRpYmxlIGVudW0gaW5zdGVhZD8K
ClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMDMwLWFkYXB0YWJsZS12YWdhYm9u
ZC1za3lsYXJrLWJhY2M5MEBxdW9sbAoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8v
c2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwOTEwNDAyNS44NDIwMS0xLXZpbmljaXVzLmVk
dWFyZG8ucGVkcm9zYUBnbWFpbC5jb20/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlz
dApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
