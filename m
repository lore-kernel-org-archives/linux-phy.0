Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A58E606A31F
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y8CoLT1v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBXPFp3f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fCu1C1E19ZI2T+51jX2yQxNd2xDjtyizCHzUnsKhKjw=; b=Y8CoLT1v4FZumP6pCrpR8hzSeh
	nM+Z96l6qBishZZm0PzfV5o0xO+ykjAWdjOIr0LNiGqqvE5U5tBY7pmZ+el3iaxSibdbud2gjj4/B
	DzgkVx1J33h7sUFKX2sHPOFMMtUj9yQO7zzBGENKXws4nJfQstWSnqYq+TtbNbLDgSXulpA/YnIyp
	15z1K5Icf5gBdQfizttxrGzrIR1iZn7WsA+n/eMrIr5GnQb7O1ynRca2vK8sxnwFh5rKTggtOxsxP
	l6bIxFFqk8yq+8KHsR134KznPNhxAUnr/PVH+X+ZUb4Ecm1PKVvDeKL/5e0cmQR6wADyqyeylHkEo
	tLU8fTYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCoN-00000007A09-0i9d;
	Thu, 31 Dec 2026 09:51:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCoM-000000079zx-1m4r
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:51:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B817A6153A;
	Thu, 31 Dec 2026 09:51:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3781F000DA;
	Thu, 31 Dec 2026 09:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710665;
	bh=/wTifDsFN1JAZdJwXlxt5MW2su+JzbawOLSX2Jt4yU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nBXPFp3fCSnmvb0+l2ypsiImwQrjuSIOpeAeEoSqfowXq2T5ZIHEvjbPie08yUcRn
	 vWlraz0eDj7rwjPfgpMeaJ8wmsy54SVl0GXRbK107KPB03o++9iXReUuVCaDj1Sb95
	 koOzlZI+lYeg3itoEpnL6ws+GTa3c2I4KFZMQVk/9uB1YFJ/ffhxaQb/HmK8XfIvw/
	 OI+COBslJ/PNlRUZ8vZiWmegjNgqkdxABFXzXqMwoYmFasENl0JXZj8o67xxxxfZQg
	 M0WW8BHjWbpLhpUXlt/laWSyoQN0bL+Lu1LiLsMJS6carr66rjlY5quz4U82dLkQWz
	 cm5BDUMhCADEQ==
Message-ID: <sashiko-outbox-293813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/13] arm64: dts: qcom: ipq5018: Add USB Super-Speed
 PHY node
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-9-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-9-487dc1ef1241@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:51:04 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tLXVuaXBoeS0y
OGxwOiBQSFkgcHJvdmlkZXIgcmVnaXN0ZXJlZCBiZWZvcmUgVVNCMyBtdXgKICBzZXR1cAotLQoK
Y29tbWl0IDE2ZDE4ZDMxMTUxZjczMjQwMzNhMGRhMWExZDJlOTBkZTliNjRjNjUKQXV0aG9yOiBH
ZW9yZ2UgTW91c3NhbGVtIDxnZW9yZ2UubW91c3NhbGVtQG91dGxvb2suY29tPgoKYXJtNjQ6IGR0
czogcWNvbTogaXBxNTAxODogQWRkIFVTQiBTdXBlci1TcGVlZCBQSFkgbm9kZQoKVGhpcyBjb21t
aXQgYWRkcyB0aGUgdXNicGh5MSBTdXBlci1TcGVlZCBVU0IzIFBIWSBub2RlIHRvIHRoZSBJUFE1
MDE4CmRldmljZSB0cmVlIGFuZCB3aXJlcyBpdCBhcyBhIGNsb2NrIGlucHV0IHRvIHRoZSBHQ0Mg
bm9kZS4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9pcHE1MDE4LmR0
c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vaXBxNTAxOC5kdHNpCj4gaW5kZXggOWY3ZGVj
MDhiNjNiOC4uNmY1OGU2Y2Q1Y2MwYSAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRz
L3Fjb20vaXBxNTAxOC5kdHNpCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL2lwcTUw
MTguZHRzaQo+IEBAIC0xNzksNiArMTc5LDIzIEBAIHVzYnBoeTA6IHBoeUA1YjAwMCB7Cj4gIAkJ
CXN0YXR1cyA9ICJkaXNhYmxlZCI7Cj4gIAkJfTsKPiAgCj4gKwkJdXNicGh5MTogcGh5QDVkMDAw
IHsKPiArCQkJY29tcGF0aWJsZSA9ICJxY29tLGlwcTUwMTgtdW5pcGh5LXVzYjMtcGh5IjsKPiAr
CQkJcmVnID0gPDB4MDAwNWQwMDAgMHg4MDA+Owo+ICsKPiArCQkJY2xvY2tzID0gPCZnY2MgR0ND
X1VTQjBfUElQRV9DTEs+LAo+ICsJCQkJIDwmZ2NjIEdDQ19VU0IwX1BIWV9DRkdfQUhCX0NMSz47
Cj4gKwo+ICsJCQlyZXNldHMgPSA8JmdjYyBHQ0NfVVNCMF9QSFlfQkNSPjsKPiArCj4gKwkJCSNj
bG9jay1jZWxscyA9IDwwPjsKPiArCQkJI3BoeS1jZWxscyA9IDwwPjsKPiArCj4gKwkJCXFjb20s
cGh5LXVzYi1tdXgtc2VsID0gPCZ0Y3NyIDB4MTA1NDA+Owo+ICsKPiArCQkJc3RhdHVzID0gImRp
c2FibGVkIjsKPiArCQl9OwoKW1NldmVyaXR5OiBMb3ddCkNhbiBhIGNvbmN1cnJlbnRseSBwcm9i
aW5nIFVTQjMgY29uc3VtZXIgYWNxdWlyZSB1c2JwaHkxIGJlZm9yZSB0aGUKVENTUiBVU0IzIG11
eCBpcyBjb25maWd1cmVkPwoKSW4gY29tbWl0ICJwaHk6IHF1YWxjb21tOiBxY29tLXVuaXBoeS1w
Y2llLXVzYjMtMjhscDogQWRkIHN1cHBvcnQgZm9yIFVTQjMKUEhZIG9uIElQUTUwMTgiLCBxY29t
X3VuaXBoeV9wY2llX3VzYjNfcHJvYmUoKSByZWdpc3RlcnMgdGhlIE9GIFBIWQpwcm92aWRlciBi
ZWZvcmUgc2VsZWN0aW5nIHRoZSBVU0IgbXV4OgoKZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFj
b20tdW5pcGh5LXBjaWUtdXNiMy0yOGxwLmM6cWNvbV91bmlwaHlfcGNpZV91c2IzX3Byb2JlKCkg
ewogICAgLi4uCglwaHlfcHJvdmlkZXIgPSBkZXZtX29mX3BoeV9wcm92aWRlcl9yZWdpc3Rlcihw
aHktPmRldiwKCQkJCQkJICAgICBvZl9waHlfc2ltcGxlX3hsYXRlKTsKCWlmIChJU19FUlIocGh5
X3Byb3ZpZGVyKSkKCQlyZXR1cm4gUFRSX0VSUihwaHlfcHJvdmlkZXIpOwoKCWlmIChQSFlfSVNf
VVNCMyhwaHkpKSB7CgkJcmV0ID0gcWNvbV91bmlwaHlfdXNiX211eF9zZWxlY3QocGh5LCB0cnVl
KTsKCQlpZiAocmV0KQoJCQlyZXR1cm4gZGV2X2Vycl9wcm9iZSgmcGRldi0+ZGV2LCByZXQsCgkJ
CQkJICAgICAiZmFpbGVkIHRvIHNlbGVjdCB1c2IgbXV4XG4iKTsKCX0KICAgIC4uLgp9CgpTaW5j
ZSBkZXZtX29mX3BoeV9wcm92aWRlcl9yZWdpc3RlcigpIGltbWVkaWF0ZWx5IHB1Ymxpc2hlcyB0
aGUgcHJvdmlkZXIKb24gcGh5X3Byb3ZpZGVyX2xpc3QsIHdpdGggZndfZGV2bGluaz1vZmYgb3Ig
ZndfZGV2bGluaz1wZXJtaXNzaXZlIGR3YzMKY2FuIGFjcXVpcmUgdXNicGh5MSBhbmQgcmVzZXQg
dGhlIGNvbnRyb2xsZXIgd2hpbGUgdGhlIFN1cGVyU3BlZWQgcGFkcwphcmUgc3RpbGwgbXV4ZWQg
YXdheSwgbGVhdmluZyBsaW5rIHRyYWluaW5nIHN0dWNrIGluIFJ4LkRldGVjdC4KCkNhbGxpbmcg
cWNvbV91bmlwaHlfdXNiX211eF9zZWxlY3QoKSBiZWZvcmUgZGV2bV9vZl9waHlfcHJvdmlkZXJf
cmVnaXN0ZXIoKQp3b3VsZCBjbG9zZSB0aGlzIHdpbmRvdyBhbmQgYXZvaWQgYnJpZWZseSBleHBv
c2luZyB0aGUgcHJvdmlkZXIgb24gZXJyb3IuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0
cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjMxLWlwcTUwMTgtdXNiMy12NS0wLTQ4
N2RjMWVmMTI0MUBvdXRsb29rLmNvbT9wYXJ0PTkKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0
CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
