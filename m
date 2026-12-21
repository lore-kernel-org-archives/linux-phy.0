Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E4E606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 00:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=blxvDJom;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwVXWrrS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5U/v++F4jSTy1aw7bkY7x/Wogmb7JvIB3CWy8Tp36Ew=; b=blxvDJom3CH3JaJbkv6/KK1/Gy
	MidNR69QbKcaz8BfDh3UxYaZj17meczPhxzVwoCkPOYce4+5L8+CukWIsw8UDoAwoOYJ8TzUaRHQz
	uF9IYGGyFMKVygY4ez+H0+pEXxN/FB/LzFAwVM0w7hBPzTCiQI4liHQdXa/ZWPqzVP3U7i6x+G0Lm
	hOw+j8KODC+jRMsXYoF8/K9nNK4SE/wU79Obo03XY+PdZPO1jRUnFUd+Swfg8KLxdy9o/as+We4mg
	UTG3OxLxLursMJQ0NUFC2belMdsuxRYGt5fMZyzQ4u1F+WbCSoc45YXqhnbFENk1xFh+3hdXiur0G
	ZqF6hjQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRYF-000000070pF-3tzQ;
	Mon, 21 Dec 2026 00:46:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRYA-000000070o0-04cP
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 00:46:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3085A60D17;
	Mon, 21 Dec 2026 00:46:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9F71F000D9;
	Mon, 21 Dec 2026 00:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814008;
	bh=BG6BKElwJpje7JBWhLONDBBhKr1SEl1YuGlOg2KlAzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GwVXWrrSItFqrvnBrlRHPDjuyMsReoBEVyg+QGNmlceXOtxNDLQQWHhIr5F0f7NqT
	 r+NaXnOxMDyj5nonHPuFjPM8mMBR6UJaSXFcMR4mFHPCiPvzhG9BOvtYKxz8sKaBt6
	 3Y4bjmXWmb6zIHZXSNMIB3dhKsbdsQbf109anhD4mmRPv6txISPiexmwVFrG7FmuGX
	 /qw2sl1eHfihZtVn3Ckr0HbxLTWsenGK0EqK1+hQMZC7QzDO6tsTxGkDuJ2qQecBue
	 eYEke/CdDIsxm5xkuElhGu+w1h44VknwR/wS65dd0H0ZIEZ2nEf73SRYovXxWr40HU
	 rCDJEGVhrzWjQ==
Message-ID: <sashiko-outbox-280778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 00:46:48 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBzYW1zdW5nLXVz
YjI6IGluY29tcGxldGUgSFNJQyByZXNldCBpbgogIGV4eW5vczc0MjBfaHNpY19wb3dlcl9vbigp
Ci0tCgpjb21taXQgOTIyOWM1ZDUzYmE4M2UxYTFjNWFhMjRiNGE1YzZmY2MyNzdjMDliNQpBdXRo
b3I6IEppYW5nIFRpYW55b3UgPGppYW5ndGlhbnlvdTE4OUBnbWFpbC5jb20+CgpwaHk6IHNhbXN1
bmctdXNiMjogQWRkIEV4eW5vczc0MjAgSFNJQyBzdXBwb3J0CgpUaGlzIGNvbW1pdCBhZGRzIEV4
eW5vczc0MjAgSFNJQyBQSFkgc3VwcG9ydCB0byB0aGUgc2hhcmVkIFNhbXN1bmcgVVNCMgpQSFkg
ZHJpdmVyLCBpbmNsdWRpbmcgZXh0cmEgY2xvY2sgY29uZmlndXJhdGlvbiwgbXV0ZXggc2VyaWFs
aXphdGlvbiBvZgpyZWdpc3RlciBzZXF1ZW5jZXMsIGFuZCBvcHRpb25hbCBWQlVTIHNraXBwaW5n
LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvc2Ftc3VuZy9waHktZXh5bm9zNzQyMC11c2Iy
LmMgYi9kcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M3NDIwLXVzYjIuYwo+IG5ldyBmaWxl
IG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uZTZlMDI3YTg1OGM1OQo+IC0tLSAv
ZGV2L251bGwKPiArKysgYi9kcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M3NDIwLXVzYjIu
Ywo+IEBAIC0wLDAgKzEsMTU4IEBACgpbIC4uLiBdCgo+ICtzdGF0aWMgaW50IGV4eW5vczc0MjBf
aHNpY19wb3dlcl9vbihzdHJ1Y3Qgc2Ftc3VuZ191c2IyX3BoeV9pbnN0YW5jZSAqaW5zdCkKPiAr
ewoKWyAuLi4gXQoKPiArCS8qCj4gKwkgKiBGb2xsb3cgdGhlIEV4eW5vczc0MjAgQ0FMIHNlcXVl
bmNlLiBSZWxlYXNlIHRoZSBob3N0IHJlc2V0Cj4gKwkgKiBiZWZvcmUgY29uZmlndXJpbmcgSFNJ
QyB3aXRob3V0IGEgc2VwYXJhdGUgUEhZIHJlc2V0IHB1bHNlLgo+ICsJICovCj4gKwl2YWwgPSBy
ZWFkbChkcnYtPnJlZ19waHkgKyBFWFlOT1NfNzQyMF9IT1NUUEhZQ1RSTDApOwo+ICsJdmFsICY9
IH5FWFlOT1NfNzQyMF9IT1NUUEhZQ1RSTDBfUEhZU1dSU1RBTEw7Cj4gKwl3cml0ZWwodmFsLCBk
cnYtPnJlZ19waHkgKyBFWFlOT1NfNzQyMF9IT1NUUEhZQ1RSTDApOwo+ICsKPiArCXZhbCA9IHJl
YWRsKGRydi0+cmVnX3BoeSArIEVYWU5PU183NDIwX0hTSUNQSFlDVFJMMSk7Cj4gKwl2YWwgJj0g
fihFWFlOT1NfNzQyMF9IU0lDUEhZQ1RSTDFfUkVGQ0xLU0VMX01BU0sgfAo+ICsJCSBFWFlOT1Nf
NzQyMF9IU0lDUEhZQ1RSTDFfUkVGQ0xLRElWX01BU0sgfAo+ICsJCSBFWFlOT1NfNzQyMF9IU0lD
UEhZQ1RSTDFfU0lERFEgfAo+ICsJCSBFWFlOT1NfNzQyMF9IU0lDUEhZQ1RSTDFfRk9SQ0VTTEVF
UCB8Cj4gKwkJIEVYWU5PU183NDIwX0hTSUNQSFlDVFJMMV9GT1JDRVNVU1BFTkQgfAo+ICsJCSBF
WFlOT1NfNzQyMF9IU0lDUEhZQ1RSTDFfUEhZU1dSU1QpOwo+ICsJdmFsIHw9IEVYWU5PU183NDIw
X0hTSUNQSFlDVFJMMV9SRUZDTEtTRUxfREVGQVVMVCB8Cj4gKwkgICAgICAgRVhZTk9TXzc0MjBf
SFNJQ1BIWUNUUkwxX1JFRkNMS0RJVl8xMjsKPiArCXdyaXRlbCh2YWwsIGRydi0+cmVnX3BoeSAr
IEVYWU5PU183NDIwX0hTSUNQSFlDVFJMMSk7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBleHlu
b3M3NDIwX2hzaWNfcG93ZXJfb24oKSBsZWF2ZSB0aGUgSFNJQyBQSFkgaW5jb21wbGV0ZWx5IHJl
c2V0PwoKQWNyb3NzIGFuIEVIQ0kgc3VzcGVuZC9yZXN1bWUgY3ljbGUsIGV4eW5vczc0MjBfaHNp
Y19wb3dlcl9vZmYoKSBzZXRzCkhPU1RQSFlDVFJMMF9QSFlTV1JTVEFMTCBhbmQgdGhlIEhTSUNQ
SFlDVFJMMSBwb3dlci1kb3duIGJpdHMgd2l0aG91dAphc3NlcnRpbmcgUEhZU1dSU1QuICBPbiBy
ZXN1bWUsIFBIWVNXUlNUQUxMIGlzIGNsZWFyZWQgd2hpbGUgdGhvc2UKYml0cyBhcmUgc3RpbGwg
c2V0LCB3aXRoIG5vIFBIWVNXUlNUIHB1bHNlIGFmdGVyIHJlZmNsayBzZXR1cC4KCkluIHBoeS1l
eHlub3M1MjUwLXVzYjIuYywgZXh5bm9zNTI1MF9wb3dlcl9vbigpIG92ZXJ3cml0ZXMgSFNJQ1BI
WUNUUkwxCndpdGggUEhZU1dSU1Qgc2V0LCB3YWl0cyAxMCB1cywgdGhlbiBjbGVhcnMgUEhZU1dS
U1QgYW5kIHdhaXRzIDgwIHVzLgpXaXRob3V0IGEgc2ltaWxhciByZXNldCBwdWxzZSBoZXJlLCB0
aGUgSFNJQyBQSFkgY2FuIGZhaWwgdG8gaW5pdGlhbGl6ZQpvciByZWNvdmVyIGFmdGVyIHN1c3Bl
bmQuCgpBbHNvLCB0aGlzIHJlYWQtbW9kaWZ5LXdyaXRlIG9uIEhTSUNQSFlDVFJMMSBkb2VzIG5v
dCBjbGVhciBCSVQoMikKKEVYWU5PU181MjUwX0hTSUNQSFlDVFJMWF9VVE1JU1dSU1QgaW4gdGhl
IEV4eW5vczUyNTAgbGF5b3V0KSwgd2hpY2gKd291bGQgbGVhdmUgdGhlIFBIWSBpbiBVVE1JIHJl
c2V0IGlmIHRoYXQgYml0IHdhcyBwcmV2aW91c2x5IGFzc2VydGVkLgoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMS1waHktc2Ft
c3VuZy11c2IyLWV4eW5vczc0MjAtaHNpYy12My0wLWUxM2QzNzhhYTdiYUBnbWFpbC5jb20/cGFy
dD0yCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1w
aHkK
