Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE8B606A31D
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 16:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YaTYZbQA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U9sORPxl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MOQ32bfvdN4SrLKT/SrW1nUkDaeT6GHu5ltT2ekiAdo=; b=YaTYZbQA5ph5NcufaXcZjfKbN6
	FdYIWr4TgCP4nxK8p0XS2/dF6Vz1Hm97Qw5Ym20v5ZsURlvdLSOPX0ynGVmk4M3+jCdi8sHhHQu3y
	Pts9UpGsBMqQ4TtLqITqcBTTKhN1EujAcCxI31Lwch+C8esPD3KT9v/vXsVP5NBVMPJev4rqAlYVq
	Eri1Gm/G8d5owXVsoZHLqhf5NkPwRio1rTlo4xbxyAI6Xz46PxYb6vLs+Wv2UR3buRixw/SMjGW2u
	vjJo9iZWUlZRE0lwNEXOKdHPwmzqZb14PKaq4hxwHGP52YD77+TiORQf0AZTr0RShQfjCeJPEKWnn
	CBa2a87w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsAO-0000000ETka-3o4e;
	Wed, 16 Dec 2026 16:47:48 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsAL-0000000ETjL-2GXn
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 16:47:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 346FE1A1AE3;
	Wed, 16 Dec 2026 16:47:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 022FC60887;
	Wed, 16 Dec 2026 16:47:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F20DD103C105B;
	Wed, 16 Dec 2026 17:47:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797439662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HcoH5dM2xgB9ePFTMVZo9E93W9NDL4byTl0kKLUFDLI=;
	b=U9sORPxlOaUga+IiAhp9nYU8q6B+vg2RipBmjo7y3ggERgR2oBg89k1Fm/Q9jpTCbXDHOo
	RwaB8KJsusDWhujJcNaQHNGqrXPldNc2bzd+OHH1B/3XzMV3L0dOEVudqONTIHL95yMw5B
	0ZqluzYfHIfLpAcrxlbbN5t557EeVicZJgkvxcRvJ1d9ahirKO7xNRCer90L9C0MgStVto
	ZuBvO+BGPIW0mryUxkceceKrZABaB9lQGUBK3IlvjBnxjJUrZgkOkQrNbdbmVl8oYedIom
	Ls9TquFAvEVKOZ72+XSzZWptxTdQtLl2nDTtDWEyF6LEF5Lc7BXZMsN0YB4iYg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to prepare for
 rewrite
Date: Wed, 16 Dec 2026 17:47:39 +0100
Message-ID: <RmRrup0ISyGd-U5bPpaLvw@bootlin.com>
In-Reply-To: <sashiko-outbox-261530@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261530@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_084746_240714_7D738259 
X-CRM114-Status: GOOD (  12.64  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDQ6NTnigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W0xvd10gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IGNvbW1pdCBtZXNzYWdlIGNvbnRyYWRpY3RzIGRp
ZmYgb24gbW92ZWQKPiAgIGhlbHBlcnMKPiAtLQo+IAo+IGNvbW1pdCA4MjgyNzEzMjQ4YTU1OWY2
NzE1NTUxZGFiMzM5OWIzOThiY2MyODYxCj4gQXV0aG9yOiBCZW5qYW1pbiBSb2JpbiA8YmVuamFt
aW4ucm9iaW5AYm9vdGxpbi5jb20+Cj4gCj4gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHJlbmFtZSBz
eW1ib2xzIHRvIHByZXBhcmUgZm9yIHJld3JpdGUKPiAKPiBUaGlzIGNvbW1pdCByZW5hbWVzIHN0
cnVjdHMsIGZpZWxkcywgYW5kIGZ1bmN0aW9ucyBpbiB0aGUgQ2FkZW5jZSBUb3JyZW50Cj4gUEhZ
IGRyaXZlciB0byBzaG9ydGVyIHRwXyBuYW1lcyBhbmQgYWRkcyBzZWN0aW9uLWhlYWRlciBiYW5u
ZXJzIGluCj4gcHJlcGFyYXRpb24gZm9yIGEgZHJpdmVyIHJld3JpdGUuCj4gCj4gPiBNb3ZlIGNs
b2NrLXByb3ZpZGVyLCByZXNldCwgcG93ZXIgbWFuYWdlbWVudCwgcG9ydCBjb25maWd1cmF0aW9u
IGFuZAo+ID4gRGlzcGxheVBvcnQgaGVscGVycyBpbnRvIGZ1bmN0aW9uYWwgZ3JvdXBzIHRvIG1h
a2Ugc3Vic2VxdWVudCBjaGFuZ2VzCj4gPiBlYXNpZXIgdG8gZm9sbG93Lgo+IAo+IFtTZXZlcml0
eTogTG93XQo+IElzIHRoaXMgcGFyYWdyYXBoIGFjY3VyYXRlIGFib3V0IHdoYXQgdGhlIHBhdGNo
IG1vdmVzPwoKVGhlIGNvbW1pdCBtZXNzYWdlIGlzIGluZGVlZCBubyBsb25nZXIgYWNjdXJhdGUu
Cgo+IE5vbmUgb2YgdGhlIGNsb2NrLXByb3ZpZGVyLCByZXNldCAodHBfb2ZfZ2V0X3Jlc2V0KCkp
LCBwb3dlciBtYW5hZ2VtZW50Cj4gKHRwX3N1c3BlbmRfbm9pcnEoKSwgdHBfcmVzdW1lX25vaXJx
KCkpLCBvciBwb3J0IGNvbmZpZ3VyYXRpb24KPiAodHBfcGh5X2luaXQoKSwgY2Ruc190b3JyZW50
X3BoeV9jb25maWd1cmVfbXVsdGlsaW5rKCkpIGhlbHBlcnMgYXJlCj4gcmVsb2NhdGVkIGluIHRo
aXMgY29tbWl0Lgo+IAo+IFRoZSBvbmx5IGNvZGUgbW92ZXMgYXJlIHJlbG9jYXRpbmcgdGhlIHRo
cmVlIHJlZmNsayBzdHJ1Y3QgZGVmaW5pdGlvbnMKPiBhbmQgc2hpZnRpbmcgdHBfZHB0eF93YWl0
X3BtYV9jbW5fcmVhZHkoKSBhYm92ZSB0cF9kcF9ydW4oKSwgYWxvbmdzaWRlCj4gaW5zZXJ0aW5n
IGZvdXIgc2VjdGlvbi1oZWFkZXIgYmFubmVycy4KPiAKPiBMYXRlciBwYXRjaGVzIGluIHRoZSBz
ZXJpZXMgKGNvbW1pdCAicGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHVuaWZ5IGxpbmsKPiBjb25maWd1
cmF0aW9uIGluIHRoZSBwcm9iZSIgYW5kIGNvbW1pdCAicGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHJl
d3JpdGUKPiBUb3JyZW50IFBIWSBkcml2ZXIiKSBmaW5pc2ggcmVvcmdhbml6aW5nIHRoZSBmaWxl
LCBzbyB0aGlzIGNvbW1pdCBtZXNzYWdlCj4gc2hvdWxkIGRlc2NyaWJlIG9ubHkgd2hhdCB0aGlz
IHBhdGNoIGFjdHVhbGx5IG1vdmVzLgoKVGhpcyB3aWxsIGJlIGZpeGVkIGluIHY0CgotLSAKQmVu
amFtaW4gUm9iaW4sIEJvb3RsaW4KRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBlbmdpbmVlcmlu
ZwpodHRwczovL2Jvb3RsaW4uY29tCgoKCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51
eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1waHkK
