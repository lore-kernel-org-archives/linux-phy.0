Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A29606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 11:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dafp93ux;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWgFKWK7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xCpI2h0iN77aUjzyuT1cFX3/d7UNGBC+cjIZH9/ieSE=; b=dafp93uxXGpj84nlh0ZRXEtYoP
	oogdO6m4RnEzLNAM005OV7xTe/TpX7iwkZ1sL+kOUl6yGIRPRHi78H4+mYEUnBZFUbBVJJZS5Xiz1
	TtR0Xb8HUppGXRmCGhoxAwS8H4hbh5wun2+QzCcVmR3S49FCHMvrrgN3QWUPiL/HH2DXeDnojTIos
	u4WGZHbuc0n6AwK5g+tOoQhjaXLCHrNcEszvsNM6K+JLE2S9mbaO0ocPevQrCCCrHm+lQY58Sy4NU
	uqjb9suqheg8ZK4j8N6EMP/onomV/epUqHWEojOgSwDGtBy1YuXzlLYKYk+JOSvDS6z6pQRe1J3Pu
	4+rpkq9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiqO-0000000BMKN-1wCQ;
	Wed, 02 Dec 2026 11:49:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiqN-0000000BMJF-0Ym1
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 11:49:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 639ED60D2B;
	Wed,  2 Dec 2026 11:49:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B34B11F00897;
	Wed,  2 Dec 2026 11:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796212190;
	bh=d/muDYVsl4fwzmZGzjSDlzgtRAbaaxxxv/wQJ3srTxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GWgFKWK7clTj9I5QOVsfVia5p4/xpu9v5bkO7ebxja5vRTZs6CkxQh9+MOldRbDn+
	 YdJFocVOlgtXiaijqDoY+oc4YBGvIytkI3ASxLEUEA2jzVDYdt9VcmpvSdThOoJUzY
	 jXmtesWDiqDwh+n10GtFcOt8R1ao/AYnYtM6jyP+bz0ygch1xQu/AS0WORyy+F9oFN
	 iCPyaRoDaajpbmAZ/5qx7YdkbCohdqGr1FPL5e2sasW+czZ/z6SXdqi3a5Nid2cmJe
	 Qk7HTPrTUIL6Y+ilFhTq2syq2S2IOCywUHvrknoSVNoQSxJPOy86qtvnE0uM/0EXF8
	 9W3mhV0mmVitA==
Message-ID: <sashiko-outbox-245639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] phy: cix: add Sky1 USB/DP combo PHY driver
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202112955.4189591-3-gary.yang@cixtech.com>
References: <20261202112955.4189591-1-gary.yang@cixtech.com>
 <20261202112955.4189591-3-gary.yang@cixtech.com>
Date: Wed, 02 Dec 2026 11:49:49 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBjaXg6IHVkcGh5
X2RwX3BoeV9jb25maWd1cmUoKSB1cGRhdGVzIGRwX2xhbmVzIGJlZm9yZQogIGRlZmVycmVkIHJl
aW5pdAotLQoKY29tbWl0IDZlNGI5YTY3MDM4ZTcyZTE2YmU3M2E2MDU0MTEwZTBmZThjY2RlNTkK
QXV0aG9yOiBHYXJ5IFlhbmcgPGdhcnkueWFuZ0BjaXh0ZWNoLmNvbT4KCnBoeTogY2l4OiBhZGQg
U2t5MSBVU0IvRFAgY29tYm8gUEhZIGRyaXZlcgoKVGhpcyBjb21taXQgYWRkcyBhIGRyaXZlciBm
b3IgdGhlIENJWCBTa3kxIFVTQi9EUCBjb21ibyBQSFksIGV4cG9zaW5nClVTQjMgYW5kIERpc3Bs
YXlQb3J0IFBIWXMgYW5kIHJlZ2lzdGVyaW5nIGEgVHlwZS1DIG9yaWVudGF0aW9uIHN3aXRjaAph
bmQgbW9kZSBtdXguCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9jaXgvcGh5LWNpeC11c2Jk
cC5jIGIvZHJpdmVycy9waHkvY2l4L3BoeS1jaXgtdXNiZHAuYwo+IG5ldyBmaWxlIG1vZGUgMTAw
NjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uZTVkYTM5Zjc1ZDU2ZQo+IC0tLSAvZGV2L251bGwK
PiArKysgYi9kcml2ZXJzL3BoeS9jaXgvcGh5LWNpeC11c2JkcC5jCj4gQEAgLTAsMCArMSwxNzIy
IEBACgpbIC4uLiBdCgo+ICtzdGF0aWMgaW50IHVkcGh5X2RwX3BoeV9jb25maWd1cmUoc3RydWN0
IHBoeSAqcGh5LAo+ICsJCQkJICB1bmlvbiBwaHlfY29uZmlndXJlX29wdHMgKm9wdHMpCj4gK3sK
PiArCXN0cnVjdCBjaXhfdWRwaHkgKnVkcGh5ID0gcGh5X2dldF9kcnZkYXRhKHBoeSk7Cj4gKwlz
dHJ1Y3QgcGh5X2NvbmZpZ3VyZV9vcHRzX2RwICpkcCA9ICZvcHRzLT5kcDsKPiArCWludCByZXQ7
Cj4gKwo+ICsJZ3VhcmQobXV0ZXgpKCZ1ZHBoeS0+bXV0ZXgpOwoKWyAuLi4gXQoKPiArCWlmIChk
cC0+c2V0X3JhdGUpIHsKPiArCQlyZXQgPSB1ZHBoeV9kcF9waHlfdmVyaWZ5X2xpbmtfcmF0ZShk
cCk7Cj4gKwkJaWYgKHJldCkKPiArCQkJcmV0dXJuIHJldDsKPiArCX0KPiArCj4gKwlpZiAoZHAt
PnNldF9sYW5lcykgewo+ICsJCXJldCA9IHVkcGh5X2RwX3BoeV92ZXJpZnlfbGFuZXModWRwaHks
IGRwKTsKPiArCQlpZiAocmV0KQo+ICsJCQlyZXR1cm4gcmV0Owo+ICsJfQo+ICsKPiArCWlmIChk
cC0+c2V0X3ZvbHRhZ2VzKSB7Cj4gKwkJcmV0ID0gdWRwaHlfZHBfcGh5X3ZlcmlmeV92b2x0YWdl
cyh1ZHBoeSwgZHApOwo+ICsJCWlmIChyZXQpCj4gKwkJCXJldHVybiByZXQ7Cj4gKwl9Cj4gKwo+
ICsJLyoKPiArCSAqIFRoZSBtb2RlIG9yIHRoZSBwbHVnIG9yaWVudGF0aW9uIG1heSBoYXZlIGNo
YW5nZWQgd2hpbGUgdGhlIERQIFBIWQo+ICsJICogd2FzIGFscmVhZHkgcG93ZXJlZCB3aXRoIHRo
ZSBwcmV2aW91cyBjb25maWd1cmF0aW9uLCBpbiB3aGljaCBjYXNlCj4gKwkgKiB0aGUgcmVwcm9n
cmFtbWluZyB3YXMgZGVmZXJyZWQgdW50aWwgdGhlIGxhbmVzIGFyZSBmcmVlLiBSZXByb2dyYW0K
PiArCSAqIHRoZSBQSFkgZnJvbSB0aGUgcmF0ZS1zZXR0aW5nIGNhbGwsIHdoaWNoIHN0YXJ0cyBl
dmVyeSBsaW5rCj4gKwkgKiB0cmFpbmluZyBydW4sIGFuZCBub3QgZnJvbSB0aGUgdm9sdGFnZSB1
cGRhdGVzIHRoYXQgZm9sbG93IGl0Ogo+ICsJICogcmVzZXR0aW5nIHRoZSBibG9jayB0aGVyZSB3
b3VsZCB3aXBlIHRoZSB0cmFpbmluZyBwcm9ncmVzcy4KPiArCSAqIE90aGVyd2lzZSB0aGUgbGlu
ayB3b3VsZCBiZSB0cmFpbmVkIGFnYWluc3QgdGhlIHByZXZpb3VzIGxhbmUKPiArCSAqIG1hcHBp
bmcuCj4gKwkgKi8KPiArCWlmIChkcC0+c2V0X3JhdGUgJiYgdWRwaHktPm5lZWRzX3JlaW5pdCkg
ewo+ICsJCXJldCA9IHVkcGh5LT5jZmctPnVkcGh5X3JlaW5pdCh1ZHBoeSk7Cj4gKwkJaWYgKHJl
dCkgewo+ICsJCQlkZXZfZXJyKHVkcGh5LT5kZXYsICJmYWlsZWQgdG8gcmVjb25maWd1cmUgdWRw
aHlcbiIpOwo+ICsJCQlyZXR1cm4gcmV0Owo+ICsJCX0KPiArCj4gKwkJdWRwaHktPm5lZWRzX3Jl
aW5pdCA9IGZhbHNlOwo+ICsKPiArCQkvKgo+ICsJCSAqIFRoZSBsYW5lIGNvdW50IGNvbmZpZ3Vy
ZWQgaW4gdGhlIHByZXZpb3VzIG1vZGUgb25seSBhcHBsaWVzCj4gKwkJICogdG8gdGhhdCBtb2Rl
LCBzbyBsZXQgdGhlIG5ldyBtb2RlJ3MgbGFuZSBjb3VudCBhcHBseSB1bmxlc3MKPiArCQkgKiB0
aGUgY2FsbGVyIGNvbmZpZ3VyZWQgb25lIGZvciB0aGlzIG1vZGUgYWxyZWFkeS4gS2VlcCB0aGUK
PiArCQkgKiBidXMgd2lkdGggaW4gc3luYyBhcyB1ZHBoeV9kcF9waHlfcG93ZXJfb24oKSBkb2Vz
Lgo+ICsJCSAqLwo+ICsJCXVkcGh5LT5kcF9sYW5lcyA9IHVkcGh5X2RwX2xhbmVzX2FmdGVyX3Jl
aW5pdCh1ZHBoeSk7Cj4gKwo+ICsJCXBoeV9zZXRfYnVzX3dpZHRoKHBoeSwgdWRwaHlfZHBsYW5l
X2dldCh1ZHBoeSkpOwo+ICsKPiArCQlpZiAodWRwaHktPm5leHRfbW9kZSA9PSBVRFBIWV9NT0RF
X0RQKQo+ICsJCQl1ZHBoeS0+Y3VyX21vZGUgJj0gflVEUEhZX01PREVfVVNCOwo+ICsJCWVsc2Ug
aWYgKHVkcGh5LT51M19pbml0aWFsaXplZCkKPiArCQkJdWRwaHktPmN1cl9tb2RlIHw9IFVEUEhZ
X01PREVfVVNCOwo+ICsJfQo+ICsKPiArCS8qIEFsbCBvZiB0aGUgb3B0aW9ucyBhcmUgdmFsaWQs
IHNvIHRoZXkgY2FuIGJlIGFwcGxpZWQgbm93LiAqLwo+ICsJaWYgKGRwLT5zZXRfbGFuZXMpIHsK
PiArCQl1ZHBoeS0+ZHBfbGFuZXMgPSBkcC0+bGFuZXM7Cj4gKwkJdWRwaHktPmxhbmVzX2NvbmZp
Z3VyZWQgPSB0cnVlOwo+ICsJfQoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBzZXR0aW5nIHVkcGh5
LT5kcF9sYW5lcyA9IGRwLT5sYW5lcyB3aGVuIGRwLT5zZXRfcmF0ZSBpcyBmYWxzZSByYWlzZQp1
ZHBoeS0+ZHBfbGFuZXMgdG8gNCB3aGlsZSB1ZHBoeS0+bmVlZHNfcmVpbml0IGlzIHN0aWxsIHBl
bmRpbmc/CgpBZnRlciBhIG11eCBzd2l0Y2ggZnJvbSAyLWxhbmUgVVNCK0RQIHRvIDQtbGFuZSBE
UCB3aGlsZSB0aGUgRFAgUEhZIGlzCnBvd2VyZWQgb24sIHVkcGh5X2RwX3BoeV92ZXJpZnlfbGFu
ZXMoKSB2YWxpZGF0ZXMgZHAtPmxhbmVzIGFnYWluc3QKdWRwaHlfZHBsYW5lX2dldCgpICh3aGlj
aCB1c2VzIHVkcGh5LT5uZXh0X21vZGUgYW5kIGFsbG93cyA0IGxhbmVzKSwKd2hpbGUgdGhlIGRl
ZmVycmVkIHVkcGh5X3JlaW5pdCgpIG9ubHkgcnVucyB3aGVuIGRwLT5zZXRfcmF0ZSBpcyB0cnVl
LgpBIHBoeV9jb25maWd1cmUoKSBjYWxsIHdpdGggc2V0X2xhbmVzID0gMSBhbmQgc2V0X3JhdGUg
PSAwIChleHBsaWNpdGx5CmFudGljaXBhdGVkIGJ5IHRoZSBjb21tZW50IGFib3ZlIGNhbGxpbmcg
dWRwaHlfZHBfbGFuZXNfYWZ0ZXJfcmVpbml0KCkpCmNvbW1pdHMgdWRwaHktPmRwX2xhbmVzID0g
NCBiZWZvcmUgdGhlIHJlZ2lzdGVyIHRhYmxlIGlzIHN3aXRjaGVkLCBzbwphbnkgdm9sdGFnZSB1
cGRhdGUgaW4gdGhlIHNhbWUgY2FsbCBvciBiZWZvcmUgc2V0X3JhdGUgcnVucyB3cml0ZXMKRGlz
cGxheVBvcnQgVFggc3dpbmcgYW5kIHByZS1lbXBoYXNpcyBsZXZlbHMgb250byB0aGUgdHdvIG91
dGVyIFBNQQpsYW5lcyB0aGF0IHN0aWxsIGNhcnJ5IFVTQjMgc2lnbmFscy4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDIxMTI5
NTUuNDE4OTU5MS0xLWdhcnkueWFuZ0BjaXh0ZWNoLmNvbT9wYXJ0PTIKCi0tIApsaW51eC1waHkg
bWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
