Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6A9606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 10:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w0vj5N7S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mV589NHx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KbmRjJYf9XfXcfQuhD/jkiUY3P8oI0wX1HM7ikGt3tw=; b=w0vj5N7SSi3wqsHXDxBLbNn3Ti
	xYJnknu0LPh51VAd2J4+bVM+Y9oxCoDK3N4Q7KfkU9L38u4skbLkqVpsysxig3K1NupLXWQaFbRfx
	qNMQR00XjMdCEQtS3uVRujLREPqIfsNRLTSpPaTt5iWZYIkwOrCUz8qg47aAqAn4juzoMYbvQthss
	QLrpiwFY6OfUqKd60QBXHPvJ2U+fmujfOb2MIsQxH7i8+v4HNbpZKJXYAYcZ8E/uaTNUX5+ip3suE
	nfUyNRsPrFmCUDq6kgrcvMCfJt0ZoYRLwhueEchxnTPUFxmvMUWQ2nzuvviqpwpZB+dsgH0pPNFn9
	yxor039Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3t-000000020dm-3Aiz;
	Fri, 18 Dec 2026 10:19:41 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3n-000000020aE-0djH
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 10:19:37 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c559e9bf774so246654266b.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589173; x=1798193973; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
        b=mV589NHxmA0bwZoEHI/1RJUZ5qwY+TxQPgLF/rtwJOIcKiREsc8gx6RcgATCh0Ce7r
         zUg+mtPtuXiE2K8MS/XSjRpgvPHG7osLCmVkHrLkn6a+63gI1L+HTIE9yycoiwdOptZ4
         EvzYanRSmaCqA1kAMXFSNE0DZ3h9iWFMxbKi5URP0425D5KGX9ft1P9Vi5P9iBVKKzyn
         6+cYi2PdA1xMpCjLXU/Lgx0rJXe3GI+9WuEEcPL6F0hj74iGGQm0oaM0eQEKPwut4uUJ
         BCabNdj2hSYZP+nnmV945snT3UTW5VqGD/QumS2f6/L021a5oDBeI2hI/0VsoYqXmgqB
         NHWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589173; x=1798193973;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
        b=WYYQZPtU1pJPWPLWUaiLWB3GaqV5cx1Ttu2SXqQa8RTfrX1fM177NgXc77jMYZyGht
         UPziPJ0r/uaF/n8/22rtqrr4Fq1GQ4EtgUSQ06NiZKZY4LWbDuXrDFz6y1ijEyLagXwB
         F5z64P+FMmhQQw+Faj1JRouuOtowmPp3hYkM04CBhnXsOpstbzByDgGNj8vK/haEHCZr
         9OGkmo3+2eg4Z/osyAiszno4COs0sLEqNVVEvU1xWwrrQFEKDG/D+LxhzhHTcCePk0Kb
         2/7GBCcS47iNhDMjS1fFaGQj8dkjGbb2roZ1d2X97nmPqgLYrJfU+U7Gn99c/tivaIsa
         1zPA==
X-Forwarded-Encrypted: i=1; AL+hErGq0TV/1I2PBKcgVsijZgYmVBvfDCsYO/TkSFKEmvdnUsNRwbtYfr1KjdPbciUpeQKs10E4FR31V9s=@lists.infradead.org
X-Gm-Message-State: AB4q+uFnIrWjETzI9UOM+rGYFNZk4Gpz+gJvmfMttnU6O7zRv+mRg2+R
	fLHfvrrEza6EYLCgmTaAxMc5q7Roo6iqfiajV0VWjWt44XDA3mtxOiSUYINv9Q/zsJE=
X-Gm-Gg: AZFdTZd2+XOKAjyqj8Pj3GGbO4tIA1idY9SIpm9tKs7sDW9832CDusle9g1B6fjlc3A
	uQ9ke3WMm74m2++w2KB/3DhB/Eog2DmDDml8dy7Gmg3xUYWaMylxTBVOVUHQK4/g3X0EtGNYM/V
	RzTcnvbtYP/hQZdu2KrhmcLbShIuerZ2BHGOKqXiNrnhACnQ7vZYpApTpFVfwvkFWG5XFo/dpaJ
	xhLBH7ge8JXfT+PHTUGdpnCvm0b32XBzpvTCAca7DtW0Qvf84px3lU81whM/Xs8mT615Hg39aTq
	LjAG5qBHl3J0b842Cumm6HeiWkYfmiH1g+CF3KGkejB3L53fgho5VJZvzB+66shsmR/+yI43IgF
	X6uRnlFgi0GG2jwn7aEE68o+6BIbml/bMjDWCM+W39KJle1c7HpHj3VtNJPOriuM2HGPJGSMU4p
	hFABrcSi86f85lGyUKlbS0nqKreVnwjnj+f7V9VQEKqW3c0yD+SxuQ0ON0Mx8hdaYvF2WQ/0uTr
	xlKLAcK/0vlNot9BNwG+FA+hov+P9BM/TRu8oaCsjiDeTsk5mLGdGMLaiZ/KcBcybpwbQzUdSeu
	txSk749H8J96ftek2Tz1i93qNjfoEcLhk1q4rJpxe2+pDWDUMc3yKl9u59wCd8uGE4xWZPtLDLa
	eHWIRLi6c+daNz/r1MD4t6zz83DQdUX0zurWPEzs=
X-Received: by 2002:a17:907:8e88:b0:c55:5eb6:7ee8 with SMTP id a640c23a62f3a-c56a37692fbmr367499566b.42.1797589173451;
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:19:31 +0000
Subject: [PATCH v4 1/2] phy: exynos5-usbdrd: gs101: re-init PIPE3 on
 orientation change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-gs101-usb-phy-orientation-v4-1-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021935_247496_0E268A8F 
X-CRM114-Status: GOOD (  20.09  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIFNTIGxhbmUgbXV4IG9uIGdzMTAxIGlzIHByb2dyYW1tZWQgb25seSB3aGVuIHRoZSBQSVBF
MyBwaHkgaXMKaW5pdGlhbGl6ZWQsIGJhc2VkIG9uIHRoZSBUeXBlLUMgb3JpZW50YXRpb24ga25v
d24gYXQgdGhhdCB0aW1lLgpUaGUgb3JpZW50YXRpb24gc3dpdGNoIGNhbGxiYWNrIGp1c3Qgc3Rv
cmVzIHRoZSBuZXcgb3JpZW50YXRpb24gYW5kCnJlbGllcyBvbiB0aGUgVVNCIGNvbnRyb2xsZXIg
dG8gZXhpdCBhbmQgcmUtaW5pdGlhbGl6ZSB0aGUgcGh5LCB3aGljaApvbmx5IGhhcHBlbnMgaWYg
RFdDMyBlbnRlcnMgcnVudGltZSBzdXNwZW5kLgoKSWYgYSBjYWJsZSBpcyBjb25uZWN0ZWQgZHVy
aW5nIGJvb3QsIHRoZSBwaHkgaXMgaW5pdGlhbGl6ZWQgYmVmb3JlIHRoZQpUQ1BDIHJlcG9ydHMg
dGhlIG9yaWVudGF0aW9uIChlLmcuIH40LjBzIHZzLiB+NS4zcyBvbiBQaXhlbCA2KSwgc28gdGhl
CmxhbmVzIGFyZSBwcm9ncmFtbWVkIGZvciBUWVBFQ19PUklFTlRBVElPTl9OT05FLCBpLmUuIGFz
IGlmIHJldmVyc2VkLgpEV0MzIGRvZXNuJ3QgcnVudGltZSBzdXNwZW5kIHdoaWxlIHRoZSBjYWJs
ZSBzdGF5cyBjb25uZWN0ZWQgKGFuZApydW50aW1lIFBNIGlzIGZvcmJpZGRlbiBieSBkZWZhdWx0
IGFueXdheSksIHNvIHRoZSBwaHkgaXMgbmV2ZXIKcmUtaW5pdGlhbGl6ZWQgYW5kIHRoZSBsaW5r
IGNvbWVzIHVwIGluIGhpZ2gtc3BlZWQgb25seS4KClJlLXJ1biB0aGUgUElQRTMgaW5pdCBmcm9t
IHRoZSBvcmllbnRhdGlvbiBzd2l0Y2ggY2FsbGJhY2sgaWYgdGhlClBJUEUzIHBoeSBpcyBpbml0
aWFsaXplZCBhbmQgbm90IGN1cnJlbnRseSBsb2NrZWQgZm9yIHRoZSByZXF1ZXN0ZWQKb3JpZW50
YXRpb24uIFJld3JpdGluZyB0aGUgbGFuZSBtdXggcmVnaXN0ZXJzIGFsb25lIGlzbid0IHN1ZmZp
Y2llbnQsCnRoZSBsaW5rIHN0aWxsIGNvbWVzIHVwIGluIGhpZ2gtc3BlZWQgb25seS4gUmUtaW5p
dGlhbGl6ZSBiZWZvcmUKc2lnbmFsbGluZyBWQlVTIHZhbGlkIHNvIERXQzMgb25seSBzZWVzIFZC
VVMgb25jZSB0aGUgbGFuZXMgYXJlIHJpZ2h0LAphbmQgb25seSBsb2cgZmFpbHVyZXMgc28gdGhl
IFRDUE0gc3RpbGwgY29uZmlndXJlcyB0aGUgVVNCIHJvbGUuCgpUcmFjayB0aGUgbG9ja2VkIG9y
aWVudGF0aW9uIHNlcGFyYXRlbHkgZnJvbSB0aGUgcmVxdWVzdGVkIG9uZSBzbyBhCmZhaWxlZCBy
ZS1pbml0IGlzIHJldHJpZWQgb24gcmVwbHVnLCBhbmQgc3RvcCBzdG9yaW5nClRZUEVDX09SSUVO
VEFUSU9OX05PTkUgb24gdW5wbHVnIHRvIGF2b2lkIHJlLWluaXRpYWxpemluZyB3aGVuIGEgY2Fi
bGUKaXMgcmVwbHVnZ2VkIGluIHRoZSBzYW1lIG9yaWVudGF0aW9uLgoKRml4ZXM6IDA5ZGM2NzQy
OTVhMyAoInBoeTogZXh5bm9zNS11c2JkcmQ6IHN1YnNjcmliZSB0byBvcmllbnRhdGlvbiBub3Rp
ZmllciBpZiByZXF1aXJlZCIpCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnICMgNi4xNS54OiAy
ZWYxZTc4ZWY3MjI6IHBoeTogc2Ftc3VuZzogdXNiZHJkOiBwcm9wYWdhdGUgR1MxMDEgUElQRTMg
bG9jayBmYWlsdXJlcwpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZyAjIDYuMTUueApTaWduZWQt
b2ZmLWJ5OiBBbmRyw6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8ub3JnPgotLS0KIGRy
aXZlcnMvcGh5L3NhbXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMgfCA2OCArKysrKysrKysrKysr
KysrKysrKysrKysrKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDY1IGluc2VydGlvbnMoKyksIDMg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvc2Ftc3VuZy9waHktZXh5bm9z
NS11c2JkcmQuYyBiL2RyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMKaW5k
ZXggMjE4NmI3NDVkNThmLi43MTkwMDUzMGE3ODUgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvcGh5L3Nh
bXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMKKysrIGIvZHJpdmVycy9waHkvc2Ftc3VuZy9waHkt
ZXh5bm9zNS11c2JkcmQuYwpAQCAtNTA5LDYgKzUwOSw5IEBAIHN0cnVjdCBleHlub3M1X3VzYmRy
ZF9waHlfZHJ2ZGF0YSB7CiAgKiBAcmVndWxhdG9yczogcmVndWxhdG9ycyBmb3IgcGh5CiAgKiBA
c3c6IFR5cGVDIG9yaWVudGF0aW9uIHN3aXRjaCBoYW5kbGUKICAqIEBvcmllbnRhdGlvbjogVHlw
ZUMgY29ubmVjdG9yIG9yaWVudGF0aW9uIC0gbm9ybWFsIG9yIGZsaXBwZWQKKyAqIEBwaXBlM19v
cmllbnRhdGlvbjogb3JpZW50YXRpb24gdGhlIGdzMTAxIFBJUEUzIHBoeSBpcyBjdXJyZW50bHkg
bG9ja2VkIGZvciwKKyAqCQkgICAgICAgb3IgVFlQRUNfT1JJRU5UQVRJT05fTk9ORSBpZiBub3Qg
bG9ja2VkCisgKiBAcGlwZTNfaW5pdGlhbGl6ZWQ6IGdzMTAxIFBJUEUzIHBoeSBpcyBpbml0aWFs
aXplZCAoYW5kIG5vdCBpc29sYXRlZCkKICAqLwogc3RydWN0IGV4eW5vczVfdXNiZHJkX3BoeSB7
CiAJc3RydWN0IGRldmljZSAqZGV2OwpAQCAtNTMyLDYgKzUzNSw4IEBAIHN0cnVjdCBleHlub3M1
X3VzYmRyZF9waHkgewogCiAJc3RydWN0IHR5cGVjX3N3aXRjaF9kZXYgKnN3OwogCWVudW0gdHlw
ZWNfb3JpZW50YXRpb24gb3JpZW50YXRpb247CisJZW51bSB0eXBlY19vcmllbnRhdGlvbiBwaXBl
M19vcmllbnRhdGlvbjsKKwlib29sIHBpcGUzX2luaXRpYWxpemVkOwogfTsKIAogc3RhdGljIGlu
bGluZQpAQCAtMTcxMyw2ICsxNzE4LDEwIEBAIHN0YXRpYyBpbnQgZXh5bm9zNV91c2JkcmRfZ3Mx
MDFfcGlwZTNfaW5pdChzdHJ1Y3QgZXh5bm9zNV91c2JkcmRfcGh5ICpwaHlfZHJkKQogCXUzMiBy
ZWc7CiAJaW50IHJldDsKIAorCWxvY2tkZXBfYXNzZXJ0X2hlbGQoJnBoeV9kcmQtPnBoeV9tdXRl
eCk7CisKKwlwaHlfZHJkLT5waXBlM19vcmllbnRhdGlvbiA9IFRZUEVDX09SSUVOVEFUSU9OX05P
TkU7CisKIAlleHlub3M1X3VzYmRyZF91c2JkcF9nMl92NF9jdHJsX3BtYV9yZWFkeShwaHlfZHJk
KTsKIAogCS8qIGZvcmNlIGF1eCBvZmYgKi8KQEAgLTE3MzcsNyArMTc0NiwyMCBAQCBzdGF0aWMg
aW50IGV4eW5vczVfdXNiZHJkX2dzMTAxX3BpcGUzX2luaXQoc3RydWN0IGV4eW5vczVfdXNiZHJk
X3BoeSAqcGh5X2RyZCkKIAlpZiAocmV0KQogCQlyZXR1cm4gcmV0OwogCi0JcmV0dXJuIGV4eW5v
czVfdXNiZHJkX3VzYmRwX2cyX3Y0X3BtYV9jaGVja19jZHJfbG9jayhwaHlfZHJkKTsKKwlyZXQg
PSBleHlub3M1X3VzYmRyZF91c2JkcF9nMl92NF9wbWFfY2hlY2tfY2RyX2xvY2socGh5X2RyZCk7
CisJaWYgKHJldCkKKwkJcmV0dXJuIHJldDsKKworCS8qCisJICogU2V0IHRoZXNlIHdoaWxlIHN0
aWxsIGhvbGRpbmcgcGh5X211dGV4LCBzbyB0aGF0IHRoZSBvcmllbnRhdGlvbgorCSAqIHN3aXRj
aCBjYWxsYmFjayBjYW4ndCBtaXNzIGFuIG9yaWVudGF0aW9uIGNoYW5nZS4KKwkgKi8KKwlwaHlf
ZHJkLT5waXBlM19pbml0aWFsaXplZCA9IHRydWU7CisJcGh5X2RyZC0+cGlwZTNfb3JpZW50YXRp
b24gPQorCQkocGh5X2RyZC0+b3JpZW50YXRpb24gPT0gVFlQRUNfT1JJRU5UQVRJT05fTk9STUFM
KSA/CisJCVRZUEVDX09SSUVOVEFUSU9OX05PUk1BTCA6IFRZUEVDX09SSUVOVEFUSU9OX1JFVkVS
U0U7CisKKwlyZXR1cm4gMDsKIH0KIAogc3RhdGljIGludCBleHlub3M1X3VzYmRyZF9nczEwMV9w
aHlfaW5pdChzdHJ1Y3QgcGh5ICpwaHkpCkBAIC0xNzgzLDYgKzE4MDUsMTEgQEAgc3RhdGljIGlu
dCBleHlub3M1X3VzYmRyZF9nczEwMV9waHlfZXhpdChzdHJ1Y3QgcGh5ICpwaHkpCiAJCXJldCA9
IGV4eW5vczg1MF91c2JkcmRfcGh5X2V4aXQocGh5KTsKIAkJaWYgKHJldCkKIAkJCXJldHVybiBy
ZXQ7CisJfSBlbHNlIHsKKwkJc2NvcGVkX2d1YXJkKG11dGV4LCAmcGh5X2RyZC0+cGh5X211dGV4
KSB7CisJCQlwaHlfZHJkLT5waXBlM19pbml0aWFsaXplZCA9IGZhbHNlOworCQkJcGh5X2RyZC0+
cGlwZTNfb3JpZW50YXRpb24gPSBUWVBFQ19PUklFTlRBVElPTl9OT05FOworCQl9CiAJfQogCiAJ
ZXh5bm9zNV91c2JkcmRfcGh5X2lzb2woaW5zdCwgdHJ1ZSk7CkBAIC0xODgwLDggKzE5MDcsNDUg
QEAgc3RhdGljIGludCBleHlub3M1X3VzYmRyZF9vcmllbl9zd19zZXQoc3RydWN0IHR5cGVjX3N3
aXRjaF9kZXYgKnN3LAogCiAJc2NvcGVkX2d1YXJkKG11dGV4LCAmcGh5X2RyZC0+cGh5X211dGV4
KSB7CiAJCXZvaWQgX19pb21lbSAqIGNvbnN0IHJlZ3NfYmFzZSA9IHBoeV9kcmQtPnJlZ19waHk7
CisJCWJvb2wgcmVpbml0X3BpcGUzID0gZmFsc2U7CiAJCXVuc2lnbmVkIGludCByZWc7CiAKKwkJ
LyoKKwkJICogVGhlIFNTIGxhbmVzIGFyZSBjb25maWd1cmVkIGR1cmluZyBQSVBFMyBpbml0LCBm
b3IKKwkJICogVFlQRUNfT1JJRU5UQVRJT05fTk9STUFMIG9yIGVsc2UgYXMgcmV2ZXJzZWQuIElm
IHRoZSBQSVBFMworCQkgKiBwaHkgaXMgaW5pdGlhbGl6ZWQgYWxyZWFkeSAoZS5nLiB0aGUgb3Jp
ZW50YXRpb24gaXMgb25seQorCQkgKiBrbm93biBhZnRlciB0aGUgVVNCIGNvbnRyb2xsZXIgcHJv
YmVkKSBhbmQgaXNuJ3QgbG9ja2VkIGZvcgorCQkgKiB0aGUgcmVxdWVzdGVkIG9yaWVudGF0aW9u
IChpbmNsdWRpbmcgYWZ0ZXIgYSBmYWlsZWQgcmUtaW5pdCksCisJCSAqIGluaXRpYWxpemUgaXQg
YWdhaW4gYmVmb3JlIHNpZ25hbGxpbmcgVkJVUyB2YWxpZCB0byB0aGUKKwkJICogY29udHJvbGxl
ci4gUmV3cml0aW5nIHRoZSBsYW5lIG11eCBhbG9uZSBpc24ndCBlbm91Z2ggZm9yIHRoZQorCQkg
KiBTUyBsaW5rIHRvIGNvbWUgdXAuCisJCSAqCisJCSAqIFRZUEVDX09SSUVOVEFUSU9OX05PTkUg
KHVucGx1ZykgaXNuJ3Qgc3RvcmVkOiBvcmllbnRhdGlvbiBpcworCQkgKiB3aGF0IHRoZSBuZXh0
IFBJUEUzIGluaXQgd2lsbCBwcm9ncmFtLCBhbmQgcGlwZTNfb3JpZW50YXRpb24KKwkJICogaXMg
d2hhdCB0aGUgbGFuZXMgYXJlIGN1cnJlbnRseSBsb2NrZWQgZm9yIChvciBOT05FIGlmIGEKKwkJ
ICogcHJldmlvdXMgaW5pdCBmYWlsZWQpLgorCQkgKgorCQkgKiBEb24ndCByZXR1cm4gYW4gZXJy
b3IsIHNvIHRoYXQgdGhlIFR5cGUtQyBwb3J0IG1hbmFnZXIgc3RpbGwKKwkJICogY29uZmlndXJl
cyB0aGUgVVNCIHJvbGUuCisJCSAqLworCQlpZiAob3JpZW50YXRpb24gIT0gVFlQRUNfT1JJRU5U
QVRJT05fTk9ORSkgeworCQkJcGh5X2RyZC0+b3JpZW50YXRpb24gPSBvcmllbnRhdGlvbjsKKwkJ
CWlmIChwaHlfZHJkLT5waXBlM19pbml0aWFsaXplZCAmJgorCQkJICAgIHBoeV9kcmQtPnBpcGUz
X29yaWVudGF0aW9uICE9IG9yaWVudGF0aW9uKQorCQkJCXJlaW5pdF9waXBlMyA9IHRydWU7CisJ
CX0KKworCQlpZiAocmVpbml0X3BpcGUzKSB7CisJCQljb25zdCBzdHJ1Y3QgZXh5bm9zNV91c2Jk
cmRfcGh5X2NvbmZpZyAqY2ZnID0KKwkJCQlwaHlfZHJkLT5waHlzW0VYWU5PUzVfRFJEUEhZX1BJ
UEUzXS5waHlfY2ZnOworCisJCQlyZXQgPSBjZmctPnBoeV9pbml0KHBoeV9kcmQpOworCQkJaWYg
KHJldCkKKwkJCQlkZXZfd2FybihwaHlfZHJkLT5kZXYsCisJCQkJCSAiRmFpbGVkIHRvIHJlY29u
ZmlndXJlIFNTIGxhbmVzOiAlZFxuIiwKKwkJCQkJIHJldCk7CisJCX0KKwogCQlpZiAob3JpZW50
YXRpb24gPT0gVFlQRUNfT1JJRU5UQVRJT05fTk9ORSkgewogCQkJcmVnID0gcmVhZGwocmVnc19i
YXNlICsgRVhZTk9TODUwX0RSRF9VVE1JKTsKIAkJCXJlZyAmPSB+KFVUTUlfRk9SQ0VfVkJVU1ZB
TElEIHwgVVRNSV9GT1JDRV9CVkFMSUQpOwpAQCAtMTkwMCw4ICsxOTY0LDYgQEAgc3RhdGljIGlu
dCBleHlub3M1X3VzYmRyZF9vcmllbl9zd19zZXQoc3RydWN0IHR5cGVjX3N3aXRjaF9kZXYgKnN3
LAogCQkJcmVnIHw9IEhTUF9WQlVTVkxERVhUU0VMIHwgSFNQX1ZCVVNWTERFWFQ7CiAJCQl3cml0
ZWwocmVnLCByZWdzX2Jhc2UgKyBFWFlOT1M4NTBfRFJEX0hTUCk7CiAJCX0KLQotCQlwaHlfZHJk
LT5vcmllbnRhdGlvbiA9IG9yaWVudGF0aW9uOwogCX0KIAogCWNsa19idWxrX2Rpc2FibGVfdW5w
cmVwYXJlKHBoeV9kcmQtPmRydl9kYXRhLT5uX2Nsa3MsIHBoeV9kcmQtPmNsa3MpOwoKLS0gCjIu
OTguMC5yYzEuMjk5LmcyMzdhYzQzY2UzLWdvb2cKCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlz
dApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
