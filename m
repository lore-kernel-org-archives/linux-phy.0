Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4500D606A6B0
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yb9HoXKd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ms0/yNf1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D4MWhl8MVBRblTx1ao/rRHk9rpkCPUF06fQn4vw1ZcI=; b=yb9HoXKdvJBKv2EMQYXCvJx1e+
	a3QR2iQJ77aJ8q6hT/jKpxZsIoDUoFuabzKEnXMZFqgEuSRtKCoF4IzJNSn/snkUDBKAWWGZup6qz
	BYv1pKyToQBkD2g37uF5zlF3GVMgTlVYMYFvp5Bp4On95rMzDe0JmW07UwG/D72HMhi977Z0polDj
	dOiHbfr3p4L/WhVszwqypBJUTdRnbaBtgMhQcPVif5DhicHIG45wqXaB753I7Hqml6xEHhm8Jqs+w
	1LVHex0/J+ypMpLwbIw1VLnC3vqbE4OMY/bxCkkuvn5pG5Di0Rrb4Ux1lA9jwk3/4X9iGbSfYQMwk
	ZgyjrtJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhoc-0000000BDKe-41Ma;
	Wed, 02 Dec 2026 10:43:58 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhoa-0000000BDJB-0Rtk
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:43:57 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1875308a12.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:43:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208234; cv=none;
        d=google.com; s=arc-20260327;
        b=TqJGjIzvFgMSSXPsFy7EuAsYXKrKveiSfGtK6wGceGTPB/0IooN7yKr73cAcBgZTm9
         HS3ZXjX6Ec0GuKO/MK2OYviUNJCAboxIk1dK/Fjd4POFME/ZXZTprxf5Lk9kHXwAuR70
         gZH8FN0P9zHFBX+/mxDRST5At3AFFp3thvmj6aGakG/FpbrFhYAWeKKqBUkC4V7hBxAT
         Zx+Z9BWVuL5ZbFIn2TWVL67PNo2ulHBmhCIEOgYg+RCe2nsn4mij7S0Ss+RMGEGjdD56
         iwhsuaspEwBm1eQ+6nxRkMDr5YxcxXFWS/jHQVa+7Aouni59hy4rO4umGtLh6zTe3pti
         wnIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
        fh=/M2vZUHvkUzGvAKuFJAI4OK7e8O2Np32aTMtCAVJfP4=;
        b=aXWvdWq6TX1qlMI8PHhGRUk5iw6hu1IDYfmPHq34zZtsXrNAzfiBnOjPbp40jT0lad
         AeHtDK8IobQUC32xNCM2+poQZVLq6zKFePsSCSKGOMzBWDOKrUk8lVEsp1NtA9nEKAd/
         O8hz/cDOusaKX0eruaoUD8B83DNtNz/WkVThlxhgM6v5gKoxYAf4+FHxmgWcDhwtMd81
         qnSn8qMaOOE+UyB8Vg7bTcI9EljAhkVkFBjAETdSeFTjCHHrgU4jEpoUPIz37KAwfR3c
         DbbBbgBQ+5RAYQoR7DOZxg2nD4wDujhi3MsihN1KR+To24/b4u/1fiKwryaAJBPpoC4U
         iKsw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796208234; x=1796813034; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
        b=ms0/yNf1JO9hempdD3CtL5urjkg5UEz1c1AMTtOE9QhoJxXFEMCFZJNDBfFU3pVb9z
         Ql0Q5H32bASVsNINC4P7I+tXsi+xnHSDUY8OfX87OaGmpWtJ4nvwOqYmEzo88uV3C7T+
         sjuKn16OwpuG4kTabMdGH7AfwnlVjaXBl201c/m2DhHYfk5tFoX0y0C/8x6qmulxjcwX
         nNKzGZMN7c9adrUCFJOSnU0doTisokLptD1n3348Rho0EZ58OSQNXJE+QuB8Ua6F3/dx
         tMmZp831KaYO7yHzvBWgzgDqJNLtLNsE2tPXyASOl6cwILKVPZTYHYtKDWJbVFw9RS/L
         SCHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208234; x=1796813034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
        b=foeMjXpPFhOqvpXEeLR9ihIfkbcVFAXwnpPJ+r8l5pbVDzzVDpHVP25S5QQEkWsfhE
         rPNvhoAUdKKuA8fkNgQByaUMZ/oAT4beTK3jSDdjYO6GKj1GLwQi0YY+US7wLdShCnMW
         POsqV18xyQQiRnl5MS2HkQUcJFjPVyE2K5jRHSM41o9SFqfQbfU5tTcZ2I4YP/lVG7kJ
         hekfb+v9FQK3uH4xwRisMmzG5vUme7uVyl+bb7SjusGgBzD7CqzMZSVrlnq8V7YImHwG
         KEKQTYtl30SuZjYe6wp1HAF5A8Q2jVgm2asJGkgRSDYS8/fke+AsR1hCIGgCnnbQmWc5
         RfDg==
X-Forwarded-Encrypted: i=1; AL+hErGq7RvjJXZ1AxuhLAlPbLIfvs8PZUQte0uTOyjBZc9hiPc/Xt3uw/FHT2f/4/bKKbfJ4LlrwS/fOc0=@lists.infradead.org
X-Gm-Message-State: APuU4Z8QRsGPbUq3QxnZbRb+z40IBXsmjuhyS2P2k6ro6jHrqhJ1XLha
	329heQMSYBeUKaNlW6FHzWFKjqsmmLwdJNauwNE40cjSUVjMobe2AXp9YrGdxmQiGjcPc1dGF5W
	IRWclM2oEqwJaF/gTerT92fnnnCKyubhPdxPFQjbpXg==
X-Gm-Gg: AZFdTZcD5Vur6b3O3FsrtbSy+Ggh21JSOyvwMwMhUnIDAF3jgOEYjECi/KwOKZy2BVE
	OIkE4owMNbfErFuQFEA9C+i1lMsyWpthGmOyDqyZDGBOsb9hKymbQyFEKHEDCVx43vstIAH5xxK
	ZpQ1+hMXbRU0ggnrjNYlyeMELhWuO67rLkH3YAz1iPno7lxHURyJ1xBEWWCSgNh5Au+HokUBQpj
	CSdvztOduh2HxLRwGYroZLsqw9XImPBXlZnAPVIgIvLHp8ZCfG1VnHksuK18oM1X+FCl9yVf1sM
	dOVHjClbp1ugSI0cbiGIZY/46gypCV3pZ7GI4M/93iNr8zwz40fqBLob1gUURAf1vKrtmq2abKz
	bOs8Z2fiNCd6xx5Daz8N8zXgtPNdvCB+LnKZbAFqaA4lLFUr6eRPusGhrmnEwJOF3v3617f8=
X-Received: by 2002:a05:6402:24a3:b0:6bb:3e3f:52ec with SMTP id
 4fb4d7f45d1cf-6bb3e3f5e7dmr15527341a12.22.1796208234083; Wed, 02 Dec 2026
 02:43:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
In-Reply-To: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 2 Dec 2026 10:43:40 +0000
X-Gm-Features: Aa3M54p5Qv6qOQ6oU74Qxaz0LjGu6d2D09uvGvTQO6hcunJTobsX1ahMILiwYMk
Message-ID: <CADrjBPoYPBB8CZS80xRXHQCfQWPyc1U7wjc9cTx6wqWML6FQeg@mail.gmail.com>
Subject: Re: [PATCH] phy: phy-google-usb: reset USB3 PHY before init
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
	Neill Kapron <nkapron@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_024356_193990_B91C0CFF 
X-CRM114-Status: GOOD (  31.90  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAxOSBOb3YgMjAyNiBhdCAxMDo0NywgQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6
aWtAbGluYXJvLm9yZz4gd3JvdGU6Cj4KPiBnb29nbGVfdXNiM19waHlfaW5pdCgpIGFzc3VtZXMg
dGhhdCB0aGUgUEhZIGlzIGluIHJlc2V0IGFuZCB0aGF0IHRoZQo+IFR5cGUtQyBBc3Npc3QgKFRD
QSkgYmxvY2sgaXMgaW4gaXRzIHBvd2VyLW9uIHN0YXRlLiBOZWl0aGVyIGlzIHRoZQo+IGNhc2Ug
d2hlbiB0aGUgZHJpdmVyIHByb2JlcyBmb3IgdGhlIGZpcnN0IHRpbWUgb24gUGl4ZWwgMTAsIHdo
ZXJlIHRoZQo+IGJvb3QgbG9hZGVyIGhhcyB1c2VkIFVTQiBiZWZvcmU6IHRoZSBQSFkgaXMgb3V0
IG9mIHJlc2V0IGFuZAo+IG9wZXJhdGlvbmFsIChsYW5lMCBwaHlzdGF0dXMgaXMgbG93IHJpZ2h0
IGF3YXksIHdoZXJlYXMgaXQgdGFrZXMgYWJvdXQKPiAxMm1zIGZvciBhIFBIWSB0aGF0IHJlYWxs
eSB3YXMgaW4gcmVzZXQpLCBhbmQgdGhlIFRDQSBoYXMgYmVlbgo+IHN3aXRjaGVkIHRvIFVTQiBh
bHJlYWR5IChUQ0FfVENQQyByZWFkcyAweDEpLgo+Cj4gV2hlbiB0aGUgUEhZIGlzIGluaXRpYWxp
c2VkIGluIHRoYXQgc3RhdGUsIHRoZSBzb2Z0IHJlc2V0IG9mIHRoZSBEV0MzCj4gY29udHJvbGxl
ciBoYW5ncyBpbiBhYm91dCBvbmUgb3V0IG9mIGZvdXIgYm9vdHMgb24gYmxhemVyIChQaXhlbCAx
MAo+IFBybywgMTIgb2YgNTAgYm9vdHMpLCB3aXRoIERDVEwuQ1NGVFJTVCBzdGlsbCBzZXQgc2Vj
b25kcyBsYXRlcjoKPgo+ICAgICBkd2MzLWdvb2dsZSBjNDAwMDAwLnVzYjogRFdDMyBjb250cm9s
bGVyIHNvZnQgcmVzZXQgZmFpbGVkLgo+ICAgICBkd2MzLWdvb2dsZSBjNDAwMDAwLnVzYjogZXJy
b3IgLUVUSU1FRE9VVDogZmFpbGVkIHRvIGluaXRpYWxpemUgY29yZQo+Cj4gSW4gYWRkaXRpb24s
IGdvb2dsZV91c2IzX3BoeV9wb3dlcl9vbigpIHdhaXRzIGZvciB0aGUgVENBIHRvIHJlcG9ydAo+
IHRoYXQgdGhlIHRyYW5zaXRpb24gdG8gJ25vIGNvbm5lY3Rpb24nIGhhcyBjb21wbGV0ZWQuIFRo
ZSBUQ0Egc3RhcnRzCj4gdGhhdCB0cmFuc2l0aW9uIGJ5IGl0c2VsZiBhZnRlciBhIHBvd2VyLW9u
IHJlc2V0IChUQ0FfVENQQyByZXNldHMgdG8gYQo+IHJlcXVlc3QgZm9yIGl0KS4gV2l0aG91dCBh
IHBvd2VyLW9uIHJlc2V0IHRoZXJlIGlzIG5vIHN1Y2ggdHJhbnNpdGlvbiwKPiBhbmQgdGhlIHdh
aXQgb25seSBzdWNjZWVkcyBhcyBsb25nIGFzIHRoZSBldmVudCBpcyBzdGlsbCBwZW5kaW5nIGZy
b20KPiBlYXJsaWVyLiBKdXN0IGFzc2VydGluZyB0aGUgUEhZIHJlc2V0cyBiZWZvcmUgaW5pdGlh
bGlzaW5nIHRoZSBQSFkgaXMKPiB0aGVyZWZvcmUgbm90IGVub3VnaDogdGhlIGV2ZW50IHdhcyBn
b25lIGluIDggb2YgMzIgYm9vdHMgdGhlbiwgYW5kCj4gcG93ZXJpbmcgb24gdGhlIFBIWSBmYWls
ZWQgd2l0aCAiUG9SLT5OQyB0cmFuc2l0aW9uIHRpbWVvdXQiLgo+Cj4gU28sIGJlZm9yZSBpbml0
aWFsaXNpbmcgdGhlIFBIWToKPiAqIGFzc2VydCBpdHMgcmVzZXRzIGFuZCBkcm9wIHRoZSByZWZl
cmVuY2UgY2xvY2sgcmVxdWVzdCwgd2hpY2ggaXMgdGhlCj4gICBzdGF0ZSBnb29nbGVfdXNiM19w
aHlfZXhpdCgpIGxlYXZlcyB0aGUgUEhZIGluCj4gKiBjbGVhciB0aGUgVENBJ3MgZXZlbnRzIGFu
ZCByZXF1ZXN0IHRoZSB0cmFuc2l0aW9uIHRvICdubwo+ICAgY29ubmVjdGlvbicsIHNvIHRoYXQg
Z29vZ2xlX3VzYjNfcGh5X3Bvd2VyX29uKCkgd2FpdHMgZm9yIGEKPiAgIHRyYW5zaXRpb24gdGhh
dCB0aGlzIGluaXRpYWxpc2F0aW9uIGhhcyBjYXVzZWQKPgo+IFRoZSByZXNldHMgYXJlIGtlcHQg
YXNzZXJ0ZWQgZm9yIDFtcy4gVGhhdCBpcyB0aGUgZHVyYXRpb24gdGhhdCBoYXMKPiBiZWVuIHRl
c3RlZCwgbm90IGEgZG9jdW1lbnRlZCByZXF1aXJlbWVudC4KPgo+IFdpdGggdGhpcywgVVNCIGNh
bWUgdXAgaW4gMjAgb2YgMjAgYm9vdHMgb24gYmxhemVyLCBhbmQgaW4gMjUgb2YgMjUKPiByZS1w
cm9iZXMgb2YgdGhlIGNvbnRyb2xsZXIgKHVuYmluZCBhbmQgYmluZCBvZiBkd2MzLWdvb2dsZSku
Cj4KPiBGaXhlczogOGMyYjMzMWU2MzI3ICgicGh5OiBBZGQgVVNCMyBQSFkgc3VwcG9ydCB0byBH
b29nbGUgVGVuc29yIFNvQyBVU0IgUEhZIGRyaXZlciIpCj4gU2lnbmVkLW9mZi1ieTogQW5kcsOp
IERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KPiAtLS0KClJldmlld2VkLWJ5OiBQ
ZXRlciBHcmlmZmluIDxwZXRlci5ncmlmZmluQGxpbmFyby5vcmc+Cgo+IEZvciBub3csIEkndmUg
bm90IGFkZGVkIHN0YWJsZUAgYXMgdGhlIHBoeSBkcml2ZXIgb25seSBleGlzdHMgc2luY2UKPiA3
LjQtcmMxLiBJZiB0aGlzIHBhdGNoIGlzbid0IGFwcGxpZWQgYmVmb3JlIDcuNCBjb21lcyBvdXQs
IGl0J2xsIG5lZWQKPiB0aGUgdGFnLgo+IC0tLQo+ICBkcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVz
Yi5jIHwgMjAgKysrKysrKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDIwIGluc2Vy
dGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jIGIv
ZHJpdmVycy9waHkvcGh5LWdvb2dsZS11c2IuYwo+IGluZGV4IDJhY2RiMmIwZTUzNC4uNGQ3MGIy
ZjFjZmUzIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3BoeS1nb29nbGUtdXNiLmMKPiArKysg
Yi9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jCj4gQEAgLTgsNiArOCw3IEBACj4gICNpbmNs
dWRlIDxsaW51eC9iaXRmaWVsZC5oPgo+ICAjaW5jbHVkZSA8bGludXgvY2xlYW51cC5oPgo+ICAj
aW5jbHVkZSA8bGludXgvY2xrLmg+Cj4gKyNpbmNsdWRlIDxsaW51eC9kZWxheS5oPgo+ICAjaW5j
bHVkZSA8bGludXgvaW8uaD4KPiAgI2luY2x1ZGUgPGxpbnV4L2lvcG9sbC5oPgo+ICAjaW5jbHVk
ZSA8bGludXgva2VybmVsLmg+Cj4gQEAgLTM2Niw2ICszNjcsMjUgQEAgc3RhdGljIGludCBnb29n
bGVfdXNiM19waHlfaW5pdChzdHJ1Y3QgcGh5ICpfcGh5KQo+ICAgICAgICAgICAgICAgICByZXR1
cm4gMDsKPiAgICAgICAgIH0KPgo+ICsgICAgICAgLyoKPiArICAgICAgICAqIFRoZSBQSFkgbWln
aHQgYmUgcnVubmluZyBhbHJlYWR5LCBlLmcuIGJlY2F1c2UgdGhlIGJvb3QgbG9hZGVyIGhhcwo+
ICsgICAgICAgICogdXNlZCBVU0IuIFN0YXJ0IGZyb20gdGhlIHN0YXRlIGdvb2dsZV91c2IzX3Bo
eV9leGl0KCkgbGVhdmVzIGl0IGluLgo+ICsgICAgICAgICovCj4gKyAgICAgICByZXQgPSByZXNl
dF9jb250cm9sX2J1bGtfYXNzZXJ0KGluc3QtPm51bV9yc3RzLCBpbnN0LT5yc3RzKTsKPiArICAg
ICAgIGlmIChyZXQpCj4gKyAgICAgICAgICAgICAgIHJldHVybiByZXQ7Cj4gKyAgICAgICBzZXRf
cG1ndF9yZWZfY2xrX3JlcV9uKGdwaHksIGZhbHNlKTsKPiArICAgICAgIHVzbGVlcF9yYW5nZSgx
MDAwLCAyMDAwKTsKPiArCj4gKyAgICAgICAvKgo+ICsgICAgICAgICogUmVxdWVzdCB0aGUgdHJh
bnNpdGlvbiB0byAnbm8gY29ubmVjdGlvbicgdGhlIFRDQSBkb2VzIGJ5IGl0c2VsZgo+ICsgICAg
ICAgICogYWZ0ZXIgYSBwb3dlci1vbiByZXNldCwgYW5kIGNsZWFyIHRoZSBldmVudHMgb2Ygd2hh
dCBoYXBwZW5lZAo+ICsgICAgICAgICogYmVmb3JlOiBnb29nbGVfdXNiM19waHlfcG93ZXJfb24o
KSB3YWl0cyBmb3IgaXQgdG8gY29tcGxldGUuCj4gKyAgICAgICAgKi8KPiArICAgICAgIHJlZyA9
IHJlYWRsKGdwaHktPnVzYjNfdGNhX2Jhc2UgKyBUQ0FfSU5UUl9TVFNfT0ZGU0VUKTsKPiArICAg
ICAgIHdyaXRlbChyZWcsIGdwaHktPnVzYjNfdGNhX2Jhc2UgKyBUQ0FfSU5UUl9TVFNfT0ZGU0VU
KTsKPiArICAgICAgIHdyaXRlbChUQ0FfVENQQ19WQUxJRCwgZ3BoeS0+dXNiM190Y2FfYmFzZSAr
IFRDQV9UQ1BDX09GRlNFVCk7Cj4gKwo+ICAgICAgICAgcmVnID0gcmVhZGwoZ3BoeS0+dXNiM190
Y2FfYmFzZSArIFRDQV9DVFJMU1lOQ01PREVfQ0ZHMV9PRkZTRVQpOwo+ICAgICAgICAgcmVnICY9
IH5UQ0FfQ1RSTFNZTkNNT0RFX0NGRzFfWEFfVElNRU9VVF9WQUw7Cj4gICAgICAgICByZWcgfD0g
RklFTERfUFJFUChUQ0FfQ1RSTFNZTkNNT0RFX0NGRzFfWEFfVElNRU9VVF9WQUwsCj4KPiAtLS0K
PiBiYXNlLWNvbW1pdDogNzQ5YTRkZTM3MDQwOTQ2NGNmODUwMWVjNWIyNDUxZGY0NWM4NGViNAo+
IGNoYW5nZS1pZDogMjAyNjExMTktbGdhLXVzYnBoeS1pbml0LWE2MjQ4MzZlZmYyNgo+Cj4gQmVz
dCByZWdhcmRzLAo+IC0tCj4gQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9y
Zz4KPgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cGh5Cg==
