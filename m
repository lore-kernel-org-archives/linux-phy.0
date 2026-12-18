Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5CB606A68A
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XdIB87m2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMDlomSQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5fTKkQV57gFBuuEwi2EJHCinVeQ78twS07zZX3STOU=; b=XdIB87m2KO9sR/4hOTD6RsIC86
	U+/TgiBvhbV8iOl1zWc3ZEaOjQxKNbGfOawDI3sEM0F/cnmUSCGauF8aKqdZAL4RJI1NmtAKFep1d
	kNsIq2sKYWmkKafo+8PxAO/asQahwIEv+Wvcvm1fKACOYf996wypTb+1DAhc7BoKL69Olnp8VD4mw
	uvdrqjWRCRYUabwTSby19aKtZ6WxGzc1YF4201GS3cQjN5MsbrAl7tXu5qdhYNBydw9S39Oeu0WIR
	mqlxEKEHnmOXpqdypQUwkj4kC/iT/LklSgk7CcVNVd60xUfmFacZINseibDDwSU9P5IExM6uA9KtU
	IuQyey9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXOu-00000002SH6-0UBO;
	Fri, 18 Dec 2026 12:49:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXOt-00000002SGy-0Go7
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:49:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 81035406FD;
	Fri, 18 Dec 2026 12:49:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076471F000D9;
	Fri, 18 Dec 2026 12:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598170;
	bh=YL76mkGWThdEeJyaAf3kz0zRpaqOJau/W6q4tC9MnGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XMDlomSQLnpf0Tm3SnUA4mYZaZ/TcWVrXz5BTH6alaAW46ylW2qNfqhWMF9E3BPLG
	 8mj6mti/euMEsvrA2vvzqJZlFC/ExvX8l07TmOIWbJzF3ciY80dLt1iwe5kXzN2T1Y
	 Q5KalxFtHZBwvyf21VrTtqCJ3f/eOvs6YZvO6/4fxjJ80V721tUCWZGpm8dY6lIz42
	 3YhIgfhZnKthlhopcZrTu0oStjWA7+WlTGMTscJafrBHHRFNckCs+r/qjYwrv+amUh
	 OCgxEUScm4uUB5TECBLA2guRuaQ+9gbPEzR/SD1tSXVhp/5pUETouj1LcviZeO+6ra
	 1vSqBZZTT5bTA==
Message-ID: <sashiko-outbox-277668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:49:29 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHJtL21zbS9kcHU6IGlu
dGZfOSBhbmQgaW50Zl8xMCBpbnRyX3VuZGVycnVuIHVzZSBJTlRSMgogIGluc3RlYWQgb2YgSU5U
UgotLQoKY29tbWl0IDhlMWM3OGY3OWZlOGM1MjRlNWQ0MjY1N2E5NjBhODc4YmJmYjY5YjYKQXV0
aG9yOiBNYWhhZGV2YW4gUCA8bWFoYWRldmFuLnBAb3NzLnF1YWxjb21tLmNvbT4KCmRybS9tc20v
ZHB1OiBBZGQgc3VwcG9ydCBmb3IgRFBVIDEyLjEgb24gTm9yZAoKVGhpcyBjb21taXQgYWRkcyB0
aGUgRFBVIDEyLjEgaGFyZHdhcmUgY2F0YWxvZyBlbnRyeSBmb3IgdGhlIFF1YWxjb21tIE5vcmQK
U29DIGFuZCByZWdpc3RlcnMgdGhlIHFjb20sbm9yZC1kcHUgY29tcGF0aWJsZSBzdHJpbmcgaW4g
ZHB1X2ttcy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUxL2Nh
dGFsb2cvZHB1XzEyXzFfbm9yZC5oIGIvZHJpdmVycy9ncHUvZHJtL21zbS9kaXNwL2RwdTEvY2F0
YWxvZy9kcHVfMTJfMV9ub3JkLmgKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAw
MDAwMDAwMDAuLjE3ZGM4NzNlOTU5ZDkKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZHJpdmVycy9n
cHUvZHJtL21zbS9kaXNwL2RwdTEvY2F0YWxvZy9kcHVfMTJfMV9ub3JkLmgKClsgLi4uIF0KCj4g
Kwl9LCB7Cj4gKwkJLm5hbWUgPSAiaW50Zl85IiwgLmlkID0gSU5URl85LAo+ICsJCS5iYXNlID0g
MHgzZDAwMCwgLmxlbiA9IDB4NGJjLAo+ICsJCS50eXBlID0gSU5URl9EUCwKPiArCQkuY29udHJv
bGxlcl9pZCA9IE1TTV9EUF9DT05UUk9MTEVSXzEsCj4gKwkJLnByb2dfZmV0Y2hfbGluZXNfd29y
c3RfY2FzZSA9IDI0LAo+ICsJCS5pbnRyX3VuZGVycnVuID0gRFBVX0lSUV9JRFgoTURQX1NTUFBf
VE9QMF9JTlRSMiwgNSksCj4gKwkJLmludHJfdnN5bmMgPSBEUFVfSVJRX0lEWChNRFBfU1NQUF9U
T1AwX0lOVFIsIDYpLAo+ICsJfSwgewo+ICsJCS5uYW1lID0gImludGZfMTAiLCAuaWQgPSBJTlRG
XzEwLAo+ICsJCS5iYXNlID0gMHgzZTAwMCwgLmxlbiA9IDB4NGJjLAo+ICsJCS50eXBlID0gSU5U
Rl9EUCwKPiArCQkuY29udHJvbGxlcl9pZCA9IE1TTV9EUF9DT05UUk9MTEVSXzEsCj4gKwkJLnBy
b2dfZmV0Y2hfbGluZXNfd29yc3RfY2FzZSA9IDI0LAo+ICsJCS5pbnRyX3VuZGVycnVuID0gRFBV
X0lSUV9JRFgoTURQX1NTUFBfVE9QMF9JTlRSMiwgMiksCj4gKwkJLmludHJfdnN5bmMgPSBEUFVf
SVJRX0lEWChNRFBfU1NQUF9UT1AwX0lOVFIsIDMpLAo+ICsJfSwKPiArfTsKCltTZXZlcml0eTog
TWVkaXVtXQpBcyByZXBvcnRlZCBieSBLb25yYWQgRHliY2lvIG9uIHY1IFsxXSwgc2hvdWxkIGlu
dHJfdW5kZXJydW4gZm9yIGludGZfOSBhbmQKaW50Zl8xMCB1c2UgTURQX1NTUFBfVE9QMF9JTlRS
IGluc3RlYWQgb2YgTURQX1NTUFBfVE9QMF9JTlRSMj8KCkFsbCBvdGhlciBpbnRlcmZhY2VzIGlu
IG5vcmRfaW50ZltdIHBhaXIgaW50cl91bmRlcnJ1biBhbmQgaW50cl92c3luYyBvbgphZGphY2Vu
dCBiaXRzIG9mIE1EUF9TU1BQX1RPUDBfSU5UUi4gIFdpdGggTURQX1NTUFBfVE9QMF9JTlRSMiwg
ZW5hYmxpbmcKaW50Zl85IG9yIGludGZfMTAgcmVnaXN0ZXJzIHRoZSB1bmRlcnJ1biBJUlEgb24g
dGhlIHdyb25nIGJhbmssIG1pc3NpbmcgcmVhbAp1bmRlcnJ1bnMgYW5kIHJpc2tpbmcgc3B1cmlv
dXMgdW5kZXJydW4gY2FsbGJhY2tzLgoKWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvZGZj
NjZiZDctOGZmNS00Mjc1LWE3ZjAtYjE4YzIxNmMyODQ5QG9zcy5xdWFsY29tbS5jb20KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MTgtbm9yZC1kcnYtZHQtdjYtMC1lZTQwMjcyYTljODBAb3NzLnF1YWxjb21tLmNvbT9wYXJ0PTYK
Ci0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
