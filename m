Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A089606A333
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 20:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SrCOpFYk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wwtbch13
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LYVcGZxG3lW0T16nNvaSDKb6Z/Zsy/D/Dw5j3RXMxyo=; b=SrCOpFYkWICAlgyief2QRbkar+
	qbrx1RddskMfJrjDjKjqMgDSyYNIs1oCdGpSgmHE1OvtNYBNILjU/ScL7O3Tz16pLL/iGePcIfqEC
	MtuRQLLq9/N643pF3rNtFi0dacq/EvuaYZJje5n7kvhrxu8hvYIB87UibgJQR4fXsMhpQM48FlWPb
	dFXLfNxAi/JfQuIIfDg9TfnRbpWXGaP2YDt2vTjpJQHCQGvN7xTaiiaaAanc3IrnCv9jS9OuHMSIW
	0GYEueeNyPmVcG5nT5OBhU4ekCK2TP8w66RSh7/VzmZIpN8hT46cEfhn8liibQcLQLs4uoxrKwgGQ
	5HE9LKbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AZ-0000000BRrw-1CKp;
	Tue, 22 Dec 2026 20:09:11 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AI-0000000BRj2-2ulK
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:56 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2463820a12.1
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 12:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970133; x=1798574933; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=wwtbch13icJ11eEg3vvhsGr5I3j3mYIuTAtEQqxwP4FJqAnCOc58ecNbiDARkaesAG
         qEw7+v3+B2reKU4AYLRBDmwnkdCvakU3CnKrsRRvb4008+hTw7GeNOtJmch4ZhON8xSB
         fn4eP2CJ0gll5zaK/SdYFU91FRGZRJMF4ENCL5iYvRH2zkgigKxCKSLe0Z4u9CFUzNxJ
         Es0hgafcD38Mo8Oy15Bw7CvTYi/L466HruQQgpr6q5e+WN7yIdKCTcOdFvB6YO0NjOVD
         NFnJx9cI0w2JVW3pd44C0selXfwLztJNRYCE8XqupuM7RBvRfrf2nWNyoN/5jB4n++FK
         vsXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970133; x=1798574933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=nQy1u1Bpql9L25cPcm8Li6TbzBhKBuLgOYH7/s3mZmzsnCgofqTT5R006s3m0sOuYx
         lJSiUHPAVBbArxRlGAQUm3EQ4REDQPNmVtwrxgyKPgczW/7d+uPCq1ZjazeUWD7W5WnE
         SGYJ7605WoGcA/lZLoTkPnOObOKYq4NeYFZkuJOa6T+S9DKFv0e9nHgiBngw/Bu2EMiq
         jXcdJpBPtbKgcrW60oiA9gjEbjAcwyK7xOrhfH00ifnsC180lH5yuMgOfuUn6Ht1/hgg
         TOkDp4cvJl9nAREf8Bs4O2DfL2Diork0wpRuikrOMfeTtqk5MkXzKEkfxY4BU5YkKWWL
         Y5Yw==
X-Forwarded-Encrypted: i=1; AL+hErHTZRfMkROm9ChmfFgz3q/3CyF+QKdEkBrs88NFYaR0OT4z+hg9VL0mg9bcaRz0RFAlVsKGC5KjPKo=@lists.infradead.org
X-Gm-Message-State: AB4q+uGOlA9otk1DnyRLYZbi8k7jp0+Uoe6Hsjh2MAhYsr0ZYKambykd
	Vo8ExpwLhrusMdXtRdulo1o9qW1lZ0ZVtKm4N6MU3KKW6H5c/JRw0o6CYL0elhmWQNg=
X-Gm-Gg: AZFdTZdRr/9LyL4IPcHpgMzMGZnby8381NLje0hP3+PTjXkZ+QPaq3+lsGdgrDEPY4C
	ir/9Npw0yXsWwGVuRa9PI0eLiHLVKKdwDiPJF4QFgFM72Fy9IPykMfEOFaN6kgb0ahpQpBZf5Pj
	QNYTDFHW5FXYLWVIU/SIKnBbJoEshRe+azEX8kC+mjBNCMPpPPm5pbKd+FrfAtHC8AqiJO0zXKQ
	o8e+JWs9prF+A2qHNoRCRRrryQDCbHzMsTYXlHYm0elDPHZ4V7xQmphDDLbKqwwnk6suubYNj7c
	kMznYP0mlkZ3g9qcj35s0ANQR9/cyk0YBaRnfRwFJQxeM1afuMBcYsGaupX64F0us0uAHr0/0PU
	TN8WL2TfcXlmy1YbcrMyX+TeSwl6OTZFmp/usNGodmW7pxDBEsZtrDkwe8Ew3NEf0CLdQyCW9K9
	uXTqbG58wbneo4ycS58qrgv3b76Hpk/sJSb8WkV2gaLdiGHP+JXy3v6MHUsZyn6RtNl4cm/4QUO
	1zDkGPqTAvYfgfMGIfBSfTNViZg/2g+zs0T6ZIApMC4PyOhR1ZHwlaJS+xotQkxPoISeCrucoDI
	VQtsD3t6VaxaLxEk+rim4s3/LwzYir9DEImwFpUklnsibgprnW1q8knO1dFVsD142xD4Xy8KrUc
	CvZHjBnRtOM4wHcFilNj/sQ2A/x/hzHy52gUG9ho=
X-Received: by 2002:a17:907:9d1a:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c59ea7f83cbmr241995066b.11.1797970132767;
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:46 +0000
Subject: [PATCH 4/4] phy: phy-google-usb: fix premature runtime suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-lga-usbphy-rpm-v1-4-e94f1ea817d5@linaro.org>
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
X-CRM114-CacheID: sfid-20261222_120854_800728_98F23DBE 
X-CRM114-Status: GOOD (  10.64  )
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

Z3BoeS0+ZGV2IGNhbiBydW50aW1lLXN1c3BlbmQgd2hpbGUgdGhlIFVTQjIgb3IgVVNCMyBQSFkg
aXMgc3RpbGwKaW5pdGlhbGl6ZWQsIGNhdXNpbmcgZ29vZ2xlX3VzYl9zZXRfb3JpZW50YXRpb24o
KSB0byBkcm9wIFNZU19WQlVTVkFMSUQKYW5kIFRDQSB1cGRhdGVzIGFuZCBsZWF2aW5nIGdwaHkt
PmRldiBtYXJrZWQgUlBNX1NVU1BFTkRFRCB3aGlsZSBpdHMKY2xvY2tzIGFuZCByZXNldHMgcmVt
YWluIGFjdGl2ZS4KClRoaXMgaXMgYmVjYXVzZSBib3RoIFBIWXMgZW5hYmxlIGNsb2NrcywgZGVh
c3NlcnQgcmVzZXRzLCBhbmQgcHJvZ3JhbQpoYXJkd2FyZSBpbiAuaW5pdCgpIHVudGlsIC5leGl0
KCksIHdoaWxlIHRoZSBkcml2ZXIgcmVsaWVzIHNvbGVseSBvbgpleHRlcm5hbCBydW50aW1lIFBN
IHJlZmVyZW5jZXMuIHBoeS1jb3JlIGhvbGRzIGEgcnVudGltZSBQTSByZWZlcmVuY2UKb25seSBh
Y3Jvc3MgcGh5X3Bvd2VyX29uKCkuLnBoeV9wb3dlcl9vZmYoKSwgZHJvcHBpbmcgaXQgcmlnaHQg
YWZ0ZXIKcGh5X2luaXQoKSBhbmQgYmVmb3JlIHBoeV9leGl0KCkuIFdpdGhvdXQgYSBmd19kZXZs
aW5rPXJwbSBzdXBwbGllcgpsaW5rIGhvbGRpbmcgdGhlIHBhcmVudCBhY3RpdmUsIGdwaHktPmRl
diBjYW4gdGhlcmVmb3JlIHN1c3BlbmQgYmV0d2VlbgpwaHlfaW5pdCgpIGFuZCBwaHlfcG93ZXJf
b24oKSAoZHVyaW5nIGR3YzNfY29yZV9zb2Z0X3Jlc2V0KCkpLCBiZXR3ZWVuCnBoeV9wb3dlcl9v
ZmYoKSBhbmQgcGh5X2V4aXQoKSwgb3Igd2hlbmV2ZXIgYSBjb25zdW1lciBzdXNwZW5kcyB3aGls
ZQprZWVwaW5nIHRoZSBQSFlzIGluaXRpYWxpemVkIHdpdGhvdXQgaG9sZGluZyB0aGVtIHBvd2Vy
ZWQgb24uCgpBY3F1aXJlIGEgcnVudGltZSBQTSByZWZlcmVuY2Ugb24gZ3BoeS0+ZGV2IGluIGdv
b2dsZV91c2IyX3BoeV9pbml0KCkKYW5kIGdvb2dsZV91c2IzX3BoeV9pbml0KCkgb3V0c2lkZSBw
aHlfbXV0ZXgsIGFuZCByZWxlYXNlIGl0IHZpYQpwbV9ydW50aW1lX3B1dCgpIGluIGdvb2dsZV91
c2IyX3BoeV9leGl0KCkgYW5kIGdvb2dsZV91c2IzX3BoeV9leGl0KCkuCgpGaXhlczogY2JjZTY2
NjY5YzgyICgicGh5OiBBZGQgR29vZ2xlIFRlbnNvciBTb0MgVVNCIFBIWSBkcml2ZXIiKQpGaXhl
czogOGMyYjMzMWU2MzI3ICgicGh5OiBBZGQgVVNCMyBQSFkgc3VwcG9ydCB0byBHb29nbGUgVGVu
c29yIFNvQyBVU0IgUEhZIGRyaXZlciIpCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnClNpZ25l
ZC1vZmYtYnk6IEFuZHLDqSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+Ci0tLQog
ZHJpdmVycy9waHkvcGh5LWdvb2dsZS11c2IuYyB8IDIwICsrKysrKysrKysrKysrKysrKysrCiAx
IGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5
L3BoeS1nb29nbGUtdXNiLmMgYi9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jCmluZGV4IGMy
OGQ2ZjA4MDg0MC4uYjFjNGFmMzA5ZjliIDEwMDY0NAotLS0gYS9kcml2ZXJzL3BoeS9waHktZ29v
Z2xlLXVzYi5jCisrKyBiL2RyaXZlcnMvcGh5L3BoeS1nb29nbGUtdXNiLmMKQEAgLTEzOCw2ICsx
MzgsOCBAQCBzdGF0aWMgaW5saW5lIHZvaWQgZ29vZ2xlX3VzYl9waHlfcnN0X2Rpc2FibGUoc3Ry
dWN0IGdvb2dsZV91c2JfcGh5X2luc3RhbmNlICppbgogREVGSU5FX0ZSRUUoaW5zdF9yc3RfZGlz
YWJsZSwgc3RydWN0IGdvb2dsZV91c2JfcGh5X2luc3RhbmNlICosCiAJICAgIGlmIChfVCkgZ29v
Z2xlX3VzYl9waHlfcnN0X2Rpc2FibGUoX1QpKQogCitERUZJTkVfRlJFRShnb29nbGVfdXNiX3Bo
eV9ycG1fcHV0LCBzdHJ1Y3QgZGV2aWNlICosIGlmIChfVCkgcG1fcnVudGltZV9wdXQoX1QpKQor
CiAvKgogICogY29tYm9fcGh5X3N0YXRlCiAgKglDT01CT19QSFlfSURMRTogVGhlIENvbWJvUEhZ
IGhhcyBiZWVuIHRvcm4gZG93biBhbmQgVVNCMyBoYXMgbm90IGNvbXBsZXRlZApAQCAtMjkxLDYg
KzI5MywxMSBAQCBzdGF0aWMgaW50IGdvb2dsZV91c2IyX3BoeV9pbml0KHN0cnVjdCBwaHkgKl9w
aHkpCiAKIAlkZXZfZGJnKGdwaHktPmRldiwgImluaXRpYWxpemluZyB1c2IyIHBoeVxuIik7CiAK
KwlyZXQgPSBwbV9ydW50aW1lX3Jlc3VtZV9hbmRfZ2V0KGdwaHktPmRldik7CisJaWYgKHJldCkK
KwkJcmV0dXJuIHJldDsKKwlzdHJ1Y3QgZGV2aWNlICpycG1fZGV2IF9fZnJlZShnb29nbGVfdXNi
X3BoeV9ycG1fcHV0KSA9IGdwaHktPmRldjsKKwogCWd1YXJkKG11dGV4KSgmZ3BoeS0+cGh5X211
dGV4KTsKIAogCXJlZ21hcF9yZWFkKGdwaHktPnVzYl9jZmdfcmVnbWFwLCBncGh5LT51c2IyX2Nm
Z19vZmZzZXQgKyBVU0JDU19VU0IyUEhZX0NGRzIxX09GRlNFVCwgJnJlZyk7CkBAIC0zMjAsNiAr
MzI3LDcgQEAgc3RhdGljIGludCBnb29nbGVfdXNiMl9waHlfaW5pdChzdHJ1Y3QgcGh5ICpfcGh5
KQogCXJlZ21hcF93cml0ZShncGh5LT51c2JfY2ZnX3JlZ21hcCwgZ3BoeS0+dXNiMl9jZmdfb2Zm
c2V0ICsgVVNCQ1NfVVNCMlBIWV9DRkcyMV9PRkZTRVQsIHJlZyk7CiAKIAlyZXRhaW5fYW5kX251
bGxfcHRyKGNsa19kZXYpOworCXJldGFpbl9hbmRfbnVsbF9wdHIocnBtX2Rldik7CiAKIAlyZXR1
cm4gMDsKIH0KQEAgLTM0MSw2ICszNDksOCBAQCBzdGF0aWMgaW50IGdvb2dsZV91c2IyX3BoeV9l
eGl0KHN0cnVjdCBwaHkgKl9waHkpCiAJcmVzZXRfY29udHJvbF9idWxrX2Fzc2VydChpbnN0LT5u
dW1fcnN0cywgaW5zdC0+cnN0cyk7CiAJY2xrX2J1bGtfZGlzYWJsZV91bnByZXBhcmUoaW5zdC0+
bnVtX2Nsa3MsIGluc3QtPmNsa3MpOwogCisJcG1fcnVudGltZV9wdXQoZ3BoeS0+ZGV2KTsKKwog
CXJldHVybiAwOwogfQogCkBAIC0zNTksMTAgKzM2OSwxNyBAQCBzdGF0aWMgaW50IGdvb2dsZV91
c2IzX3BoeV9pbml0KHN0cnVjdCBwaHkgKl9waHkpCiAKIAlkZXZfZGJnKGdwaHktPmRldiwgImlu
aXRpYWxpemluZyB1c2IzIHBoeVxuIik7CiAKKwlyZXQgPSBwbV9ydW50aW1lX3Jlc3VtZV9hbmRf
Z2V0KGdwaHktPmRldik7CisJaWYgKHJldCkKKwkJcmV0dXJuIHJldDsKKwlzdHJ1Y3QgZGV2aWNl
ICpycG1fZGV2IF9fZnJlZShnb29nbGVfdXNiX3BoeV9ycG1fcHV0KSA9IGdwaHktPmRldjsKKwog
CWd1YXJkKG11dGV4KSgmZ3BoeS0+cGh5X211dGV4KTsKIAogCWlmIChncGh5LT5waHlfc3RhdGUg
IT0gQ09NQk9fUEhZX0lETEUpIHsKIAkJZGV2X3dhcm4oZ3BoeS0+ZGV2LCAidXNiMyBwaHkgaW5p
dCBjYWxsZWQgd2hlbiBjb21ibyBwaHkgc3RhdGUgaXMgbm90IGlkbGVcbiIpOworCQkvKiBLZWVw
IHRoZSBydW50aW1lIFBNIHJlZmVyZW5jZSBmb3IgdGhlIG1hdGNoaW5nIC5leGl0KCkuICovCisJ
CXJldGFpbl9hbmRfbnVsbF9wdHIocnBtX2Rldik7CiAJCXJldHVybiAwOwogCX0KIApAQCAtNDE1
LDYgKzQzMiw3IEBAIHN0YXRpYyBpbnQgZ29vZ2xlX3VzYjNfcGh5X2luaXQoc3RydWN0IHBoeSAq
X3BoeSkKIAlyZXRhaW5fYW5kX251bGxfcHRyKHJzdF9kZXYpOwogCXJldGFpbl9hbmRfbnVsbF9w
dHIoY2xrX2Rldik7CiAJcmV0YWluX2FuZF9udWxsX3B0cihwbWd0X3JlZl9jbGtfcmVxX2Rldik7
CisJcmV0YWluX2FuZF9udWxsX3B0cihycG1fZGV2KTsKIAogCXJldHVybiAwOwogfQpAQCAtNDM0
LDYgKzQ1Miw4IEBAIHN0YXRpYyBpbnQgZ29vZ2xlX3VzYjNfcGh5X2V4aXQoc3RydWN0IHBoeSAq
X3BoeSkKIAogCWdwaHktPnBoeV9zdGF0ZSA9IENPTUJPX1BIWV9JRExFOwogCisJcG1fcnVudGlt
ZV9wdXQoZ3BoeS0+ZGV2KTsKKwogCXJldHVybiAwOwogfQogCgotLSAKMi45OC4wLnJjMi4zMDcu
ZzI0NGI1NmRiYTgtZ29vZwoKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXBoeQo=
