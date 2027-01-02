Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDF2606A691
	for <linux-phy@archiver.kernel.org>; Sat,  2 Jan 2027 09:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b3NX7syR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6YfVKn6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wfs0PrVq0/UYfaPKoY2gak5sRURavZsbGzMI0GG19RM=; b=b3NX7syRKy7h7cQpMD9QRrkO4J
	cDcJ71jgx5U8Q/r3CNsc4/goKlqBKeb5rjeQmyRwsgwHzI46Yt1i7S8KGCryZcWfUZQaz268sTqG4
	pySlf49CvPoYkj6MZjHiKAOTsfzMVBVN4Il6Bb42+xz8elM8wGh9LeliBMEbCGmel4Z4jc9moXqOx
	5NweYUuHkF1cMHuOC5fqBciSoI0J82E5Uhumnt3vRMhDGhVpGuveiAenwqgLdt+ciJJgNUrlvUbcW
	mCQUGqTyV1fS8KtHB9i9IzZxDOLG3V5KiIv67c0IZbTSiVpRudXEK+lBms7bk+il+WN16mn1H2RLJ
	OTNMd/lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvo1-00000002IsQ-2hvI;
	Sat, 02 Jan 2027 09:53:45 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnz-00000002IpE-1HqB
	for linux-phy@lists.infradead.org;
	Sat, 02 Jan 2027 09:53:44 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4f151f8c807so5888486f8f.3
        for <linux-phy@lists.infradead.org>; Sat, 02 Jan 2027 01:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883621; x=1799488421; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
        b=x6YfVKn6FVQzHNNL1/w2ecBJfWjLcFvGsSO4PTHoRHjq2FPVWHQi80yucFCAx447XC
         CYCHKJ8ho7L8PS4MOA2ueDmfmMXHfnZxN1t88vJCy3DdG6w4yc+gekPmjf4K+QWHugdG
         /io8YkVnSl/TSeA5MphfdHawf6LGfD5P9UAd3GvmOjJzUSSJDmrWvfpuShIBHkvjnyo1
         QMFDbmu+PSbqhGw6mA6EQ8LhQxvY0ALGHR9nZfeyWNcBydyMyUf7bfNrXZ4Td1WpR1Pj
         Wfe07Tyq4L3olASg5rgRpnJX5oiuH2NI7wmvgi1GlhUo4kuZPhImp4jiOo6h2Vd8RubQ
         Sx8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883621; x=1799488421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
        b=wftsm65MEAzvQ2xd6tV0LoYVL25SGHJFmkgZpd6c6RUQbrvdPFsXpKJIIpcJGDbOTX
         FDoqQgyIQsrizaB3VJkg9QUoH242ewG4LbqrCYrvNpvvlm+UcOsl413E+l43DWSKq92O
         LNcqWN+XgI7+bXBCbXySFmXSll+texUUZw5yaxZHRdKy6X7TTIKa+xElW9BzVBvbY9Xa
         nDFW65MEtQyuV7bYwjiRFJoZp6pLZK7Ex6vj4R5f67GgH+zc0oopRhufTXneVv2fp12N
         yuGbzAjjVxgn4o8ZyUH1WR2S7HmQcfuZJcpD1HJnKYBKDwwmHHmApawmjCFAZnWI6ijj
         u4/Q==
X-Forwarded-Encrypted: i=1; AL+hErH0eFemcrHQcqjsN3ZzwKwAeP3IcEfo3P7oLKqcmmcc6n4+4yXEhZOGmM/AE6B/z7xJPuODg9dRg7w=@lists.infradead.org
X-Gm-Message-State: AB4q+uGgWUyvM1qF2NKFVdULRvGCfkqDZsyEraTXtMPvvZioeLs+O8pd
	gU6rUTDM6AoWFTC7PdbVweEcOc4qAJF7I6ONb0LPZ4VsaOs3J1zeYjQJ
X-Gm-Gg: AZFdTZcE57wVWIxoOiDPHAXUNPr9arJT+2WxewILV9pT6VsFVnf+2mgciIbaKUIdAHk
	fl4ANv4OmTh3vzVLXLAW+avnT8WOs37IVNC+MFy+LdxvpskSfhUB0dY2tuCg6/YyKaNh4q0gLNq
	WrnL2+GUJ8fsULKFYjJPUgGIdPJaf5QQvvdd27p/fq1QeQWop7QK7JDG3pb/HAu9iocg8rw9CZm
	DPnGJ8npsr5Xzk6ApChZe3+ErDX9LGDrkjKo5pmJrqRSjvcny3WDuunPOsBxhf1KSgqWqESg0CA
	LJFLkVNrGqwkjFYOd3150ILtBMKq26wv1DkQingS4MkuR3EjRNRH91xND+8XVeBtdgZrM+W/cI+
	zUZAKeo2fT4GTUmAYRWM59xg/Se2ghx2HjD+M5z3nSGKlXE+MsoVd7oBCQYJ0g6uhDWIZ8ybVWv
	U1J3gVkbtat0MSZ1oRREs/Duqlw4crlQSIou4/Cwk3mOdE7AgffFR63+zsbny1HEwxFGcg5HJR4
	G6NbvIjBozgWVPhfCPNwD5vmRVLluw1uIjPr3OD04tCvf7wJowF+Nac03Yx/woSNVJ4XkR8/p6c
	blaC4xlNs0MK7WuMBna+Ol6FEVRsYevgCW35v7ZiaJ8fa3NSdbJ65BE2INOk
X-Received: by 2002:a05:6000:2502:b0:4ef:debc:4051 with SMTP id ffacd0b85a97d-4f00dbfcfe1mr55369862f8f.25.1798883621226;
        Sat, 02 Jan 2027 01:53:41 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:39 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:31 +0300
Subject: [PATCH v3 5/6] ARM: dts: zte: Declare nodes to enable the board's
 dwc2 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270102-zx29usb-v3-5-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3053;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=LK6lQreQEUcrJfKobXWcTnDq4XEKDQ9mVp/i/hW5zBY=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1X2iT8Cfk5lkN8h2FMmyxQjg4KSzvvbZqK
 jUp9uVkMfiJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiILqg//QXV+zeOwd4mchF8l7p0kzP8SlXV+wKc
 MdbGoxhwKWfkvetfcV8nJ0/non2HpqPIcaRitJzWSNJgpgZgEeGuTbIvOzSvHgIpuEtma4YI+gy
 YcC1xClQsGJnAetgZH4LhySzfZdr9YpcCNoggott9P2BS84stiYkSNgJosfME7Md8W4Ty6e/RvK
 5cNNo5C1rP0BX4w8WKpMmEVxdr/QUAfRSroHZ5akYyNq9k0hcEod3D0R5Qm4vPJyvFC6Yp65S89
 8U8cwPLsuFtgJlqj1DrgTEkWg5c0H+KHqoM+tFNSrjauGnKT8pmD4TrhlsdK5LvgSd85kpyvp1c
 isgIsJjd7H1c9XTd+o3Kdmo/4yaHYZ+mlDtrea20GHCQ5XWsIbn3p3PEuLAPLQ2ssMjqEtw+67x
 980PgnagtUa99Mi20230DiLuBals0cS8tFWU7tioZpkryguJSfBgbx8f6t8jDaqnTtcIqm/mxO0
 /QYbzP1uiHBktyIDBltLPGTUPhz0+LwqXGwfZnBeNd7Lk71pQ9bSfqCBhebGCb+i/K25PQksAP1
 xoJz2pGkTymvuhCwl9THmPFyU6v4xuZ43iSaqI3ARgGqHQqhCeKPp4gyhR1LysOM9XROGKC+IxT
 4UuiFnsfmeqjY3TLZvK9KoanGJPg78c+AK3fMWUlUzbbeoP3PrVo=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015343_394660_600B6684 
X-CRM114-Status: GOOD (  15.68  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBhZGRzIHRoZSBzb2NzeXMgc3lzY29uIHRoYXQgcHJvdmlkZXMgdGhlIHBvd2VyIGNvbnRy
b2wgZm9yIHRoZQpjb250cm9sbGVyIGFuZCB0aGUgZHdjMiBjb250cm9sbGVyIGl0c2VsZi4KCk9u
IGFsbCBib2FyZHMgSSBoYXZlIHNlZW4gc28gZmFyIHRoZSBVU0IgY29ubmVjdG9yIGNhbiBvbmx5
IG9wZXJhdGUgaW4KcGVyaXBoZXJhbCBtb2RlIC0gaW5jbHVkaW5nIG9uZSBkZXZpY2UgdGhhdCBh
Y3R1YWxseSBoYXMgYSBVU0IgQQpjb25uZWN0b3IuIERXQzIgYW5kIHRoZSBQSFkgY2FuIGJlIHBy
b2dyYW1tZWQgaW50byBob3N0IG1vZGUsIGJ1dCB0aGVyZQppcyBubyBWQlVTIHBvd2VyIHN1cHBs
eS4KClNpZ25lZC1vZmYtYnk6IFN0ZWZhbiBEw7ZzaW5nZXIgPHN0ZWZhbmRvZXNpbmdlckBnbWFp
bC5jb20+CgotLS0KCkNoYW5nZXMgdjMgKEFsbCBTYXNoaWtvKToKCiogQWRkIGEgenRlLHp4Mjk3
NTIwdjMtdXNiIC5jb21wYXRpYmxlIGZvciBwb3NzaWJsZSBmdXR1cmUgcXVpcmtzIGluCmxpbmUg
d2l0aCB0aGUgd3JpdGluZyBiaW5kaW5ncyBndWlkZWxpbmVzLiBTaW5jZSBubyBxdWlya3MgYXJl
IGtub3duIGF0CnRoaXMgdGltZSBubyBkcml2ZXIgY2hhbmdlcyBhcmUgbmVlZGVkLCB0aGUgZmFs
bGJhY2sgLmNvbXBhdGlibGUgd2lsbAptYXRjaCBhbmQgd29yayBwcm9wZXJseS4KCiogRW5hYmxl
IFVTQiBwZXIgYm9hcmQuIFRoaXMgaXMgb24gdGhlIGFjY291bnQgb2YgYmV0dGVyIHVuZGVyc3Rh
bmRpbmcKb2YgSFNJQydzIHJvbGUgKHNlZSBuZXh0IHBhdGNoKS4gSSBoYXZlbid0IHNlZW4gaXQg
aW4gYWN0dWFsIGhhcmR3YXJlLApidXQgaXQgaXMgcG9zc2libGUgdGhhdCB0aGVyZSBhcmUgdmVy
c2lvbnMgb2YgdGhpcyBib2FyZCB0aGF0IGFyZQphdHRhY2hlZCB0byBhIGxhcmdlciBib2FyZCBh
bmQgdXNlIEhTSUMgaW5zdGVhZCBvZiBub3JtYWwgVVNCMi4KLS0tCiBhcmNoL2FybS9ib290L2R0
cy96dGUvengyOTc1MjB2My1kbGluay1kd3I5MzJtLmR0cyB8ICA0ICsrKysKIGFyY2gvYXJtL2Jv
b3QvZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kgICAgICAgICAgICAgIHwgMjUgKysrKysrKysrKysr
KysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCAyOSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0
IGEvYXJjaC9hcm0vYm9vdC9kdHMvenRlL3p4Mjk3NTIwdjMtZGxpbmstZHdyOTMybS5kdHMgYi9h
cmNoL2FybS9ib290L2R0cy96dGUvengyOTc1MjB2My1kbGluay1kd3I5MzJtLmR0cwppbmRleCAx
NzAwZjQ2YWJhODYuLjVlOTUxNmFkM2QwYiAxMDA2NDQKLS0tIGEvYXJjaC9hcm0vYm9vdC9kdHMv
enRlL3p4Mjk3NTIwdjMtZGxpbmstZHdyOTMybS5kdHMKKysrIGIvYXJjaC9hcm0vYm9vdC9kdHMv
enRlL3p4Mjk3NTIwdjMtZGxpbmstZHdyOTMybS5kdHMKQEAgLTIwLDMgKzIwLDcgQEAgbWVtb3J5
QDIwMDAwMDAwIHsKICZ1YXJ0MSB7CiAJc3RhdHVzID0gIm9rYXkiOwogfTsKKworJnVzYiB7CisJ
c3RhdHVzID0gIm9rYXkiOworfTsKZGlmZiAtLWdpdCBhL2FyY2gvYXJtL2Jvb3QvZHRzL3p0ZS96
eDI5NzUyMHYzLmR0c2kgYi9hcmNoL2FybS9ib290L2R0cy96dGUvengyOTc1MjB2My5kdHNpCmlu
ZGV4IGViYWMzY2QxMzdkZi4uMTZjNmUwZGZiMDYyIDEwMDY0NAotLS0gYS9hcmNoL2FybS9ib290
L2R0cy96dGUvengyOTc1MjB2My5kdHNpCisrKyBiL2FyY2gvYXJtL2Jvb3QvZHRzL3p0ZS96eDI5
NzUyMHYzLmR0c2kKQEAgLTUsNiArNSw4IEBACiAKICNpbmNsdWRlIDxkdC1iaW5kaW5ncy9jbG9j
ay96dGUsengyOTc1MjB2My1jbGsuaD4KICNpbmNsdWRlIDxkdC1iaW5kaW5ncy9pbnRlcnJ1cHQt
Y29udHJvbGxlci9hcm0tZ2ljLmg+CisjaW5jbHVkZSA8ZHQtYmluZGluZ3MvcGh5L3p0ZSx6eDI5
NzUyMHYzLXRvcGNybS5oPgorI2luY2x1ZGUgPGR0LWJpbmRpbmdzL3Bvd2VyL3p0ZSx6eDI5NzUy
MHYzLXNvY3N5cy5oPgogI2luY2x1ZGUgPGR0LWJpbmRpbmdzL3Jlc2V0L3p0ZSx6eDI5NzUyMHYz
LXJlc2V0Lmg+CiAKIC8gewpAQCAtMTExLDYgKzExMywxMyBAQCByZWJvb3QgewogCQkJfTsKIAkJ
fTsKIAorCQlzb2NzeXM6IHN5c2NvbkAxNDAwMDAgeworCQkJY29tcGF0aWJsZSA9ICJ6dGUsengy
OTc1MjB2My1zb2NzeXMiLCAic3lzY29uIjsKKwkJCXJlZyA9IDwweDAwMTQwMDAwIDB4NDAwPjsK
KwkJCSNwb3dlci1kb21haW4tY2VsbHMgPSA8MT47CisJCQkjcmVzZXQtY2VsbHMgPSA8MT47CisJ
CX07CisKIAkJbWF0cml4Y3JtOiBjbG9jay1jb250cm9sbGVyQDEzMDYwMDAgewogCQkJY29tcGF0
aWJsZSA9ICJ6dGUsengyOTc1MjB2My1tYXRyaXhjcm0iOwogCQkJcmVnID0gPDB4MDEzMDYwMDAg
MHg0MDA+OwpAQCAtMTc2LDUgKzE4NSwyMSBAQCB1YXJ0Mjogc2VyaWFsQDE0MGQwMDAgewogCiAJ
CQlzdGF0dXMgPSAiZGlzYWJsZWQiOwogCQl9OworCisJCXVzYjogdXNiQDE1MDAwMDAgeworCQkJ
Y29tcGF0aWJsZSA9ICJ6dGUsengyOTc1MjB2My11c2IiLCAic25wcyxkd2MyIjsKKwkJCXJlZyA9
IDwweDAxNTAwMDAwIDB4NDAwMDA+OworCQkJaW50ZXJydXB0cyA9IDxHSUNfU1BJIDQxIElSUV9U
WVBFX0xFVkVMX0hJR0g+OworCQkJY2xvY2tzID0gPCZ0b3Bjcm0gWlgyOTc1MjBWM19VU0JfV0NM
Sz4sIDwmdG9wY3JtIFpYMjk3NTIwVjNfVVNCX1BDTEs+OworCQkJY2xvY2stbmFtZXMgPSAib3Rn
IiwgInV0bWkiOworCQkJZHJfbW9kZSA9ICJwZXJpcGhlcmFsIjsKKwkJCXJlc2V0cyA9IDwmdG9w
Y3JtIFpYMjk3NTIwVjNfVVNCX1JFU0VUPjsKKwkJCXJlc2V0LW5hbWVzID0gImR3YzIiOworCQkJ
cG93ZXItZG9tYWlucyA9IDwmc29jc3lzIFpYMjk3NTIwVjNfUERfVVNCPjsKKwkJCXBoeXMgPSA8
JnRvcGNybSBaWDI5NzUyMFYzX1VTQl9QSFk+OworCQkJcGh5LW5hbWVzID0gInVzYjItcGh5IjsK
KworCQkJc3RhdHVzID0gImRpc2FibGVkIjsKKwkJfTsKIAl9OwogfTsKCi0tIAoyLjU2LjEKCgot
LSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
