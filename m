Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B26A606A69F
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 14:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MvFNv5lu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIzdbJv/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y2HhsdqGLlHheyjljONFeLyxu0G82IsfkYGHlXZQwSI=; b=MvFNv5luUDz7yPSx6yqjt9iBlu
	7WMIcbJhAPOz29TKQQQ83tbD4Ji+ofV/6wSNa/zzpzaAM8m1k85OOYhzfIod3EWUVDaddxg/ri5Gs
	S6FQAJFY44CB7O4OZ8RZvWL8Z5ImwYvopj6+5pVtXUcmcnXN2xitVvuVrX+Jqm/pDAJxt6dfb9yxz
	xRFoYM4ATRsy7AfUp5JKTbmPFSedeeguq+7m9fVxXGgCHQnqmv1tsvAQae3djj2Se0M0kGqay5Z6o
	s/qULoQFhhBCJfXs0T0OFHk3LVwzo3jXFfPBZKdTfPN7L2QOECRZQPJ8x2h4OiUcG73aaQ+q4vqvE
	Yc1JNUYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavsl-00000009BUA-2BMz;
	Tue, 08 Dec 2026 14:09:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavsk-00000009BTx-1VNp
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 14:09:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8112F625D0;
	Tue,  8 Dec 2026 14:09:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39931F00A07;
	Tue,  8 Dec 2026 14:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738965;
	bh=LAWLsXZX6t2QLIprTY0SWZFVTfoRvQ1gmMxhkx3cafA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WIzdbJv/EcUThmnQKYWq7kZOOr2IyK3gJKawTdpRmGX8Fv8ExyIo2XBMXu26nVc95
	 BPQ/hwq6AY4gXNI9HRZN7YKaLG7jhSx8OO4q6kQfQdRX7eyxSdYHQOYaUKm70G2xXs
	 jE1KoZFoAArclMqxPLobHRtCU69opE26oPEnSkncBdJwoIuReFgVFjWdOqTKaL4+I2
	 iY8DA/rNf3tOrUEDNKnax/pK25pxz8KpPAZKH9uVPOce4KN4aJ92LnNpCZv2IzOOjF
	 WkZ4PhZ+nzoTRz4rR4WMDrY7OXod5Yzm8XPYVfvzXPji/yGiu2VSPchNAU+NR9dN0W
	 jG8m29x2DTYKw==
Message-ID: <sashiko-outbox-256709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: sun4i-usb: don't touch PHY0 from the detect work
 after phy_exit()
To: "Vinicius Pedrosa" <vinicius.eduardo.pedrosa@gmail.com>
Cc: linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:09:24 +0000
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBzdW40aS11c2I6IG1p
c3NpbmcgRml4ZXMgdHJhaWxlcnMgb24gYnVnLWZpeCBjb21taXQKLS0KCmNvbW1pdCA0ZjMyYmY0
YzExNjFjOGVmNzIwZDY4N2EwM2I4ZDA3NTIzZTMwZWU2CkF1dGhvcjogVmluaWNpdXMgUGVkcm9z
YSA8dmluaWNpdXMuZWR1YXJkby5wZWRyb3NhQGdtYWlsLmNvbT4KCj4gcGh5OiBzdW40aS11c2I6
IGRvbid0IHRvdWNoIFBIWTAgZnJvbSB0aGUgZGV0ZWN0IHdvcmsgYWZ0ZXIgcGh5X2V4aXQoKQo+
Cj4gc3VuNGlfdXNiX3BoeTBfaWRfdmJ1c19kZXRfc2NhbigpIGRyb3BzIHRoZSBQSFkwIG11dGV4
IGJlZm9yZSBpdAo+IGZvcmNlcyB0aGUgc2Vzc2lvbiBlbmQsIHNldHMgdGhlIFBNVSBwYXNzYnkg
Yml0cyBhbmQgcmUtcm91dGVzIFBIWTAsCj4gYW5kIGRvZXNuJ3QgY2hlY2sgcGh5MF9pbml0IGFn
YWluLiBwaHlfZXhpdCgpIHRha2VzIHRoZSBzYW1lIG11dGV4IGFuZAo+IGNhbiBmaW5pc2ggaW4g
dGhhdCB3aW5kb3c6IHRoZSB3b3JrIHRoZW4gd3JpdGVzIFBNVSBhbmQgT1RHIHJvdXRpbmcKPiBy
ZWdpc3RlcnMgb2YgYSBQSFkgdGhhdCB3YXMgYWxyZWFkeSBzaHV0IGRvd24sIGFuZCBzZXRzIHRo
ZSBwYXNzYnkgYml0cwo+IHN1bjRpX3VzYl9waHlfZXhpdCgpIGhhcyBqdXN0IGNsZWFyZWQuCj4K
PiBEbyB0aG9zZSBhY2Nlc3NlcyB1bmRlciB0aGUgbXV0ZXggYW5kIG9ubHkgd2hpbGUgcGh5MF9p
bml0IGlzIHN0aWxsCj4gc2V0LiBUaGUgZXh0Y29uIG5vdGlmaWNhdGlvbnMgc3RheSBvdXRzaWRl
IHRoZSBsb2NrIGFzIGJlZm9yZS4gQQo+IHdvcmsgdGhhdCB3YXMgYWxyZWFkeSBydW5uaW5nIHdo
ZW4gUEhZMCBpcyBleGl0ZWQgYW5kIGluaXRpYWxpc2VkCj4gYWdhaW4gbWF5IHN0aWxsIGFwcGx5
IG9uZSBzYW1wbGUgdGFrZW4gYmVmb3JlIHRoZSBleGl0LCBhcyBpdCBkaWQKPiBiZWZvcmUuIFRo
ZSBydW4gdGhhdCBpbml0IHF1ZXVlcyBzYW1wbGVzIGFnYWluIGFuZCBjb3JyZWN0cyBpdC4KPgo+
IFRoaXMgcmFjZSB3YXMgZm91bmQgYnkgY29kZSBpbnNwZWN0aW9uIHdoaWxlIHJldmlld2luZyB0
aGUgUEhZMAo+IGNsb2NrIGxpZmV0aW1lLiBJdCBoYXMgbm90IGJlZW4gcmVwcm9kdWNlZCBvbiBo
YXJkd2FyZS4gVGhlIGNoYW5nZQo+IHdhcyBjaGVja2VkIHdpdGggYW4gaW50ZXJsZWF2aW5nIG1v
ZGVsIGFuZCBhIFc9MSBidWlsZC4KPgo+IFNpZ25lZC1vZmYtYnk6IFZpbmljaXVzIFBlZHJvc2Eg
PHZpbmljaXVzLmVkdWFyZG8ucGVkcm9zYUBnbWFpbC5jb20+CgpbU2V2ZXJpdHk6IExvd10KVGhp
cyBmaXhlcyBhIGNvbmN1cnJlbmN5IGJ1ZyBpbiBzdW40aV91c2JfcGh5MF9pZF92YnVzX2RldF9z
Y2FuKCkgYWNyb3NzCnRocmVlIHBvc3QtZXh0Y29uIFBIWTAgcmVnaXN0ZXIgYWNjZXNzZXMuICBT
aG91bGQgdGhpcyBpbmNsdWRlIEZpeGVzCnRyYWlsZXJzIGZvciB0aGUgaW50cm9kdWNpbmcgY29t
bWl0cz8KCiAgRml4ZXM6IDFhZWRmM2E3YTQ3YiAoInBoeS1zdW40aS11c2I6IEFkZCBzdXBwb3J0
IGZvciBib2FyZHMgd2l0aCBicm9rZW4gVnVzYi1kZXRlY3Rpb24iKQogIEZpeGVzOiAzZWNjMjVl
MTJmMGUgKCJwaHk6IHN1bjRpLXVzYjogc3VwcG9ydCBhdXRvbWF0aWNhbGx5IHN3aXRjaCBQSFkw
IHJvdXRlIHRvIE1VU0IvSENJIikKICBGaXhlczogZTZmMzJlZmIxYjEyICgicGh5OiBzdW40aS11
c2I6IE1ha2Ugc3VyZSB0byBkaXNhYmxlIFBIWTAgcGFzc2J5IGZvciBwZXJpcGhlcmFsIG1vZGUi
KQoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MTIwODEzNTMzMi4yMDMyNjQ0LTEtdmluaWNpdXMuZWR1YXJkby5wZWRyb3NhQGdtYWls
LmNvbT9wYXJ0PTEKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXBoeQo=
