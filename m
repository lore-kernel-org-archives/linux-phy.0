Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F9C606A31D
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 12:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cq6xHWeW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFjkDaJY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CylqqX+z7wUHB8bR9EgOwfdcoEhZkm+WuC8cDaU91Cc=; b=cq6xHWeWgKfol57VKpzrs7Sa0W
	i33DKo+2rSMccmMGPPSapnr46nMKmDVtraAgrNZl9EuycWWJpruNzBXM/wbkBEnLG+MozYpdPGyUP
	ZRXm4/Jo2xXyRPKCVEA+2d7bJp6d+F0wpQN0qfsJwDpuM/TmQ+i0DjED5mv0YLDYfrNhYUlR6L2V3
	6Ih07n39ixvgyL/ton14dKFSvt+YLYZSdObwwr3VQrQ2UU+fQPmRL++tqkGk/3raP8K/aTJMSUuy9
	I301fJZlMRip2aCinAy/O6i5N27SQ4jQOr1xnHi7pc84WgRD8WRt3NOaNow1KkNxHwmMr5S8izO8I
	PbLYtV5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc02Q-00000000j3d-1HQL;
	Fri, 11 Dec 2026 12:47:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc02O-00000000j3F-2Rb2
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 12:47:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4C8760F0A;
	Fri, 11 Dec 2026 12:47:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D7B1F0092B;
	Fri, 11 Dec 2026 12:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993267;
	bh=YfMfosnHAalZfqbM5KuZZKD/Ni0gwUgZUqGBTRtYf6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gFjkDaJYTBEb7zAmFvysVgC++5aXgxiF5rqZvWI0ykhw+5k/zNXGQXANa6V0TgczG
	 nPHsUhC0lXzTfafO8l/uz06NvU6hRY3tZYE9ZqQXNNZSOsFnwMPPrwBM/IWk7Y9BDT
	 ARHVPG70LW0w+HZM4llChhEezJkQFXqfl1ZbRJCqJUSnA0VBU9OJFkCoo0ZteQuCJd
	 b+HgK606oIzICUFvdIUBzgjjh/5/Ckr0JJEO1/SIfu14FS+kmQOzuaY+w4uC633Bzo
	 oT2IGJzp2pnULJ98x5sjMhsguYl+4VLdJ2cGenrzYRC5teJft4AF2Uu7C1ycCl2Qk4
	 sHqp7f878PBpQ==
Message-ID: <sashiko-outbox-263432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] phy: qcom-mipi-csi2: Add Hawi support
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211-hawi-maili-camss-v7-3-708d817d7e59@oss.qualcomm.com>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
 <20261211-hawi-maili-camss-v7-3-708d817d7e59@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:47:46 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogcWNvbS1taXBp
LWNzaTI6IGNvbW1vbl9zdGF0dXNfb2Zmc2V0IHVudXNlZCBpbgogIGh3X3ZlcnNpb25fcmVhZCgp
Ci0gW0xvd10gcGh5OiBxY29tLW1pcGktY3NpMjogY29tbWl0IG1lc3NhZ2UgY29udHJhZGljdHMg
ZGlmZiBvbiBsYW5lCiAgdGFibGUKLS0KCmNvbW1pdCBlNjdhMWI4NjJhMjY5ZWJlMWUwZTlhZGY4
ZWY5YjVhM2ExNzc4ZDg1CkF1dGhvcjogSGFuZ3hpYW5nIE1hIDxoYW5neGlhbmcubWFAb3NzLnF1
YWxjb21tLmNvbT4KCnBoeTogcWNvbS1taXBpLWNzaTI6IEFkZCBIYXdpIHN1cHBvcnQKClRoaXMg
Y29tbWl0IGFkZHMgUXVhbGNvbW0gSGF3aSAybm0gTUlQSSBDU0ktMiBELVBIWSBzdXBwb3J0IHdp
dGggYSBuZXcKbGFuZSByZWdpc3RlciB0YWJsZSwgU29DIGNvbmZpZ3VyYXRpb24sIGFuZCBjb21w
YXRpYmxlIHN0cmluZy4KCj4gUmV1c2UgdGhlIEthYW5hcGFsaSBsYW5lIHRhYmxlIGFuZCBhZGp1
c3QgdGhlIGRhdGEtbGFuZSBDVFJMMCB2YWx1ZQo+IGZyb20gMHg4ZSB0byAweDhjIGZvciBIYXdp
LXNwZWNpZmljIHR1bmluZy4KCltTZXZlcml0eTogTG93XQpJcyB0aGlzIGNvbW1pdCBtZXNzYWdl
IGFjY3VyYXRlPwoKVGhlcmUgaXMgbm8gS2FhbmFwYWxpIENTSS0yIGxhbmUgdGFibGUgaW4gdGhl
IHRyZWU7IHRoZSBwYXRjaCBkdXBsaWNhdGVzCmxhbmVfcmVnc194MWU4MDEwMCBpbnRvIGEgbmV3
IGxhbmVfcmVnc19oYXdpX2RwaHkgdGFibGUgcmF0aGVyIHRoYW4KcmV1c2luZyBhbiBleGlzdGlu
ZyBvbmUuICBJdCBhbHNvIGFkZHMgY29tbW9uX3N0YXR1c19vZmZzZXQgdG8gc3RydWN0Cm1pcGlf
Y3NpMnBoeV9kZXZpY2VfcmVncyB3aXRob3V0IG1lbnRpb25pbmcgaXQuCgo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1taXBpLWNzaTItM3BoLWRwaHkuYyBiL2Ry
aXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLW1pcGktY3NpMi0zcGgtZHBoeS5jCj4gaW5kZXgg
OTY2ZDc5Yzk4ZjliMi4uNTA4MDNhYmI2YjM1NCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9x
dWFsY29tbS9waHktcWNvbS1taXBpLWNzaTItM3BoLWRwaHkuYwo+ICsrKyBiL2RyaXZlcnMvcGh5
L3F1YWxjb21tL3BoeS1xY29tLW1pcGktY3NpMi0zcGgtZHBoeS5jCgpbIC4uLiBdCgo+IEBAIC0z
NjksNiArNDg4LDIyIEBAIHN0YXRpYyBzdHJ1Y3QgbWlwaV9jc2kyX2dlbnBkIHgxZV9nZW5wZHNb
XSA9IHsKPiAgCXsgLm5hbWUgPSAibXgiLCAuc2NhbGVkID0gdHJ1ZSB9LAo+ICB9Owo+ICAKPiAr
Y29uc3Qgc3RydWN0IG1pcGlfY3NpMnBoeV9zb2NfY2ZnIG1pcGlfY3NpMl9kcGh5XzJubV9oYXdp
ID0gewo+ICsJLm9wcyA9ICZwaHlfcWNvbV9taXBpX2NzaTJfb3BzXzNwaF8xXzAsCj4gKwkucmVn
X2luZm8gPSB7Cj4gKwkJLmluaXRfc2VxID0gbGFuZV9yZWdzX2hhd2lfZHBoeSwKPiArCQkubGFu
ZV9hcnJheV9zaXplID0gQVJSQVlfU0laRShsYW5lX3JlZ3NfaGF3aV9kcGh5KSwKPiArCQkuY29t
bW9uX3JlZ3Nfb2Zmc2V0ID0gMHgxMDAwLAo+ICsJCS5jb21tb25fc3RhdHVzX29mZnNldCA9IDB4
MTM4LAo+ICsJfSwKCltTZXZlcml0eTogTWVkaXVtXQpJcyBjb21tb25fc3RhdHVzX29mZnNldCBl
dmVyIHVzZWQ/CgpDU0lQSFlfM1BIX0NNTl9DU0lfQ09NTU9OX1NUQVRVU24oKSBzdGlsbCBoYXJk
Y29kZXMgMHhiMCwgYW5kCnBoeV9xY29tX21pcGlfY3NpMl9od192ZXJzaW9uX3JlYWQoKSBuZXZl
ciBwYXNzZXMKcmVncy0+Y29tbW9uX3N0YXR1c19vZmZzZXQuICBPbiBIYXdpLCBldmVyeSBQSFkg
cG93ZXItb24gcmVhZHMKMHgxMGUwLi4weDEwZWMgaW5zdGVhZCBvZiAweDExNjguLjB4MTE3NCwg
bG9nZ2luZyBhIGJvZ3VzIGh3X3ZlcnNpb24uCgpPbmNlIENTSVBIWV8zUEhfQ01OX0NTSV9DT01N
T05fU1RBVFVTbigpIHRha2VzCnJlZ3MtPmNvbW1vbl9zdGF0dXNfb2Zmc2V0LCBtaXBpX2NzaTJf
ZHBoeV80bm1feDFlIHdpbGwgYWxzbyBuZWVkCi5jb21tb25fc3RhdHVzX29mZnNldCA9IDB4YjAg
c28geDFlODAxMDAgZG9lcyBub3QgcmVncmVzcyB0byBvZmZzZXQgMC4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTEtaGF3aS1t
YWlsaS1jYW1zcy12Ny0wLTcwOGQ4MTdkN2U1OUBvc3MucXVhbGNvbW0uY29tP3BhcnQ9MwoKLS0g
CmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
