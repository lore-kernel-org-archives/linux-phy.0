Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51536606A331
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 12:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bcpB6p3d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDtblXJa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FIgtwONepbDhAprW1ovqw26nASPZzjebzQnFRisc74A=; b=bcpB6p3dzXnKwVwaNJ+k5VLqZW
	iK+3bcwOOGFoEB115Hg1cW6gbA0pWO3R+dQCNk8+3Snh88voqM/biAEZ6TYjEl2b/r83c/gjQF14A
	Y0x0TpYAqBzxYmXLBtb1LU4JUlCAYkwufWSg/T6nol75xBrJLx/+jPYqU6jmzkFUPX22hL+bt0lqT
	APGQE2CJOZ5/fGwV59hLlH8fU/SJ8lDHhMAQ7mgLYdZ9kzfolhL8wGmjijSAFSPt/Uzkw6aIvKVec
	LOMMpnRZ4d8frVdU3dl6GFd2yoTwylG+MWQSLOrlkViV3ZkKFaVrTs+pMYjpcRg87vFv+nwgbL6UF
	5ysg4Xdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeAT-00000001zUj-3pAa;
	Sun, 29 Nov 2026 12:38:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeAN-00000001zUd-41s3
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 12:38:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 94D7C40A55;
	Sun, 29 Nov 2026 12:38:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B811F00897;
	Sun, 29 Nov 2026 12:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955883;
	bh=VjIBw3FupJd9cD6INTSiZ+nxnuqPLPluLOovbhIaDJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aDtblXJaV/GHHxADcDXO354YbiXfYxMvbv5io1nUHoRr7YQeWC0EgOtp1+FiJhpn4
	 zioutVSS+/+Z3w3GC/8bwJvcMZTCXoETG4nAOeyj2lWayv4FT+72M1j5LWTSQ7esu8
	 KIAJW8KPWcx7McW7cSEwz7nUNSQxJPf92eLuGwGd9zF7XUWk2UY85qXX+e0JziEu38
	 0Lfe99LCEtok6+X4XYV6uwXnqASOesIrzQqXlkGOYvfN5emPChyfoZk/KWx+fDKOk2
	 MNi0gyjud0tqgjogR2SdjLmE/FT7EbKE1hgAvFPhU87s2tnQ5M+6pSjgR16B9jrya4
	 gFppzJzgQbK2w==
Message-ID: <sashiko-outbox-239591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/16] dt-bindings: display: spacemit: add K3
 Innosilicon DP/eDP controller
To: "Cody Kang" <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261129-k3-display-v4-3-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-3-ce6cf7988202@gmail.com>
Date: Sun, 29 Nov 2026 12:38:02 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGRpc3Bs
YXk6IHNwYWNlbWl0OiBpbnRlcnJ1cHRzIGxpc3RlZCBiZWZvcmUgY2xvY2tzCiAgaW4gazMtaW5u
by1kcAotLQoKY29tbWl0IGQ1YmQwODBlNmJlNDE1NmE1ZmU4Y2QzMTA2OTEwMTc1YTI1YTE2ZjQK
QXV0aG9yOiBDb2R5IEthbmcgPGNvZHlrYW5nQHZzaXQuYWk+CgpkdC1iaW5kaW5nczogZGlzcGxh
eTogc3BhY2VtaXQ6IGFkZCBLMyBJbm5vc2lsaWNvbiBEUC9lRFAgY29udHJvbGxlcgoKVGhpcyBj
b21taXQgYWRkcyB0aGUgRGV2aWNlIFRyZWUgYmluZGluZyBzY2hlbWEgZm9yIHRoZSBJbm5vc2ls
aWNvbgpEaXNwbGF5UG9ydCAvIGVEUCBjb250cm9sbGVyIGludGVncmF0ZWQgaW4gdGhlIFNwYWNl
bWlUIEszIFNvQy4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy9kaXNwbGF5L3NwYWNlbWl0L3NwYWNlbWl0LGszLWlubm8tZHAueWFtbCBiL0RvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L3NwYWNlbWl0L3NwYWNlbWl0LGszLWlu
bm8tZHAueWFtbAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4u
OGE3MzRjNDg3NDhhOQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvZGlzcGxheS9zcGFjZW1pdC9zcGFjZW1pdCxrMy1pbm5vLWRwLnlhbWwK
PiBAQCAtMCwwICsxLDE0MiBAQAoKWyAuLi4gXQoKPiArcHJvcGVydGllczoKPiArICBjb21wYXRp
YmxlOgo+ICsgICAgY29uc3Q6IHNwYWNlbWl0LGszLWlubm8tZHAKPiArCj4gKyAgcmVnOgo+ICsg
ICAgbWF4SXRlbXM6IDEKPiArCj4gKyAgaW50ZXJydXB0czoKPiArICAgIG1heEl0ZW1zOiAxCj4g
KyAgICBkZXNjcmlwdGlvbjogTGluayBhbmQgaG90LXBsdWcgZXZlbnRzLgo+ICsKPiArICBjbG9j
a3M6Cj4gKyAgICBpdGVtczoKPiArICAgICAgLSBkZXNjcmlwdGlvbjogUGl4ZWwgY2xvY2sgZm9y
IHRoZSBjb250cm9sbGVyLgo+ICsgICAgICAtIGRlc2NyaXB0aW9uOgo+ICsgICAgICAgICAgUGl4
ZWwgY2xvY2sgZ2VuZXJhdGVkIGJ5IHRoZSBEUCBQSFkgUExMOyB0aGUgcGl4ZWwgY2xvY2sgYWJv
dmUgaXMKPiArICAgICAgICAgIHBhcmVudGVkIG9udG8gaXQgaW4gdXNlLgo+ICsKPiArICBjbG9j
ay1uYW1lczoKPiArICAgIGl0ZW1zOgo+ICsgICAgICAtIGNvbnN0OiBweGNsawo+ICsgICAgICAt
IGNvbnN0OiBwbGwKClsgLi4uIF0KCj4gK3JlcXVpcmVkOgo+ICsgIC0gY29tcGF0aWJsZQo+ICsg
IC0gcmVnCj4gKyAgLSBpbnRlcnJ1cHRzCj4gKyAgLSBjbG9ja3MKPiArICAtIGNsb2NrLW5hbWVz
CgpbIC4uLiBdCgo+ICsgICAgICAgIGVkcEBjYWM4NDAwMCB7Cj4gKyAgICAgICAgICAgIGNvbXBh
dGlibGUgPSAic3BhY2VtaXQsazMtaW5uby1kcCI7Cj4gKyAgICAgICAgICAgIHJlZyA9IDwweDAg
MHhjYWM4NDAwMCAweDAgMHg0MDAwPjsKPiArICAgICAgICAgICAgaW50ZXJydXB0cyA9IDwxMzIg
SVJRX1RZUEVfTEVWRUxfSElHSD47Cj4gKyAgICAgICAgICAgIGNsb2NrcyA9IDwmc3lzY29uX2Fw
bXUgQ0xLX0FQTVVfRURQMF9QWENMSz4sIDwmZWRwMF9waHk+Owo+ICsgICAgICAgICAgICBjbG9j
ay1uYW1lcyA9ICJweGNsayIsICJwbGwiOwoKW1NldmVyaXR5OiBMb3ddClRoaXMgaXNuJ3QgYSBi
dWcsIGJ1dCBEVCBiaW5kaW5nIHNjaGVtYXMgYW5kIGV4YW1wbGUgbm9kZXMgcGxhY2UgY2xvY2tz
CmFuZCBjbG9jay1uYW1lcyBiZWZvcmUgaW50ZXJydXB0cywgZm9sbG93aW5nIHRoZSBjYW5vbmlj
YWwgcHJvcGVydHkgb3JkZXIKKGNvbXBhdGlibGUsIHJlZywgY2xvY2tzLCBjbG9jay1uYW1lcywg
aW50ZXJydXB0cykuIENvdWxkIGludGVycnVwdHMgYmUKbW92ZWQgYWZ0ZXIgY2xvY2stbmFtZXMg
aW4gcHJvcGVydGllcywgcmVxdWlyZWQsIGFuZCB0aGUgZXhhbXBsZSBub2RlPwoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTEyOS1r
My1kaXNwbGF5LXY0LTAtY2U2Y2Y3OTg4MjAyQGdtYWlsLmNvbT9wYXJ0PTMKCi0tIApsaW51eC1w
aHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
