Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF573606A322
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 11:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h9VHyOkT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EINSsdXB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XZj+Kyltl/yMSAw4PTFNSQTthjSEC2y7vuA9Yzoncbo=; b=h9VHyOkTRg272fcHOT6qe6G4BZ
	Ng+dtPbl55nVAYanXffyx6tcs8Ocnr6+bRtYKBBB5FuasYR1p/5uB2eHQ0DgOY6Ty3qriv9ogHNhb
	n8tQGx8xAh9WvlSIciLtPdDwt6MagQHo2xoVSc2jnHZDz5kfdSkbD30aguA+If54H+XOpWRiV4Au1
	1W0iR3rHa2Ag/sO8ubb6UitO9y80NipuqaQPJ2ndc77657UvqhgNtX6NKyTrCoZjFpZ+W79LpTI4W
	hd4dGxNPMnYxynRB69NgvdNH3dOCqieyrSisK1nY+c9L92n5na/2keAOsB5qc97LBIHdlDT9BBrrj
	n/WvrfjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4cG-0000000ELCU-1uMs;
	Thu, 03 Dec 2026 11:04:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4cE-0000000ELC5-2Hfg
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 11:04:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 93E014142F;
	Thu,  3 Dec 2026 11:04:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210D61F000C1;
	Thu,  3 Dec 2026 11:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295881;
	bh=rA04OpjY7NmBu7QguuJsaf5H6xS3AMkrtfcBM2+SLbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EINSsdXBNad0laMhW6mU1Zso/dQ1XY5rGbk/+jInf02g/zzthGRBtV4a9dnLoQJMa
	 BkwHyDyrfpGQc6HGNrfi3NGlHM04U31GVlZQAswQdgQrswcYoMsFPxmNJswNRuRUdF
	 RYTKG4bRxy048OoBntIf9/uLUWMbpTDb0cZR50+EBxfnN55kwTcq0OrNzcQsamNGlH
	 TIJ4lR1FAV0xFd9y7coRc6PCEvmZCoY+cgHQwRNb6pa8xRRfi68OtkO17K06h7UAf4
	 RArhJMk+D6GKat2TP/j6l6KVNDr6HmWdtiEWs2rhCWGgM/R3Cc1A0HqW5GcTszJ7iD
	 WrMiUt9BCbP9g==
Message-ID: <sashiko-outbox-247641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203104915.231202-2-gary.yang@cixtech.com>
References: <20261203104915.231202-1-gary.yang@cixtech.com>
 <20261203104915.231202-2-gary.yang@cixtech.com>
Date: Thu, 03 Dec 2026 11:04:40 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogY2l4LHNreTEtdXNiZHAtcGh5IG9taXRzIHg0IFBIWSByZWZlcmVuY2UKICBjbG9jawotLQoK
Y29tbWl0IDBlMzc3OWJjZjAyMDBhNDg5NjQxYTU1OTIzMTA0NWMzNWI2YjllM2EKQXV0aG9yOiBH
YXJ5IFlhbmcgPGdhcnkueWFuZ0BjaXh0ZWNoLmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6IGFkZCBD
SVggU2t5MSBVU0IvRFAgY29tYm8gUEhZCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBEZXZpY2V0cmVl
IGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgQ0lYIFNreTEgVVNCL0RQCmNvbWJvIFBIWSwgZGVzY3Jp
YmluZyBpdHMgcmVnaXN0ZXJzLCBjbG9jaywgcmVzZXRzLCBUeXBlLUMgc3dpdGNoCnByb3BlcnRp
ZXMsIFM1IHN5c2NvbiByZWZlcmVuY2UsIGFuZCBPRiBncmFwaCBwb3J0cy4KCj4gZGlmZiAtLWdp
dCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvY2l4LHNreTEtdXNiZHAt
cGh5LnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L2NpeCxza3kx
LXVzYmRwLXBoeS55YW1sCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAw
MDAwLi4wZGQ1MTg3NjhmMzM5Cj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvY2l4LHNreTEtdXNiZHAtcGh5LnlhbWwKPiBAQCAtMCww
ICsxLDE0OCBAQAoKWyAuLi4gXQoKPiArICBjbG9ja3M6Cj4gKyAgICBtYXhJdGVtczogMQo+ICsg
ICAgZGVzY3JpcHRpb246IFBIWSBBUEIgY2xvY2suCgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxk
IGNsb2NrcyBhbHNvIGRlc2NyaWJlIHRoZSBwZXItaW5zdGFuY2UgeDQgUEhZIHJlZmVyZW5jZSBj
bG9jayBhbG9uZwp3aXRoIGNsb2NrLW5hbWVzPwoKaW5jbHVkZS9kdC1iaW5kaW5ncy9jbG9jay9j
aXgsc2t5MS5oIGRlZmluZXMgZm91ciB4NCByZWZlcmVuY2UgY2xvY2tzCihDTEtfVFJFRV9VU0Iz
Q19EUkRfUEhZX3g0X1JFRiBhbmQgQ0xLX1RSRUVfVVNCM0NfSDAuLkgyX1BIWV94NF9SRUYpCm1h
dGNoaW5nIHRoZSBmb3VyIFVTQi9EUCBjb21ibyBQSFkgaW5zdGFuY2VzIGFsb25nc2lkZSB0aGVp
cgpDTEtfVFJFRV9VU0IzQ18qX1BIWTNfR0FURSBBUEIgY2xvY2tzLgoKQmVjYXVzZSBjbG9ja3Mg
aXMgY2FwcGVkIGF0IG1heEl0ZW1zOiAxIHdpdGggbm8gY2xvY2stbmFtZXMgcHJvcGVydHkgYW5k
CmFkZGl0aW9uYWxQcm9wZXJ0aWVzOiBmYWxzZSwgRFRTIG5vZGVzIGNhbm5vdCBkZXNjcmliZSB0
aGlzIHJlZmVyZW5jZQpjbG9jay4gIElmIGEgZHJpdmVyIGxhdGVyIG5lZWRzIHRvIGNvbnRyb2wg
b3IgcXVlcnkgdGhlIHJlZmVyZW5jZSBjbG9jawpyYXRlLCBleHBhbmRpbmcgYW4gdW5uYW1lZCBz
aW5nbGUtY2xvY2sgYmluZGluZyB3aWxsIGNvbXBsaWNhdGUgRFQgQUJJLgoKSWYgQ0xLX1RSRUVf
VVNCM0NfKl9QSFlfeDRfUkVGIGZlZWRzIHRoaXMgUEhZIGJsb2NrLCBsaXN0aW5nIGJvdGggY2xv
Y2tzCndpdGggY2xvY2stbmFtZXMgbm93IGF2b2lkcyB0aGF0IEFCSSBicmVhazsgb3RoZXJ3aXNl
IGl0IHdvdWxkIGhlbHAgdG8KZG9jdW1lbnQgd2h5IGl0IGlzIG9taXR0ZWQuCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAzMTA0
OTE1LjIzMTIwMi0xLWdhcnkueWFuZ0BjaXh0ZWNoLmNvbT9wYXJ0PTEKCi0tIApsaW51eC1waHkg
bWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
