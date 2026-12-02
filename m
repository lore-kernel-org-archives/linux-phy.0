Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C211C606A6A0
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3UnS74Sj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtpqdFt+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t/9Gcl1PVHVSjdYFnXn7P46s31q/Ijsp/ekJUiGrUKU=; b=3UnS74SjGHzu/Ano6SFoJhOBOM
	x79gTMYICao7VlnxrjJo0ESZ+7xcOJ+T3snO02zh/NUYSwhAXSJh1KceTMRRqZudBnMDc7+dJPiN7
	ZsDo7BPGuJ+NBG+MBCDV32mhO+Ow8CBanC8SGI1J3YWZy2HEbGV0wOqRPG/Adlzz+EhMbdHFKH/Kx
	J2n6b/XbNJ4ZVNue82yFMonN1kPTb3d14fKWwfHMwLNVOoaPc2iiujgG7ZVLM5o2OoPNqU9hrQSYm
	2nV7qSE5grD1UHkPG1jIqYrLGqJoYIXOv8f4D+yUvIWeqKgEXS8pARLXltKMsd8n/IQ/Nf98FDai1
	PBF/sNVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhfb-0000000BAyg-28yA;
	Wed, 02 Dec 2026 10:34:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhfZ-0000000BAxg-2zie
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:34:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73F4B45724;
	Wed,  2 Dec 2026 10:34:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21B3D1F0093B;
	Wed,  2 Dec 2026 10:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207676;
	bh=Nb7Q4rF+oYNPA2ZcThWD0FdS7rkIBzdaMyIxkqy64ZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YtpqdFt+JBCVYiJWnpCRUIUvI1yrCwZspONr++N88uHtdgvwrGoE1/cPglAGI0Kv4
	 cAsw8/BDW/0xSrVbOAf0UMVn/JM59D4tw+6nmHxSbP9OdUXp4CBP4M8FE/pkBUCSEE
	 +s6TrDL7fnIIZrk8SlDcT7pab4Yg5apOufO5vBuj2iOndOHmre6BXLyFVsldH//Wjw
	 nY1x5QS06+Bpo904dBiD92Jv4vnHRTmf4WZPOO0WP78Ril4RKokJbH0TeCSy3D5hgj
	 cRWyjfHTGqJ66aYbSguhmK6ZwMUd2z4NJmf6AtTa9Xwhz2Z7VZn+lU/VUiFVy3aOuc
	 OVs4RGqVTSgPg==
Message-ID: <sashiko-outbox-245475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] phy: qcom: qmp-combo: Add PM suspend/resume
 callbacks
To: "Prashanth K" <prashanth.k@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202100815.3144017-3-prashanth.k@oss.qualcomm.com>
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
 <20261202100815.3144017-3-prashanth.k@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 10:34:35 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHBoeTogcWNvbTogcW1wLWNv
bWJvOiB1bmNsb2NrZWQgYWNjZXNzIGluIFR5cGUtQyBjYWxsYmFja3MKICB3aGlsZSBzdXNwZW5k
ZWQKLS0KCmNvbW1pdCBlODdiZTc1NTNiMDliNDM3YjhiMmNmMzVlYmQyMzhlY2ZiYTVjY2E5CkF1
dGhvcjogUHJhc2hhbnRoIEsgPHByYXNoYW50aC5rQG9zcy5xdWFsY29tbS5jb20+CgpwaHk6IHFj
b206IHFtcC1jb21ibzogQWRkIFBNIHN1c3BlbmQvcmVzdW1lIGNhbGxiYWNrcwoKVGhpcyBjb21t
aXQgY29udmVydHMgcW1wX2NvbWJvX3BtX29wcyB0byBERUZJTkVfUlVOVElNRV9ERVZfUE1fT1BT
KCkgc28KdGhhdCBzeXN0ZW0gc3VzcGVuZCBhbmQgcmVzdW1lIHRvZ2dsZSB0aGUgUEhZIGNsb2Nr
cywgYW5kIGFkZHMKcW1wLT5waHlfbXV0ZXggZ3VhcmRzIHRvIHRoZSBydW50aW1lIFBNIGNhbGxi
YWNrcy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1j
b21iby5jIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLWNvbWJvLmMKPiBpbmRl
eCAzYWNmMjhjN2Q3YjIxLi5jNWU3MWFhNGUxOTI5IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5
L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCj4gKysrIGIvZHJpdmVycy9waHkvcXVhbGNv
bW0vcGh5LXFjb20tcW1wLWNvbWJvLmMKPiBAQCAtNDcyNiw2ICs0NzI2LDggQEAgc3RhdGljIGlu
dCBfX21heWJlX3VudXNlZCBxbXBfY29tYm9fcnVudGltZV9zdXNwZW5kKHN0cnVjdCBkZXZpY2Ug
KmRldikKPiAgCj4gIAlkZXZfdmRiZyhkZXYsICJTdXNwZW5kaW5nIFFNUCBwaHksIG1vZGU6JWRc
biIsIHFtcC0+cGh5X21vZGUpOwo+ICAKPiArCWd1YXJkKG11dGV4KSgmcW1wLT5waHlfbXV0ZXgp
Owo+ICsKPiAgCWlmICghcW1wLT5pbml0X2NvdW50KSB7Cj4gIAkJZGV2X3ZkYmcoZGV2LCAiUEhZ
IG5vdCBpbml0aWFsaXplZCwgYmFpbGluZyBvdXRcbiIpOwo+ICAJCXJldHVybiAwOwo+IEBAIC00
NzQ2LDYgKzQ3NDgsOCBAQCBzdGF0aWMgaW50IF9fbWF5YmVfdW51c2VkIHFtcF9jb21ib19ydW50
aW1lX3Jlc3VtZShzdHJ1Y3QgZGV2aWNlICpkZXYpCj4gIAo+ICAJZGV2X3ZkYmcoZGV2LCAiUmVz
dW1pbmcgUU1QIHBoeSwgbW9kZTolZFxuIiwgcW1wLT5waHlfbW9kZSk7Cj4gIAo+ICsJZ3VhcmQo
bXV0ZXgpKCZxbXAtPnBoeV9tdXRleCk7Cj4gKwo+ICAJaWYgKCFxbXAtPmluaXRfY291bnQpIHsK
PiAgCQlkZXZfdmRiZyhkZXYsICJQSFkgbm90IGluaXRpYWxpemVkLCBiYWlsaW5nIG91dFxuIik7
Cj4gIAkJcmV0dXJuIDA7Cj4gQEAgLTQ3NjcsMTAgKzQ3NzEsOSBAQCBzdGF0aWMgaW50IF9fbWF5
YmVfdW51c2VkIHFtcF9jb21ib19ydW50aW1lX3Jlc3VtZShzdHJ1Y3QgZGV2aWNlICpkZXYpCj4g
IAlyZXR1cm4gMDsKPiAgfQo+ICAKPiAtc3RhdGljIGNvbnN0IHN0cnVjdCBkZXZfcG1fb3BzIHFt
cF9jb21ib19wbV9vcHMgPSB7Cj4gLQlTRVRfUlVOVElNRV9QTV9PUFMocW1wX2NvbWJvX3J1bnRp
bWVfc3VzcGVuZCwKPiAtCQkJICAgcW1wX2NvbWJvX3J1bnRpbWVfcmVzdW1lLCBOVUxMKQo+IC19
Owo+ICtzdGF0aWMgREVGSU5FX1JVTlRJTUVfREVWX1BNX09QUyhxbXBfY29tYm9fcG1fb3BzLAo+
ICsJCQkJIHFtcF9jb21ib19ydW50aW1lX3N1c3BlbmQsCj4gKwkJCQkgcW1wX2NvbWJvX3J1bnRp
bWVfcmVzdW1lLCBOVUxMKTsKCltTZXZlcml0eTogSGlnaF0KQ2FuIHFtcF9jb21ib190eXBlY19z
d2l0Y2hfc2V0KCkgYW5kIHFtcF9jb21ib190eXBlY19tdXhfc2V0KCkgcGVyZm9ybQp1bmNsb2Nr
ZWQgTU1JTyBhY2Nlc3NlcyBhbmQgdW5kZXJmbG93IHRoZSBjbG9jayBlbmFibGUgY291bnRzIHdo
aWxlIHRoZQpQSFkgaXMgc3VzcGVuZGVkPwoKREVGSU5FX1JVTlRJTUVfREVWX1BNX09QUygpIHdp
cmVzIHBtX3J1bnRpbWVfZm9yY2Vfc3VzcGVuZCgpIGFuZApwbV9ydW50aW1lX2ZvcmNlX3Jlc3Vt
ZSgpIGFzIHRoZSBzeXN0ZW0gc2xlZXAgY2FsbGJhY2tzLiAgV2hlbiB0aGUgUEhZIGlzCmluaXRp
YWxpemVkIGFjcm9zcyBzeXN0ZW0gc3VzcGVuZCAoZm9yIGV4YW1wbGUsIGR3YzMgaW4gaG9zdCBt
b2RlIHdpdGgKd2FrZXVwIGVuYWJsZWQgZG9lcyBub3QgY2FsbCBwaHlfZXhpdCgpKSwgcW1wX2Nv
bWJvX3J1bnRpbWVfc3VzcGVuZCgpCmRpc2FibGVzIHFtcC0+cGlwZV9jbGsgYW5kIHFtcC0+Y2xr
cyBhbmQgcmVsZWFzZXMgcW1wLT5waHlfbXV0ZXggd2hpbGUKcW1wLT5pbml0X2NvdW50IHJlbWFp
bnMgbm9uLXplcm8uCgpUeXBlLUMgc3dpdGNoIGFuZCBtdXggY29uc3VtZXJzIHN1Y2ggYXMgdWNz
aV9nbGluayBoYXZlIG5vIFBNIGNhbGxiYWNrcyBvcgpkZXZpY2UgbGlua3MgdG8gcW1wLT5kZXYg
YW5kIHByb2Nlc3MgY29ubmVjdG9yIG5vdGlmaWNhdGlvbnMgb24Kbm9uLWZyZWV6YWJsZSB3b3Jr
cXVldWVzLiAgSWYgYSBUeXBlLUMgZXZlbnQgcnVucyBhZnRlcgpxbXBfY29tYm9fcnVudGltZV9z
dXNwZW5kKCkgYW5kIGJlZm9yZSBxbXBfY29tYm9fcnVudGltZV9yZXN1bWUoKToKCmRyaXZlcnMv
cGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jOnFtcF9jb21ib190eXBlY19zd2l0Y2hf
c2V0KCkgewoJZ3VhcmQobXV0ZXgpKCZxbXAtPnBoeV9tdXRleCk7CglxbXAtPm9yaWVudGF0aW9u
ID0gb3JpZW50YXRpb247CgoJaWYgKHFtcC0+aW5pdF9jb3VudCkgewoJCWlmIChxbXAtPnVzYl9p
bml0X2NvdW50IHx8IHFtcC0+dXNiNF9pbml0X2NvdW50KQoJCQlxbXBfY29tYm9fdXNiX3Bvd2Vy
X29mZihxbXAtPnVzYl9waHkpOwoJCXFtcF9jb21ib19jb21fZXhpdChxbXAsIHRydWUpOwoKCQlx
bXBfY29tYm9fY29tX2luaXQocW1wLCB0cnVlKTsKICAgIC4uLgp9CgpCb3RoIHFtcF9jb21ib190
eXBlY19zd2l0Y2hfc2V0KCkgYW5kIHFtcF9jb21ib190eXBlY19tdXhfc2V0KCkgb25seSBjaGVj
awpxbXAtPmluaXRfY291bnQsIHNvIHRoZXkgYWNjZXNzIHFtcC0+cGNzIGFuZCBxbXAtPmRwX2Rw
X3BoeSByZWdpc3RlcnMgd2l0aAp0aGUgUEhZIGNsb2NrcyBkaXNhYmxlZCAoY2F1c2luZyBhbiBp
bW1lZGlhdGUgc3luY2hyb25vdXMgZXh0ZXJuYWwgYWJvcnQKb24gQVJNNjQpLiAgcW1wX2NvbWJv
X2NvbV9leGl0KCkgYW5kIHFtcF9jb21ib19jb21faW5pdCgpIGFsc28gZGlzYWJsZQp0aGUgYWxy
ZWFkeS1kaXNhYmxlZCBjbG9ja3MgYW5kIHJlLWVuYWJsZSB0aGVtIGJlZm9yZQpxbXBfY29tYm9f
cnVudGltZV9yZXN1bWUoKSBlbmFibGVzIHRoZW0gYSBzZWNvbmQgdGltZS4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDIxMDA4
MTUuMzE0NDAxNy0xLXByYXNoYW50aC5rQG9zcy5xdWFsY29tbS5jb20/cGFydD0yCgotLSAKbGlu
dXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
