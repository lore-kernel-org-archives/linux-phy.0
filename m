Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9466B606A32F
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 06:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gw7Yt4cY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDtW+J8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K9hG2ajlVF9sUVitQoRmxa1Qdxz9DJKZvhu7rt52zmQ=; b=gw7Yt4cYEV5/lObNFbL93Y3gsG
	ZUulUn0+mHhJieGEyWyM7OgBldqg9zQ348IPeJ+uQYYu7Fv5RguQGo0mkhi7Io/c323nraptv1Wl0
	2Gfeb2yTaO5I92eDCqPFb2VkC5Q6VV05gQrgn6C9fPYqDDOh7Y2hl2BU4Ue7R8q56ydcccGcMla24
	d+X2ubuvsjLb7cTQJolkQfOvlzjdkvkaIMbTdq4Gm4QU528xpfRa9Qt9+buLCqmm7YHpnAE9yoEoj
	O0IjLl0kMQ6C6P6uYDqxFfB8c19+bJam32sWS9LnsiBaZGPO90ou6tKfEKsj3IfGS5b5xlD6DQoGC
	bp78y1fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenx8-00000004Dhd-1NiJ;
	Sat, 19 Dec 2026 06:29:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenx6-00000004DgP-1B9O
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 06:29:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E58AE40789;
	Sat, 19 Dec 2026 06:29:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BAA71F000D9;
	Sat, 19 Dec 2026 06:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661794;
	bh=YnOpMWk4Hxr1qJkpfHSfFUaaNrkArSufvnUQiPxdHnY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDtW+J8klQR3GCuxX+zjd7dRb+GMFcbbHbrxtI8VazI9Ym6VBICejV3ceSSdOHQwe
	 hj3E4AfGRUQWVwMYTxzUR00o+z4RAPpdG07D4oFtZ1AqeNwVph2T+ti/4hgWApsFyv
	 /xBnaTzHRoUiuF4O9mwSlXcj1OAOTp62FD8qldT2nOeOBezYioIj79++idwVNDx1ca
	 A9PdxWnW13BICIf7p2UoGX87VhG+brDMKyreeKCudH6iaWUAPGieLRy79NXB/OCiE1
	 y7wsJaPrrsD5GVY79TVgzgIu+3KUIN8Rs/zhOzuUnCbF0Pv+RrtFtMAssCe6pB0Xv9
	 AHl8LU6doG7eA==
Message-ID: <sashiko-outbox-279105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] usb: dwc3: Split out and export
 dwc3_enable_usb3_susphy()
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-13-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-13-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 06:29:54 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gdXNiOiBkd2MzOiBkd2MzX2Vu
YWJsZV91c2IzX3N1c3BoeSgpIHBsYWNlZCBpbgogIHNraXBfY29yZV9pbml0X21vZGUgc2VjdGlv
bgotLQoKY29tbWl0IDIxMTIxMjNlZGRiYWI5NjdjMmNhY2IxNDlmNjM3NTdjYmZhNTc0ZGEKQXV0
aG9yOiBUaGluaCBOZ3V5ZW4gPFRoaW5oLk5ndXllbkBzeW5vcHN5cy5jb20+Cgp1c2I6IGR3YzM6
IFNwbGl0IG91dCBhbmQgZXhwb3J0IGR3YzNfZW5hYmxlX3VzYjNfc3VzcGh5KCkKClRoaXMgY29t
bWl0IHNwbGl0cyBVU0IzIFBIWSBzdXNwZW5kIGhhbmRsaW5nIG91dCBvZiBkd2MzX2VuYWJsZV9z
dXNwaHkoKSBpbnRvCmEgbmV3IGV4cG9ydGVkIGhlbHBlciwgZHdjM19lbmFibGVfdXNiM19zdXNw
aHkoKSwgYW5kIGRlY2xhcmVzIGl0IGluCmRyaXZlcnMvdXNiL2R3YzMvZ2x1ZS5oLgoKPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy91c2IvZHdjMy9nbHVlLmggYi9kcml2ZXJzL3VzYi9kd2MzL2dsdWUu
aAo+IGluZGV4IGEzYzhkMzM5ZjA1MDUuLjczYzYwNTI1ZTc0Y2QgMTAwNjQ0Cj4gLS0tIGEvZHJp
dmVycy91c2IvZHdjMy9nbHVlLmgKPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2dsdWUuaAo+IEBA
IC0xNjMsNiArMTYzLDE2IEBAIHZvaWQgZHdjM19nYWRnZXRfZXhpdChzdHJ1Y3QgZHdjMyAqZHdj
KTsKPiAgICovCj4gIHZvaWQgZHdjM19lbmFibGVfc3VzcGh5KHN0cnVjdCBkd2MzICpkd2MsIGJv
b2wgZW5hYmxlKTsKPiAgCj4gKy8qKgo+ICsgKiBkd2MzX2VuYWJsZV91c2IzX3N1c3BoeSAtIENv
bnRyb2wgU1VTUEhZIGZvciBhbGwgVVNCMyBwb3J0cwo+ICsgKiBAZHdjOiBQb2ludGVyIHRvIERX
QzMgY29udHJvbGxlciBjb250ZXh0Cj4gKyAqIEBlbmFibGU6IFRydWUgdG8gZW5hYmxlIFNVU1BI
WSwgZmFsc2UgdG8gZGlzYWJsZQo+ICsgKgo+ICsgKiBFbmFibGVzIG9yIGRpc2FibGVzIHRoZSBV
U0IzIFBIWSBTVVNQRU5EIGZvciBhbGwgYXZhaWxhYmxlIHBvcnRzLgo+ICsgKiBJdCB0YWtlcyBk
d2MtPmxvY2sgaW50ZXJuYWxseS4KPiArICovCj4gK3ZvaWQgZHdjM19lbmFibGVfdXNiM19zdXNw
aHkoc3RydWN0IGR3YzMgKmR3YywgYm9vbCBlbmFibGUpOwoKW1NldmVyaXR5OiBMb3ddClNob3Vs
ZCBkd2MzX2VuYWJsZV91c2IzX3N1c3BoeSgpIGJlIGRlY2xhcmVkIGFib3ZlIHRoZSAiQWxsIG9m
IHRoZSBmb2xsb3dpbmcKZnVuY3Rpb25zIG11c3Qgb25seSBiZSB1c2VkIHdpdGggc2tpcF9jb3Jl
X2luaXRfbW9kZSIgY29tbWVudCBpbgpkcml2ZXJzL3VzYi9kd2MzL2dsdWUuaD8KClVubGlrZSBk
d2MzX2VuYWJsZV9zdXNwaHkoKSBhbmQgdGhlIG90aGVyIGRlY2xhcmF0aW9ucyBpbiB0aGF0IHNl
Y3Rpb24sIGl0cwprZXJuZWwtZG9jIGhhcyBubyBza2lwX2NvcmVfaW5pdF9tb2RlIHJlc3RyaWN0
aW9uLCBhbmQgaXQgaXMgbWVhbnQgZm9yCmdlbmVyYWwgZ2x1ZSBkcml2ZXJzIHRoYXQgZG8gbm90
IHNldCBza2lwX2NvcmVfaW5pdF9tb2RlLiAgUGxhY2luZyBpdCB1bmRlcgp0aGF0IGJhbm5lciBj
b250cmFkaWN0cyB0aGUgaGVhZGVyJ3MgZG9jdW1lbnRlZCBBUEkgY29udHJhY3QuCgotLSAKU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE5
MDYyMTE1LjM5Mjg5NTgtOS1yZGJhYmllcmFAZ29vZ2xlLmNvbT9wYXJ0PTQKCi0tIApsaW51eC1w
aHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
