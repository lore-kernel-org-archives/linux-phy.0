Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC64606A31D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RrAR+7s8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUUM1ZTx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z+Vk7Ng3EEk3Itd3a5LRf6L9cNrMxVcfVc/7kWg9lSQ=; b=RrAR+7s8O1nNJVvTPXr5B+Bvqp
	8vRY1gV+qo2RX+ONqcTHajMdvwOzcqkxOXuTUB+n0pGJl8pH1m+imIDy5DuIMhd/Ld0qX2D7+cMpQ
	9enA/R33bZKmgaN8qMG5msBGAhXwBrqRCiluRVrPSC1XQAuMIfHcr2y31Q26g8Xd+nS3gRs+pXej0
	AWsrO1y4YrDG2PYj4Stx1ZvVhjXi5Zi/06UDv5shrRCjhB8ZIDu1Mddvw8IeXnL6YKWNAbGBOMZQ5
	bUWIfclngZge/lkwaewT9Ui3VBARhQ0lk8HQoH/p5W/wr2Pv3mKk1seT1guGs84EPRC/jFntXuEhV
	gsTwAw9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaR2c-00000004e8X-40Rd;
	Mon, 07 Dec 2026 05:13:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaR2c-00000004e8R-0G6F
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:13:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5EB914214F;
	Mon,  7 Dec 2026 05:13:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE081F00936;
	Mon,  7 Dec 2026 05:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620413;
	bh=EWYLBiJhGUTY08IVkvSEbpAfPqdKbXX+xaFy7MnfImQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aUUM1ZTxJJkcmIMZNFtAga3d2utCgU7FpBLk0y7Q5YjmniiBCU8aYR4qWE8hXTQyL
	 Hp9elGr92849BAoYRHGf/cS2IzYTUacI1r363/5uayOuY1EXPNaiVqKUOABbtlbEbN
	 6QfjlSMZrpb7azPHLpQvYXfqdoxtPqLuaLStFDhbCFiOc8ZE6z2mduQiF3KIw+pZNi
	 yvEru8ZnIAQG7LidzC6UknIsLIaAjgU8gXNP2V32o1dPBfRBW0yyVVLH9fytX/or37
	 wl4np6eirlGpdcAnNEdFeTfatOszfE05uKH2NJWwbyCAFuvpb+vIcza5Dbxh1JBTgV
	 J3nL1MLTwAOkg==
Message-ID: <sashiko-outbox-253329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add
 Eliza HDMI PHY
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 05:13:32 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGR0LWJpbmRpbmdzOiBwaHk6
IGNvbW1pdCBzdWJqZWN0IHByZWZpeCBkaXNwbGF5L21zbSBtaXNtYXRjaGVzCiAgYmluZGluZyBw
YXRoCi0gW0xvd10gZHQtYmluZGluZ3M6IHBoeTogaW5jb25zaXN0ZW50IHByb3BlcnR5IG9yZGVy
aW5nIGFjcm9zcyBzY2hlbWEKICBzZWN0aW9ucwotIFtMb3ddIGR0LWJpbmRpbmdzOiBwaHk6IG91
dGRhdGVkIG1haW50YWluZXIgZW1haWwgYWRkcmVzcyBmb3IgUm9iCiAgQ2xhcmsKLS0KCmNvbW1p
dCA1YjRhZjg1YmU4N2JmNDdkYWIyMDY2MjhiZDNlZGU4MDBhNjI0Zjg3CkF1dGhvcjogS3J6eXN6
dG9mIEtvemxvd3NraSA8a3J6eXN6dG9mLmtvemxvd3NraUBvc3MucXVhbGNvbW0uY29tPgoKZHQt
YmluZGluZ3M6IGRpc3BsYXkvbXNtOiBlbGl6YS1oZG1pLXBoeTogQWRkIEVsaXphIEhETUkgUEhZ
CgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBEZXZpY2UgVHJlZSBiaW5kaW5nIHNjaGVtYSBmb3IgdGhl
IFF1YWxjb21tIEVsaXphClNvQyBTeW5vcHN5cyBIRE1JIFBIWSB1bmRlciBEb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3MvcGh5Ly4KCj4gZHQtYmluZGluZ3M6IGRpc3BsYXkvbXNtOiBl
bGl6YS1oZG1pLXBoeTogQWRkIEVsaXphIEhETUkgUEhZCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxk
IHRoZSBzdWJqZWN0IHByZWZpeCBiZSAiZHQtYmluZGluZ3M6IHBoeToiIHJhdGhlciB0aGFuCiJk
dC1iaW5kaW5nczogZGlzcGxheS9tc206Ij8gIFRoZSBvbmx5IGZpbGUgYWRkZWQgaXMgdW5kZXIK
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS8sIGFuZCBzdWJtaXR0aW5nLXBh
dGNoZXMucnN0CnNwZWNpZmllcyAiZHQtYmluZGluZ3M6IDxiaW5kaW5nIGRpcj46IiB0byBtYXRj
aCB0aGUgYmluZGluZyBkaXJlY3RvcnkuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvcGh5L3Fjb20sZWxpemEtaGRtaS1waHkueWFtbCBiL0RvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcWNvbSxlbGl6YS1oZG1pLXBoeS55YW1sCj4g
bmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi4xZDZkYzViMjYwOWQ2
Cj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5n
cy9waHkvcWNvbSxlbGl6YS1oZG1pLXBoeS55YW1sCj4gQEAgLTAsMCArMSw3MSBAQAoKWyAuLi4g
XQoKPiArbWFpbnRhaW5lcnM6Cj4gKyAgLSBSb2IgQ2xhcmsgPHJvYmRjbGFya0BnbWFpbC5jb20+
Cj4gKyAgLSBLcnp5c3p0b2YgS296bG93c2tpIDxrcnp5c3p0b2Yua296bG93c2tpQG9zcy5xdWFs
Y29tbS5jb20+CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIFJvYiBDbGFyaydzIGVtYWlsIGFkZHJl
c3MgYmUgdXBkYXRlZCB0byByb2Jpbi5jbGFya0Bvc3MucXVhbGNvbW0uY29tPwpDb21taXQgZWUx
MWQ5NTNmZDIzICgiTUFJTlRBSU5FUlM6IC5tYWlsbWFwOiB1cGRhdGUgUm9iIENsYXJrJ3MgZW1h
aWwKYWRkcmVzcyIpIHVwZGF0ZWQgTUFJTlRBSU5FUlMgYW5kIC5tYWlsbWFwIHRvIHJlcGxhY2Ug
dGhlIG9sZCBnbWFpbAphZGRyZXNzLgoKWyAuLi4gXQoKPiArcHJvcGVydGllczoKPiArICBjb21w
YXRpYmxlOgo+ICsgICAgZW51bToKPiArICAgICAgLSBxY29tLGVsaXphLWhkbWktcGh5Cj4gKwo+
ICsgIHJlZzoKPiArICAgIG1heEl0ZW1zOiAxCj4gKwo+ICsgICcjY2xvY2stY2VsbHMnOgo+ICsg
ICAgY29uc3Q6IDAKPiArCj4gKyAgY2xvY2tzOgo+ICsgICAgbWF4SXRlbXM6IDMKPiArCj4gKyAg
Y2xvY2stbmFtZXM6Cj4gKyAgICBpdGVtczoKPiArICAgICAgLSBjb25zdDogaWZhY2UKPiArICAg
ICAgLSBjb25zdDogcmVmCj4gKyAgICAgIC0gY29uc3Q6IHhvCj4gKwo+ICsgIHBvd2VyLWRvbWFp
bnM6Cj4gKyAgICBtYXhJdGVtczogMQo+ICsKPiArICAnI3BoeS1jZWxscyc6Cj4gKyAgICBjb25z
dDogMAo+ICsKPiArcmVxdWlyZWQ6Cj4gKyAgLSBjb21wYXRpYmxlCj4gKyAgLSByZWcKPiArICAt
IGNsb2Nrcwo+ICsgIC0gY2xvY2stbmFtZXMKPiArICAtICcjY2xvY2stY2VsbHMnCj4gKyAgLSAn
I3BoeS1jZWxscycKClsgLi4uIF0KCj4gKyAgICAgICAgI2Nsb2NrLWNlbGxzID0gPDA+Owo+ICsg
ICAgICAgIGNsb2NrcyA9IDwmZGlzcGNjIERJU1BfQ0NfTURTU19BSEJfQ0xLPiwKPiArICAgICAg
ICAgICAgICAgICA8JnRjc3IgVENTUl9IRE1JX0NMS1JFRl9FTj4sCj4gKyAgICAgICAgICAgICAg
ICAgPCZiaV90Y3hvX2RpdjI+Owo+ICsgICAgICAgIGNsb2NrLW5hbWVzID0gImlmYWNlIiwKPiAr
ICAgICAgICAgICAgICAgICAgICAgICJyZWYiLAo+ICsgICAgICAgICAgICAgICAgICAgICAgInhv
IjsKPiArCj4gKyAgICAgICAgI3BoeS1jZWxscyA9IDwwPjsKPiArCj4gKyAgICAgICAgcG93ZXIt
ZG9tYWlucyA9IDwmcnBtaHBkIFJQTUhQRF9DWD47Cj4gKyAgICB9OwoKW1NldmVyaXR5OiBMb3dd
ClNob3VsZCB0aGUgcHJvcGVydHkgb3JkZXJpbmcgYmUgYWxpZ25lZCBhY3Jvc3MgcHJvcGVydGll
cywgcmVxdWlyZWQsIGFuZApleGFtcGxlcz8KCndyaXRpbmctc2NoZW1hLnJzdCBhc2tzIGZvciBw
cm9wZXJ0aWVzIGFuZCByZXF1aXJlZCB0byBmb2xsb3cgdGhlIHNhbWUKb3JkZXIuICBIZXJlLCBw
cm9wZXJ0aWVzIGxpc3RzICNjbG9jay1jZWxscyBiZWZvcmUgY2xvY2tzL2Nsb2NrLW5hbWVzIGFu
ZApwb3dlci1kb21haW5zIGJlZm9yZSAjcGh5LWNlbGxzLCB3aGlsZSByZXF1aXJlZCBwbGFjZXMg
I2Nsb2NrLWNlbGxzIGFmdGVyCmNsb2Nrcy9jbG9jay1uYW1lcyBhbmQgdGhlIGV4YW1wbGUgcGxh
Y2VzICNwaHktY2VsbHMgYmVmb3JlIHBvd2VyLWRvbWFpbnMuCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA3LWRybS1tc20taGRt
aS1lbGl6YS12Mi0wLTg0NGZhZDNkOTU4ZEBvc3MucXVhbGNvbW0uY29tP3BhcnQ9MgoKLS0gCmxp
bnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
