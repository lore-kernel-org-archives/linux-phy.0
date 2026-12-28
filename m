Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D75606A31F
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 14:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iAD3b+Vw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUOMRCQk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZVnvMJoLflCOjzvZTBW8oIN1cdC4EClW0EbcnvyRiC4=; b=iAD3b+VwuOzpMtu9DPScMW1W2c
	gm/GJ2LEoVifnBTClRxPnzFRO9pFOCuCfyaf+ki8rHbXPqh/l2qptZslDJ5Ghu0semw+dRnAzW35l
	omGtOQKINIHdCEMEek7EnZ8RnLXwK7Y93mD00TwkhlpbkJahtMnVyba2urerItOoxfNg6J+rE4ZwI
	HwT8eUlSB6nci4WiRuCZMpTIf+szwDKJHV0hgA0f9Bnqyi8nFr20GdJkmBRKLWfW34xAqw/f8qCI8
	HiAuttalp6Unj4oW8uG/yOimQYKbQ6Vw/wwt+7Khw3rKCMU4bxxvVmAtMkC57DgXWZXEvsy2dXX/n
	O6nMJGKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBlq-00000002SM2-0fsD;
	Mon, 28 Dec 2026 14:32:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBlp-00000002SLv-12oT
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 14:32:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 080A940FEE;
	Mon, 28 Dec 2026 14:32:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BEE31F000DA;
	Mon, 28 Dec 2026 14:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468336;
	bh=jHa23jtv1j7QvqnH+XTS6eSCLrgHJYF/SiHO1o7s8b0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DUOMRCQk/GafRPX+HWV83p73gW1qTVuCoU7dL9BRFNuHS2F5zdXCEV2O6220TTjLA
	 45fwRmp0Pn+Ffw5ar/pVuLmTlZrIZ2wI916UZTzV1m9s0Gg5DkQxah54TDQCcVzzVN
	 2ChLOJcVV2Xg8yjLIqAdtmdhEkQAvHU4+YdLPesE33kHFCx9BBpqIwDyAX0pD0zmVd
	 R3pWRs4/eZB7oj68xmEbQYl+Tq+rFrkiNsnEOlY7elLXMI6cBeKYoLPlu0/ehxNHXi
	 hhvUHSffWCLFQjPshZu9NYi63oTi2kPPdcNPuqGPDLEHBNtQvowSGM0PQmZlQ1RCr4
	 z1q9F68u/afRg==
Message-ID: <sashiko-outbox-290533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] riscv: dts: spacemit: k3: add USB3 Port A nodes
To: "Iker Pedrosa" <ipedrosa@redhat.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261228-usb3-phy-driver-v1-4-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-4-afedf9d632da@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 14:32:16 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcmlzY3Y6IGR0czogc3Bh
Y2VtaXQ6IHVzYjNhIG9taXRzIHBoeV90eXBlIGNvbnRyYWRpY3RpbmcgZHdjMwogIGNvcmUKLS0K
CmNvbW1pdCAwMTg2OWE5YmEzMDdmMjM1OWRjM2NkOGVkM2YwNWVlOTI4MDliYzljCkF1dGhvcjog
SWtlciBQZWRyb3NhIDxpcGVkcm9zYUByZWRoYXQuY29tPgoKcmlzY3Y6IGR0czogc3BhY2VtaXQ6
IGszOiBhZGQgVVNCMyBQb3J0IEEgbm9kZXMKClRoaXMgY29tbWl0IGFkZHMgdGhlIERXQzMgY29u
dHJvbGxlciBub2RlIGFuZCBpdHMgVVNCIDIuMCBhbmQgVVNCIDMuMCBQSFkKbm9kZXMgZm9yIFVT
QiBQb3J0IEEgdG8gdGhlIFNwYWNlbWlUIEszIGRldmljZSB0cmVlLgoKTGluazogaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvci8yMDI2MTEwNTEwMzEyNS4yNzI3MzQxLTEtY2h1bnlhbi56aGFuZ0Bs
aW51eC5zcGFjZW1pdC5jb20KCj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3YvYm9vdC9kdHMvc3Bh
Y2VtaXQvazMuZHRzaSBiL2FyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazMuZHRzaQo+IGlu
ZGV4IGU4OWQyY2M1Y2E4Y2MuLjI2ZDdiZGM1ZmRlMzcgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNj
di9ib290L2R0cy9zcGFjZW1pdC9rMy5kdHNpCj4gKysrIGIvYXJjaC9yaXNjdi9ib290L2R0cy9z
cGFjZW1pdC9rMy5kdHNpCj4gQEAgLTY4Nyw2ICs2ODcsNDQgQEAgZ21hYzJfYXhpX3NldHVwOiBz
dG1tYWMtYXhpLWNvbmZpZyB7Cj4gIAkJCX07Cj4gIAkJfTsKPiAgCj4gKwkJdXNiM2E6IHVzYkBj
YWQwMDAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAic3BhY2VtaXQsazMtZHdjMyI7Cj4gKwkJCXJl
ZyA9IDwweDAgMHhjYWQwMDAwMCAweDAgMHgxMDAwMD47Cj4gKwkJCWludGVycnVwdHMgPSA8MTE4
IElSUV9UWVBFX0xFVkVMX0hJR0g+Owo+ICsJCQlpbnRlcnJ1cHQtcGFyZW50ID0gPCZzYXBsaWM+
Owo+ICsJCQljbG9ja3MgPSA8JnN5c2Nvbl9hcG11IENMS19BUE1VX1VTQjNfUE9SVEFfQlVTPjsK
PiArCQkJY2xvY2stbmFtZXMgPSAidXNiZHJkMzAiOwo+ICsJCQlyZXNldHMgPSA8JnN5c2Nvbl9h
cG11IFJFU0VUX0FQTVVfVVNCM19BX0FIQj4sCj4gKwkJCQkgPCZzeXNjb25fYXBtdSBSRVNFVF9B
UE1VX1VTQjNfQV9WQ0M+LAo+ICsJCQkJIDwmc3lzY29uX2FwbXUgUkVTRVRfQVBNVV9VU0IzX0Ff
UEhZPjsKPiArCQkJcmVzZXQtbmFtZXMgPSAiYWhiIiwgInZjYyIsICJwaHkiOwo+ICsJCQlzbnBz
LGRpc19lbmJsc2xwbV9xdWlyazsKPiArCQkJc25wcyxkaXNfdTJfc3VzcGh5X3F1aXJrOwo+ICsJ
CQlzbnBzLGRpc191M19zdXNwaHlfcXVpcms7Cj4gKwkJCXNucHMsZGlzLWRlbC1waHktcG93ZXIt
Y2hnLXF1aXJrOwo+ICsJCQlzbnBzLGRpcy10eC1pcGdhcC1saW5lY2hlY2stcXVpcms7Cj4gKwkJ
CXNucHMscGFya21vZGUtZGlzYWJsZS1zcy1xdWlyazsKPiArCQkJc3RhdHVzID0gImRpc2FibGVk
IjsKPiArCQl9OwoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCB1c2IzYSBzcGVjaWZ5IHBoeV90
eXBlID0gInV0bWkiIGxpa2UgdGhlIHNpYmxpbmcgc3BhY2VtaXQsazMtZHdjMwpub2RlcyAodXNi
M2IsIHVzYjNjLCB1c2IzZCwgYW5kIHVzYjJfaG9zdCk/CgpUaGUgY29tbWl0IG1lc3NhZ2Ugc3Rh
dGVzIHRoYXQgdGhlIGR3YzMgY29yZSBuZXZlciBwYXJzZXMgcGh5X3R5cGUsIGJ1dApkd2MzX2dl
dF9wcm9wZXJ0aWVzKCkgY2FsbHMgb2ZfdXNiX2dldF9waHlfbW9kZSgpLCB3aGljaCByZWFkcyB0
aGUKcGh5X3R5cGUgcHJvcGVydHkuICBXaGVuIHBoeV90eXBlIGlzIG9taXR0ZWQsIGR3YzNfaHNf
cGh5X3NldHVwKCkgc2tpcHMKcHJvZ3JhbW1pbmcgRFdDM19HVVNCMlBIWUNGR19QSFlJRiBhbmQg
RFdDM19HVVNCMlBIWUNGR19VU0JUUkRUSU0sCmxlYXZpbmcgdGhvc2UgZmllbGRzIGRlcGVuZGVu
dCBvbiByZXNldCBvciBib290bG9hZGVyIGRlZmF1bHRzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyOC11c2IzLXBoeS1kcml2
ZXItdjEtMC1hZmVkZjlkNjMyZGFAcmVkaGF0LmNvbT9wYXJ0PTQKCi0tIApsaW51eC1waHkgbWFp
bGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
