Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C48D606A32C
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 03:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ntByxGwT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSgbaixT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YXW5HmQ7Ku1kTMGuqif2wfiBbSs9WreiJw8WBenrRkw=; b=ntByxGwTdR0K850IKEdeWJD4tx
	Nd3MJpKMGf0agrxr/BgEZOlP8GlY2lOo7piwLn+5tdMkeheY1EDHWBtNGBYM3XXdIMSpUqHu1biYZ
	lMsBQ5SJeXHbE4XgRx0Ch+n269XiImUMgJytfL5UB1DVaoavjqvovdGo2oSw6UYBWjD/Bt6SpreKi
	s0DoUZlSyDWx/QFC1lLF9tJJGLRwqojkzmiH1uP5Z0dKkhPyzfv8bjeMyr9KsHcUvq7FxLjQ0O6I6
	9nXrscFaIr/Jhw4ZQWMDGg9UkCK1/wYpSDn4ZUH4XoCIf7ulheuT+yYPupHVdR8uLq7VYMulpahD5
	2uW23sXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK1d-0000000GXLS-0zjv;
	Fri, 04 Dec 2026 03:31:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK1Z-0000000GXL8-2IXF
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 03:31:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E7863605D7;
	Fri,  4 Dec 2026 03:31:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51BBD1F000CE;
	Fri,  4 Dec 2026 03:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355111;
	bh=LODa5g2FeRhhzmh5LdWXYCW5sFlIXXX/Q4mXPxnaR6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VSgbaixTxEgdxUZVpvAT5sAYz1IjEZ+mv3ITtdmrTJhakvXo+CZRkW3Wpt6CwSx8V
	 zRdptYMv8EPkL0bE1XzOmf0YuJVyVD5PXK1o1JmVApvSVrflM8eyILN4Vs1/xmhWgp
	 lUVsd1IiwJSJy32odUvYHF65EEwm66wp7XS7HEvOcfrLJPJoziU1AoDXr5rco/Hgc7
	 OqFkyndneNhAGjkmyYvmYWUMRBdGgulmOkNMXmUeCdfS3YsJJK8X0QoNAGh18j+PcC
	 zmVUdzGYPTQZc6SDKKiifNZPRFMJHlOpDZifP7Sw7HpquKN3XUzXL2WT0YnI2gmqw2
	 J+OXiKb7tZXyw==
Message-ID: <sashiko-outbox-249053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
Date: Fri, 04 Dec 2026 03:31:50 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiByb2NrY2hpcC1z
YW1zdW5nLWRjcGh5OiBjbGVhciBQTEwgU1NDIHN0YXRlIGFuZCBTU0NHX0VOCiAgYmVsb3cgMi41
IEdicHMKLS0KCmNvbW1pdCAxNTAzNTI0ZmU2NDVjMTYwNDYwZjI3MmFhNzRhYjE3OGNjMjQyYmU1
CkF1dGhvcjogSmFzb24gWWFuZyA8amFzb245ODE2NkBnbWFpbC5jb20+CgpwaHk6IHJvY2tjaGlw
LXNhbXN1bmctZGNwaHk6IEFsd2F5cyB3cml0ZSB0aGUgcmF0ZS1kZXBlbmRlbnQgcmVnaXN0ZXJz
CgpUaGlzIGNvbW1pdCB1cGRhdGVzIHNhbXN1bmdfbWlwaV9kcGh5X2Nsa19sYW5lX3RpbWluZ19p
bml0KCkgYW5kCnNhbXN1bmdfbWlwaV9kcGh5X2RhdGFfbGFuZV90aW1pbmdfaW5pdCgpIHRvIHVu
Y29uZGl0aW9uYWxseSB3cml0ZSB0aGUKcmF0ZS1kZXBlbmRlbnQgQU5BX0NPTjEgYW5kIERQSFlf
TUNfREVTS0VXX0NPTjAgcmVnaXN0ZXJzLCBwcm9ncmFtbWluZwp6ZXJvIHdoZW4gYmVsb3cgdGhl
aXIgZGF0YSByYXRlIHRocmVzaG9sZHMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2Nr
Y2hpcC9waHktcm9ja2NoaXAtc2Ftc3VuZy1kY3BoeS5jIGIvZHJpdmVycy9waHkvcm9ja2NoaXAv
cGh5LXJvY2tjaGlwLXNhbXN1bmctZGNwaHkuYwo+IGluZGV4IGNlMWJjNjI0OTdjNTAuLjdhMDA5
ZDg3YTY2NTYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlw
LXNhbXN1bmctZGNwaHkuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hp
cC1zYW1zdW5nLWRjcGh5LmMKPiBAQCAtMTIyOCw3ICsxMjI4LDEwIEBAIHNhbXN1bmdfbWlwaV9k
cGh5X2Nsa19sYW5lX3RpbWluZ19pbml0KHN0cnVjdCBzYW1zdW5nX21pcGlfZGNwaHkgKnNhbXN1
bmcpCj4gIAlyZWdtYXBfd3JpdGUoc2Ftc3VuZy0+cmVnbWFwLCBEUEhZX01DX0FOQV9DT04wLCB2
YWwpOwo+ICAKPiAgCWlmIChsYW5lX2hzX3JhdGUgPj0gNDUwMCkKPiAtCQlyZWdtYXBfd3JpdGUo
c2Ftc3VuZy0+cmVnbWFwLCBEUEhZX01DX0FOQV9DT04xLCAweDAwMDEpOwo+ICsJCXZhbCA9IDB4
MDAwMTsKPiArCWVsc2UKPiArCQl2YWwgPSAwOwo+ICsJcmVnbWFwX3dyaXRlKHNhbXN1bmctPnJl
Z21hcCwgRFBIWV9NQ19BTkFfQ09OMSwgdmFsKTsKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQg
c2Ftc3VuZ19taXBpX2RjcGh5X3BsbF9jb25maWd1cmUoKSBhbHNvIGNsZWFyIFNTQ0dfRU4gaW4g
UExMX0NPTjQKd2hlbiBTU0MgaXMgZGlzYWJsZWQ/CgpzYW1zdW5nX21pcGlfZHBoeV9wb3dlcl9v
bigpIGNhbGxzIHNhbXN1bmdfbWlwaV9kY3BoeV9wbGxfY29uZmlndXJlKCkKcmlnaHQgYmVmb3Jl
IHRoZSBsYW5lIHRpbWluZyBoZWxwZXJzLCB3aGVyZSBQTExfQ09OMyBhbmQgUExMX0NPTjQgYXJl
Cm9ubHkgd3JpdHRlbiB3aGVuIHNhbXN1bmctPnBsbC5zc2NfZW4gaXMgdHJ1ZToKCmRyaXZlcnMv
cGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zYW1zdW5nLWRjcGh5LmM6c2Ftc3VuZ19taXBpX2Rj
cGh5X3BsbF9jb25maWd1cmUoKSB7CgkuLi4KCWlmIChzYW1zdW5nLT5wbGwuc3NjX2VuKSB7CgkJ
cmVnbWFwX3dyaXRlKHNhbXN1bmctPnJlZ21hcCwgUExMX0NPTjMsCgkJCSAgICAgTVJSKHNhbXN1
bmctPnBsbC5tcnIpIHwgTUZSKHNhbXN1bmctPnBsbC5tZnIpKTsKCQlyZWdtYXBfdXBkYXRlX2Jp
dHMoc2Ftc3VuZy0+cmVnbWFwLCBQTExfQ09ONCwgU1NDR19FTiwgU1NDR19FTik7Cgl9CgkuLi4K
fQoKSW4gYWRkaXRpb24sIHNhbXN1bmdfbWlwaV9kY3BoeV9wbGxfY2FsY19yYXRlKCkgc2V0cyBz
YW1zdW5nLT5wbGwuc3NjX2VuCnRvIHRydWUgd2hlbiBmb3V0ID4gMjUwMDAwMDAwMExMIGFuZApz
YW1zdW5nX21pcGlfZGNwaHlfcGxsX3NzY19tb2R1bGF0aW9uX2NhbGMoKSBzdWNjZWVkcywgYnV0
IG5ldmVyIHJlc2V0cyBpdAp0byBmYWxzZSBmb3IgbG93ZXIgcmF0ZXMgb3Igb24gY2FsY3VsYXRp
b24gZmFpbHVyZS4KCldoZW4gYSBEU0kyIG1vZGVzZXQgb24gUkszNTg4IHRyYW5zaXRpb25zIGZy
b20gYWJvdmUgMi41IEdicHMgZG93biB0bwoyLjUgR2JwcyBvciBiZWxvdywgU1NDIHJlbWFpbnMg
ZW5hYmxlZCB3aXRoIHN0YWxlIG1mci9tcnIgdmFsdWVzIGZyb20gdGhlCnByZXZpb3VzIFBMTCBj
b25maWd1cmF0aW9uLCByaXNraW5nIGluY29ycmVjdCBjbG9jayBtb2R1bGF0aW9uIG9yIGxpbmsK
aW5zdGFiaWxpdHkgb25jZSB0aGUgQVBCIHJlc2V0IG1vdmVzIG91dCBvZiBwb3dlcl9vbigpLgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIwNC1kY3BoeS1yeC12MS12OS0wLWZhZDFjZmU3ZjUzNkBnbWFpbC5jb20/cGFydD00Cgot
LSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
