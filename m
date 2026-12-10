Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C59606A33E
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 18:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=23h/EngK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtO9n/IS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6ZyXJ5f8WTRRZkE7Z87rRmXhZWu/6XyuK5qgRUcLi68=; b=23h/EngKvLAmtYEb0gcZ/RXeAX
	BfWfw4aORTr+6QrZghnCw/zpZ/jff759+1MznpHGKkStu08EJDcZhsUSefJLjeR1OZuKgLoFAiSlK
	BnXblKMY9WlxY6Lu56tCDmWrtPJ31d9r7eGAn5J3h+r/EA5V9KwjXcZWuLZ5sAx6FeCX7KkHPesNT
	QphP/8sWe9lVkt+5+phR4a1G4zgvOfdSMqYHhpU15sshd6GP07er92Cf8NgrrLIVf2xXO2yNHXNKD
	133EhJQP/g6fVezcfbKlyEzzk7fqER9Cj1Cb8DIOrwdMtnz4nVIs788dvJMPbBiqXP49HVZQRPy2T
	FG9GK7qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbilN-0000000GHjC-3TZ2;
	Thu, 10 Dec 2026 18:21:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbilL-0000000GHj2-4A0N
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 18:21:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C7DE61B71;
	Thu, 10 Dec 2026 18:21:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0326F1F0092B;
	Thu, 10 Dec 2026 18:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926863;
	bh=AML4IN5EH4RfVgLeKaCr9V6bUR6WSKMl7IDY5PCmdEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CtO9n/ISfzIWNl/OvzMiY0QApvlCwEzh8P2oMl7+424ls1sVNzr+Qvlb3G5KzqA21
	 iGIx6QjdWj+YNej47lhz+Rk2+CHeVtJ616sc3w3ybmdq/6g3DwrKwpnD49OFvXsZVv
	 fbQA/6tdZH9116Gz1HCodiaVhbEsyQ0myPsNO1adIaweWRNSQtIt/lMzLjRg324aKJ
	 zEjuS5IQzFFFl/2hSvOV1Au7npZkkhXeZr+iPP0WPom99DYek8HpX8ZcGIbCZ8At84
	 S956exbE9Es9M2rKF+jK9dJ0dTwBR9sgV2yN/dfbSWMeyQuZY3mdHeacQP4hBrBE9s
	 0JuKDXdU6Cb+g==
Message-ID: <sashiko-outbox-261830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/21] phy: cadence-torrent: allow config on an
 already-configured DP link
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-16-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-16-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:21:01 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBwaHk6IGNhZGVuY2UtdG9y
cmVudDogdW5wb3dlcmVkIERQVFggUEhZX1JFU0VUIHJlYWQgZHVyaW5nCiAgcHJvYmUKLSBbTWVk
aXVtXSBwaHk6IGNhZGVuY2UtdG9ycmVudDogdHBfZHBfZmluZF91c2VkX2xhbmVzKCkgY2FuIHN0
b3JlCiAgaW52YWxpZCBudW1fbGFuZXMKLS0KCmNvbW1pdCBiYjE0MzBkNzY1ODZmM2MzYmNmYTUw
Y2I5OTNmYTI5NWJjYmQzZDI0CkF1dGhvcjogQmVuamFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmlu
QGJvb3RsaW4uY29tPgoKcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IGFsbG93IGNvbmZpZyBvbiBhbiBh
bHJlYWR5LWNvbmZpZ3VyZWQgRFAgbGluawoKVGhpcyBjb21taXQgYWxsb3dzIERpc3BsYXlQb3J0
IHBoeV9jb25maWd1cmUoKSBjYWxscyB3aGVuIHRoZSBQSFkgd2FzCmFscmVhZHkgY29uZmlndXJl
ZCBieSB0aGUgYm9vdGxvYWRlciwgYW5kIHJlY292ZXJzIHRoZSBhY3RpdmUgRFAgbGFuZQpjb3Vu
dCBmcm9tIFBIWV9SRVNFVCBkdXJpbmcgcHJvYmUuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3Bo
eS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jCj4gaW5kZXggNDBlYmRkY2NlODIxYS4uZjljYTBkMWY2Njk5ZCAx
MDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+
ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gQEAgLTEz
MzgsNiArMTMzOCwyNyBAQCBzdGF0aWMgaW50IHRwX2RwX3ZlcmlmeV9jb25maWcoY29uc3Qgc3Ry
dWN0IHRwX2xpbmsgKmxpbmssCj4gIAlyZXR1cm4gMDsKPiAgfQo+ICAKPiArc3RhdGljIHZvaWQg
dHBfZHBfZmluZF91c2VkX2xhbmVzKGNvbnN0IHN0cnVjdCB0cF9kYXRhICp0cF9kYXRhLCBzdHJ1
Y3QgdHBfbGluayAqbGluaykKPiArewo+ICsJdTMyIG1sYW5lID0gbGluay0+bWxhbmU7Cj4gKwl1
MzIgdXNlZF9sYW5lc19tYXNrOwo+ICsJdTMyIGFsbF9sYW5lX21hc2s7Cj4gKwl1MzIgdmFsdWU7
Cj4gKwo+ICsJYWxsX2xhbmVfbWFzayA9ICgoMVUgPDwgbGluay0+bWF4X2xhbmVzKSAtIDEpIDw8
IG1sYW5lOwo+ICsJdmFsdWUgPSB0cF9yZWdfZHB0eF9yZWFkKHRwX2RhdGEsIFBIWV9SRVNFVCk7
Cj4gKwo+ICsJLyogb25seSBrZWVwIHRoZSBsYW5lcyBub3QgaW4gcmVzZXQgKi8KPiArCXVzZWRf
bGFuZXNfbWFzayA9IHZhbHVlICYgYWxsX2xhbmVfbWFzazsKPiArCj4gKwkvKiBvbmx5IGtlZXAg
dGhlIGxhbmVzIHdpdGggVHggZGlmZmVyZW50aWFsIG91dHB1dCBub3QgaW50byBlbGVjdHJpY2Fs
IGlkbGUgKi8KPiArCXVzZWRfbGFuZXNfbWFzayAmPSAofih2YWx1ZSA+PiBQTUFfVFhfRUxFQ19J
RExFX1NISUZUKSkgJiBhbGxfbGFuZV9tYXNrOwo+ICsKPiArCS8qIHVwZGF0ZSB0aGUgbnVtYmVy
IG9mIHVzZWQgbGFuZXMgKi8KPiArCXVzZWRfbGFuZXNfbWFzayA+Pj0gbWxhbmU7Cj4gKwlsaW5r
LT5udW1fbGFuZXMgPSBfX2Zmcyh+dXNlZF9sYW5lc19tYXNrKTsKPiArfQoKW1NldmVyaXR5OiBN
ZWRpdW1dCkNhbiB0cF9kcF9maW5kX3VzZWRfbGFuZXMoKSBzdG9yZSBhbiBpbnZhbGlkIGxhbmUg
Y291bnQgaW4gbGluay0+bnVtX2xhbmVzPwoKdHBfaXNfYWxyZWFkeV9jb25maWd1cmVkKCkgY2hl
Y2tzIHRoZSBjb250cm9sbGVyLXdpZGUgUEhZX1BNQV9DTU5fQ1RSTDFbMF0KYml0LCBzbyBhIG11
bHRpbGluayBTRVJERVMgd2hlcmUgdGhlIGJvb3Rsb2FkZXIgb25seSBicm91Z2h0IHVwIGEgbm9u
LURQCmxpbmsgbGVhdmVzIGFsbCBEUCBsYW5lcyBpbiByZXNldCBvciBlbGVjdHJpY2FsIGlkbGUu
ICBfX2Zmcyh+MFUpIHRoZW4Kb3ZlcndyaXRlcyBsaW5rLT5udW1fbGFuZXMgd2l0aCAwIChvciAz
IGZvciBwYXJ0aWFsIG1hc2tzKS4KCklmIHRoZSBzeXN0ZW0gc3VzcGVuZHMgYW5kIHJlc3VtZXMg
YmVmb3JlIHBoeV9jb25maWd1cmUoKSBzZXRzIGxhbmVzLAp0cF9kcF9waHlfaW5pdCgpIGNhbGxz
IHRwX2RwX3NldF9sYW5lcyh0cF9kYXRhLCBsaW5rLCAwKSwgbGVhdmluZyBhbGwgRFAKbGFuZXMg
aW4gZWxlY3RyaWNhbCBpZGxlLCBhbmQgdHBfZHBfcnVuKCkgZW5hYmxlcyAwIGxhbmVzIHdoaWxl
IHJldHVybmluZyAwLgoKSW4gdGhhdCBzYW1lIG11bHRpbGluayBjYXNlLCB0cF9waHlfaW5pdCgp
IGFsc28gc2tpcHMgdHBfZHBfcGh5X2luaXQoKSB3aGVuCmFscmVhZHlfY29uZmlndXJlZCBpcyB0
cnVlLCBzbyBQSFlfQVVYX0NUUkwgYW5kIFBIWV9SRVNFVCBiaXQgOCAoMHgwMTAwKSBhcmUKbmV2
ZXIgcHJvZ3JhbW1lZCBiZWZvcmUgdHBfcGh5X2NvbmZpZ3VyZSgpIHJ1bnMuCgpbIC4uLiBdCgo+
IEBAIC0yODAzLDYgKzI4MzEsOSBAQCBzdGF0aWMgaW50IGNkbnNfdG9ycmVudF9waHlfcHJvYmUo
c3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiAgCQlyZXQgPSB0cF9jb25maWd1cmVfbGlu
a3ModHBfZGF0YSk7Cj4gIAkJaWYgKHJldCkKPiAgCQkJZ290byBjbGVhbnVwOwo+ICsJfSBlbHNl
IHsKPiArCQlkZXZfZGJnKGRldiwgImFscmVhZHkgY29uZmlndXJlZFxuIik7Cj4gKwkJdHBfaW5p
dF9hbHJlYWR5X2NvbmZpZ3VyZWRfbGlua3Nfb3B0cyh0cF9kYXRhKTsKPiAgCX0KCltTZXZlcml0
eTogSGlnaF0KSXMgaXQgc2FmZSB0byByZWFkIFBIWV9SRVNFVCBmcm9tIHRwX2RhdGEtPmJhc2Ug
ZHVyaW5nCmNkbnNfdG9ycmVudF9waHlfcHJvYmUoKT8KCk9uIFRJIEszIEo3MjFFIChhcmNoL2Fy
bTY0L2Jvb3QvZHRzL3RpL2szLWo3MjFlLW1haW4uZHRzaSksIGRwdHhfcGh5IGF0CjB4MGEwMzBh
MDAgc2l0cyBpbnNpZGUgdGhlIG1oZHAvRFNTX0VEUDAgYmxvY2sgdW5kZXIgZXhjbHVzaXZlIHBv
d2VyIGRvbWFpbgprM19wZHMgMTUxIGFuZCBjbG9jayBrM19jbGtzIDE1MSAzNiwgc2VwYXJhdGUg
ZnJvbSBzZXJkZXNfd2l6NCAoazNfcGRzIDI5NykuCgpjZG5zX21oZHBfcHJvYmUoKSBjYWxscyBk
ZXZtX29mX3BoeV9nZXRfYnlfaW5kZXgoKSBiZWZvcmUKcG1fcnVudGltZV9lbmFibGUoKSBhbmQg
cG1fcnVudGltZV9yZXN1bWVfYW5kX2dldCgpLCBzbyBUb3JyZW50IFBIWSBwcm9iZQptdXN0IGZp
bmlzaCB3aGlsZSBNSERQIGlzIHN0aWxsIHBvd2VyZWQgb2ZmLgoKV2hlbiB0cF9pc19hbHJlYWR5
X2NvbmZpZ3VyZWQoKSBpcyB0cnVlIGJlY2F1c2UgdGhlIGJvb3Rsb2FkZXIgaW5pdGlhbGl6ZWQg
YQpzaWJsaW5nIG5vbi1EUCBsaW5rIHdpdGhvdXQgcG93ZXJpbmcgb24gTUhEUCwKdHBfaW5pdF9h
bHJlYWR5X2NvbmZpZ3VyZWRfbGlua3Nfb3B0cygpIC0+IHRwX2RwX2ZpbmRfdXNlZF9sYW5lcygp
IHJlYWRzClBIWV9SRVNFVCB1bnBvd2VyZWQgYW5kIHVuY2xvY2tlZCwgcmlza2luZyBhbiBleHRl
cm5hbCBhYm9ydCBvciBidXMgaGFuZy4KCkRlZmVycmluZyB0aGUgUEhZX1JFU0VUIHJlYWQgdG8g
YSBwaHlfb3BzIGNhbGxiYWNrLCBhZnRlciBjZG5zLW1oZHA4NTQ2IGhhcwpwb3dlcmVkIG9uIE1I
RFAsIHdvdWxkIGF2b2lkIHRvdWNoaW5nIHRoZSByZWdpc3RlciB3aW5kb3cgZHVyaW5nIHByb2Jl
LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MTIxMC1waHktY2FkZW5jZS10b3JyZW50LW5nLXYzLTAtMmNjZGQ0YmU0NWRkQGJvb3Rs
aW4uY29tP3BhcnQ9MTYKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXBoeQo=
