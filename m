Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ECF606A339
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zBh8TDyx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oweu3nmZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=07RELoFQXgDtBDnkweNtkuvY/+Mx4QDMPSFI3b70vHI=; b=zBh8TDyxpoqFRckbqER5HP0s/M
	uoTBx8p3S2LPbBGHN8KBks5ljJ37sk6qEJMedoRozuX28DkrTOVk7yaGJnVBE77gGn7zXCiHEJgJS
	qskGdJngpcTpVwl0KWLgl/vIe1f0CDB6+kk5C+ywRa+ED8WPJfgZhIdkBihOVRIzSTc79qej4SmBb
	jIYzvPpmryQFdIYDfsTP2jmj87AxvyZjrPC8sOT+zOQ4G+X8dvCSe+D4tqtE2kHN9jLJr9aKdx9VL
	OIVnH6MMsTnClYNTHRqrwW38t1pPccOlnVERJy4iU3o48rlG1fDNqsaVI8jQRcRE1ShfuPQBCTI8P
	7gqd85Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbukd-0000000HVLP-2yzf;
	Fri, 11 Dec 2026 07:09:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbukc-0000000HVLH-1E3H
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 07:09:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BF2043302;
	Fri, 11 Dec 2026 07:09:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1CD11F0093B;
	Fri, 11 Dec 2026 07:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972945;
	bh=QM8gTftuYgA+qchiGbde7swdk9cpNKrWFPpP8UTyO/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oweu3nmZ4emBG7pdO7H9aZ0L+XbfAZkHjC6mfHvhO1nM17odkxwSHHZG2cva7ujCK
	 YjCCMYajb4YkdE84c4EV0j/P0sGD9fi5G/IVO/uE4/T4b4u8BmDF168zKC4VDhssnK
	 jkIkyvMNspjFVrxkTzCH64cWcq5AHhbqH4FCXVlvMNZswCqBrWYmX/GXDtZmEBtJDX
	 Zln4Q1HrGg+XU5SgsM7ze1vTeHwgOW5mrA+T2mhTF/MZmnG/aRgh8QAinLyQgk5FXK
	 CjtC/UadQ9aDX+mkUkpWSmadtoze6A0fSMwRSaJ8hCKFGcrIpp4SCEh7G5kcjLHpzc
	 F2xgMawqNvcpA==
Message-ID: <sashiko-outbox-262733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: qcom: eusb2-repeater: reset the repeater and
 program host CM.Lx at init
To: "Tapas Rana" <tapas.rana@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211065220.590630-1-tapas.rana@oss.qualcomm.com>
References: <20261211065220.590630-1-tapas.rana@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:09:05 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHBoeTogcWNvbTogZXVzYjJf
cmVwZWF0ZXJfaW5pdCgpIHJlLWVuYWJsZXMgaG9zdCBDTS5MeCBtb2RlIG9uCiAgZGV2aWNlIHJl
c3VtZQotLQoKY29tbWl0IDUzNzYyZDkzOThlMzVjYTQ2YTQyMWQyNDA1ZDUyMzNlMGE4ZWQ3ZjQK
QXV0aG9yOiBUYXBhcyBSYW5hIDx0YXBhcy5yYW5hQG9zcy5xdWFsY29tbS5jb20+CgpwaHk6IHFj
b206IGV1c2IyLXJlcGVhdGVyOiByZXNldCB0aGUgcmVwZWF0ZXIgYW5kIHByb2dyYW0gaG9zdCBD
TS5MeCBhdCBpbml0CgpUaGlzIGNvbW1pdCB0b2dnbGVzIEVVU0IyX0VOX0NUTDEgaW4gZXVzYjJf
cmVwZWF0ZXJfaW5pdCgpIHRvIHJlc2V0IHRoZQpyZXBlYXRlciwgcHJvZ3JhbXMgdGhlIGhvc3Qt
bW9kZSBDTS5MeCBjbG9jay1mb3JjaW5nIHJlZ2lzdGVycyBkdXJpbmcgaW5pdCwKYW5kIGV4dGVu
ZHMgdGhlIFJQVFJfT0sgcG9sbCB0aW1lb3V0IHRvIDEwMDAgdXMuCgo+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1ldXNiMi1yZXBlYXRlci5jIGIvZHJpdmVycy9w
aHkvcXVhbGNvbW0vcGh5LXFjb20tZXVzYjItcmVwZWF0ZXIuYwo+IGluZGV4IDYwN2I1YTVhMTcx
M2UuLmZkZTA1OTUyOTkxNWQgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5
LXFjb20tZXVzYjItcmVwZWF0ZXIuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1x
Y29tLWV1c2IyLXJlcGVhdGVyLmMKClsgLi4uIF0KCj4gQEAgLTE1Myw4ICsxNTQsMjYgQEAgc3Rh
dGljIGludCBldXNiMl9yZXBlYXRlcl9pbml0KHN0cnVjdCBwaHkgKnBoeSkKClsgLi4uIF0KCj4g
KwkvKgo+ICsJICogQ00uTHggaXMgcHJvaGliaXRlZCBvbmNlIHRoZSByZXBlYXRlciBoYXMgZW50
ZXJlZCBhbiBMeCBzdGF0ZSwgc28gdGhlCj4gKwkgKiBob3N0LW1vZGUgQ00uTHggcHJvZ3JhbW1p
bmcgbXVzdCBiZSBhcHBsaWVkIGJlZm9yZSB0aGUgUEhZIGFuZAo+ICsJICogY29udHJvbGxlciBj
b21lIHVwLiBzZXRfbW9kZSgpIHJ1bnMgb25seSBhZnRlciB4SENJIGhhcyBwb3dlcmVkIHRoZQo+
ICsJICogcG9ydCwgd2hpY2ggaXMgdG9vIGxhdGUgZm9yIGEgZGV2aWNlIGF0dGFjaGVkIGF0IGJv
b3Q7Cj4gKwkgKiBzZXRfbW9kZShERVZJQ0UpIGNsZWFycyBpdCBhZ2Fpbi4KPiArCSAqLwo+ICsJ
cmVnbWFwX3dyaXRlKHJlZ21hcCwgRVVTQjJfRk9SQ0VfVkFMXzUsIFZfQ0xLXzE5UDJNX0VOKTsK
PiArCXJlZ21hcF93cml0ZShyZWdtYXAsIEVVU0IyX0ZPUkNFX0VOXzUsIEZfQ0xLXzE5UDJNX0VO
KTsKCltTZXZlcml0eTogSGlnaF0KRG9lcyB3cml0aW5nIEVVU0IyX0ZPUkNFX1ZBTF81IGFuZCBF
VVNCMl9GT1JDRV9FTl81IHVuY29uZGl0aW9uYWxseSBoZXJlCnJlLWVuYWJsZSB0aGUgaG9zdC1t
b2RlIENNLkx4IHdvcmthcm91bmQgYWZ0ZXIgYSBwZXJpcGhlcmFsLW1vZGUKc3VzcGVuZC9yZXN1
bWUgY3ljbGU/CgpJbiBkd2MzIHBlcmlwaGVyYWwgbW9kZSwgZHdjM19zdXNwZW5kX2NvbW1vbigp
IHRlYXJzIGRvd24gdGhlIFBIWSB2aWEKZHdjM19jb3JlX2V4aXQoKSAtPiBwaHlfZXhpdCgpLCBh
bmQgZHdjM19yZXN1bWVfY29tbW9uKCkgcmUtaW5pdGlhbGl6ZXMgaXQKdmlhIGR3YzNfY29yZV9p
bml0X2Zvcl9yZXN1bWUoKSAtPiBkd2MzX3BoeV9pbml0KCkgLT4gZXVzYjJfcmVwZWF0ZXJfaW5p
dCgpCndpdGhvdXQgY2FsbGluZyBwaHlfc2V0X21vZGUoLi4uLCBQSFlfTU9ERV9VU0JfREVWSUNF
KSBhZnRlcndhcmQuCgpUaGF0IGxlYXZlcyB0aGUgMTkuMiBNSHogY2xvY2stZm9yY2luZyB3b3Jr
YXJvdW5kIGxhdGNoZWQgb24gZm9yIHRoZSByZXN0IG9mCnRoZSBkZXZpY2Ugc2Vzc2lvbiwgcHJl
dmVudGluZyBjbG9jayBnYXRpbmcgYW5kIGNvbnRyYWRpY3RpbmcgdGhlCmRldmljZS1tb2RlIHJl
cXVpcmVtZW50IGluIGV1c2IyX3JlcGVhdGVyX3NldF9tb2RlKCkuCgpTaW5jZSBwaHlfc2V0X21v
ZGVfZXh0KCkgYWxyZWFkeSByZWNvcmRzIHRoZSBhY3RpdmUgbW9kZSBpbiBwaHktPmF0dHJzLm1v
ZGUKdW5kZXIgcGh5LT5tdXRleCwgZXVzYjJfcmVwZWF0ZXJfaW5pdCgpIGNvdWxkIHNraXAgdGhl
c2Ugd3JpdGVzIHdoZW4KcGh5LT5hdHRycy5tb2RlID09IFBIWV9NT0RFX1VTQl9ERVZJQ0UuCgpT
ZXBhcmF0ZWx5LCBydW50aW1lIGRldmljZS10by1ob3N0IHJvbGUgc3dpdGNoZXMgaW4gX19kd2Mz
X3NldF9tb2RlKCkgY2FsbApkd2MzX2hvc3RfaW5pdCgpIGJlZm9yZSBwaHlfc2V0X21vZGUoLi4u
LCBQSFlfTU9ERV9VU0JfSE9TVCkgd2l0aG91dApyZS1ydW5uaW5nIHBoeV9pbml0KCksIHNvIHBy
b2dyYW1taW5nIENNLkx4IGluIGluaXQgZG9lcyBub3QgY292ZXIgdGhhdCBwYXRoLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIx
MTA2NTIyMC41OTA2MzAtMS10YXBhcy5yYW5hQG9zcy5xdWFsY29tbS5jb20/cGFydD0xCgotLSAK
bGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
czovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
