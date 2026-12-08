Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29E4606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 02:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YwuFj+NM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YifelCDW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=leLzkGIPl0ElI9Mey+loCW4HfqsinpCqRmyRhFQsuA8=; b=YwuFj+NMpQek1n5WjUHt6n9/PS
	3iKXnBOJd4+kekxYBTMH1xmqAWPNYFxde1fAqegpWDcGi6Rx5p3XcAPxCjHMhj1P+EPqooOshvwh8
	WQmyHggyAwyK7dII0+9lvQ/DzsP9it/iw3wQ8uo+6cnnkvqtruSfeLvf/NbuW0/ojKp//LNaqJueB
	OGTRXwqmbh1xlY3Z0jkFPg3hSmNykRjfBp59VKl5RBBYG7yAszhVlSq65QTG90J/9xsbKsTJ+4ElC
	OWCMg+nW6EBN0p/fKj27wtQKKx00Z5dJ4mDen56Y1eR8hghA9kc4jWSd4CgQ4Egx22BQhnX0FX+x3
	saVVk2cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xal4b-00000007zSq-2yfJ;
	Tue, 08 Dec 2026 02:36:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xal4a-00000007zSi-2j3B
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 02:36:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 090B643EB6;
	Tue,  8 Dec 2026 02:36:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92CFB1F00936;
	Tue,  8 Dec 2026 02:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697415;
	bh=RoTb9lnx4Cct1VcYpLTl8Ob7oUkrp7ABxax9F24elBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YifelCDWCD9Ols8gOXpGIgckKMiPwypLdrkoMxwmWGZlZFbzM6/x6+E6XeFGpdCCS
	 9GBAJgeq2STtode85L3nU3ZhtaFg4yMkuv5PEo6z2fbsNsVCniUVcUnI92XaOtBb5r
	 r3tR9EK0F62SSkpPLoLZKqWWQjN2F067M39+/0cUZTnU2dnQelFNYMlAycv+ezlUEL
	 2e0CH/nx0BVpu8lraZsDdh5k27s1Sa98EAcXTIXjiDmBGbpnh0EDC1RUXUbUQY/tYO
	 tdmndEsay4EsfwS3XZp6/dO9LUU8Mb23E0/xhTrZ+AGkaTc3kBAOzgL+crMH8YwdU0
	 fwPaRajtdQFwg==
Message-ID: <sashiko-outbox-255647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/2] phy: cix: add Sky1 USB/DP combo PHY driver
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208021548.1408492-3-gary.yang@cixtech.com>
References: <20261208021548.1408492-1-gary.yang@cixtech.com>
 <20261208021548.1408492-3-gary.yang@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:36:54 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBjaXg6IGR1cGxpY2F0
ZSBjb21tb24gYW5kIFBMTCByZWdpc3RlciBlbnRyaWVzIGFjcm9zcyBtb2RlCiAgdGFibGVzCi0t
Cgpjb21taXQgNmU1MGY4MDQwNWI0ZDE4MDVjMWMyZDhjMjk4NjgyOTFmYzhiZTkwZQpBdXRob3I6
IEdhcnkgWWFuZyA8Z2FyeS55YW5nQGNpeHRlY2guY29tPgoKcGh5OiBjaXg6IGFkZCBTa3kxIFVT
Qi9EUCBjb21ibyBQSFkgZHJpdmVyCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBVU0IzL0RQIGNvbWJv
IFBIWSBkcml2ZXIgZm9yIHRoZSBDSVggU2t5MSBTb0MsCmV4cG9zaW5nIHNlcGFyYXRlIFVTQjMg
YW5kIERpc3BsYXlQb3J0IFBIWXMgd2l0aCBUeXBlLUMgb3JpZW50YXRpb24Kc3dpdGNoIGFuZCBt
dXggc3VwcG9ydC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L2NpeC9waHktY2l4LXVzYmRw
LmMgYi9kcml2ZXJzL3BoeS9jaXgvcGh5LWNpeC11c2JkcC5jCj4gbmV3IGZpbGUgbW9kZSAxMDA2
NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi4yNTczMTBlYTIzODBjCj4gLS0tIC9kZXYvbnVsbAo+
ICsrKyBiL2RyaXZlcnMvcGh5L2NpeC9waHktY2l4LXVzYmRwLmMKClsgLi4uIF0KCj4gKy8qCj4g
KyAqIFVTQiAzLjAvMy4xIFR5cGUgQyBBbHQgTW9kZQo+ICsgKiAgIHBvcnQgMDogVVNCX1RDQU07
IHBvcnQgMSwgRFAsIDguMSBHYnBzIGJ5IGRlZmF1bHQKPiArICovCj4gK3N0YXRpYyBjb25zdCBz
dHJ1Y3QgcmVnX3NlcXVlbmNlIHNreTFfdWRwaHlfdXNiZHBfY29uZl9ub3JtYWxbXSA9IHsKPiAr
CXtDTU5fU1NNX0JJQVNfVE1SLCAgICAgICAgICAgICAgMHgwMDE4fSwKPiArCXtDTU5fUExMU00w
X1BMTFBSRV9UTVIsICAgICAgICAgMHgwMDMwfSwKPiArCXtDTU5fUExMU00wX1BMTExPQ0tfVE1S
LCAgICAgICAgMHgwMGYwfSwKClsgLi4uIF0KCj4gK3N0YXRpYyBjb25zdCBzdHJ1Y3QgcmVnX3Nl
cXVlbmNlIHNreTFfdWRwaHlfZHBfY29uZltdID0gewo+ICsJe0NNTl9TU01fQklBU19UTVIsICAg
ICAgICAgICAgICAweDAwMTh9LAo+ICsJe0NNTl9QTExTTTBfUExMUFJFX1RNUiwgICAgICAgICAw
eDAwMzB9LAo+ICsJe0NNTl9QTExTTTBfUExMTE9DS19UTVIsICAgICAgICAweDAwZjB9LAoKWyAu
Li4gXQoKPiArc3RhdGljIGNvbnN0IHN0cnVjdCByZWdfc2VxdWVuY2Ugc2t5MV91ZHBoeV91c2Jk
cF9jb25mX2ZsaXBbXSA9IHsKPiArCS8qIGNvbW1vbl9wYXJ0ICovCj4gKwl7Q01OX1NTTV9CSUFT
X1RNUiwgICAgICAgICAgICAgMHgwMDE4fSwKPiArCXtDTU5fUExMU00wX1BMTFBSRV9UTVIsICAg
ICAgICAweDAwMzB9LAo+ICsJe0NNTl9QTExTTTBfUExMTE9DS19UTVIsICAgICAgIDB4MDBmMH0s
CgpbU2V2ZXJpdHk6IExvd10KQ2FuIHRoZSByZWdpc3RlciB3cml0ZXMgc2hhcmVkIGFjcm9zcyBz
a3kxX3VkcGh5X3VzYmRwX2NvbmZfbm9ybWFsLApza3kxX3VkcGh5X2RwX2NvbmYsIGFuZCBza3kx
X3VkcGh5X3VzYmRwX2NvbmZfZmxpcCBiZSBmYWN0b3JlZCBpbnRvIGEKY29tbW9uIHRhYmxlIHdp
dGggc21hbGxlciBtb2RlIGFuZCBvcmllbnRhdGlvbiBkZWx0YSB0YWJsZXM/CgpBbGwgdGhyZWUg
dGFibGVzIHJlcGVhdCA4NSBpZGVudGljYWwgY29tbW9uIHRpbWVyLCBQTEwwL1BMTDEsIFBJUEUs
IGFuZApQTUEgZW50cmllcyB2ZXJiYXRpbSwgYW5kIHRoZSB0d28gVVNCL0RQIHRhYmxlcyBhbHNv
IG1pcnJvciBlYWNoIG90aGVyCmFjcm9zcyBsYW5lIGluZGljZXMuCgpJZGVudGljYWwgcGVyLWxh
bmUgdGltZXIsIFBTQywgYW5kIFJFRSB3cml0ZXMgYXJlIGFsc28gbWFudWFsbHkgZXhwYW5kZWQK
Zm91ciB0aW1lcyBldmVuIHRob3VnaCBQSFlfTEFORV9TVFJJREUgaXMgYWxyZWFkeSBkZWZpbmVk
LCB3aGVyZWFzCmRyaXZlcnMvcGh5L2NpeC9waHktY2l4LWRwLmMgYXZvaWRzIHRoaXMgcmVwZXRp
dGlvbiB3aXRoIGEgcGVyX2xhbmUgZmxhZwppbiBzdHJ1Y3QgY2l4X2RwX3JlZy4KCkZhY3Rvcmlu
ZyBvdXQgdGhlIHNoYXJlZCBlbnRyaWVzIGFuZCBwZXItbGFuZSB3cml0ZXMgd291bGQgY3V0IGRv
d24gdGhlCmR1cGxpY2F0aW9uIGFuZCByZWR1Y2UgdGhlIHJpc2sgb2YgdGhlIHRhYmxlcyBkcmlm
dGluZyBvdXQgb2Ygc3luYyBvbgpmdXR1cmUgdXBkYXRlcy4KCi0tIApTYXNoaWtvIEFJIHJldmll
dyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDgwMjE1NDguMTQwODQ5
Mi0xLWdhcnkueWFuZ0BjaXh0ZWNoLmNvbT9wYXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBs
aXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
