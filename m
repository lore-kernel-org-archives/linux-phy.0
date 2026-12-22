Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7025606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 17:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aM5ujkyc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gtv+uWep
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xrhr03RpGH2bYG1Ao0rtQNz5tezma8lqyL32tVsShRY=; b=aM5ujkycuS2Xye5qDmOwZb0dtD
	W7BQ2YJN2Djv1NncUknj9p8pFb3OC/4Pt/b4nnkWjwz8dbcSbGXQRhQed7sKwPUnf/8EJMsLdd2QA
	n4AeKI9rQneeTmoD3jjc1N988aTlzzcQbxXo+b4HKDf2D4VUuodTFWVHir9AtRDH/+AE6lvA0IHhH
	xOu0Uqf+qAA6lNlzfCwBlB41JAXVI3JH+BYHCKq/XJQjfd671NGHwOaEk7bsrn3ue+deDnWzijqmz
	ED48rYXGx3jUOgis3/PAuVYVRVKHv00q4gZd1b6OIqexLFy5BPCzS3GA027B7OqJl4btNFUPzN6oJ
	Ps0uhCaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3L8-0000000BAM8-1kyG;
	Tue, 22 Dec 2026 17:07:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3L6-0000000BALr-3omL
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 17:07:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79DEF40539;
	Tue, 22 Dec 2026 17:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B891F000D9;
	Tue, 22 Dec 2026 17:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959272;
	bh=yEaeZMVF8kurZj8W7/xnE/rU5/bOm7oQ4JstWNdlmuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gtv+uWepyp4U9nnfWW61SjAgbB12memUjNIaesl/Ya3I/LfX9EbSwZxtsycA/S1Yx
	 /Gz+14ypX30SEWErW1MKetmCjON24a06ltdm1h5QPcLD1r7K5fGWZs68pcMNvlOSO/
	 C3yjdJsbgEy5Am+KIoL5N9K6b30fupuh82zCpmyXunOqRUIOnZkGw2Hue66ZZEsNJZ
	 uJqEiJhRc/HZJIFYOjuhwJTeeXfEw1h5UB/t4tLzvLBhMZXrPqsIx9NVO1xTO4AYMV
	 A6n2I3mBCQarLti1th8IkyfRAN1u+8eqQEY7K92GU+sodEnEDRSElR/nG9mPQ5sp7V
	 XLyd6tPunLs1Q==
Message-ID: <sashiko-outbox-284677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/22] phy: cadence-torrent: make cdns,num-lanes
 optional again
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-4-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-4-5319a401a2e0@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:07:51 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBjYWRlbmNlLXRv
cnJlbnQ6IGRlZmF1bHQgbnVtLWxhbmVzIG1pc21hdGNoZXMKICB3aXpfZ2V0X2xhbmVfcGh5X3R5
cGVzKCkKLS0KCmNvbW1pdCA3YTExZDZkNDcyZTZhZWMwZTUwZmVlYzRkNTU3MzJjYWFiNzA5OTY3
CkF1dGhvcjogQmVuamFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPgoKcGh5
OiBjYWRlbmNlLXRvcnJlbnQ6IG1ha2UgY2RucyxudW0tbGFuZXMgb3B0aW9uYWwgYWdhaW4KClRo
aXMgY29tbWl0IHJlc3RvcmVzIHRoZSBkZWZhdWx0IG9mIGZvdXIgbGFuZXMgaW4gY2Ruc190b3Jy
ZW50X3BoeV9wcm9iZSgpCndoZW4gYSBQSFkgY2hpbGQgbm9kZSBvbWl0cyB0aGUgY2RucyxudW0t
bGFuZXMgcHJvcGVydHkgaW5zdGVhZCBvZiBmYWlsaW5nCnByb2JlIHdpdGggLUVJTlZBTC4KCj4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jIGIv
ZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiBpbmRleCAxZTE3OGFh
MmZmZDc2Li40MmQ2MDEwMmMwZjhjIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L2NhZGVuY2Uv
cGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gKysrIGIvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2Fk
ZW5jZS10b3JyZW50LmMKClsgLi4uIF0KCj4gQEAgLTMwMzMsMTMgKzMwMzQsOCBAQCBzdGF0aWMg
aW50IGNkbnNfdG9ycmVudF9waHlfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikK
PiAgCQkJZ290byBwdXRfY2hpbGQ7Cj4gIAkJfQo+ICAKPiAtCQlpZiAob2ZfcHJvcGVydHlfcmVh
ZF91MzIoY2hpbGQsICJjZG5zLG51bS1sYW5lcyIsCj4gLQkJCQkJICZjZG5zX3BoeS0+cGh5c1tu
b2RlXS5udW1fbGFuZXMpKSB7Cj4gLQkJCWRldl9lcnIoZGV2LCAiJXM6IE5vIFwiY2RucyxudW0t
bGFuZXNcIi1wcm9wZXJ0eS5cbiIsCj4gLQkJCQljaGlsZC0+ZnVsbF9uYW1lKTsKPiAtCQkJcmV0
ID0gLUVJTlZBTDsKPiAtCQkJZ290byBwdXRfY2hpbGQ7Cj4gLQkJfQo+ICsJCWNkbnNfcGh5LT5w
aHlzW25vZGVdLm51bV9sYW5lcyA9IERFRkFVTFRfTlVNX0xBTkVTOwo+ICsJCW9mX3Byb3BlcnR5
X3JlYWRfdTMyKGNoaWxkLCAiY2RucyxudW0tbGFuZXMiLCAmY2Ruc19waHktPnBoeXNbbm9kZV0u
bnVtX2xhbmVzKTsKPiAgCj4gIAkJdG90YWxfbnVtX2xhbmVzICs9IGNkbnNfcGh5LT5waHlzW25v
ZGVdLm51bV9sYW5lczsKCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIGRlZmF1bHRpbmcgdG8gNCBs
YW5lcyBoZXJlIG1pc21hdGNoIHdpel9nZXRfbGFuZV9waHlfdHlwZXMoKSBpbgpkcml2ZXJzL3Bo
eS90aS9waHktajcyMWUtd2l6LmM/CgpPbiBUSSBLMyBwbGF0Zm9ybXMgdXNpbmcgcGh5LWo3MjFl
LXdpeiBhcyB0aGUgd3JhcHBlciBhcm91bmQgYSBUb3JyZW50ClNFUkRFUywgd2l6X2dldF9sYW5l
X3BoeV90eXBlcygpIHN0aWxsIGRlZmF1bHRzIHRvIDEgbGFuZSB3aGVuCmNkbnMsbnVtLWxhbmVz
IGlzIG9taXR0ZWQ6Cgpkcml2ZXJzL3BoeS90aS9waHktajcyMWUtd2l6LmM6d2l6X2dldF9sYW5l
X3BoeV90eXBlcygpIHsKICAgIC4uLgoJZm9yX2VhY2hfY2hpbGRfb2Zfbm9kZV9zY29wZWQoc2Vy
ZGVzLCBzdWJub2RlKSB7CgkJdTMyIHJlZywgbnVtX2xhbmVzID0gMSwgcGh5X3R5cGUgPSBQSFlf
Tk9ORTsKICAgIC4uLgoJCW9mX3Byb3BlcnR5X3JlYWRfdTMyKHN1Ym5vZGUsICJjZG5zLG51bS1s
YW5lcyIsICZudW1fbGFuZXMpOwogICAgLi4uCn0KCldoZW4gY2RucyxudW0tbGFuZXMgaXMgb21p
dHRlZCBvbiBhIFRvcnJlbnQgY2hpbGQgbm9kZSwgVG9ycmVudApjb25maWd1cmVzIDQgbGFuZXMg
d2hpbGUgcGh5LWo3MjFlLXdpeiBsZWF2ZXMgd2l6LT5sYW5lX3BoeV90eXBlWzEuLjNdCmFzIFBI
WV9OT05FLiAgd2l6X21vZGVfc2VsZWN0KCkgYW5kIHdpel9waHlfcmVzZXRfZGVhc3NlcnQoKSB0
aGVuIHNraXAKb3IgbWlzY29uZmlndXJlIGxhbmVzIDEuLjMsIGJyZWFraW5nIG11bHRpLWxhbmUg
b3BlcmF0aW9uLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC8yMDI2MTIyMi1waHktY2FkZW5jZS10b3JyZW50LW5nLXY0LTAtNTMxOWE0MDFh
MmUwQGJvb3RsaW4uY29tP3BhcnQ9NAoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgt
cGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcGh5Cg==
