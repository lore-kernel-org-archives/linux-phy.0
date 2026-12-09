Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD30606A32F
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p+Gl4dNp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aq9agcnp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/wZXadtVkRj168GgGDSzsbimCIChmdFXfFXnFc947/s=; b=p+Gl4dNpH8t8BW+DVFHZDH0CjA
	8ndpwJqDUn+vAPA8t0TjOsWZu4HiuuNLJQZwY/RRvPQsZ0D9tNXTlHYDcqazPZH+8Vi6+FJGHYsL2
	X6XXM6kVUPimxMLOgvJ5XXITu88CbZsMkjpy2daKuCX0pCYNBSseffvkK5C4nseMoIzYTrLSsX/wI
	D2FHqxHslNHWQ6xSrfCZ/rYVAqSGrPcnjJDg+8EQzyeLsjGNCD7FhEp2rh+J73N9q6kctyJ1NraFS
	PtuK5wLr6hAjzE4JjdtR2a5cA7ygJqEt0KeOJtEtvQyTR0gAtCZ3HtBAKi85zdLI3TIpz9PiFKCSv
	9OC2muug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFq6-0000000Bod8-1Tqa;
	Wed, 09 Dec 2026 11:28:02 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFq4-0000000Boal-1dxY
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:28:01 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so923943a12.3
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815677; x=1797420477; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=aq9agcnpfrTOUnkv01JKQZdzSA+PEGL50UBVizYWPktNhceXH6nl+njUrU659Q4ZHW
         vLJS0pI+ukNK8qFZHzhhKlZr2cnBZzdpctUm+uFDy+oUZDdxdcWzNO6S0clspQphZ1Ka
         hSUpjlWNK1yObjwsHneB0YjVrzMSLXTt7gVi6q5ghj92X94haYhtX+geMK2qxWNwlJmq
         pC8vjCy21IgY5T5Qfxl8rEc0gPtR6Lw+6ALzVJ/E6xSbgI6x6ndnQCpDNmJ+QjxnI6/7
         hQ6mwFkhd8qONIFfRTtqxvRSwc7wnBDqMwxV6HXBKTizLh+GIwPGLwOwThzJghyf6yvs
         M5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815677; x=1797420477;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=FKrlxZ4LUWvOIFMWcf+M5w3qa0Nkzw5QbNsgKdoZKMewFE2uNoqwK7wSCs8qEtD7N0
         cm7gBgMM4tTFFzwj0wG7P6t94Bwem2fg0QKxp4NUzb6Xp4SzKMtEAKe0Ws7P7zU9vGCG
         qFu5G3VKo+t+hhCKib8MLDlwZUawIgqHX8t4rGJNS83bnes9NKoEqcvBLUCalAyojz13
         bCwUtSgnNqP+ahdvdPlCNoLZQVMmCKGpLOPqA44Fu27qcHVgaV4WmiAmTUUzuZj0E+Hq
         WQBJvMc7+w0KD5adxOA2avbRVljBNbAROfec8BJs23trc1TwUHuGFrNZFMEU9Dsvgi6j
         P04Q==
X-Forwarded-Encrypted: i=1; AL+hErEkS573jBq1ZMTdQ7jqgSSfgQbcJGyC436wmxtFTth5sBLLGdYM9XxCmZmFgDVfIOz7dTnDf2QnIo4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEPd46jWl5VK+tTHkpfLRJN8M32UdGqJE1hhtjNUPD01rPK/ZPG
	Hcn9MioVWs0+1/UZG6OtwMI56WieFNrGMohjnDN1rvyElQ0MTXjnhuJvd40fHtnRrLs=
X-Gm-Gg: AZFdTZdSKtrPqvvh+aapi6lzjwIXpmk8mqCOtdz3X1VxMs6lz1fGK8LGGjDHhWdBpqU
	1TXXX6LTSG5N0nXbIh2DqGwYpeueu5ezne+YNI9jTJ7yxxIN3aQqs16oj77wWm4ca+l9tr1xcpd
	a1ic22D8zwEH6GCvQKcW6eNNeBXuGPFjMLC5CssZ7ph7pHYOSBAFP/XEDWFNpnRkKqzETgSBQBz
	9KkE5zbloJmeZh5cWchIrq1kh8eiQePyweLxQYKLtbJ74qZFFk24nLnHheEWN3xzgW+YG+4yPTH
	dlA2hkJkxsLA/vXCVimOHsf9qq7YTnTO9YAVMXlnpENebVCvpgQ9G9LZ6bWLsQIYJ8fWyOsgNVN
	6jfwQ6YOKRZF5YrazcrnIuZyI5EBtXutye78JhqNvtZnDHnErNwnv3GnlWSLIouAvAW5pD2SBmS
	TiPjhnV1bWfMJelVt3Jf4wjWABOnxbXdDLff0jwfCEQnDWms3lfLq8EYg4ssEBDA2Pyf7zqyNv+
	oz6YU0amADXUySXpo/HHdz/SW0qT+gMgHopsdwOOSjNclJ+XwIfT8CtgeUvZC8le1F3D9hedApW
	6bYQl+vMt5KLY3TN8mELePsYOehfCbjqAupd2SXH+KCBV6p803sdA897hhhkiZ3s7qRIhH1vorM
	n0XkywwiZvvQzumMkfLaH+iXX0Pf+ijAePL9/RBs=
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1415924a12.43.1796815677478;
        Wed, 09 Dec 2026 03:27:57 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:57 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Wed, 09 Dec 2026 11:27:51 +0000
Message-Id: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADc7GWsC/22NQQqDMBBFryKz7pSZJFrpynsUF9FGHShGklYqk
 rs3Fbrr8j347+8QXRAX4VrsENwqUfycQZ0K6Cc7jw7lnhkUqYpZlThGJsbXEHGZNvS+w5o0aVu
 VPJgO8m4JbpD30by1mSeJTx+242Llr/3VLn9qKyMhG9ORI9NrWzcPmW3wZx9GaFNKH3yIyIWzA
 AAA
X-Change-ID: 20261125-gs101-ufs-phy-oob-80303a651f4b
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032800_488100_04AC50D1 
X-CRM114-Status: UNSURE (   8.10  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpCb290aW5nIGEgZ3MxMDEgcGxhdGZvcm0gd2l0aCBnZW5lcmljIEtBU0FOIGVuYWJsZWQg
dHJpZ2dlcnMgYQpnbG9iYWwtb3V0LW9mLWJvdW5kcyByZWFkIGR1cmluZyBVRlMgUEhZIGNhbGli
cmF0aW9uIGJlY2F1c2UKdGVuc29yX2dzMTAxX3ByZV9wd3JfaHNfY29uZmlnW10gb21pdHMgdGhl
IEVORF9VRlNfUEhZX0NGRyBzZW50aW5lbC4KClRoaXMgc2VyaWVzIHN0YXJ0cyB3aXRoIHRoZSBt
aW5pbWFsIGZpeCBzdWl0YWJsZSBmb3IgYmFja3BvcnRpbmcgdG8Kc3RhYmxlIGtlcm5lbHMsIGZv
bGxvd2VkIGJ5IHR3byBoYXJkZW5pbmcgcGF0Y2hlcyB0byBwcmV2ZW50IG1pc3NpbmcKc2VudGlu
ZWxzIGFuZCBvdXQtb2YtYm91bmRzIGNvbmZpZyB0YWJsZSBhY2Nlc3NlcyBpbiB0aGUgZnV0dXJl
OgoKLSBGaXggdGhlIGdsb2JhbC1vdXQtb2YtYm91bmRzIHJlYWQgb24gZ3MxMDEgYnkgYWRkaW5n
IHRoZSBtaXNzaW5nCiAgRU5EX1VGU19QSFlfQ0ZHIHRlcm1pbmF0b3IgKHRhZ2dlZCBmb3Igc3Rh
YmxlKS4KLSBFbWJlZCB0aGUgcGVyLVNvQyBjb25maWcgcG9pbnRlciBhcnJheXMgaW4gc3RydWN0
CiAgc2Ftc3VuZ191ZnNfcGh5X2RydmRhdGEgd2l0aCBmaXhlZCBib3VuZHMgYW5kIG1vdmUgdGhl
bSB0byAucm9kYXRhLgotIFJlcGxhY2UgRU5EX1VGU19QSFlfQ0ZHIHNlbnRpbmVsIGl0ZXJhdGlv
biB3aXRoIEFSUkFZX1NJWkUoKS1jb3VudGVkCiAgdGFibGVzIGFubm90YXRlZCB3aXRoIF9fY291
bnRlZF9ieV9wdHIoKS4KCk9uIGFybTY0IChub24tZGVidWcgYnVpbGQpLCB0aGUgdHdvIHJlZmFj
dG9yIHBhdGNoZXMgc2hyaW5rCnBoeS1leHlub3MtdWZzLm8gYnkgMTQ0IGJ5dGVzIG92ZXJhbGwg
KC50ZXh0IC0xNjAsIC5kYXRhIC0xNzYsCi5yb2RhdGEgKzE5MikuCgpOb3RlIHRoYXQgZXh5bm9z
YXV0b3Y5X3Vmc19waHkud2FpdF9mb3JfY2RyIGlzIG5ldmVyIGNhbGxlZCAoYmVmb3JlIG9yCmFm
dGVyIHRoaXMgc2VyaWVzKSwgYmVjYXVzZSBleHlub3NhdXRvdjkgZGVmaW5lcyBuZWl0aGVyIGEK
Q0ZHX1BPU1RfUFdSX0hTIHRhYmxlIG5vciBoaWJlcm44IHRhYmxlcyAtIHRoaXMgc2VyaWVzIHBy
ZXNlcnZlcyB0aGUKZXhpc3Rpbmcgd2FpdF9mb3JfY2RyIGJlaGF2aW91ci4KClRlc3RlZCBvbiBQ
aXhlbCA2IChnczEwMSkgd2l0aCBnZW5lcmljIEtBU0FOIGFuZCBVQlNBTl9CT1VORFMgZW5hYmxl
ZCwKaW5jbHVkaW5nIFVGUyBoaWJlcm44IGVudGVyL2V4aXQgY3ljbGVzLgoKQ2hlZXJzCkFuZHJl
JwoKU2lnbmVkLW9mZi1ieTogQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9y
Zz4KLS0tCkNoYW5nZXMgaW4gdjI6Ci0gY29tbWl0IG1lc3NhZ2UgdHlwbyBpbiBwYXRjaCAzLzMK
LSByZWJhc2Ugb250byBuZXh0LTIwMjYxMjA4Ci0gY29sbGVjdCB0YWdzCi0gTGluayB0byB2MTog
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTEyNy1nczEwMS11ZnMtcGh5LW9vYi12MS0w
LTE0NGIwZTA0YzNhOEBsaW5hcm8ub3JnCgotLS0KQW5kcsOpIERyYXN6aWsgKDMpOgogICAgICBw
aHk6IHNhbXN1bmc6IGdzMTAxLXVmczogdGVybWluYXRlIHByZV9wd3JfaHMgY29uZmlnCiAgICAg
IHBoeTogc2Ftc3VuZy11ZnM6IGVtYmVkIGNmZ3MgYXJyYXlzIGluIGRydmRhdGEKICAgICAgcGh5
OiBzYW1zdW5nLXVmczogdXNlIGNvdW50ZWQgY29uZmlnIHRhYmxlcwoKIGRyaXZlcnMvcGh5L3Nh
bXN1bmcvcGh5LWV4eW5vczctdWZzLmMgICAgICAgIHwgMTcgKysrKy0tLS0tLQogZHJpdmVycy9w
aHkvc2Ftc3VuZy9waHktZXh5bm9zYXV0b3Y5LXVmcy5jICAgfCAxNCArKystLS0tLQogZHJpdmVy
cy9waHkvc2Ftc3VuZy9waHktZXh5bm9zYXV0b3Y5MjAtdWZzLmMgfCAyNSArKysrKysrLS0tLS0t
LS0KIGRyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWZzZC11ZnMuYyAgICAgICAgICAgIHwgMjMgKysr
KysrLS0tLS0tLQogZHJpdmVycy9waHkvc2Ftc3VuZy9waHktZ3MxMDEtdWZzLmMgICAgICAgICAg
fCAyNiArKysrKystLS0tLS0tLS0KIGRyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LXNhbXN1bmctdWZz
LmMgICAgICAgIHwgNDggKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLQogZHJpdmVycy9waHkv
c2Ftc3VuZy9waHktc2Ftc3VuZy11ZnMuaCAgICAgICAgfCAyNiArKysrKysrKysrKystLS0KIDcg
ZmlsZXMgY2hhbmdlZCwgODcgaW5zZXJ0aW9ucygrKSwgOTIgZGVsZXRpb25zKC0pCi0tLQpiYXNl
LWNvbW1pdDogOTUwNjk1OWJkOGIzMTkyNmUyOWRlOTRlYjRlZGFkZjRmZjJiMTY1MwpjaGFuZ2Ut
aWQ6IDIwMjYxMTI1LWdzMTAxLXVmcy1waHktb29iLTgwMzAzYTY1MWY0YgoKQmVzdCByZWdhcmRz
LAotLSAKQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KCgotLSAKbGlu
dXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
