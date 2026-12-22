Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60826606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 20:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mmNpyZZc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kjzVR9t+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z/NynHTus6xITcoK52P8G7Kf45SuyxkZZlKwMApt/1o=; b=mmNpyZZclXBr69fLWwWpEm+9lg
	WVOiRCTxI+wkcoWO3ASgoqy0upr5OMf3Hjm3TmSwPW9W8D/gGQBiM8yLVTK/BwUkZMgBPoKiC22dD
	1YcxSSN5/JJOWedRUI3+iDdtjPc3Hf8/Mk0ryUA/fmEv/EodfL17ddIJKm/k/OLO2/Cj2GH1K5/8U
	03pAcxErzHcSkrasUiu0gDTyl+FfvjWUafd5UdKrRXknhgGxUiIYBtkmBA73ZSz495ItFsi/+du0/
	6JTU6AwXkfEKfH5DgQeNUvGFPLHcJsNcpFQ/NKPHIPaCsd6lEjydciwcm8KVVfvazwxKQcxMhZwla
	qML80e1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AP-0000000BRnb-0VQN;
	Tue, 22 Dec 2026 20:09:01 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AF-0000000BRg8-0aGZ
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:55 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c55e785b41fso187445266b.2
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 12:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970129; x=1798574929; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=kjzVR9t+mMurPwZrggb7q1BQM15SOdNqDzT2VBMxhVyfIu7o3DSBy6tIvdEyxHPqot
         dwuvlNu8qK+Vt/rVKes8uNHXfgl2HYitGSPEiEqU893cgZerRFNZDRJo/N0BDN8//z6c
         PQb4pvrdmpNvuaLLxMGM5i7l0KAV9BGJFaotNhEF9tdUbJ8nZUGzWzfVMreTjqzubVB0
         nve9r+vJFk3Iu8QhIvTzZhBY0Um65NyBTZtnMzjbQvRV5uA0KouVVzAIxngRuh7uuPjF
         7idx0AcGgAomPPSTMfVTp/pIO0RO0dwlIDCK4H3fDZP9Fkbh6DLLJYm1loj95xOjgGMt
         x+Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970129; x=1798574929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=pxkN+/mVL19HrblJzh3D8N/0FyvRHxTXPiRDsBZvOtp8m78lcYZkX0/AmnoA7kjB0V
         5EGaQHA870DoarPiFvmTQ79PC7vU6kHggw8Q/EyVWFKrZZZUOK27sTB6qTozICweLMlF
         CHB53qOdVEr6UXvLUrYVX4Pv1897S1ZAHd9aT4aAqb7goYB+VVlTI9IbBqSRIhEy1Xq3
         ZZq1MRM63BOXhk+AciiXZvjRf2WQAJAHXz7wNLyVkzmRgzR3qItcDLeDMlfl2e/Exhma
         XVcJaPRH9vBK1lXR5qstWLU24LXxFUxwseoUyV1dt1KVXs/cgp/Vm8UWYa5EcMtoOpjV
         uaTg==
X-Forwarded-Encrypted: i=1; AL+hErFanUBi8qfmq0yzKyAgjCwfU9N42DuQBpKRw9qaCw7H3dCDXr95hbnNAdMIPIM1dXzKw+YrFVz0Rn4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFwJPHwxqLbcnHiW6DKpu9ndqc5lbedY6yPlUX811jK+P2cEuYH
	39n4d+pxG3U3V5qIRZV8/8a0vppb3C5bOGV/y1Xvm3VtiHCEYVac9aiDiEYiHY6EYbE=
X-Gm-Gg: AZFdTZf8gaWYwTpJsx+OMm/ljdoaUG2mn1bL55aNhd1K9MEYvrVD0OoRWgCwC40J9aR
	PLVFZY07aLbR0dowYVFEbV7D8UAAAo60knG1cSPZAbYe0qxgnUIWnEjo9eePE3YaXFEiCIB6VFb
	x2WCq6ZacdoC9o7TJjVe6vWyXbO6vUFzUOmOeVgpIizabsZzY+Qo6NYdf9f3ak8hiTvi4jPz6Fk
	a5RvDk1ZFZA+IsNAyW5Mk8b8lQodH97xSUAkPzsUJkQpf3n61fPQlekbvptsgUYekaVFzSrlSbT
	aAdJuOXBf0yXNl3wK3qS8j3Q802STqw3wdfOsix9BcjhHwqQqDfWkhKeeMx31Wb3UjcI4WKsc2P
	feEjk0thzoj3A0TMV/MsO1gqYkdnVlsk4X55dvxzGqwH/+NLO8yfOtb+f3brIQDxw2FHXa8vnud
	kNojXMSN3JaYBSMY1ltu52ElOkeMMU9vFoXQcuFgchqS0MRsTCm3J/ECgGt2dJKwcjBLSVVNoCf
	c1BuZ17d7zK5R2hoYtOlBFZMO/V1luEGRq7/IuJVbXAbpbzWsiEy1nMt8Yz8XYMqQGyjkYwLf/2
	GiW09ZVtqmu5EUeH4d3bDmwOy+NkIDNbQBJijY8UM5B0s7twG62xiMpKjYAVGEhVfb4B71/Y1T+
	4jHLPDFJv8qMBMbnvk5k7LcHPD66pMROez534z45c/Nvsc/xaZ7MOBSOkSehM
X-Received: by 2002:a17:907:94c5:b0:c56:af30:98f1 with SMTP id a640c23a62f3a-c59ea7be98cmr241465566b.14.1797970129295;
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:43 +0000
Subject: [PATCH 1/4] phy: phy-google-usb: fix UAF on module unload
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-lga-usbphy-rpm-v1-1-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120851_186557_DA1BECE9 
X-CRM114-Status: UNSURE (   8.90  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VW5sb2FkaW5nIHBoeS1nb29nbGUtdXNiIGNhbiBzdWNjZWVkIHdoaWxlIGNvbnN1bWVycyBzdGls
bCBob2xkIHN0cnVjdApwaHkgaGFuZGxlcywgbGVhZGluZyB0byBhIHVzZS1hZnRlci1mcmVlLgoK
VGhpcyBpcyBiZWNhdXNlIG5laXRoZXIgZ29vZ2xlX3VzYjJfcGh5X29wcyBub3IgZ29vZ2xlX3Vz
YjNfcGh5X29wcyBzZXRzCi5vd25lciwgd2hpbGUgcGh5X2dldCgpIGFuZCBvZl9waHlfZ2V0KCkg
cmVseSBvbgp0cnlfbW9kdWxlX2dldChwaHktPm9wcy0+b3duZXIpIHRvIHBpbiB0aGUgZHJpdmVy
LCB3aGljaCBkb2Vzbid0IGhhcHBlbgppbiB0aGlzIGNhc2UuCgpTZXQgLm93bmVyIHRvIFRISVNf
TU9EVUxFIGluIGJvdGggcGh5X29wcyB0YWJsZXMuCgpGaXhlczogY2JjZTY2NjY5YzgyICgicGh5
OiBBZGQgR29vZ2xlIFRlbnNvciBTb0MgVVNCIFBIWSBkcml2ZXIiKQpGaXhlczogOGMyYjMzMWU2
MzI3ICgicGh5OiBBZGQgVVNCMyBQSFkgc3VwcG9ydCB0byBHb29nbGUgVGVuc29yIFNvQyBVU0Ig
UEhZIGRyaXZlciIpCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnClNpZ25lZC1vZmYtYnk6IEFu
ZHLDqSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+Ci0tLQogZHJpdmVycy9waHkv
cGh5LWdvb2dsZS11c2IuYyB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykK
CmRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jIGIvZHJpdmVycy9waHkv
cGh5LWdvb2dsZS11c2IuYwppbmRleCAyYWNkYjJiMGU1MzQuLmI4MjBiMWUzNGFkOSAxMDA2NDQK
LS0tIGEvZHJpdmVycy9waHkvcGh5LWdvb2dsZS11c2IuYworKysgYi9kcml2ZXJzL3BoeS9waHkt
Z29vZ2xlLXVzYi5jCkBAIC0zNDgsNiArMzQ4LDcgQEAgc3RhdGljIGludCBnb29nbGVfdXNiMl9w
aHlfZXhpdChzdHJ1Y3QgcGh5ICpfcGh5KQogc3RhdGljIGNvbnN0IHN0cnVjdCBwaHlfb3BzIGdv
b2dsZV91c2IyX3BoeV9vcHMgPSB7CiAJLmluaXQJCT0gZ29vZ2xlX3VzYjJfcGh5X2luaXQsCiAJ
LmV4aXQJCT0gZ29vZ2xlX3VzYjJfcGh5X2V4aXQsCisJLm93bmVyCQk9IFRISVNfTU9EVUxFLAog
fTsKIAogc3RhdGljIGludCBnb29nbGVfdXNiM19waHlfaW5pdChzdHJ1Y3QgcGh5ICpfcGh5KQpA
QCAtNDcwLDYgKzQ3MSw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgcGh5X29wcyBnb29nbGVfdXNi
M19waHlfb3BzID0gewogCS5pbml0CQk9IGdvb2dsZV91c2IzX3BoeV9pbml0LAogCS5leGl0CQk9
IGdvb2dsZV91c2IzX3BoeV9leGl0LAogCS5wb3dlcl9vbgk9IGdvb2dsZV91c2IzX3BoeV9wb3dl
cl9vbiwKKwkub3duZXIJCT0gVEhJU19NT0RVTEUsCiB9OwogCiBzdGF0aWMgc3RydWN0IHBoeSAq
Z29vZ2xlX3VzYl9waHlfeGxhdGUoc3RydWN0IGRldmljZSAqZGV2LAoKLS0gCjIuOTguMC5yYzIu
MzA3LmcyNDRiNTZkYmE4LWdvb2cKCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1w
aHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1waHkK
