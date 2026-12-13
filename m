Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327AD606A32E
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 00:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yuaGPp29;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=t/irW3jE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S+mPOcifEypL06cDfas0HXIvYzF1gCrE4lPVdspxvL4=; b=yuaGPp29NgM3cXFftNSHd/MfIr
	UZYxTtR/cKNFUyELXEGoMOBtuywd7+jlagEJUOGz49RTKpTe7IFbjexW0trsyXRPCO9+gv5jO2B7O
	4HQpZO0n5lGmJFCqD2J/mSGHImr73a2tM6ppa7mMFT+dtXZHr2HhqvSpIHmMef7s1tk1zYdV/3Wzc
	HvDDcgZC74k/fEdMqpED9bibuu7gsh8yJVCVKPv0bihKPanuukAl7+WMGVF/fV50NDCvHOSo+QeOc
	aaTsuAMuVZkKHbM/8GvI8CmiwDy7M7vPRsdtT0ADmDJghE7WmiO+QnqplqiZ080Tb01rxt82rrb7f
	5WqVmswQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXBD-00000003lTc-2s6i;
	Sun, 13 Dec 2026 00:11:07 +0000
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXB8-00000003lSR-2x7z
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 00:11:06 +0000
Received: by mail-yw1-x112a.google.com with SMTP id 00721157ae682-8b0dba37a7fso17492837b3.0
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 16:11:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120661; cv=none;
        d=google.com; s=arc-20260327;
        b=DJQZ5G/I7xjYXqKcyw5fN9MWS1n9beE3Z9sZ4Mtb5zx8ep9TcBrkfykH+wHR+EUoAz
         hzJ7T+ez+RZeUFn9uEEEIqajp+J//y4ugk9Ol9lNyDstOdNtoKKs15HnrHJLeqbEy5q4
         kpHAjO2QF2TR7NDQDYvfNlnTXot3GoWK7BWo5Grnbku0U20JPiPbe31YY9v/iQHXLWnE
         YUs3vlplBc+2ZQifyOaexFYdOCU+oOSsQMlhkOHIBf30qt4yraIzeJJmzC9mzhHnlfTV
         Gih8pqU8bub+bTTdwQOHhnkJn3+ARR3BQ3eEEHfwochAVbjBWe4H/O9lTARQbN8Qglln
         4yNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        fh=PptkQvl1uC7DSYx3UXvXkInXt+37Ge/4uBr+8Ms8j2M=;
        b=EMnpl8VH7SOROh0ugkszf3NO2+TcJlXDnZQfr79NP9lGcO0B9DwHZ4yfodd++lbypM
         OwtPslKK7Uy1EozhGNOV8XSBpgYh+wSmeoZ+X9LZXFnRoktlixpr3nJ/5PYLy3MBx5Fw
         OceKw1T+Pu/QgAMzbO9rTRysUlDKOPO90f5wLeATTwnWyZktNWHhbnD3zJ+QpA7YnEeV
         4SAj2Cm8kwp0tUjTCnz0bFUu+u8MA4KlAiH6IAGOnRA6EdJKhd5zaorJfHigdXDRK6mx
         PcTIRt1+60i4ijFP5qhla5mH5Y+afP4kfaTnbE8sOABRjDDH+/Gcwkuw5bJoc1GojFHS
         iaKg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797120661; x=1797725461; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=t/irW3jEbZJQ2u3Cw7+wLmSimQ+XEDP7ZM2sqwz4BvTvyxbWOR7AKqrarcLlo+ndAF
         9txf+b3YzmCulP1aevxcZlf9kK+siEMQ6S3K9klupwucKAu72a91edcq7C+heqDx+M5F
         UK4U7+Fi79yk1DuWFl5zq8dW1ui/YvheLvNh7Xr+XfuhtSDOipbg9IqUihz+IpUWfPLy
         T4eurTgVMfudJPOVLDwXlwrjJvnn8IICsrnPjDbDlNSnDWCSAWhp9Hp/VPpHffnHB7mm
         W53OfwJfAi/X3xnCWhXlbpxXfFty2fnZPAiT8eCxZAQyIh7wt54Y5gQLz3ka6/pJLJcv
         M0qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120661; x=1797725461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=zCrPX4sGphWL7i+OxbKxkUJuOohhAXyUpWmywg9OlxO7EJQYU4lkmOXD3BwpYvQhCT
         iaOKSUaowvrRDRuat0n1jLW7HQ59xcjljyabQE5A/ysdwzfifm903rx0zo8kyz3dvViz
         wwhhCf3mH6thhdYNJMSYyTV7nRlf33lOrv5p0xLLAJRLZ6YsTYgPcQC/b4LJYVsvHkfR
         VO51gTsRl/4QVhzH41yGiBFhcEWyQ/XvG1i89uZ0Rk75YvSFBCGpOgJZAvxNk0eOQb9u
         DMTiFRLqIcdqa0Wp5RR2vdu4vKqiKVZRllUkGN7lW7L0rifE+mC66vFsIxzofLoKn/9Q
         vT/w==
X-Forwarded-Encrypted: i=1; AL+hErEtsOjdmMWyPbpDoHFgOe8bbrEcoki8egK2KwOMa2ebWbunA4o4EeLGK/HazEcNOiA4j1tqwvy2P4I=@lists.infradead.org
X-Gm-Message-State: AB4q+uE1dIUBC5WPpyhFNFsQeGOe+yKgRurG2XaDX9X3iET/WWk9geAf
	lhO9JSP3Bloyg91cYmXiX2Obb1W05oCOZxZ2kDd5zudtsTDXDD6TCLiPR91lT4obww7cD5Lmc+1
	mLL46KA2oadbed8SgZDScduUYprVxUiM=
X-Gm-Gg: AZFdTZckTapqMDHZhD7+eOY9wArBHiPMj2mL/J8itDi0zbjuDQ5elpbJfb01arlsEFX
	ZX5ijbmLbfmn23X/rUnSBCFzWqDGZTbXj7EvzCG2UjBv3EGm4lp/YDRomBTHhF9xh8yY28hiwq7
	VqEx/HVUgeovdmlxBjLhrLtl/qzaBdn0F3GfikaEVscdeGBw5Gugnj7Eym0Cm4smWhtCAXgIlYr
	6QxeHCWYfJqTnoOTB0ALt1PPtUPvuuohMAg+kRmTjp5i/SpPixhHX2XYcY9BgVl4hbEK+lt6WxX
	bAuXebneV+W2pDtF2zye5iWzVCiTkZkCuzzUmyNfSKZ4dXBXvUHgQb01UIAUHs3Fvkf2o5Kdq9e
	H1j59ln6sLcECy7bL5T63BVXmducnNFepUO8EWgPxlPQa3FnV/zcyTYtqRaOlLZLosaWUfQ==
X-Received: by 2002:a05:690c:6d81:b0:8b1:368b:391f with SMTP id
 00721157ae682-8b772760955mr11136917b3.61.1797120660667; Sat, 12 Dec 2026
 16:11:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 01:10:50 +0100
X-Gm-Features: Aa3M54pH6cKjaepHrXYnZrWUbFekFUpT-h89r_ytCVZsFn7RqKchrjKqAjqiEbQ
Message-ID: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_161103_720435_059292CE 
X-CRM114-Status: GOOD (  17.31  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUm9uYWxkLAoKdGhhbmtzIGZvciB5b3VyIGdyZWF0IHdvcmshCgpPbiBUdWUsIERlYyAxLCAy
MDI2IGF0IDk6MTPigK9QTSBSb25hbGQgQ2xhdmVhdSB2aWEgQjQgUmVsYXkKPGRldm51bGwrbGlu
dXgta2VybmVsLWRldi5hbGllbC5mckBrZXJuZWwub3JnPiB3cm90ZToKPgo+IEZyb206IFJvbmFs
ZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgo+Cj4gRXh0ZW5kIHRoZSBNZXNv
bjggSERNSSBUWCBQSFkgZHJpdmVyIGZvciB0aGUgSERNSSBUWCBQSFkgZm91bmQgb24KPiBBbWxv
Z2ljIEdYQkIsIEdYTCwgR1hNIGFuZCBHMTJBIFNvQ3MuIFRoZSBQSFkgaXMgY29udHJvbGxlZCB0
aHJvdWdoCj4gdGhlIEhISV9IRE1JX1BIWV9DTlRMMC4uNSByZWdpc3RlcnMgb2YgdGhlIHNhbWUg
SEhJIHN5c3RlbSBjb250cm9sbGVyLAo+IGJ1dCBkaWZmZXJzIGluIHRoZSBhbmFsb2cgc2V0dGlu
Z3MsIGluIHRoZSBDTlRMMSBlbmFibGUgYml0cwo+IChGSUZPIGVuYWJsZSBhbmQgRklGTyB3cml0
ZSBlbmFibGUgb24gR1hCQiBhbmQgbmV3ZXIpIGFuZCBpbiB0aGUKPiBwcmVzZW5jZSBvZiBDTlRM
MyB0byBDTlRMNS4gT24gTWVzb244LCB0aGUgUEhZIG5vZGUgaXMgYSBjaGlsZCBvZiB0aGUKPiBI
SEkgc3lzY29uLCBzbyB0aGUgcmVnbWFwIGlzIHN0aWxsIG9idGFpbmVkIGZyb20gdGhlIHBhcmVu
dCBzeXNjb24uCj4gR1hCQiwgR1hMLCBHWE0gYW5kIEcxMkEgYXJlIGluc3RlYWQgcHJvYmVkIGFz
IGF1eGlsaWFyeSBkZXZpY2VzCj4gY3JlYXRlZCBieSB0aGUgbWVzb24tZ3gtaGhpLXN5c2N0cmwg
ZHJpdmVyLgo+Cj4gVG8gc3VwcG9ydCB0aGlzLCBtb3ZlIHRoZSBNZXNvbjggaGFyZGNvZGVkIHZh
bHVlcyBpbnRvIHBlci1Tb0MgbWF0Y2gKPiBkYXRhIChyZWdpc3RlciBpbml0IHZhbHVlcywgcmF0
ZSB0YWJsZSBhbmQgbWF4aW11bSBUTURTIGNoYXJhY3Rlcgo+IHJhdGUpLiBUaGUgVE1EUyBjbG9j
ayBpcyBub3cgb25seSByZXF1ZXN0ZWQgb24gTWVzb244LCB0aGUgb25seSBTb0MKPiB3aGVyZSBp
dCBpcyBuZWVkZWQuCkEgd2hpbGUgYmFjayBOZWlsIGhhcyBzaGFyZWQgYSBkaWFncmFtIHdpdGgg
bWUgd2hpY2ggZXhwbGFpbnMgdGhlCndob2xlIHZpZGVvIGNsb2NrIGhpZXJhcmNoeS4gSSdtIG5v
dCBzdXJlIGlmIEkgY2FuIHNoYXJlIGl0LCBidXQgaW4gbXkKd29yZHM6Ci0gSERNSSBQTEwgaXMg
dGhlIHJvb3Qgb2YgYWxsIGNsb2NrcyByZWxldmFudCBmb3IgdmlkZW8gc2lnbmFscwotIHRoZSBI
RE1JIHBpeGVsIGNsb2NrIGlzIGRlcml2ZWQgZnJvbSBpdCAodmlhIE9EMSwgT0QyLCBPRDMsIFZJ
RF9QTEwsClZDTEssIC4uLikKLSBFTkNQIEhETUkgZmVlZHMgdmlkZW8gZGF0YSB0byB0aGUgSERN
SSBjb250cm9sbGVyCi0gSERNSSBjb250cm9sbGVyIGNyZWF0ZXMgVE1EUyBwYWNrZXRzCi0gYXQg
dGhlIHNhbWUgdGltZSBIRE1JIFBMTCBPRDIgaXMgdGhlIFRNRFMgY2xvY2sgd2hpY2ggZmVlZHMg
dGhlIEhETUkgUEhZCi0gSERNSSBQSFkgcmVjZWl2ZXMgdGhlIFRNRFMgcGFja2V0cyBmcm9tIHRo
ZSBIRE1JIGNvbnRyb2xsZXIgYW5kCnNlbmRzIGl0IG91dCBvdmVyIHRoZSB3aXJlCgpTbyBteSB1
bmRlcnN0YW5kaW5nIGlzIHRoYXQgSERNSSBQSFkncyBUTURTIGlucHV0IGlzIHN0aWxsIHByZXNl
bnQgb24KdGhlIG5ld2VyIFNvQ3MuClRoYXQgZG9lc24ndCBtZWFuIHRoYXQgd2UgaGF2ZSB0byB1
c2UgaXQgYXQgYWxsOiBldmVuIG9uIE1lc29uOC84Yi84bTIKd2UgY2FuIG9taXQgcmVxdWVzdGlu
Zy9lbmFibGluZyBpdCBzaW5jZSBpdCdzIGltcGxpY2l0bHkgcmVxdWVzdGVkIGFuZAplbmFibGVk
IHRocm91Z2ggdGhlIEhETUkgcGl4ZWwgY2xvY2sgdHJlZS4KCgpCZXN0IHJlZ2FyZHMsCk1hcnRp
bgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5
Cg==
