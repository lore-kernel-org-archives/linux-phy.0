Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D157E606A335
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o6c3WSa1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qc+y0+/7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nhn5EaufS6AsVLge+jsM10jfyTMxGDHYGOADr073b6w=; b=o6c3WSa1GRdGEWmJC9fiw2NoIF
	yIMcY53pXjEVHos0oW+f89xLJhXa6CPyXaaEpDfdUFBHx22JzAYV1wQ/FCyZ0uFAN4VzJG1HJlkoB
	0tbWc46xh+OwgiYdgEZ666W3HR3PKuHYHPmwtangNh2ttGAXEv+s6Neg0gMoVcXy/YIj/ecJUKpIU
	P6P9ACyB7KxzVrEvUzPwr+pzkve++rFlj2WX/JfpoTtepKHdLo6mha53Vo2c015mk8zrPjuY/nfJm
	X5vZEDytPa9cr6te4vrutlhmIuroGmKnaNMhk9wDkdG8upEetiOOWk5/9sR6PVD6icvpgiAzYE780
	cMqtgwAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrG-0000000Bpfa-3uHN;
	Wed, 09 Dec 2026 11:29:15 +0000
Received: from mail-ej1-f46.google.com ([209.85.218.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrA-0000000BpWU-35Og
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:12 +0000
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso96968366b.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815745; x=1797420545; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
        b=Qc+y0+/7aGJzCRO+WygrDA6y+gJLXWjAArcIpzcj/IiT5XupEjL/qGTkbygQwnkZzc
         qR5msoFS9NOQzx99IeIH9uRQSOYD//QbbmKdf+lBMBnQwI909OK+W6yawkD06U2ul1Mc
         bNKrYFqKDYu0NtmtpQ6oZ1kGJr36ErQc9KsS1pykMVS+BnxB7eCZju61//gDzwIiYKPz
         aTYcC5GfuOVwiTgj4tRwTAvi5+Qm9qPk4jYxhff97rlHbqUBAzJfAeLve1LiZHwGEmxg
         9dky/GlE7ENdGqsyG1Onbpd9HC87iKgAh60h8TwFEtbZv6ca+05J1rfmVBPYpWpIEO55
         3jjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815745; x=1797420545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
        b=EI8ievqXY7tRX9LQLb56DPsnOgY/p/7aANmIbGJ9Pfz8hg9lU4bQ9XbecUMsdjom94
         vPoDtkKNdFg86JmFL5OBzGHOEqbOOM41G2jYowlJIGcGOi9oGYg3e6uo9CqfFenpIOnQ
         Dp9C9i0tgsFLfCXIInRfDFYx0SbZWkqwiuWoZBe0Y4N+BMEwbq/zT5+Qu9kf66zEBDcM
         8istq+v7gvTolmM/1IpTgdjgJWj/pwh02omlCyU5A4lIz1ugD6CC05/+9RuLMQ7yo1Lw
         gVrUcDqrGro1jqFPHy8boUiVkptL63dkk0XiNUQdgxCJGzBTN/tKBnXxLtWaFGSX1AQs
         Ghyw==
X-Forwarded-Encrypted: i=1; AL+hErG4OdQJPXEdYmP5fZliL+MVkq7DhOBwCAKSm8+IxdLACtKcR3LIBfoUyKWDWeQ5bevdi3Qfl0OFLAQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uEcCclfBZbD/6LwS76rvbyTi+40tqgoofFVykrSrugbklN/FUZm
	Fg8cLWOHM4XICXpVn+5tt0eDASLOnPhr2teKO8taBp0LAyMTLfbsq9cCngooZtqhOnCc+P3Kslp
	PTWyEaJQ=
X-Gm-Gg: AZFdTZcmlf5Jsm3mzRKfbF2YJDhIMAb+JWdf++Qa+oxC1bbaUGRFXFM4/8+8H1EDaAA
	ZutTV1winFBxD9ESn9JPnC4Gm+NwY26k/9SFbjRozh4TjHbanRXerfPI7LczceeiauYB5slsNf7
	siztv8cD55iymmzIal3ObDo69od1uJ3h3thK4L4Bx5UYw0L4l3AivgoTf+ZVtX2jlCP/sB/I7qb
	B9GoK/EoBUFRlUZ+Jc+G+uZHfWO/+ajHwK+p9/Tv4MFQ8stNCQr0HGO0YnXrr8hzcerLXOSgPtx
	yHug/s46aiRPuCRpvMxHeDoaO+KyyRzCYVTmZEcX48bp8yRlmGT5yfPKuaHjJNdS3Gx7pM3qW3S
	BA8RSryDva9oDo7WsiAtoHXiwdZB7XK6J7botbZtUYGkxPg+V8AQ4R4QSYFL36Q90+aXWu1Fksp
	aNcMBvYQv4s0PTHOGcP49F7Sbzntra7a+jvjMJSJJSTTzWkahduXYPhe93QnlMZtnyA9gbBvkSm
	4lyVsvIs4zv4fPxhboRJFPt+QvkEbd5ZVcMXDzB03Th7xHaVggU+jE5E52he5aP78hOjec9ZNay
	rXP2GayXI0lLCHsafIR/lUgtxxhVx+Hv3vsyL8aEfZchN/Lik0JqDzG78k/gB+VeyjwWfhtAhqL
	51vX0D45/OsB4A2PsPw==
X-Received: by 2002:a17:907:9304:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c55956a928cmr205278166b.0.1796815744839;
        Wed, 09 Dec 2026 03:29:04 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:04 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/2] phy: exynos5-usbdrd: gs101 PIPE3 init fixes
Date: Wed, 09 Dec 2026 11:29:02 +0000
Message-Id: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAH47GWsC/42NQQrCMBBFr1KydiSTxFpdeQ9xkcakDUhSkhosp
 Xd32pVuxM3A+/DezCzb5G1m52pmyRaffQwEclcx0+vQWfB3Yia4qBHxBF1GjvDMLQz9BJHkMOq
 RLFDKmMahclxwRv6QrPOvrX29Efc+jzFN26uC6/pPtSAgtE4a1dIVjb08fNAp7mPq2Jot4iMl5
 K+UAA5S1uj0wR0PSn6llmV5AzHW3NcOAQAA
X-Change-ID: 20261119-gs101-usb-phy-orientation-44cc8f14f020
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
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032909_507429_0A2C7720 
X-CRM114-Status: UNSURE (   9.13  )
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

SGksCgpUaGlzIHNlcmllcyBjb250YWlucyB0d28gZml4ZXMgZm9yIHRoZSBVU0IgMy4xIFBJUEUz
IFBIWSBpbml0aWFsaXphdGlvbgpvbiBHb29nbGUgVGVuc29yIGdzMTAxOgoKMS4gUmUtaW5pdGlh
bGl6ZSB0aGUgUElQRTMgUEhZIGZyb20gdGhlIFR5cGUtQyBvcmllbnRhdGlvbiBzd2l0Y2gKICAg
Y2FsbGJhY2sgd2hlbiB0aGUgb3JpZW50YXRpb24gY2hhbmdlcyB3aGlsZSB0aGUgUEhZIGlzIGFs
cmVhZHkKICAgaW5pdGlhbGl6ZWQuIFdoZW4gYSBjYWJsZSBpcyBjb25uZWN0ZWQgZHVyaW5nIGJv
b3QsIHRoZSBQSFkgY2FuIGJlCiAgIGluaXRpYWxpemVkIGJlZm9yZSB0aGUgVENQQyByZXBvcnRz
IHRoZSBvcmllbnRhdGlvbiwgYW5kIERXQzMgcnVudGltZQogICBQTSBpcyBmb3JiaWRkZW4gYnkg
ZGVmYXVsdC4gV2l0aG91dCByZS1pbml0aWFsaXppbmcsIHRoZSBTdXBlclNwZWVkCiAgIGxhbmVz
IHN0YXkgcHJvZ3JhbW1lZCBmb3IgdGhlIHdyb25nIG9yaWVudGF0aW9uIGFuZCB0aGUgbGluayBj
b21lcyB1cAogICBpbiBoaWdoLXNwZWVkIG9ubHkuCgoyLiBBcHBseSB0aGUgZXhpc3RpbmcgZ3Mx
MDFfdHVuZXNfcGlwZTNfcG9zdGxvY2tbXSB0YWJsZSBvbmNlIHRoZSBQTEwKICAgYW5kIENEUiBo
YXZlIGxvY2tlZC4gSXQgZGlzYWJsZXMgdGhlIGhpZ2gtc3BlZWQgUlggc3F1ZWxjaCBkZXRlY3Rv
cgogICBpbiBQMyAvIFUzIHRvIHNhdmUgcG93ZXIgd2hpbGUgdGhlIGxpbmsgaXMgc3VzcGVuZGVk
LiBUaGUgdGFibGUgd2FzCiAgIGFkZGVkIGluIGNvbW1pdCAzMjI2N2MyOWJjN2QgKCJwaHk6IGV4
eW5vczUtdXNiZHJkOiBzdXBwb3J0IEV4eW5vcwogICBVU0JEUkQgMy4xIGNvbWJvIHBoeSAoSFMg
JiBTUykiKSBidXQgbmV2ZXIgYXBwbGllZC4KClNpZ25lZC1vZmYtYnk6IEFuZHLDqSBEcmFzemlr
IDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+Ci0tLQpDaGFuZ2VzIGluIHYzOgotIHJlYmFzZSBv
bnRvIG5leHQtMjAyNjEyMDgKLSBjb2xsZWN0IHRhZ3MKLSBMaW5rIHRvIHYyOiBodHRwczovL2xv
cmUua2VybmVsLm9yZy9yLzIwMjYxMTIzLWdzMTAxLXVzYi1waHktb3JpZW50YXRpb24tdjItMC0z
MzYxZmE1Zjc1NDNAbGluYXJvLm9yZwoKQ2hhbmdlcyBpbiB2MjoKLSBBZGQgcGF0Y2ggMiB0byBh
cHBseSB0aGUgZXhpc3RpbmcgZ3MxMDEgcG9zdGxvY2sgdHVuaW5nIHRhYmxlCiAgKFBUU19QSVBF
M19QT1NUTE9DSykuCi0gUGF0Y2ggMSBpcyB1bmNoYW5nZWQgZnJvbSB2MS4KLSBMaW5rIHRvIHYx
OiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMTE5LWdzMTAxLXVzYi1waHktb3JpZW50
YXRpb24tdjEtMS1iZjNjNGJiZjMyOGVAbGluYXJvLm9yZwoKLS0tCkFuZHLDqSBEcmFzemlrICgy
KToKICAgICAgcGh5OiBleHlub3M1LXVzYmRyZDogZ3MxMDE6IHJlLWluaXQgUElQRTMgb24gb3Jp
ZW50YXRpb24gY2hhbmdlCiAgICAgIHBoeTogZXh5bm9zNS11c2JkcmQ6IGFwcGx5IGdzMTAxIHBv
c3Rsb2NrIHR1bmluZwoKIGRyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMg
fCA2MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDYw
IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCi0tLQpiYXNlLWNvbW1pdDogOTUwNjk1OWJk
OGIzMTkyNmUyOWRlOTRlYjRlZGFkZjRmZjJiMTY1MwpjaGFuZ2UtaWQ6IDIwMjYxMTE5LWdzMTAx
LXVzYi1waHktb3JpZW50YXRpb24tNDRjYzhmMTRmMDIwCgpCZXN0IHJlZ2FyZHMsCi0tIApBbmRy
w6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8ub3JnPgoKCi0tIApsaW51eC1waHkgbWFp
bGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
