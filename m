Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3199D606A680
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 14:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3zdT2WzT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TpGk4MZv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rd6sf6KShZJGj7DQiNiki/3JSKoD+w7tsuENNjelRmw=; b=3zdT2WzTrhxKwtqoaU07rMp5py
	EYkYvjsClw6WXdy8qXulqd4FJxvxpuPPQ5SZ3l5PaRFSFnj4swSBZeTJn9AJR7FhSlVvpemik8C7v
	0tibWC1uAmCLMU65wS0FFRID3cEXswjzXsukTUgQAjNeqlH/8XAIXJGYVx+loBuGw65mDXFSu3YN5
	HSSqFkwL5D+e9UkZQELldY3g6ye5wmCzbM4oGTggJ/WMHgY1QaAwiFgaaic4xGBr7qXQQOvon4iYU
	ToPUZ3dQ712w5Fcu9UZSZufVBnbNVhoeDzOuNhrro5HAptcNkd3c6ZArSOuFXBjyvVvfmC6AfxWBx
	UNjzQAZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1cW-00000000y9x-41JW;
	Fri, 11 Dec 2026 14:29:12 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1cT-00000000y94-38HZ
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 14:29:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9F354C000A4;
	Fri, 11 Dec 2026 14:29:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9BE2260223;
	Fri, 11 Dec 2026 14:29:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C335111ED084C;
	Fri, 11 Dec 2026 15:29:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796999346; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2BqfHnvDN9x+GgU+8o9Rw6LpfxYuhqTDPak8rWoqchI=;
	b=TpGk4MZvPt+SLRpiXwRE28GbYEhoEbUQJJJ/O2EbaHtf/iFBybwSb9oMm6azr/fF7+qRGh
	UFvykeS3ANAd+KEzuHias7Ga7lmKP5yYYv8dF6+LiwSTKxAbVTqbTbfxgnVYxNdwS7UD8w
	CiCjKYn4fe3qbzJJqAVUrmYc34wKhFvAVzMA6vCPpUBerkTgFS7NmYCavpv8MuO5scX5bI
	j8Ls0dcHazOSBsf7/y8XpM3vpBPeQuGxjJFPUJnikSXjfVtewztrxyQhB4iIxEur4Fq+7d
	KnkJpH8aDEJfgNkKauiTM3KbfyM4ALse5Tr+GDvtTVwF3hi6b/86+D/5IRafiw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 13/21] phy: cadence-torrent: rework ref clock init and probe
 cleanup
Date: Fri, 11 Dec 2026 15:29:03 +0100
Message-ID: <vfWwh1swTBWjC5lzT0ZyDQ@bootlin.com>
In-Reply-To: <sashiko-outbox-261756@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-13-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261756@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_062909_952287_588DE3CA 
X-CRM114-Status: GOOD (  10.49  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDY6MzTigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiA+ICtzdGF0aWMgaW50IHRwX3JlZl9jbGtfaW5pdChjb25zdCBz
dHJ1Y3QgdHBfZGF0YSAqdHBfZGF0YSwgc3RydWN0IGNsayAqY2xrLCBjb25zdCBjaGFyICpuYW1l
LAo+ID4gKwkJCSAgIGVudW0gY2Ruc190b3JyZW50X3JlZl9jbGsgKnBfcmVmX2Nsa19yYXRlKQo+
ID4gIHsKPiA+IC0JdW5zaWduZWQgbG9uZyByZWZfY2xrMV9yYXRlOwo+ID4gLQl1bnNpZ25lZCBs
b25nIHJlZl9jbGtfcmF0ZTsKPiA+ICsJc3RydWN0IGRldmljZSAqZGV2ID0gdHBfZGF0YS0+ZGV2
Owo+ID4gKwl1MzIgcmVmX2Nsa19yYXRlOwo+ID4gIAlpbnQgcmV0Owo+ID4gIAo+ID4gLQlyZXQg
PSBjbGtfcHJlcGFyZV9lbmFibGUodHBfZGF0YS0+Y2xrKTsKPiA+ICsJcmV0ID0gY2xrX3ByZXBh
cmVfZW5hYmxlKGNsayk7Cj4gPiAgCWlmIChyZXQpIHsKPiA+IC0JCWRldl9lcnIodHBfZGF0YS0+
ZGV2LCAiRmFpbGVkIHRvIHByZXBhcmUgcmVmIGNsb2NrOiAlZFxuIiwgcmV0KTsKPiA+ICsJCWRl
dl9lcnIoZGV2LCAiRmFpbGVkIHRvIHByZXBhcmUgJXMgcmVmIGNsb2NrOiAlZFxuIiwgbmFtZSwg
cmV0KTsKPiA+ICAJCXJldHVybiByZXQ7Cj4gPiAgCX0KPiA+ICAKPiA+IC0JcmVmX2Nsa19yYXRl
ID0gY2xrX2dldF9yYXRlKHRwX2RhdGEtPmNsayk7Cj4gPiArCXJlZl9jbGtfcmF0ZSA9IGNsa19n
ZXRfcmF0ZShjbGspOwo+ID4gIAlpZiAoIXJlZl9jbGtfcmF0ZSkgewo+ID4gLQkJZGV2X2Vycih0
cF9kYXRhLT5kZXYsICJGYWlsZWQgdG8gZ2V0IHJlZiBjbG9jayByYXRlXG4iKTsKPiA+ICsJCWRl
dl9lcnIoZGV2LCAiRmFpbGVkIHRvIGdldCAlcyByZWYgY2xvY2sgcmF0ZVxuIiwgbmFtZSk7Cj4g
PiAgCQlyZXQgPSAtRUlOVkFMOwo+ID4gIAkJZ290byBkaXNhYmxlX2NsazsKPiA+ICAJfQo+ID4g
IAo+ID4gIAlzd2l0Y2ggKHJlZl9jbGtfcmF0ZSkgewo+ID4gIAljYXNlIFJFRl9DTEtfMTlfMk1I
WjoKPiA+IC0JCXRwX2RhdGEtPnJlZl9jbGtfcmF0ZSA9IENMS18xOV8yX01IWjsKPiA+ICsJCSpw
X3JlZl9jbGtfcmF0ZSA9IENMS18xOV8yX01IWjsKPiA+ICAJCWJyZWFrOwo+ID4gIAljYXNlIFJF
Rl9DTEtfMjVNSFo6Cj4gPiAtCQl0cF9kYXRhLT5yZWZfY2xrX3JhdGUgPSBDTEtfMjVfTUhaOwo+
ID4gKwkJKnBfcmVmX2Nsa19yYXRlID0gQ0xLXzI1X01IWjsKPiA+ICAJCWJyZWFrOwo+ID4gIAlj
YXNlIFJFRl9DTEtfMTAwTUhaOgo+ID4gLQkJdHBfZGF0YS0+cmVmX2Nsa19yYXRlID0gQ0xLXzEw
MF9NSFo7Cj4gPiArCQkqcF9yZWZfY2xrX3JhdGUgPSBDTEtfMTAwX01IWjsKPiA+ICAJCWJyZWFr
Owo+ID4gIAljYXNlIFJFRl9DTEtfMTU2XzI1TUhaOgo+ID4gLQkJdHBfZGF0YS0+cmVmX2Nsa19y
YXRlID0gQ0xLXzE1Nl8yNV9NSFo7Cj4gPiArCQkqcF9yZWZfY2xrX3JhdGUgPSBDTEtfMTU2XzI1
X01IWjsKPiA+ICAJCWJyZWFrOwo+ID4gIAlkZWZhdWx0Ogo+ID4gLQkJZGV2X2Vycih0cF9kYXRh
LT5kZXYsICJJbnZhbGlkIHJlZiBjbG9jayByYXRlXG4iKTsKPiA+ICsJCWRldl9lcnIoZGV2LCAi
SW52YWxpZCByZWYgY2xvY2sgcmF0ZTogJXUgSHpcbiIsIHJlZl9jbGtfcmF0ZSk7Cj4gPiAgCQly
ZXQgPSAtRUlOVkFMOwo+ID4gIAkJZ290byBkaXNhYmxlX2NsazsKPiA+ICAJfQo+IAo+IFtTZXZl
cml0eTogTG93XQo+IFNob3VsZCByZWZfY2xrX3JhdGUgcmVtYWluIHVuc2lnbmVkIGxvbmcgdG8g
bWF0Y2ggY2xrX2dldF9yYXRlKCk/ICBPbiA2NC1iaXQKPiBwbGF0Zm9ybXMsIG5hcnJvd2luZyBp
dCB0byB1MzIgdHJ1bmNhdGVzIGFueSBtaXNjb25maWd1cmVkIHJhdGUgPj0gMl4zMiBIeiwKPiB3
aGljaCBjb3VsZCBzaWxlbnRseSBtYXRjaCBhIHZhbGlkIFJFRl9DTEtfKiBjYXNlIG9yIGxvZyBh
IHdyb25nIGZyZXF1ZW5jeS4KCkluIHY0IHJlZl9jbGtfcmF0ZSB0eXBlIHdpbGwgYmUgY2hhbmdl
ZCB0byAidW5zaWduZWQgbG9uZyIgdG8gcHJldmVudCB0aGF0LgogCj4gQWxzbywgdGhlIGRlZmF1
bHQgYnJhbmNoIG9taXRzIG5hbWUgZnJvbSB0aGUgZXJyb3IgbWVzc2FnZSwgbG9zaW5nIHRoZQo+
IGRpc3RpbmN0aW9uIGJldHdlZW4gdGhlIG1haW4gYW5kIFBMTDEgcmVmZXJlbmNlIGNsb2Nrcy4g
IFVzaW5nIHVuc2lnbmVkIGxvbmcKPiBmb3IgcmVmX2Nsa19yYXRlIGFuZCBwcmludGluZyBuYW1l
IHdpdGggJWx1IEh6IHdvdWxkIGFkZHJlc3MgYm90aC4KCkluIHY0IHRoZSBjbG9jayBuYW1lIHdp
bGwgYmUgcHJpbnRlZCBmb3IgdGhlICJJbnZhbGlkIHJlZiBjbG9jayByYXRlIgplcnJvciBtZXNz
YWdlLgoKLS0gCkJlbmphbWluIFJvYmluLCBCb290bGluCkVtYmVkZGVkIExpbnV4IGFuZCBLZXJu
ZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoKLS0gCmxpbnV4LXBoeSBtYWls
aW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
