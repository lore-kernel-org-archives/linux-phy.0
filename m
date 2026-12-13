Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21235606A334
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 09:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MPYJ+IjS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf8DOLMv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mYc1Nlm874LZO1AA8FQRx/JJY9+8VUEtRxRfFTjEjRc=; b=MPYJ+IjSJQtN8aJ8wb8QY2tnpR
	rpaPjZlxLXw7jq/TwMaD9wu1prQdcuewwy1XlhEHVPP75tA+xJnkO4AIcL23nEp4BdqMfJAxYMCYw
	pDhQcbsptIPvOdS/kYtcll84x1CDUntRiyHk9Wml7eTQjBq0Ty/DYpPaq1iY6ZXf5nnOUkXKCU9pG
	OM650diDyzmlnBCzfijR5SWKQTTXuaubNn9IztCrNA4TdpIizeD8uXeQM8Dvzo7nrz0NS312vfFp0
	djV/RdENMp4H0dAR87p86dNCjj8FJ++ky2ZVj7rdQvhHuAIc7YzoKHIs0Yh4h0YS+XUAu6TmK8zWJ
	y3EfdMXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfkv-00000004PVy-3fyr;
	Sun, 13 Dec 2026 09:20:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfku-00000004PVa-27W4
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 09:20:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE5B661385;
	Sun, 13 Dec 2026 09:20:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41DA21F00936;
	Sun, 13 Dec 2026 09:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153631;
	bh=PJadG9mJ3NtsABwhueHge//xqgbsfbrqndbKqvmz2g0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hf8DOLMvRaoCusAiS72DBktlVxIY2XDDms37QCqI5VRo6caTvyDwCnhYJHcl3JHeg
	 E8c/386IpuyCSW0qlQG13MRm2gVunI4P7Dm5dlt/5eRhZdglElYRhdtfuSI3Ue/ykr
	 XJokbCEhwYalwDUjcmwbKrdYsWwCvC+WHrhtpW/CnkhtV8MKSIITp7LKmeF3QdkIoo
	 ZFtT3xjZo5JRJKzKJoN9YOKZ/Dn5RyitdbXId0cjpt0IZnD0ENnv8MNYcU4sS+93US
	 PiEr6XmVL8kWaTQctP/AyiGn3xUt+g1Ixif+Pl10Ar6I2jMyjTv5Mlvm5DleD9PkyK
	 eSLFFkVGdcOPw==
Message-ID: <sashiko-outbox-266539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] usb: gadget: udc: Add usb_udc_vbus_handler_sync()
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v1-5-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
 <20261213-aries-usb-v1-5-6760cea7bdb0@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:20:30 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIHVzYjogZ2FkZ2V0OiB1ZGM6
IHVzYl91ZGNfdmJ1c19oYW5kbGVyX3N5bmMoKSBpZ25vcmVzIHBlbmRpbmcKICB2YnVzX3dvcmsK
LSBbTG93XSB1c2I6IGdhZGdldDogdWRjOiB1c2JfdWRjX3ZidXNfaGFuZGxlcl9zeW5jKCkgb21p
dHMgbG9ja2luZwogIGNvbnN0cmFpbnRzIGluIGRvYwotLQoKY29tbWl0IDc0NDFmN2U4OTJiNTRl
ZTNmMmE2NTJmOTRjMjc1ODQ5ZGE0ZTI0MDMKQXV0aG9yOiBWZW5rYXQgWWFkbGFwYXRpIDx2ZW5r
YXQueWFkbGFwYXRpQHlhaG9vLmNvbT4KCnVzYjogZ2FkZ2V0OiB1ZGM6IEFkZCB1c2JfdWRjX3Zi
dXNfaGFuZGxlcl9zeW5jKCkKClRoaXMgY29tbWl0IGFkZHMgdXNiX3VkY192YnVzX2hhbmRsZXJf
c3luYygpIHRvIHVwZGF0ZSB0aGUgVURDIFZCVVMgc3RhdGUKYW5kIHJ1biBnYWRnZXQgY29ubmVj
dCBvciBkaXNjb25uZWN0IHN5bmNocm9ub3VzbHkgZnJvbSBzbGVlcGFibGUgY29udGV4dC4KCj4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2dhZGdldC91ZGMvY29yZS5jIGIvZHJpdmVycy91c2Iv
Z2FkZ2V0L3VkYy9jb3JlLmMKPiBpbmRleCBiYzQ4ZDA0NzlmZjczLi42YmJjZmEzMjYzYmM0IDEw
MDY0NAo+IC0tLSBhL2RyaXZlcnMvdXNiL2dhZGdldC91ZGMvY29yZS5jCj4gKysrIGIvZHJpdmVy
cy91c2IvZ2FkZ2V0L3VkYy9jb3JlLmMKPiBAQCAtMTE5Myw2ICsxMTkzLDI4IEBAIHZvaWQgdXNi
X3VkY192YnVzX2hhbmRsZXIoc3RydWN0IHVzYl9nYWRnZXQgKmdhZGdldCwgYm9vbCBzdGF0dXMp
Cj4gIH0KPiAgRVhQT1JUX1NZTUJPTF9HUEwodXNiX3VkY192YnVzX2hhbmRsZXIpOwo+ICAKPiAr
LyoqCj4gKyAqIHVzYl91ZGNfdmJ1c19oYW5kbGVyX3N5bmMgLSBwcm9jZXNzIGEgVkJVUyBjaGFu
Z2UgYmVmb3JlIHJldHVybmluZwo+ICsgKiBAZ2FkZ2V0OiBnYWRnZXQgd2hvc2UgVkJVUyBzdGF0
dXMgY2hhbmdlZAo+ICsgKiBAc3RhdHVzOiBuZXcgVkJVUyBzdGF0dXMKPiArICoKPiArICogVXNl
IGZyb20gc2xlZXBhYmxlIGNvbnRleHQgd2hlbiB0aGUgVURDIG11c3QgY29tcGxldGUgdGhlIGdh
ZGdldCdzCj4gKyAqIGRpc2Nvbm5lY3QgY2FsbGJhY2sgYmVmb3JlIGxvc2luZyBhY2Nlc3MgdG8g
aXRzIGVuZHBvaW50IHJlZ2lzdGVycy4KPiArICovCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRo
aXMga2VybmVsLWRvYyBkb2N1bWVudCB0aGUgbG9ja2luZyBydWxlcyBmb3IKdXNiX3VkY192YnVz
X2hhbmRsZXJfc3luYygpPwoKc3RydWN0IHVzYl91ZGMgYW5kIHVkYy0+Y29ubmVjdF9sb2NrIGFy
ZSBwcml2YXRlIHRvIGNvcmUuYywgc28gVURDIGRyaXZlcnMKcmVseSBvbiB0aGUga2VybmVsLWRv
YyBmb3IgbG9ja2luZyBydWxlcy4gIFVubGlrZSB1c2JfdWRjX3ZidXNfaGFuZGxlcigpLAp3aGlj
aCBkZWZlcnMgdG8gdWRjLT52YnVzX3dvcmsgKGFuZCBpcyBjYWxsZWQgZnJvbSBjaV91ZGNfc3Rh
cnQoKSksIHRoaXMKaGVscGVyIHRha2VzIHVkYy0+Y29ubmVjdF9sb2NrIGFuZCBjYWxscyBwdWxs
dXAoKSBhbmQgZGlzY29ubmVjdCgpIGlubGluZS4KCkNhbGxpbmcgaXQgZnJvbSBjYWxsYmFja3Mg
dGhhdCBhbHJlYWR5IGhvbGQgdWRjLT5jb25uZWN0X2xvY2sgKHVkY19zdGFydCgpLAp1ZGNfc3Rv
cCgpLCBwdWxsdXAoKSwgdWRjX2FzeW5jX2NhbGxiYWNrcygpLCBvciBkaXNjb25uZWN0KCkpIHdp
bGwKc2VsZi1kZWFkbG9jay4gIENhbGxpbmcgaXQgd2hpbGUgaG9sZGluZyBhIGRyaXZlciBsb2Nr
IHRha2VuIGluIHRob3NlCmNhbGxiYWNrcyBvciBpbiBlbmRwb2ludCBkaXNhYmxlL2RlcXVldWUg
cGF0aHMgd2lsbCBjYXVzZSBhbiBBQkJBIGRlYWRsb2NrLgoKPiArdm9pZCB1c2JfdWRjX3ZidXNf
aGFuZGxlcl9zeW5jKHN0cnVjdCB1c2JfZ2FkZ2V0ICpnYWRnZXQsIGJvb2wgc3RhdHVzKQo+ICt7
Cj4gKwlzdHJ1Y3QgdXNiX3VkYyAqdWRjID0gZ2FkZ2V0LT51ZGM7Cj4gKwo+ICsJaWYgKCF1ZGMp
Cj4gKwkJcmV0dXJuOwo+ICsKPiArCW11dGV4X2xvY2soJnVkYy0+Y29ubmVjdF9sb2NrKTsKPiAr
CXVkYy0+dmJ1cyA9IHN0YXR1czsKPiArCXVzYl91ZGNfY29ubmVjdF9jb250cm9sX2xvY2tlZCh1
ZGMpOwo+ICsJbXV0ZXhfdW5sb2NrKCZ1ZGMtPmNvbm5lY3RfbG9jayk7Cj4gK30KCltTZXZlcml0
eTogTG93XQpDYW4gYSBwZW5kaW5nIHVkYy0+dmJ1c193b3JrIHN0aWxsIHJ1biBhZnRlciB1c2Jf
dWRjX3ZidXNfaGFuZGxlcl9zeW5jKCkKcmV0dXJucz8KClVubGlrZSBnYWRnZXRfdW5iaW5kX2Ry
aXZlcigpIGFuZCB1c2JfZGVsX2dhZGdldCgpLCB0aGlzIGRvZXMgbm90IGNhbmNlbAp1ZGMtPnZi
dXNfd29yayBiZWZvcmUgbG9ja2luZyB1ZGMtPmNvbm5lY3RfbG9jay4gIElmIGEgZHJpdmVyIG1p
eGVzIHRoZQphc3luYyBhbmQgc3luYyBoYW5kbGVycyBhbmQgb3BzLT5wdWxsdXAoZ2FkZ2V0LCAw
KSBmYWlscyAobGVhdmluZwpnYWRnZXQtPmNvbm5lY3RlZCBzZXQpLCBhIHF1ZXVlZCB3b3JrIGl0
ZW0gY2FuIHJ1biBhZnRlciB0aGUgVURDIHN0b3BzOgoKQ1BVMCAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIGt3b3JrZXIKdXNiX3VkY192YnVzX2hhbmRsZXJfc3luYyhnLCBmYWxzZSkK
ICBtdXRleF9sb2NrKCZ1ZGMtPmNvbm5lY3RfbG9jaykKICB1ZGMtPnZidXMgPSBmYWxzZQogIHVz
Yl91ZGNfY29ubmVjdF9jb250cm9sX2xvY2tlZCgpCiAgICBvcHMtPnB1bGx1cChnLCAwKSAtPiBl
cnJvcgogIG11dGV4X3VubG9jaygmdWRjLT5jb25uZWN0X2xvY2spCihVREMgc3RvcHMgY29udHJv
bGxlcikKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHZidXNfZXZlbnRfd29y
aygpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIG11dGV4X2xvY2soJnVk
Yy0+Y29ubmVjdF9sb2NrKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1
c2JfdWRjX2Nvbm5lY3RfY29udHJvbF9sb2NrZWQoKQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIG9wcy0+cHVsbHVwKGcsIDApICA8LS0gVURDIHN0b3BwZWQKClRoZXJl
IGlzIGFsc28gYSBkYXRhIHJhY2Ugb24gdWRjLT52YnVzOiB1c2JfdWRjX3ZidXNfaGFuZGxlcigp
IHdyaXRlcwp1ZGMtPnZidXMgd2l0aG91dCB1ZGMtPmNvbm5lY3RfbG9jaywgYW5kIHVzYl91ZGNf
Y29ubmVjdF9jb250cm9sX2xvY2tlZCgpCnJlLXJlYWRzIGl0LCBzbyBhIGNvbmN1cnJlbnQgdXNi
X3VkY192YnVzX2hhbmRsZXIoZ2FkZ2V0LCB0cnVlKSBjYW4gbWFrZQp1c2JfdWRjX3ZidXNfaGFu
ZGxlcl9zeW5jKGdhZGdldCwgZmFsc2UpIGNvbm5lY3QgaW5zdGVhZCBvZiBkaXNjb25uZWN0aW5n
LgoKRWl0aGVyIGNhbmNlbCB1ZGMtPnZidXNfd29yayBiZWZvcmUgbG9ja2luZyB1ZGMtPmNvbm5l
Y3RfbG9jayAoYW5kCnN5bmNocm9uaXplIHVkYy0+dmJ1cyB1cGRhdGVzIG9yIHBhc3Mgc3RhdHVz
IGRpcmVjdGx5KSwgb3IgZG9jdW1lbnQgdGhhdApkcml2ZXJzIG11c3Qgbm90IG1peCB0aGUgYXN5
bmMgYW5kIHN5bmMgVkJVUyBoYW5kbGVycy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTMtYXJpZXMtdXNiLXYxLTAtNjc2MGNl
YTdiZGIwQHlhaG9vLmNvbT9wYXJ0PTUKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4
LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
