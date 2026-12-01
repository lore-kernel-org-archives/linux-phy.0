Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B46606A320
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 05:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=urCeU6ws;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yewKP1+o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l4ozmR1UwE6xW59b0YMTkD8rr2k6J29sUFhhm3L8pIA=; b=urCeU6wsEgXpmLRnfSqQGSyFSA
	BuTAOU9MBqo5GV6dW4q7Mxp6G2TNBuvxxN6rd7l4UwQAWqJ1L7xFU0fHMmfIYG7sP7tp1eHkU3GM2
	2+NfFTY/GvpohwDAFw3mzXdAiemOf0tE37ikm+FiXZt1yipcrxhVQH8oGM0YOY7MIaNkH23AcAHrc
	LM0BCNQR3AIIa6YlNVWpJ2+G1t5pGJeUK7az7rxOZBf/gDZ7rEZcffZ5zhyz9K2w5liFRq+ybs3BX
	dIswPqzPEwnUAlzui2zY2uF269sw317QcE2rZOY1z5RuDzB4jLUpY90063hOFx73vEqkBPTxExEeX
	yAQ3T5bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGE5-00000006hOU-1ZEm;
	Tue, 01 Dec 2026 05:16:25 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGE0-00000006hNU-2EsT
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 05:16:23 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so7025485e9.1
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 21:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102178; x=1796706978; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
        b=yewKP1+og6OXzVMFbjDLN/+cdbfyV1wUR9Cyg8HHHz2JxTXcCJwjY9zrPZEFP1ADKI
         YQticYyuUxPsRPYSgb0UHnNjcmH7ScDnO8yxtKQGotdRdrW/d/WZJnCUqXLyoQEZMpJ5
         XAGVp2eamZLTXcIkGd23PSxNGlpXflSYd7Y4zrrJfxs0i2f/ROelYhQoKzCnH2Z4raMy
         Xkwb9NxwAJ5ub3mUxSkXwFDjAs84gNkBUt9TDXjAAOhtmhesgM62l2Usfrk2kpDLN8mn
         hwXIHmjNAvfNIXO63ewHdNlPLD/LaOyXCNskwkQTjO4cvAiqRV7CqlKKBlWik7IMaX1G
         fnng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102178; x=1796706978;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
        b=HsMpnWmQnq1mWQzRsqOySPOvId6iFL9Wiq5iQYKmcEMARWYZVE4H6H3F+TAsB3tGOE
         RBaLDXj9VCevmQ/7e4XFppNW41C75fxzyvr0692ARKWcqW7jL8E0+oyNgdwyJhHdr69y
         LYneYMrXSoYaL0Tuwb5fuy/ZlkKEMSyMwIwJpESLFf6eq7LVzsAHvWCCDtcs1MJL1tTe
         i65v+bAAxvJFitRfWVgZBvVeVzQeZJ/NvITFC9/e1/vW4Ttfsr/aPL9WxtZoRgzKA8BR
         be9GHVKC7mfsVbQ+iRE9aaELXi0rXYhtgkhqpqSlFnxm6WzYyI7S6+2SMG3uU7YW70qJ
         MePg==
X-Forwarded-Encrypted: i=1; AL+hErGEerAd+r4qwp6ysilv0Adb6mX4VnPRrVucQJFuiV/slqO6QIB5H1odVQ0pP0FOBuaCV2C+gq++mSM=@lists.infradead.org
X-Gm-Message-State: APuU4Z+wqYA3sL3I/ZVYw+MIvvanmnZw7GaIrUdGigyptUY0MJKTDpO3
	w1FdFJbYnnuvU521fK3xuVeWukpcj+Q3A0yySNbx8JtzCEnYM+lPllKs
X-Gm-Gg: AZFdTZf/nmINUD1RfNBgqk+EcbmcpQBgdAGDSXtSazrx20djymYuoRh18mUsh4L2Ume
	wVO3lsZdT+LeV//liG/9iFnOT4P7c+nzcKa4RWDe128FuWSRQe3LmqpkyCue9Z8d8nrFNCiudhM
	g9708q1Xpoz2B+aRqgF3qudkIJfcQeJ+gRZq08vXazcHVvHAHaFpdZOBRVcwUlHCZ3eqpnvYgH+
	S7bOYGy9NxexCd+RlUdDYJFZh1MqJbZ7OqDlxQ02lw7B4rSgYilId/cGvtlfSZvBzKNeAJMkOQY
	8DVPLwuJuyYLb5fa75H7b5lFMucd3J8iyUkLNM3k0S9wqi1JScMw24qwfv1BdGBe51EGNCuKrjV
	YA+83Oo9kiGlNkomCLiHKtwe/X3S4g6Cbu8tIFAIFu/1XdHpEYbAm8jKcqvXeykwS/epSwNcESV
	Gk8c3bpmUIf0oYQN1GMDsq0Pa53xanCUs4vioOB5E28B9SbPmylNaXDCcEsWBGVdI2EJ8yUFzHf
	VXBILA/h1m28Wd7yCxwcyT/VAOMXZddO3DMG6J9UKyfnbccG6fl9kI00BSIy4qW0AzoZf33FCr9
	qUHmDqcvBRe/TdRknGn4Q7DolBxGwNBhhHZ5shqnJh2FihnDb/4+BC7OVha746fDRu2Zp+JEh5s
	GBu7uFvZbZcGOfy/I5X69cALZ/SWDNEITd5Uh/O11tzGs09uG1ePRW8oovGx4C+Yx3Y1R2K8yRT
	bULak8i5ZMqXzvinylU1VCa10Xe7QKR3u+NsgX3P2wPqsWw2cZaib9pPcLQlgjxMURVdc9NTlC6
	58yO4vUpae6pqR7LDbqARljCEk0fXq2Tzm6GEVWCfl9xKpLbzTN24IWHt6B7fU=
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr251198815e9.8.1796102178454;
        Mon, 30 Nov 2026 21:16:18 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1094824835e9.3.2026.11.30.21.16.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:16:18 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ian Rogers <irogers@google.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Paul Kocialkowski <paul.kocialkowski@bootlin.com>,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH 01/10] phy: allwinner: phy-sun6i-mipi-dphy: Set .owner =
 THIS_MODULE
Date: Tue, 01 Dec 2026 06:16:16 +0100
Message-ID: <sPybf0hCTDqm7P1-tlu10w@gmail.com>
In-Reply-To: <20261130225428.99361-2-irogers@google.com>
References: <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-2-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_211621_870334_91C6E817 
X-CRM114-Status: GOOD (  11.92  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RG5lIHBvbmVkZWxqZWssIDMwLiBub3ZlbWJlciAyMDI2IG9iIDIzOjU0OjE3IFNyZWRuamVldnJv
cHNraSBzdGFuZGFyZG5pIMSNYXMgamUgSWFuIFJvZ2VycyBuYXBpc2FsKGEpOgo+IHBoeV9nZXQo
KSBhbmQgb2ZfcGh5X2dldCgpIGNhbGwgdHJ5X21vZHVsZV9nZXQocGh5LT5vcHMtPm93bmVyKSB0
byBwaW4KPiB0aGUgUEhZIHByb3ZpZGVyIG1vZHVsZSB3aGlsZSB0aGUgUEhZIGlzIGluIHVzZSwg
YW5kIG9mX3BoeV9wdXQoKSBjYWxscwo+IG1vZHVsZV9wdXQocGh5LT5vcHMtPm93bmVyKS4gQmVj
YXVzZSBwaHktPm9wcyBpcyBjb25zdCBzdHJ1Y3QgcGh5X29wcyAqLAo+IHBoeV9jcmVhdGUoKSBj
YW5ub3QgcG9wdWxhdGUgb3BzLT5vd25lciBhdCBydW50aW1lLCBhbmQKPiB0cnlfbW9kdWxlX2dl
dChOVUxMKSByZXR1cm5zIHRydWUgd2l0aG91dCBpbmNyZW1lbnRpbmcgdGhlIG1vZHVsZQo+IHJl
ZmVyZW5jZSBjb3VudC4KPiAKPiBTZXQgLm93bmVyID0gVEhJU19NT0RVTEUgaW4gc3VuNmlfZHBo
eV9vcHMsIGZvdW5kIHdpdGggQ2xhbmcncwo+IHJlcXVpcmVfZXhwbGljaXRfaW5pdGlhbGl6YXRp
b24gYXR0cmlidXRlLgo+IAo+IEZpeGVzOiBiYjNiNmZjYjY4NDkgKCJzdW42aTogZHNpOiBDb252
ZXJ0IHRvIGdlbmVyaWMgcGh5IGhhbmRsaW5nIikKPiBTaWduZWQtb2ZmLWJ5OiBJYW4gUm9nZXJz
IDxpcm9nZXJzQGdvb2dsZS5jb20+CgpBY2tlZC1ieTogSmVybmVqIFNrcmFiZWMgPGplcm5lai5z
a3JhYmVjQGdtYWlsLmNvbT4KCkJlc3QgcmVnYXJkcywKSmVybmVqCgo+IC0tLQo+ICBkcml2ZXJz
L3BoeS9hbGx3aW5uZXIvcGh5LXN1bjZpLW1pcGktZHBoeS5jIHwgMSArCj4gIDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKQo+IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9hbGx3aW5u
ZXIvcGh5LXN1bjZpLW1pcGktZHBoeS5jIGIvZHJpdmVycy9waHkvYWxsd2lubmVyL3BoeS1zdW42
aS1taXBpLWRwaHkuYwo+IGluZGV4IGU1YTlhYTNmNGFhYy4uNjYzYjNkNGQyOTViIDEwMDY0NAo+
IC0tLSBhL2RyaXZlcnMvcGh5L2FsbHdpbm5lci9waHktc3VuNmktbWlwaS1kcGh5LmMKPiArKysg
Yi9kcml2ZXJzL3BoeS9hbGx3aW5uZXIvcGh5LXN1bjZpLW1pcGktZHBoeS5jCj4gQEAgLTUzNSw2
ICs1MzUsNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHBoeV9vcHMgc3VuNmlfZHBoeV9vcHMgPSB7
Cj4gIAkucG93ZXJfb2ZmCT0gc3VuNmlfZHBoeV9wb3dlcl9vZmYsCj4gIAkuaW5pdAkJPSBzdW42
aV9kcGh5X2luaXQsCj4gIAkuZXhpdAkJPSBzdW42aV9kcGh5X2V4aXQsCj4gKwkub3duZXIJCT0g
VEhJU19NT0RVTEUsCj4gIH07Cj4gIAo+ICBzdGF0aWMgY29uc3Qgc3RydWN0IHJlZ21hcF9jb25m
aWcgc3VuNmlfZHBoeV9yZWdtYXBfY29uZmlnID0gewo+IAoKCgoKCi0tIApsaW51eC1waHkgbWFp
bGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
