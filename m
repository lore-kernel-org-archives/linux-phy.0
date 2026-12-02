Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA26F606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 09:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VZAc8Onl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ms8GhLa+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cEAspiPJd96L48b1dB87Bs8yU778rBb44Anx/3DcRig=; b=VZAc8OnljlPM8EnPKZAS7Jj7od
	tH4ufNuap+2okmQH6ocGpAbvqvn1YhmMRI0/U1SYWLruBVZgJiXuFlGLdZzRj5D1yBLGgGOyBugL/
	D+pT4Z2sme6VFmfJvXKyzNf5pObOQPsuEO+oOxGFyIo4uyiLzfckov4yIaZtRmo2VoCRd2mNwXHIz
	fPNLwmQZtKXgoJYsNAFyK73sfXaTcFqKLVpgtXONRHu8cC2eMpLVaRNrUgZQQPLVpTkwdPvETDGS9
	m//ZoKuNUvbVd94Ogo1IUVxNYc50Loz57MPpYzx1s3EGoHz2etchFiEU9+RSj1aQOHRtigensuV3F
	JQa5c3Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgld-0000000As9h-16S2;
	Wed, 02 Dec 2026 09:36:49 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgla-0000000As7R-0jZb
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 09:36:47 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-491971ac844so11142122f8f.2
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 01:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796204204; x=1796809004; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
        b=Ms8GhLa+PId2ZqMCYP6y9sVDvExFrZDwZnXr6JiAX3AwspZyAZSfEbU/xjnc5TKDbZ
         dAnm2k8cSOvKDPV+aUUCBR3Bdq+sgAkAar7ehTuxCnX3U6EQndu/zxZSrQIuHE5zoDUF
         XcocNIkbzQgNfPdK2GAbVVFC8RxDfIC5ysY9qVp3lyQ5ihqJ3RfMuaE4FlE7IPJXWL6D
         1T5deu68t8bJqH5ylKcgFT9A1vzMs37bUo4FYxHkiIfhsM6XMpDlRRFBsZNl+ndUuovs
         5kYy+Jp7tpNk52UzPAZH8xQmC8Nj9QM66mdcH99oG7hcT0VT+w7SD0jWnzaQsdycKP8o
         2PBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204204; x=1796809004;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
        b=soaDrEejw4+4js5BFuPI3SatlAhuJrL445IOoc15muUDT++v3roYt+S9Gv0dbEjes9
         TVgekZD2Kar/TeydPD6kAKFpbKZ+8JdPo79kUGOE36YIzeXHTGvneikCgTK8QXUU5+4B
         sJQhvsFhnIMJh8d7MjMWcTm4F9ufmqfc2rCmygJaZfY+gZv6Tm+58Xl1pKCuXMxFD4Nn
         Yb4Ax5K4cTgQEzPy4Q0dQ2aHul6dh/3ZaT73Lf3Q4FBQCm8O2rEgrdZoibzH0SCDZjZF
         95TfTMr4MVp3rHfu0AmL1CAcUipCHLCZcFGVb3VFD7y/GycRm2ZyXU5rNE0h8gs8ve5R
         Ywyg==
X-Forwarded-Encrypted: i=1; AL+hErH+7nf+f2V3OZKfcDs3juC6pMMsyh31LyR1KXxqrL3b4qSZJDizG8wguzGNLur1ZvG8Se2FKrZtyDc=@lists.infradead.org
X-Gm-Message-State: APuU4Z+eKhk757uEpNSaIVL4uvJBdHpHX8TmHfJmE1kLM7OH+csyY9NZ
	+BDJFWMA4VJL73YYrmXoqvPMda8zeUsUWZFhg7juKmVm9Oy8nhSmGXTRvyjVSJT/5Ps=
X-Gm-Gg: AZFdTZer0/v9pYMxkfeorQeRwURRTMZs4KYMTV0VXZ9PbB0SG9f61KeF0DA1Iq/PpkV
	0mIBeqHh0yCrhALZnk7x1o2200blC1v4RVXrc62cGnsxdY84kpdRgIADAacttw53jTNbw04Xi/A
	D+KObM7AUlym+qBamjtgEBzRFvqNoEAyTOPey7GwTH8e5zmNHHtQcVt9IqSIUa6moEQekThFP6F
	vzCAkU0WfSvIB+2Dc36s+9ZUZfboLfA/A8wsRhbsUhdUZMnGsyC+aKI0nuL+vFHaGiOmyQbwpKE
	x+DRGfeaeSjPIZZIiZtYcv7oAQiciExnoa+96q1ylgnACH+Y6scIR0DJSKOUu829UL+F2lCchID
	LwvojHwtaGHVO5cRNyuq/MeA3sungvgb2AiQ7stpdG4iV6Mt4ph6rnDSr3d6aowfh/istw5GQ5j
	TOhDGRXpAliJo8v2zqMSJjmIaEkvkw/MVVbB5ZHmkJ66RYqlAgIzRixr9C/frsTTPzBWiFTxtVD
	mujytH5KXajsWjYccPxCndG/Mf9D6+PjwCWikiAKLDs3Nx7MP3g33wIHk1rsWz3qgGFUWA88O5b
	cbGswytYaDGB/kOeqWCk4CgJGKgfrsUBAA==
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr775567185e9.3.1796204203864;
        Wed, 02 Dec 2026 01:36:43 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cd29a369c1sm2017854f8f.57.2026.12.02.01.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:36:43 -0800 (PST)
Message-ID: <9f5c1c3f0d47629e8d397233ffda1a0b9bf81c5f.camel@linaro.org>
Subject: Re: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam	
 <mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Roy Luo <royluo@google.com>, Joy
 Chakraborty	 <joychakr@google.com>, Naveen Kumar <mnkumar@google.com>, RD
 Babiera	 <rdbabiera@google.com>, Neill Kapron <nkapron@google.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Date: Wed, 02 Dec 2026 09:37:01 +0000
In-Reply-To: <20261130225428.99361-6-irogers@google.com>
References: <20261130225428.99361-1-irogers@google.com>
	 <20261130225428.99361-6-irogers@google.com>
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_013646_242214_055316DA 
X-CRM114-Status: UNSURE (   6.89  )
X-CRM114-Notice: Please train this message.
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

T24gTW9uLCAyMDI2LTExLTMwIGF0IDE0OjU0IC0wODAwLCBJYW4gUm9nZXJzIHdyb3RlOgo+IHBo
eV9nZXQoKSBhbmQgb2ZfcGh5X2dldCgpIGNhbGwgdHJ5X21vZHVsZV9nZXQocGh5LT5vcHMtPm93
bmVyKSB0byBwaW4KPiB0aGUgUEhZIHByb3ZpZGVyIG1vZHVsZSB3aGlsZSB0aGUgUEhZIGlzIGlu
IHVzZSwgYW5kIG9mX3BoeV9wdXQoKSBjYWxscwo+IG1vZHVsZV9wdXQocGh5LT5vcHMtPm93bmVy
KS4gQmVjYXVzZSBwaHktPm9wcyBpcyBjb25zdCBzdHJ1Y3QgcGh5X29wcyAqLAo+IHBoeV9jcmVh
dGUoKSBjYW5ub3QgcG9wdWxhdGUgb3BzLT5vd25lciBhdCBydW50aW1lLCBhbmQKPiB0cnlfbW9k
dWxlX2dldChOVUxMKSByZXR1cm5zIHRydWUgd2l0aG91dCBpbmNyZW1lbnRpbmcgdGhlIG1vZHVs
ZQo+IHJlZmVyZW5jZSBjb3VudC4KPiAKPiBTZXQgLm93bmVyID0gVEhJU19NT0RVTEUgaW4gZ29v
Z2xlX3VzYjJfcGh5X29wcyBhbmQgZ29vZ2xlX3VzYjNfcGh5X29wcywKPiBmb3VuZCB3aXRoIENs
YW5nJ3MgcmVxdWlyZV9leHBsaWNpdF9pbml0aWFsaXphdGlvbiBhdHRyaWJ1dGUuCj4gCj4gRml4
ZXM6IGNiY2U2NjY2OWM4MiAoInBoeTogQWRkIEdvb2dsZSBUZW5zb3IgU29DIFVTQiBQSFkgZHJp
dmVyIikKPiBGaXhlczogOGMyYjMzMWU2MzI3ICgicGh5OiBBZGQgVVNCMyBQSFkgc3VwcG9ydCB0
byBHb29nbGUgVGVuc29yIFNvQyBVU0IgUEhZIGRyaXZlciIpCj4gU2lnbmVkLW9mZi1ieTogSWFu
IFJvZ2VycyA8aXJvZ2Vyc0Bnb29nbGUuY29tPgo+IC0tLQo+IMKgZHJpdmVycy9waHkvcGh5LWdv
b2dsZS11c2IuYyB8IDIgKysKPiDCoDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKClJl
dmlld2VkLWJ5OiBBbmRyw6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8ub3JnPgoKLS0g
CmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
