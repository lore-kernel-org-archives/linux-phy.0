Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36E5606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 15:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zHVo4z1q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fo0ucN4o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G8HRWYf237q0b9tjv5YbEs0cTA4MZRxkBnlgbaBt338=; b=zHVo4z1q/LG/jFj5smkZavj6K8
	r/VDbrMgv/OcV/lMDlehGzIr1EuA+KmkXRe9/pi/SPaRGW3q1gSDpc25aORA9hdehKdD6mbkGryk2
	j7nWPwSWBnDUuLxl3/vaPxOQupbvI6Oy9o1CZ3Jf2t9hVnn2YqA4E/bFePY3pbcBMQ29Rcb+Jdy9Q
	ZlYrGlzn4T2sQjArJNyYgHFmEN/AkwR3AIy6OhgKLFMej6ow1NnmzqsIc12nz2GlLVka5OTLpV5Kg
	Ug1BA+6dWdIzQ4xNmQqbbzOU6Dm1ZiTjJeom4xmYjofnbWcNJgiYiRvQik4G9EACR2Ywc/QPYQXKa
	p1xnL+HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmFy-0000000Bxzx-1fK6;
	Wed, 02 Dec 2026 15:28:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmFx-0000000BxzW-1RBD
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 15:28:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C74BE628D3;
	Wed,  2 Dec 2026 15:28:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5F41F00919;
	Wed,  2 Dec 2026 15:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225308;
	bh=JwUTaGTIr2iq5GmPytM6PY7wLsNax0xml90Ga9okk5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fo0ucN4oeAmo7EbI7D3mVyMP2xH0uzErLpKUblqDSiamdwdL9x4vwXOMOrQDWIBeK
	 gsfCXgNeQzOu8yHRPU32XcPasNwNhkcgFyMsHWPlyODGZL+W/6+mpEwc9hmowuhDUz
	 xPjTbzG7aadgjAgiKOmWPFEkI2MTQWkt08T5DHmpy0R9Wf6Mr34K9bhWJzca7w7bpL
	 wSKxeDMqI9N1jJerAQ3/K8W5JZFhA+s/2lGcYb+V6bFQZ9uMBlbp5cRi0ESpGIgRY/
	 kdQNrIdvZ7UMuw9E0tE1YC7ktJ/VHPcgmpe2V5wFxgidk/Kvq1Xf87WnyFv1zC32z3
	 Uq0UimnFiV9LQ==
Message-ID: <sashiko-outbox-246100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/22] phy: cadence-torrent: use link lane count and
 mlane for DP config
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-11-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-11-0b493387347b@bootlin.com>
Date: Wed, 02 Dec 2026 15:28:27 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBjYWRlbmNlLXRv
cnJlbnQ6IHBlci1sYW5lIENEQiBpbml0IHVzZXMgbnVtX2xhbmVzCiAgaW5zdGVhZCBvZiBtYXhf
bGFuZXMKLS0KCmNvbW1pdCBhN2JiNmQ4MWI4MDVmMDc2YmFmMmU5MTI3MjRmN2Y1OWI1ODBmOGQ4
CkF1dGhvcjogQmVuamFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPgoKcGh5
OiBjYWRlbmNlLXRvcnJlbnQ6IHVzZSBsaW5rIGxhbmUgY291bnQgYW5kIG1sYW5lIGZvciBEUCBj
b25maWcKClRoaXMgY29tbWl0IHNwbGl0cyB0aGUgbGluayBsYW5lIGNvdW50IGludG8gbWF4X2xh
bmVzIGFuZCBudW1fbGFuZXMgaW4Kc3RydWN0IHRwX2xpbmsgc28gRGlzcGxheVBvcnQgcmVjb25m
aWd1cmF0aW9uIHVzZXMgdGhlIGFjdGl2ZSBsYW5lIGNvdW50CndoZW4gc2V0X2xhbmVzIGlzIG5v
dCBzZXQsIGFuZCBzaGlmdHMgcGVyLWxhbmUgcmVnaXN0ZXIgbWFza3MgYnkKbGluay0+bWxhbmUu
Cgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQu
YyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gaW5kZXggMjg2
MjdiZDIzNDQ1OC4uNmU0OGMzMTVlNmIxYSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRl
bmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jClsgLi4uIF0KPiBAQCAtMTE5MCw3ICsxMjA5LDcgQEAgc3RhdGlj
IGludCB0cF9kcF9jb25maWd1cmVfcmF0ZShzdHJ1Y3QgdHBfZGF0YSAqdHBfZGF0YSwgc3RydWN0
IHRwX2xpbmsgKmxpbmssCj4gIAkJLyogUE1BIGNvbW1vbiBjb25maWd1cmF0aW9uIDEwME1IeiAq
Lwo+ICAJCWNkbnNfdG9ycmVudF9kcF9wbWFfY21uX3Zjb19jZmdfMTAwbWh6KHRwX2RhdGEsIGRw
LT5saW5rX3JhdGUsIGRwLT5zc2MpOwo+ICAKPiAtCWNkbnNfdG9ycmVudF9kcF9wbWFfY21uX3Jh
dGUodHBfZGF0YSwgbGluaywgZHAtPmxpbmtfcmF0ZSwgZHAtPmxhbmVzKTsKPiArCWNkbnNfdG9y
cmVudF9kcF9wbWFfY21uX3JhdGUodHBfZGF0YSwgbGluaywgZHAtPmxpbmtfcmF0ZSwgbGluay0+
bnVtX2xhbmVzKTsKPiAgCj4gIAkvKiBFbmFibGUgdGhlIGFzc29jaWF0ZWQgUExMIChjbW5fcGxs
MF9lbiBvciBjbW5fcGxsMV9lbikgKi8KPiAgCXRwX3JlZ19zZXRfYml0cyhyZWdfYmFzZSwgUEhZ
X1BNQV9QTExfUkFXX0NUUkwsIHBsbF9tYXNrKTsKWyAuLi4gXQo+IEBAIC0xMjg2LDU4ICsxMjk1
LDUzIEBAIHN0YXRpYyB2b2lkIGNkbnNfdG9ycmVudF9kcF9zZXRfYTBfcGxsKHN0cnVjdCB0cF9k
YXRhICp0cF9kYXRhLApbIC4uLiBdCj4gKwkvKiByZWxlYXNlIG1hc3RlciBsYW5lIHJlc2V0ICov
Cj4gKwl2YWx1ZSB8PSAxIDw8IG1sYW5lOwo+ICAJdHBfcmVnX2RwdHhfd3JpdGUodHBfZGF0YSwg
UEhZX1JFU0VULCB2YWx1ZSk7Cj4gIAo+ICsJLyogdXBkYXRlIHRoZSBudW1iZXIgb2YgdXNlZCBs
YW5lcyAqLwo+ICsJbGluay0+bnVtX2xhbmVzID0gbnVtX2xhbmVzOwo+ICsKPiAgCS8qIFdhaXQs
IHVudGlsIFBIWSBnZXRzIHJlYWR5IGFmdGVyIHJlbGVhc2luZyBQSFkgcmVzZXQgc2lnbmFsLiAq
Lwo+ICAJcmV0ID0gdHBfZHB0eF93YWl0X3BtYV9jbW5fcmVhZHkodHBfZGF0YSk7CgpbU2V2ZXJp
dHk6IE1lZGl1bV0KRG9lcyB1cGRhdGluZyBsaW5rLT5udW1fbGFuZXMgdG8gdGhlIGFjdGl2ZSBE
aXNwbGF5UG9ydCBsYW5lIGNvdW50IGxlYXZlCnVwcGVyIHBoeXNpY2FsIGxhbmVzIHVuY29uZmln
dXJlZCB3aGVuIHRoZSBsYW5lIGNvdW50IGlzIGxhdGVyIGluY3JlYXNlZD8KCkFmdGVyIHRwX2Rw
X3NldF9sYW5lcygpIHJlZHVjZXMgbGluay0+bnVtX2xhbmVzIGJlbG93IGxpbmstPm1heF9sYW5l
cyAoZm9yCmV4YW1wbGUgZnJvbSA0IGxhbmVzIHRvIDEgb3IgMiksIGNkbnNfdG9ycmVudF9waHlf
Y29uZmlndXJlX211bHRpbGluaygpCihjYWxsZWQgb24gc3lzdGVtIHJlc3VtZSBieSB0cF9yZXN1
bWVfbm9pcnEoKSBhZnRlciByZXNldCBhc3NlcnRpb24pIGFuZAp0cF9waHlfaW5pdCgpIHN0aWxs
IGxvb3AgdXAgdG8gbGluay0+bnVtX2xhbmVzIGluc3RlYWQgb2YgbGluay0+bWF4X2xhbmVzCndo
ZW4gcHJvZ3JhbW1pbmcgcGVyLWxhbmUgQ0RCIHRhYmxlcyAoeGN2cl9kaWFnX3ZhbHMsIHR4X2xu
X3ZhbHMsCnJ4X2xuX3ZhbHMpOgoKZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3Jy
ZW50LmM6Y2Ruc190b3JyZW50X3BoeV9jb25maWd1cmVfbXVsdGlsaW5rKCkgewogICAgLi4uCgkJ
CW1sYW5lID0gdHBfZGF0YS0+bGlua3Nbbm9kZV0ubWxhbmU7CgkJCXNzYyA9IHRwX2RhdGEtPmxp
bmtzW25vZGVdLnNzY19tb2RlOwoJCQludW1fbGFuZXMgPSB0cF9kYXRhLT5saW5rc1tub2RlXS5u
dW1fbGFuZXM7CiAgICAuLi4KCQkJaWYgKHhjdnJfZGlhZ192YWxzKSB7CgkJCQlyZWdfcGFpcnMg
PSB4Y3ZyX2RpYWdfdmFscy0+cmVnX3BhaXJzOwoJCQkJbnVtX3JlZ3MgPSB4Y3ZyX2RpYWdfdmFs
cy0+bnVtX3JlZ3M7CgkJCQlmb3IgKGkgPSAwOyBpIDwgbnVtX2xhbmVzOyBpKyspIHsKICAgIC4u
Lgp9CgpJZiB0aGUgc3lzdGVtIHN1c3BlbmRzIGFuZCByZXN1bWVzIHdoaWxlIGZld2VyIHRoYW4g
bWF4X2xhbmVzIGFyZSBhY3RpdmUKYW5kIGEgbGF0ZXIgcGh5X2NvbmZpZ3VyZSgpIGluY3JlYXNl
cyBkcC0+bGFuZXMgYmFjayB0byA0LAp0cF9kcF9zZXRfbGFuZXMoKSByZWxlYXNlcyB0aGUgdXBw
ZXIgbGFuZXMgZnJvbSByZXNldCB3aXRob3V0IHRoZWlyCnBlci1sYW5lIENEQiByZWdpc3RlcnMg
aW5pdGlhbGl6ZWQgKHdoaWNoIGFsc28gcmVtYWlucyB0aGUgY2FzZSBpbgp0cF9jb25maWd1cmVf
bGlua3MoKSBhZnRlciBjb21taXQgInBoeTogY2FkZW5jZS10b3JyZW50OiByZXdyaXRlIFRvcnJl
bnQKUEhZIGRyaXZlciIpLgoKU2ltaWxhcmx5LCB0cF9kcF9jb25maWd1cmVfcmF0ZSgpIHBhc3Nl
cyBsaW5rLT5udW1fbGFuZXMgdG8KY2Ruc190b3JyZW50X2RwX3BtYV9jbW5fcmF0ZSgpLCB3aGlj
aCBvbmx5IHdyaXRlcyBYQ1ZSX0RJQUdfSFNDTEtfRElWIGZvcgowIC4uIGxpbmstPm51bV9sYW5l
cyAtIDE7IGlmIGEgcmF0ZSBjaGFuZ2UgaGFwcGVucyBhdCAxIG9yIDIgbGFuZXMgYW5kIGEKc3Vi
c2VxdWVudCBwaHlfY29uZmlndXJlKCkgaW5jcmVhc2VzIHRoZSBsYW5lIGNvdW50IHZpYSBzZXRf
bGFuZXMgd2l0aG91dApzZXRfcmF0ZSwgdGhlIG5ld2x5IGVuYWJsZWQgbGFuZXMga2VlcCBzdGFs
ZSBYQ1ZSX0RJQUdfSFNDTEtfRElWIHZhbHVlcwoodGhvdWdoIGNvbW1pdCAicGh5OiBjYWRlbmNl
LXRvcnJlbnQ6IHJld3JpdGUgVG9ycmVudCBQSFkgZHJpdmVyIiBsYXRlcgp1cGRhdGVzIHRoZSBY
Q1ZSX0RJQUdfSFNDTEtfRElWIHdyaXRlIHRvIHVzZSBsaW5rLT5tYXhfbGFuZXMpLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIw
Mi1waHktY2FkZW5jZS10b3JyZW50LW5nLXYyLTAtMGI0OTMzODczNDdiQGJvb3RsaW4uY29tP3Bh
cnQ9MTEKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
