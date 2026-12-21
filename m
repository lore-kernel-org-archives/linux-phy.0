Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472D7606A681
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 13:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iZtvQftc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvBDtoSz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kI3kwoAdwhTkdQipL+4jZ9sp8J5UhkyWgRDI9NYZr/k=; b=iZtvQftc1owr55xgg+IjhxqHMa
	YEFjx4bWFNoy3flEyaPfHz22BnLtQ42cxtUHQDUdVLJFIy8HLgQSp9aCwp5WntrAd0R56qlOYfds+
	9cuZjJA1Ru8pJzDwM3TGl3I2UZlQ6+EYsiysHwmBwhcotzT/+nV5YvhK7poM4QRPz1t+X5Qqk2kVG
	+7jcEXj1hdnuJRQvCH69Us9vimSWXabjA+Ys1LGk2vqDeXD1cH58ft+fxKChfMhFKkjNslNObYaWa
	lz8geqM+ABNR8KCVxUeBdI8RSRhsmcSz+lq7ijrz40obuaOilwbDxVEE9gmelPFW6+INP2ddiwDW5
	Y943G3YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfddK-00000008AG2-3XdO;
	Mon, 21 Dec 2026 13:40:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfddJ-00000008AFu-1n7H
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 13:40:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C2B4861CF5;
	Mon, 21 Dec 2026 13:40:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275BE1F000DA;
	Mon, 21 Dec 2026 13:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860456;
	bh=o/+rYRXHbsiTgXjSeCD5FtvSb7GJK7VpQkiwM4bnyYY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jvBDtoSzj5H9z7mVDsQ3YHhFt4O23HlBDPOyzsiSqN/GHO0xt6PmRLxCjKtGWCCc6
	 0aeo87O1lixtu9N2dSulwWAm9qM8bL30BDbr8kcv692JCoydScPttlX/HwWBdsvYuk
	 7xL93HFh1I/WygolbeYP5hOhKWxf+7GgsyApQnZaB1S9X5qLW+TSu1nIDa0zmKyzES
	 sFZp2kjK3siWiPMPIljCzyQ2hnNN36r4qA/nSY4S+RSKTjHlW342O6uXJdsTaEvsOu
	 BVvagpKqWxKMnAMdeNP9vg+nDKP27Wt1JjM9YSlECKVBBOzrv/G7Q+LarY+Fv7Ns1h
	 htv3bpwhOeDmw==
Message-ID: <sashiko-outbox-281728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/5] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-1-322e6107aad7@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v4-1-322e6107aad7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:40:55 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogRXh5bm9zNzQyMCBob3N0IGFuZCBicmlkZ2UgY2xvY2tzIHBsYWNlZCBvbgogIFBIWSBiaW5k
aW5nCi0tCgpjb21taXQgOTkzMzJiNDJmNmRmNzI4ZTBjODEyMWRlMGRmZWQxODZkYjdhNWEyOApB
dXRob3I6IEppYW5nIFRpYW55b3UgPGppYW5ndGlhbnlvdTE4OUBnbWFpbC5jb20+CgpkdC1iaW5k
aW5nczogcGh5OiBzYW1zdW5nLHVzYjItcGh5OiBEZXNjcmliZSBFeHlub3M3NDIwIEhTSUMKClRo
aXMgY29tbWl0IGFkZHMgdGhlIHNhbXN1bmcsZXh5bm9zNzQyMC11c2IyLXBoeSBjb21wYXRpYmxl
IHRvIHRoZSBTYW1zdW5nClVTQiAyLjAgUEhZIGJpbmRpbmcgd2l0aCBuaW5lIGNsb2NrcyBmb3Ig
dGhlIEV4eW5vczc0MjAgSFNJQyBQSFksIHdoaWxlCmRpc2FsbG93aW5nIHNhbXN1bmcsc3lzcmVn
LXBoYW5kbGUgYW5kIHZidXMtc3VwcGx5IG9uIHRoYXQgU29DLgoKPiBkaWZmIC0tZ2l0IGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9zYW1zdW5nLHVzYjItcGh5LnlhbWwg
Yi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3NhbXN1bmcsdXNiMi1waHku
eWFtbAo+IGluZGV4IDdkYjc2MDVhODJlMjEuLjhjN2UyMGVmODAyZGUgMTAwNjQ0Cj4gLS0tIGEv
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9zYW1zdW5nLHVzYjItcGh5Lnlh
bWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3NhbXN1bmcs
dXNiMi1waHkueWFtbAoKWyAuLi4gXQoKPiBAQCAtMzIsMTcgKzMzLDM0IEBAIHByb3BlcnRpZXM6
Cj4gICAgICAgIC0gc2Ftc3VuZyxleHlub3M0eDEyLXVzYjItcGh5Cj4gICAgICAgIC0gc2Ftc3Vu
ZyxleHlub3M1MjUwLXVzYjItcGh5Cj4gICAgICAgIC0gc2Ftc3VuZyxleHlub3M1NDIwLXVzYjIt
cGh5Cj4gKyAgICAgIC0gc2Ftc3VuZyxleHlub3M3NDIwLXVzYjItcGh5Cj4gICAgICAgIC0gc2Ft
c3VuZyxzNXB2MjEwLXVzYjItcGh5Cj4gIAo+ICAgIGNsb2NrczoKPiArICAgIG1pbkl0ZW1zOiAy
Cj4gICAgICBpdGVtczoKPiAtICAgICAgLSBkZXNjcmlwdGlvbjogUEhZIG1vZHVsZSBnYXRlIGNs
b2NrLgo+IC0gICAgICAtIGRlc2NyaXB0aW9uOiBSZWZlcmVuY2UgcmF0ZSBjbG9jayBvZiBQSFkg
bW9kdWxlLgo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBQSFkgbW9kdWxlIGdhdGUgY2xvY2sKPiAr
ICAgICAgLSBkZXNjcmlwdGlvbjogUEhZIHJlZmVyZW5jZSBjbG9jawo+ICsgICAgICAtIGRlc2Ny
aXB0aW9uOiBVU0IgaGlnaCBzcGVlZCBBSEIgYnVzIGNsb2NrCj4gKyAgICAgIC0gZGVzY3JpcHRp
b246IFVTQiBoaWdoIHNwZWVkIEFIQiB0byBBWEkgYnJpZGdlIGNsb2NrCj4gKyAgICAgIC0gZGVz
Y3JpcHRpb246IFVTQiBoaWdoIHNwZWVkIEFYSSB1cHNpemVyIGNsb2NrCj4gKyAgICAgIC0gZGVz
Y3JpcHRpb246IEhTSUMgUExMIG91dHB1dCBnYXRlIGF0IDQ4MCBNSHoKPiArICAgICAgLSBkZXNj
cmlwdGlvbjogVVNCIGhvc3QgY2xvY2sgYXQgNDggTUh6Cj4gKyAgICAgIC0gZGVzY3JpcHRpb246
IEhTSUMgZnJlZS1ydW5uaW5nIGNsb2NrIGF0IDYwIE1Iego+ICsgICAgICAtIGRlc2NyaXB0aW9u
OiBIU0lDIFBIWSBjbG9jayBhdCA2MCBNSHoKPiAgCj4gICAgY2xvY2stbmFtZXM6Cj4gKyAgICBt
aW5JdGVtczogMgo+ICAgICAgaXRlbXM6Cj4gICAgICAgIC0gY29uc3Q6IHBoeQo+ICAgICAgICAt
IGNvbnN0OiByZWYKPiArICAgICAgLSBjb25zdDogYWhiCj4gKyAgICAgIC0gY29uc3Q6IGFoYjJh
eGkKPiArICAgICAgLSBjb25zdDogYXhpdXMKPiArICAgICAgLSBjb25zdDogaHNpYwo+ICsgICAg
ICAtIGNvbnN0OiB1c2Job3N0Cj4gKyAgICAgIC0gY29uc3Q6IGZyZWUKPiArICAgICAgLSBjb25z
dDogaHNpY19waHkKCltTZXZlcml0eTogTWVkaXVtXQpBcyByZXBvcnRlZCBieSBLcnp5c3p0b2Yg
S296bG93c2tpIG9uIHYzIFsxXSwgYXJlIGFoYiwgYWhiMmF4aSwgYXhpdXMsCmFuZCB1c2Job3N0
IGFjdHVhbGx5IGNsb2NrIGlucHV0cyB0byB0aGUgSFNJQyBQSFkgYmxvY2s/ICBSZXF1aXJpbmcg
dGhlbQppbiBzYW1zdW5nLGV4eW5vczc0MjAtdXNiMi1waHkgbG9ja3MgaG9zdC1jb250cm9sbGVy
IGJ1cyBicmlkZ2VzIGFuZCBhCmhvc3QgZnVuY3Rpb25hbCBjbG9jayBpbnRvIHRoZSBwZXJtYW5l
bnQgUEhZIERUIEFCSS4KClRoZSBhaGIsIGFoYjJheGksIGFuZCBheGl1cyBnYXRlcyBhcmUgYnVz
LWludGVyY29ubmVjdCBicmlkZ2VzIGZvciB0aGUKVVNCIDIuMCBob3N0IGNvbnRyb2xsZXIsIGFu
ZCB1c2Job3N0IGlzIHRoZSA0OCBNSHogaG9zdCBjbG9jay4gIE9uIHRoZQpzYW1lIEV4eW5vczcg
U29DLCB0aGUgYW5hbG9nb3VzIEFYSSB1cHNpemVyIGNsb2NrICh1c2JkcmQzMF9heGl1c19jbGsp
CmJlbG9uZ3MgdG8gdGhlIHNhbXN1bmcsZXh5bm9zNy1kd3VzYjMgbm9kZSBpbiBleHlub3M3LmR0
c2ksIG5vdCB0aGUgUEhZLgoKQ29tbWl0ICJwaHk6IHNhbXN1bmctdXNiMjogQWRkIEV4eW5vczc0
MjAgSFNJQyBzdXBwb3J0IiBvbmx5IHRvdWNoZXMgdGhlClBIWSdzIG93biByZWdpc3RlciBzcGFj
ZSBhbmQgUE1VIGlzb2xhdGlvbiwgbm90IHRoZSBFSENJIGJsb2NrLiAgQm90aAplaGNpLWV4eW5v
cy5jIGFuZCBvaGNpLWV4eW5vcy5jIGFscmVhZHkgZW5hYmxlIGhvc3QgY2xvY2tzIGJlZm9yZQpw
aHlfcG93ZXJfb24oKSBhbmQgZGlzYWJsZSB0aGVtIG9ubHkgYWZ0ZXIgcGh5X3Bvd2VyX29mZigp
LgoKU2hvdWxkIGFoYiwgYWhiMmF4aSwgYXhpdXMsIGFuZCB1c2Job3N0IGluc3RlYWQgYmUgZGVz
Y3JpYmVkIGluCkRvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91c2Ivc2Ftc3VuZyxl
eHlub3MtdXNiMi55YW1sIGFuZAptYW5hZ2VkIGJ5IHRoZSBob3N0IGNvbnRyb2xsZXIgZHJpdmVy
PwoKWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMjEtZWR1Y2F0aW9uYWwtc3Rp
cnJpbmctbWVlcmthdC1hMDZhZWFAcXVvbGwKCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjEtcGh5LXNhbXN1bmctdXNiMi1leHlu
b3M3NDIwLWhzaWMtdjQtMC0zMjJlNjEwN2FhZDdAZ21haWwuY29tP3BhcnQ9MQoKLS0gCmxpbnV4
LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
