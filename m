Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19020606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 15:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qeF4zEn6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pMv/b32u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6Q08Hm7GCMUM6v6XA/cicIZfktDjCcO1fcwkjbak0tE=; b=qeF4zEn63ie4C4drOExvy4LQpG
	b6/B9sdfbCpG7ORb+rfDC14Lx0eZSopkOTQodA2GiIaBdpYEtevAzrVVVH2EJJI9mZhnstbCgeSy2
	EZ65ykphgdeccRyS3cgdTmTAVWWp0UDtjvgL1+JmLsszAUXtsKSmfum1RjKCL+h+sbxS8KFjvnr5b
	hVKW5ox/k5WV4yOT7CLspR/mFCbWJwkjuUkY1MxPICx6iH/x3+OYfZ0Sm345pXAru7C3n9a1P6ZF2
	YlPIx2oec2Eyi+CUsmI0WiR8cOtBop6GpB5xNZSFUNWFAanO+UCOHjnKrW0ac5H+VhTlXahDO5i/c
	21Gl9DLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPmH-00000008Y5D-3Syy;
	Tue, 01 Dec 2026 15:28:21 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPmE-00000008Y1p-34J3
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 15:28:20 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so7004183a12.3
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 07:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138893; cv=none;
        d=google.com; s=arc-20260327;
        b=Lq8eVN6Rn878vK6I468mNd6cXeIgHnPQqdUqR8tNwyec5/yW0bGJV8zytTI8hnTH3g
         NvAXH2PnQJq+BzBoHPJXOndHLUFbYyovAdGsUBshcUJ6ODEBF6GQwbCVH3VCWjwD1+AN
         NH7M3m+ds9+MAR5hiRuhw38MgLJ6Kes0iHgSdWPZie2ge25ZVsi8JACaZ7LNDZdK4lZ3
         cRI+pHNhFKDZ5hbdCj6to1fKGWwNKk6hehoprpR4AABXdNkxM4zCE3xm1NYbMFsWiPtX
         iZnDikLSSwZQ5PgAf5H2PCfqS1+Owo2kLUn4hb0qdQKJtWoa+ZQctJs3a97tORYk0DgW
         xprg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        fh=Pr3UPAkUZZBBy/K2hkTNkebOma/N3v3MYOO18eXh1oA=;
        b=EkauTn27sN+j1xju5Q0nH/44QBiymHGZbCOKNzT8PUKZTZbe5cO4W33EjmFZmur9Th
         9CJOw3TpNaMggP3qZJ8Ta8FgrbPtDf451G/0JGi3GV/B68GoHuR/euiBdaMpuIzK6Ts2
         CMSX/yncHuGjkGZEC7Kf9dCi6JdJNHzOT6zOwlKIWdqfLe9TWtqFyduGWQeuoFaPi8lO
         I7/Tpw4mxK7+yeoRKfu/3tkbBvu1NmSA5/nEh+Jn5TnDCjHuC/1l0A5YewXqt7jO0KpO
         ATvqFNLVuLWbvsEji4RivuX6lUOZymTtcIrqOyVJF9w23Rxg+NER85wPyo4J5DA8urre
         WYhA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796138893; x=1796743693; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=pMv/b32u16G85jDy8Pu+8UhjqsziLaco4ezMPxxfJ5gV9rO9mpP4hOHS27ptonzkp/
         84DTkhKwi+bLp2wHYglziZNSpiwK3paR4BmpMuTaXjwIyktnMIO/u2zzqlZc0+R47OX6
         h/phWvdmM+SoiusyYVnSdMDGlui+waUYWVoDn+JrmanRLtSr624uZVZMyZzuj7jjsxw/
         I9O5A0huoNYyMSwTsloSWydiaPZhquyklAwhRy5zYmGywXe31XXSQgQcLpssi3/6puJE
         RRUZsHW8o2RsnyssCcPOQI0GkQEEBI0kXIW2K1uOQVPl5L9HUqZQCfaUDXw9ww29eY8f
         Oo/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138893; x=1796743693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=txjG+/tZahF5D/mH8hJ4wD9FYlCKyTVho1V2/9lvjeYeiLFKea1G41UvNhfL2rX/yX
         8xPgY5yiboceMkChgY9QmHlyXa+J5xm6hUqXD+C4vWLqMrRSzQynF5ICym7+TO51A8B2
         560WnN4EXamT3ocfj+GLwY8tOM/0IlTrJvnqUNMLgsQLKigeK2/UN7RixhqiP69IvclX
         3ufe6GXJsijfyuz9Llyjz7yU2Sz3AnSKuiXPLgBhYtdx6wcinw3c0WCe3xiRmZ9wPZ0V
         /E2yQUdpqTWm27H/tq/s9mWin87AfDv+sqbKxNuW53qPgzRDK3dmDUYPNX/8BAmitqjH
         IG6Q==
X-Forwarded-Encrypted: i=1; AL+hErFTETzcwN/p4D3azpxodH2ZeosMntJ4QJHSeoPDW1JOrgdZQ9FYYNkjqmfdmzEyj09J+25KrUGWYUY=@lists.infradead.org
X-Gm-Message-State: APuU4Z8cNYmrndro0heGHqZ8aLYqPxEfagUShtoXfzhcjhdC1hGoSbp5
	OsnqPm3W7bKdhunbocBZQUcxszu91MA4/4svCxgVe63QVXQWO00oh9JGbtPnC/pA8+j1BPUwq4k
	r/rRFIwQ1wkth91MBxGxHjeQive1BCnWyEwWYlf6P4A==
X-Gm-Gg: AZFdTZfmnJ18rmYtmcTgTBrewotBrAcephn7hqwQ6W28ZMdltZORd+sQx6lPhZ4FFbN
	UVtOWGffIOQVraPKj0Gu5h6N8/Sf8UvOrflvA8bJTnGtO6J2goeiPkiaBF6TUo5s7rDCd3jRtSB
	hPfBQDSRA5X5pmN3+F3BpuQzH9vN4XpuZIbJajCTRhsBwiQUlLRxZSi2xnz5kZosYu2fInmaYDM
	PdkhtTG7x4gvCgNQPgwJU0Cwt+6IQiqxFDRasqpOK6LUygLGAQIGCV7kTIt5U4uFQ23UR4ZFKpc
	eViso0fVvgck2MIrOWhU7ZuTO2YHQKvqvGhG8B0XjbSD8BK3dCT5M7MBsaF2fRpmNFNExFuWOCQ
	+aF9GkatpzGsgUrC7DzkPPVeJWUkVYWJcJS9d6hmuy6LM+9sDuNcUq2cANaDqqnjvBqfi2Gg=
X-Received: by 2002:a05:6402:400d:b0:6ba:7ab7:b44a with SMTP id
 4fb4d7f45d1cf-6ba7ab7b952mr23247094a12.20.1796138893087; Tue, 01 Dec 2026
 07:28:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:28:01 +0000
X-Gm-Features: Aa3M54pxbxQcbnRE7MGmzr1WmY3px18z1ydVQxcy4qXzSrVj76vKdfCLI0nGHu4
Message-ID: <CADrjBPpzvtujE2PBEQgQgH1x8T3jvZ6q+Ot9RSHz7gsjvudKyQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs config
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_072818_792552_A2FB2575 
X-CRM114-Status: GOOD (  16.75  )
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyNyBOb3YgMjAyNiBhdCAxMDo0MCwgQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6
aWtAbGluYXJvLm9yZz4gd3JvdGU6Cj4KPiBCb290aW5nIGEgZ3MxMDEgcGxhdGZvcm0gd2l0aCBL
QVNBTiB0cmlnZ2VycyBhIGdsb2JhbC1vdXQtb2YtYm91bmRzCj4gcmVhZCBkdXJpbmcgVUZTIFBI
WSBjYWxpYnJhdGlvbjoKPgo+ICAgICBCVUc6IEtBU0FOOiBnbG9iYWwtb3V0LW9mLWJvdW5kcyBp
bgo+ICAgICAgc2Ftc3VuZ191ZnNfcGh5X2NhbGlicmF0ZSsweDE0NC8weDUzMAo+ICAgICBSZWFk
IG9mIHNpemUgMSBhdCBhZGRyIGZmZmY4MDAwODI1YTg5NGQgYnkgdGFzayAodWRldi13b3JrZXIp
LzE3OQo+ICAgICBDYWxsIHRyYWNlOgo+ICAgICAga2FzYW5fcmVwb3J0KzB4YjAvMHgxMDgKPiAg
ICAgIF9fYXNhbl9sb2FkMSsweDk4LzB4YTAKPiAgICAgIHNhbXN1bmdfdWZzX3BoeV9jYWxpYnJh
dGUrMHgxNDQvMHg1MzAKPiAgICAgIHBoeV9jYWxpYnJhdGUrMHg3MC8weGMwCj4gICAgICBleHlu
b3NfdWZzX3ByZV9wd3JfbW9kZSsweDI4MC8weDJiMCBbdWZzX2V4eW5vc10KPiAgICAgIGV4eW5v
c191ZnNfcHdyX2NoYW5nZV9ub3RpZnkrMHgyMDgvMHgyYjggW3Vmc19leHlub3NdCj4gICAgICB1
ZnNoY2RfY2hhbmdlX3Bvd2VyX21vZGUrMHg1OC8weGQwCj4gICAgICB1ZnNoY2RfY29uZmlnX3B3
cl9tb2RlKzB4ZjQvMHgxZjAKPiAgICAgIHVmc2hjZF9wb3N0X2RldmljZV9pbml0KzB4MmZjLzB4
NGM4Cj4gICAgICB1ZnNoY2RfaW5pdCsweDEyYmMvMHgxOGEwCj4gICAgICB1ZnNoY2RfcGx0ZnJt
X2luaXQrMHgyMDAvMHgzZDAKPiAgICAgIGV4eW5vc191ZnNfcHJvYmUrMHg0OC8weGEwIFt1ZnNf
ZXh5bm9zXQo+ICAgICBUaGUgYnVnZ3kgYWRkcmVzcyBiZWxvbmdzIHRvIHRoZSB2YXJpYWJsZToK
PiAgICAgIHRlbnNvcl9nczEwMV9wcmVfcHdyX2hzX2NvbmZpZysweDJkLzB4NDAKPgo+IHNhbXN1
bmdfdWZzX3BoeV9jYWxpYnJhdGUoKSBpdGVyYXRlcyB0aHJvdWdoIGVhY2ggY29uZmlndXJhdGlv
biB0YWJsZQo+IHdpdGggZm9yX2VhY2hfcGh5X2NmZygpLCBzdG9wcGluZyBvbmx5IHdoZW4gY2Zn
LT5pZCBpcyAwLgo+IHRlbnNvcl9nczEwMV9wcmVfcHdyX2hzX2NvbmZpZ1tdIG9taXRzIHRoZSBF
TkRfVUZTX1BIWV9DRkcgc2VudGluZWwsCj4gc28gdGhlIGxvb3AgcmVhZHMgcGFzdCB0aGUgZW5k
IG9mIHRoZSB0d28tZWxlbWVudCBhcnJheSBpbnRvIGFkamFjZW50Cj4gbWVtb3J5IChvZmZzZXQg
MHgyZCBpcyBjZmdbMl0uaWQpLgo+Cj4gQWRkIHRoZSBtaXNzaW5nIEVORF9VRlNfUEhZX0NGRyB0
ZXJtaW5hdG9yIHRvCj4gdGVuc29yX2dzMTAxX3ByZV9wd3JfaHNfY29uZmlnW10uCj4KPiBGaXhl
czogYzFjZjcyNWRiMTA2ICgicGh5OiBzYW1zdW5nLXVmczogdWZzOiBBZGQgc3VwcG9ydCBmb3Ig
Z3MxMDEgVUZTIHBoeSB0dW5pbmciKQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2ln
bmVkLW9mZi1ieTogQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KPiAt
LS0KClJldmlld2VkLWJ5OiBQZXRlciBHcmlmZmluIDxwZXRlci5ncmlmZmluQGxpbmFyby5vcmc+
Cgo+ICBkcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1nczEwMS11ZnMuYyB8IDEgKwo+ICAxIGZpbGUg
Y2hhbmdlZCwgMSBpbnNlcnRpb24oKykKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9zYW1z
dW5nL3BoeS1nczEwMS11ZnMuYyBiL2RyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWdzMTAxLXVmcy5j
Cj4gaW5kZXggYTE1ZTFmNDUzZjdmLi5kNGFmOTRmM2ZlZDQgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVy
cy9waHkvc2Ftc3VuZy9waHktZ3MxMDEtdWZzLmMKPiArKysgYi9kcml2ZXJzL3BoeS9zYW1zdW5n
L3BoeS1nczEwMS11ZnMuYwo+IEBAIC05OCw2ICs5OCw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qg
c2Ftc3VuZ191ZnNfcGh5X2NmZyB0ZW5zb3JfZ3MxMDFfcHJlX2luaXRfY2ZnW10gPSB7Cj4gIHN0
YXRpYyBjb25zdCBzdHJ1Y3Qgc2Ftc3VuZ191ZnNfcGh5X2NmZyB0ZW5zb3JfZ3MxMDFfcHJlX3B3
cl9oc19jb25maWdbXSA9IHsKPiAgICAgICAgIFBIWV9UUlNWX1JFR19DRkdfR1MxMDEoMHgzNjks
IDB4MTEsIFBXUl9NT0RFX0FOWSksCj4gICAgICAgICBQSFlfVFJTVl9SRUdfQ0ZHX0dTMTAxKDB4
MjQ2LCAweDAzLCBQV1JfTU9ERV9BTlkpLAo+ICsgICAgICAgRU5EX1VGU19QSFlfQ0ZHLAo+ICB9
Owo+Cj4gIC8qIENhbGlicmF0aW9uIGZvciBIUyBtb2RlIHNlcmllcyBBL0IgKi8KPgo+IC0tCj4g
Mi41Ni4xLjgzOS5nMjJhODI5MGRiOS1nb29nCj4KCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0
CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
