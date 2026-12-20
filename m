Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AE3606A31A
	for <linux-phy@archiver.kernel.org>; Sun, 20 Dec 2026 09:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i2bAZz/F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlVe3tFc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=owP58gQWS+Da+mgyCq0oMB0FeY9IMlenJrDA4xXQ4HU=; b=i2bAZz/Fj4xaRNSgqKbBIjNPlH
	cGPPn8hcn5cLWrNEFufzXFrZWXGJY3upsEFt/FdPvAv5Ih/DG/eSE9nsmNnhleO/nFRR4phePd7/e
	hg5JfZ1KYbAmh9W6q40QPPmh/x0J3SNSfEFvVczZ1srRKvqEhfX8dMrXglminx94ZmtqHI+q46HtZ
	5YrKK9s7QljMHOm7TFn2t27X9lW/u9p8BQNTKYLOgkhAhzguFsyoQrEqbfZaeJSUWsVJPEhHhkrOI
	D9tDJGVR95upIt2vIzGrc+d6jrZnfAKEuq6Qozduh6DDGINJlHRW9XSku0lCpG1qUbcRUChzF0go+
	JejxEYSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCz1-00000005uRk-3hBS;
	Sun, 20 Dec 2026 09:13:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCz1-00000005uRe-0pd5
	for linux-phy@lists.infradead.org;
	Sun, 20 Dec 2026 09:13:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0FEE40F80;
	Sun, 20 Dec 2026 09:13:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF491F000D9;
	Sun, 20 Dec 2026 09:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758013;
	bh=QJFEnZeF51jFwvZNnHk4cMmTotC6Gh+spbbs3WURABA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZlVe3tFcPfop3gSz8RfI8nninHjH5b5zp5P46NYB7tQ8KbqwCyP5I2xFOrqIsVesL
	 zOOAq5Dtvj2e0gBtUthSr6mUZj2LA7G8wwKFc6vKwbiilVPNeIjiQJwHvuYJ+z67fX
	 rmM3ns2oFLdUvqqKMwQOPSRBItA2LJswGp5Z6348N33wG+Laq22ffYOY0urh0NQATf
	 N0rCiB8eoKSzzPfH+Y3EVKwBWWVQ2Zgdn36b+ohgC2AL90vBYE/103KZ2U74gmMMsp
	 MfOwg9EiEnOq2Mbnq2C6CX2wVgEfejcwU3c1u1Tt+lsIM3lRm3cnqmAcDGigL09qJO
	 SWc0bt2lSQCew==
Message-ID: <sashiko-outbox-280201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: exynos7: Add FSYS0 USB host and
 HSIC IDs
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-1-42e5517ef001@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v1-1-42e5517ef001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 09:13:31 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGNsb2Nr
OiBleHlub3M3OiBtdXRhdGluZyBGU1lTMF9OUl9DTEsgYnJlYWtzIERUIEFCSQogIHBvbGljeQot
LQoKY29tbWl0IDAwYmJmNzBhNzc0NDM2YzliMzMwMzM3OTZmMmIwNWY4ZjcyNzFlOWMKQXV0aG9y
OiBKaWFuZyBUaWFueW91IDxqaWFuZ3RpYW55b3UxODlAZ21haWwuY29tPgoKZHQtYmluZGluZ3M6
IGNsb2NrOiBleHlub3M3OiBBZGQgRlNZUzAgVVNCIGhvc3QgYW5kIEhTSUMgSURzCgpUaGlzIGNv
bW1pdCBhZGRzIFVTQiAyLjAgaG9zdCBhbmQgSFNJQyBjbG9jayBJRHMgdG8gdGhlIEV4eW5vczcg
RlNZUzAKYmluZGluZyBoZWFkZXIgYW5kIHVwZGF0ZXMgRlNZUzBfTlJfQ0xLIHRvIG1hdGNoLgoK
PiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9kdC1iaW5kaW5ncy9jbG9jay9leHlub3M3LWNsay5oIGIv
aW5jbHVkZS9kdC1iaW5kaW5ncy9jbG9jay9leHlub3M3LWNsay5oCj4gaW5kZXggZmNlMzNjNzA1
MGM4NS4uNzlmZGRjMmY0YjlmYSAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2R0LWJpbmRpbmdzL2Ns
b2NrL2V4eW5vczctY2xrLmgKPiArKysgYi9pbmNsdWRlL2R0LWJpbmRpbmdzL2Nsb2NrL2V4eW5v
czctY2xrLmgKPiBAQCAtMTM4LDcgKzEzOCwxOCBAQAo+ICAjZGVmaW5lIE9TQ0NMS19QSFlfQ0xL
T1VUX1VTQjMwX1BIWQkJOAo+ICAjZGVmaW5lIEFDTEtfUERNQTAJCQk5Cj4gICNkZWZpbmUgQUNM
S19QRE1BMQkJCTEwCj4gLSNkZWZpbmUgRlNZUzBfTlJfQ0xLCQkJMTEKPiArLyogVVNCIDIuMCBo
b3N0IGFuZCBIU0lDICovCj4gKyNkZWZpbmUgRk9VVF9IU0lDX1BMTAkJCTExCj4gKyNkZWZpbmUg
QUNMS19BSEJfVVNCSFMJCQkxMgo+ICsjZGVmaW5lIEFDTEtfQUhCMkFYSV9VU0JIUwkJMTMKPiAr
I2RlZmluZSBBQ0xLX0FYSVVTX1VTQkhTX0ZTWVMwWAkJMTQKPiArI2RlZmluZSBBQ0xLX1VTQkhP
U1QyMAkJCTE1Cj4gKyNkZWZpbmUgUEhZQ0xLX1VTQkhPU1QyMF9GUkVFQ0xLX0hTSUMxX1VTRVIJ
MTYKPiArI2RlZmluZSBQSFlDTEtfVVNCSE9TVDIwX1BIWUNMT0NLX0hTSUMxX1VTRVIJMTcKPiAr
I2RlZmluZSBTQ0xLX1VTQkhPU1QyMF80OE0JCTE4Cj4gKyNkZWZpbmUgU0NMS19VU0JIT1NUMjBf
SFNJQ180ODBNCTE5Cj4gKyNkZWZpbmUgT1NDQ0xLX1BIWV9DTEtPVVRfVVNCMjBfSFNJQ19QSFkJ
MjAKPiArI2RlZmluZSBGU1lTMF9OUl9DTEsJCQkyMQoKW1NldmVyaXR5OiBMb3ddCkRvZXMgY2hh
bmdpbmcgRlNZUzBfTlJfQ0xLIGZyb20gMTEgdG8gMjEgYnJlYWsgdGhlIERUIGJpbmRpbmcgaGVh
ZGVyIEFCST8KSGVhZGVycyB1bmRlciBpbmNsdWRlL2R0LWJpbmRpbmdzLyBhcmUgc2hhcmVkIHdp
dGggZXh0ZXJuYWwgRFRTIHRyZWVzIGFuZApvdGhlciBwcm9qZWN0cywgc28gZXhpc3RpbmcgbWFj
cm8gdmFsdWVzIHNob3VsZCBub3QgYmUgc2lsZW50bHkgY2hhbmdlZAoodGhlIGNvbW1pdCBtZXNz
YWdlIGFsc28gZG9lcyBub3QgbWVudGlvbiB0aGlzIHVwZGF0ZSkuCgpUaGUgKl9OUl9DTEsgbWFj
cm9zIGFyZSBkcml2ZXIgYXJyYXkgc2l6ZXMgcmF0aGVyIHRoYW4gaGFyZHdhcmUgY2xvY2sgSURz
LAphbmQgZnN5czBfY211X2luZm8ubnJfY2xrX2lkcyBpbiBkcml2ZXJzL2Nsay9zYW1zdW5nL2Ns
ay1leHlub3M3LmMgaXMgdGhlCm9ubHkgaW4tdHJlZSB1c2VyLiAgQ29uc2lkZXIgbGVhdmluZyBG
U1lTMF9OUl9DTEsgdW5jaGFuZ2VkIGFuZCBkZWZpbmluZyBhCmRyaXZlci1sb2NhbCBjbG9jayBj
b3VudCBpbiBjbGstZXh5bm9zNy5jIGluc3RlYWQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIwLXBoeS1zYW1zdW5nLXVzYjIt
ZXh5bm9zNzQyMC1oc2ljLXYxLTAtNDJlNTUxN2VmMDAxQGdtYWlsLmNvbT9wYXJ0PTEKCi0tIAps
aW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBz
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
