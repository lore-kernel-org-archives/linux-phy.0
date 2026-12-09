Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA69606A33F
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r0JwMWfF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r6uKo883
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mlT9VC27rsbOtoHQIfdDUXIJ2Fn9FzkDkoFxLvAexSs=; b=r0JwMWfFcvXzp9y//0tnhOH6aE
	cMaWJPLMrr5VI2Ms4CMoWMHQSyUTdApZtileRB5+62Z9RtTAGkwQTWJTwwyw9YmgEJSTvx+W8v1DI
	9C4I5ZrBKVhzaMWr9n6cGY5+gtBpmb/BE2lw5nx+FRsCKsAcUmevBED0fK132Gs2O3sYKd5uuIXVR
	W+RswoI2dIcNUq4x1ZIikDDLDVSTGbY0dEloUA5uPc0r19jxWt/XF/QRscWqmSOmIZWCrtVlDp3qV
	a0Orv9joeVrcuTEytFFoz4RUCYsyHRU+MHM1zIY+lhscTQ7n55ci9T/VOfiBzKY4hY+dj4Ci6A35l
	Y/BwYevQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFs0-0000000BqBp-3Ers;
	Wed, 09 Dec 2026 11:30:00 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrx-0000000Bq8z-49VV
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:59 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1309562a12.1
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815795; x=1797420595; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D9wprjg2kB9szjh5pdQzZaf6R3187kwaf4Cdt/dfJP4=;
        b=r6uKo883oDkuMPG7ZwsNw3IsgBwTkZE9vn6hNh80t9bYkkkUwW1S+3POD9oS9Y0NWZ
         8N9+Jghb3FozDBa1b8X172oh4Krn0PwxbKS9VVGHg3izDl28RV9d+9MKLOj4csTDPW6r
         1O9y9yCRnGueJihtue5cVYoOZVo6toj8I4G7AKpr9gUQKnnYjI0/7UgTfuXotUZG8syE
         XErCXe2mqkx3sQblm3kT5x60Uwdw8gzvLUBi9pMeRt7tK4tf15BEadY2vA6lJiBS2FT6
         h6IdHaXb2rPenv/N8fUKxESZUvs82zi0J/oX9fkL6aX/ZWwvLK4maoGmG7uO0Wk6s3Ao
         I72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815795; x=1797420595;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D9wprjg2kB9szjh5pdQzZaf6R3187kwaf4Cdt/dfJP4=;
        b=eMV/dIDxWXygrNOigpenam3zsELZG81wk+8lDo/jI/RcCmgcd+A8UjRHs697rU119Z
         skTMs6rUgiQsq5oFQ6ER8Zpya6Bmd2c2mstXb/e+8yySw3OCI+NO01PKHpDWh82uP64/
         7ngsew6d0y1UVzdvGwOkjEGcfrv6EhpGUorxNMJVV02cviAnxi8iLBoarkc+NmI3RxjI
         bOnEwlEBm3reizCk87JpDhhEyoJodVhBYwRy21c2eGJjj6qozaxfkTEZLIi6xc+fsDc7
         fvd0xlYMF39D+AmsmJGR49MzNqOVXIlntN2e15VLSYpO3AuPBpchcvUDaJTFqn4NSVnz
         kvAw==
X-Forwarded-Encrypted: i=1; AL+hErHXPu36WiMfOkaefIW+FnfsdIlSLPJl6mCjck13YqXWPoMpPE2ZS29bLLyFF//FFJyYY9N9hsf0W7A=@lists.infradead.org
X-Gm-Message-State: AB4q+uF19nu2Bu/nfCSIerjHDEjgf3MfSoe0gwwAexm0T6QuYmDK6g7b
	7M+O6jppgQ+NgFHVpt98PnT66pw3ausoqG2DKzfue36sTaOVIvb2f6JB7n3DNS1UH0k=
X-Gm-Gg: AZFdTZdwch83Ar5RjuKrT4+UcKD+vLOwEcvxKiv490jccjE6v523DvD3t2ZcQm9wPTk
	3XrGND5cszeVWm7F9wYWbCqcgGx5+tSXQ3Tqmj2Op0lktVp5I1fwJv8g4waQPaMCXXa/IwZBmo0
	9asQdVYnZKcCOLBTtWJ4OJVwPxcqiSX/xrwOfS1DR59Zt65S2tP/cfzuTg2Yk9+qccCEzgxPNf5
	sn07e2aKuSlGwrvVukRKgVpDWLajwSNHMaMK0B8O331FSFFqU2In47UUL4Wn/GXIFh7DD9hf6ok
	X5IZLWgdVEmm63TXIy3Lqw/pYyLUyvi5+btTHiw99zqkLymcSVN5N1QUn3zEG2LO5bdXY5+N2Ls
	7LmYR1SsH1kxQYlxKl8FA2TUK2PghNp2AbLXkumBIdLcU1RbivIR2M6JxbZ3bBQxlxLIAN1phO2
	gbARW8Uo8lgAauO7fbNKpxQwdsbl6a/vQD4Ri3nEpPj5E//RPsitSK2b8z6PXkJsbsGGn2z8/kC
	MdF5eXkdIuALRlMBfeYdg+MpWkcBQt2EpT3+OA8PqusQ/wqLx6BmOBcUR8XHi5dVf+pWQmijYHf
	4gTXKcFQihKRbtqaunjGQOfeG/EOytkqv8aITvbx5o+XfQf+p/UZjSEduY6In4a5JagEgu67lVJ
	9tRQT/4pB4pA5NYQrlQ==
X-Received: by 2002:a05:6402:2803:b0:6bd:7b92:bf31 with SMTP id 4fb4d7f45d1cf-6be65f605bcmr1323648a12.38.1796815795321;
        Wed, 09 Dec 2026 03:29:55 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66671583sm600632a12.32.2026.12.09.03.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:55 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:53 +0000
Subject: [PATCH v2] phy: phy-google-usb: reset USB3 PHY before init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-lga-usbphy-init-v2-1-295f8b9ca13e@linaro.org>
X-B4-Tracking: v=1; b=H4sIALA7GWsC/3WNwQqDMBBEf0X23BQ3lVB76n+Ih1g3yYIkkthQk
 fx7U+9lTm9g3hyQKDIleDQHRMqcOPgK8tLAy2lvSfBcGWQrFSL2YrFavNO0ul2w501oJbv7TZE
 xUkFdrZEMf07jMFZ2nLYQ9/Mg46/978ooambqqCU1YY/Phb2O4RqihbGU8gX9FVYArwAAAA==
X-Change-ID: 20261119-lga-usbphy-init-a624836eff26
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032958_200044_0D422588 
X-CRM114-Status: GOOD (  17.44  )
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

Z29vZ2xlX3VzYjNfcGh5X2luaXQoKSBhc3N1bWVzIHRoYXQgdGhlIFBIWSBpcyBpbiByZXNldCBh
bmQgdGhhdCB0aGUKVHlwZS1DIEFzc2lzdCAoVENBKSBibG9jayBpcyBpbiBpdHMgcG93ZXItb24g
c3RhdGUuIE5laXRoZXIgaXMgdGhlCmNhc2Ugd2hlbiB0aGUgZHJpdmVyIHByb2JlcyBmb3IgdGhl
IGZpcnN0IHRpbWUgb24gUGl4ZWwgMTAsIHdoZXJlIHRoZQpib290IGxvYWRlciBoYXMgdXNlZCBV
U0IgYmVmb3JlOiB0aGUgUEhZIGlzIG91dCBvZiByZXNldCBhbmQKb3BlcmF0aW9uYWwgKGxhbmUw
IHBoeXN0YXR1cyBpcyBsb3cgcmlnaHQgYXdheSwgd2hlcmVhcyBpdCB0YWtlcyBhYm91dAoxMm1z
IGZvciBhIFBIWSB0aGF0IHJlYWxseSB3YXMgaW4gcmVzZXQpLCBhbmQgdGhlIFRDQSBoYXMgYmVl
bgpzd2l0Y2hlZCB0byBVU0IgYWxyZWFkeSAoVENBX1RDUEMgcmVhZHMgMHgxKS4KCldoZW4gdGhl
IFBIWSBpcyBpbml0aWFsaXNlZCBpbiB0aGF0IHN0YXRlLCB0aGUgc29mdCByZXNldCBvZiB0aGUg
RFdDMwpjb250cm9sbGVyIGhhbmdzIGluIGFib3V0IG9uZSBvdXQgb2YgZm91ciBib290cyBvbiBi
bGF6ZXIgKFBpeGVsIDEwClBybywgMTIgb2YgNTAgYm9vdHMpLCB3aXRoIERDVEwuQ1NGVFJTVCBz
dGlsbCBzZXQgc2Vjb25kcyBsYXRlcjoKCiAgICBkd2MzLWdvb2dsZSBjNDAwMDAwLnVzYjogRFdD
MyBjb250cm9sbGVyIHNvZnQgcmVzZXQgZmFpbGVkLgogICAgZHdjMy1nb29nbGUgYzQwMDAwMC51
c2I6IGVycm9yIC1FVElNRURPVVQ6IGZhaWxlZCB0byBpbml0aWFsaXplIGNvcmUKCkluIGFkZGl0
aW9uLCBnb29nbGVfdXNiM19waHlfcG93ZXJfb24oKSB3YWl0cyBmb3IgdGhlIFRDQSB0byByZXBv
cnQKdGhhdCB0aGUgdHJhbnNpdGlvbiB0byAnbm8gY29ubmVjdGlvbicgaGFzIGNvbXBsZXRlZC4g
VGhlIFRDQSBzdGFydHMKdGhhdCB0cmFuc2l0aW9uIGJ5IGl0c2VsZiBhZnRlciBhIHBvd2VyLW9u
IHJlc2V0IChUQ0FfVENQQyByZXNldHMgdG8gYQpyZXF1ZXN0IGZvciBpdCkuIFdpdGhvdXQgYSBw
b3dlci1vbiByZXNldCB0aGVyZSBpcyBubyBzdWNoIHRyYW5zaXRpb24sCmFuZCB0aGUgd2FpdCBv
bmx5IHN1Y2NlZWRzIGFzIGxvbmcgYXMgdGhlIGV2ZW50IGlzIHN0aWxsIHBlbmRpbmcgZnJvbQpl
YXJsaWVyLiBKdXN0IGFzc2VydGluZyB0aGUgUEhZIHJlc2V0cyBiZWZvcmUgaW5pdGlhbGlzaW5n
IHRoZSBQSFkgaXMKdGhlcmVmb3JlIG5vdCBlbm91Z2g6IHRoZSBldmVudCB3YXMgZ29uZSBpbiA4
IG9mIDMyIGJvb3RzIHRoZW4sIGFuZApwb3dlcmluZyBvbiB0aGUgUEhZIGZhaWxlZCB3aXRoICJQ
b1ItPk5DIHRyYW5zaXRpb24gdGltZW91dCIuCgpTbywgYmVmb3JlIGluaXRpYWxpc2luZyB0aGUg
UEhZOgoqIGFzc2VydCBpdHMgcmVzZXRzIGFuZCBkcm9wIHRoZSByZWZlcmVuY2UgY2xvY2sgcmVx
dWVzdCwgd2hpY2ggaXMgdGhlCiAgc3RhdGUgZ29vZ2xlX3VzYjNfcGh5X2V4aXQoKSBsZWF2ZXMg
dGhlIFBIWSBpbgoqIGNsZWFyIHRoZSBUQ0EncyBldmVudHMgYW5kIHJlcXVlc3QgdGhlIHRyYW5z
aXRpb24gdG8gJ25vCiAgY29ubmVjdGlvbicsIHNvIHRoYXQgZ29vZ2xlX3VzYjNfcGh5X3Bvd2Vy
X29uKCkgd2FpdHMgZm9yIGEKICB0cmFuc2l0aW9uIHRoYXQgdGhpcyBpbml0aWFsaXNhdGlvbiBo
YXMgY2F1c2VkCgpUaGUgcmVzZXRzIGFyZSBrZXB0IGFzc2VydGVkIGZvciAxbXMuIFRoYXQgaXMg
dGhlIGR1cmF0aW9uIHRoYXQgaGFzCmJlZW4gdGVzdGVkLCBub3QgYSBkb2N1bWVudGVkIHJlcXVp
cmVtZW50LgoKV2l0aCB0aGlzLCBVU0IgY2FtZSB1cCBpbiAyMCBvZiAyMCBib290cyBvbiBibGF6
ZXIsIGFuZCBpbiAyNSBvZiAyNQpyZS1wcm9iZXMgb2YgdGhlIGNvbnRyb2xsZXIgKHVuYmluZCBh
bmQgYmluZCBvZiBkd2MzLWdvb2dsZSkuCgpGaXhlczogOGMyYjMzMWU2MzI3ICgicGh5OiBBZGQg
VVNCMyBQSFkgc3VwcG9ydCB0byBHb29nbGUgVGVuc29yIFNvQyBVU0IgUEhZIGRyaXZlciIpClJl
dmlld2VkLWJ5OiBQZXRlciBHcmlmZmluIDxwZXRlci5ncmlmZmluQGxpbmFyby5vcmc+ClJldmll
d2VkLWJ5OiBSRCBCYWJpZXJhIDxyZGJhYmllcmFAZ29vZ2xlLmNvbT4KVGVzdGVkLWJ5OiBSRCBC
YWJpZXJhIDxyZGJhYmllcmFAZ29vZ2xlLmNvbT4KUmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2Fk
aGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRoYXNpdmFtQG9zcy5xdWFsY29tbS5jb20+ClNpZ25lZC1v
ZmYtYnk6IEFuZHLDqSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+Ci0tLQpDaGFu
Z2VzIGluIHYyOgotIHJlYmFzZSBvbnRvIG5leHQtMjAyNjEyMDgKLSBjb2xsZWN0IHRhZ3MKLSBM
aW5rIHRvIHYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMTE5LWxnYS11c2JwaHkt
aW5pdC12MS0xLTFkZTRlMGU2YjE5MUBsaW5hcm8ub3JnCi0tLQpGb3Igbm93LCBJJ3ZlIG5vdCBh
ZGRlZCBzdGFibGVAIGFzIHRoZSBwaHkgZHJpdmVyIG9ubHkgZXhpc3RzIHNpbmNlCjcuNC1yYzEu
IElmIHRoaXMgcGF0Y2ggaXNuJ3QgYXBwbGllZCBiZWZvcmUgNy40IGNvbWVzIG91dCwgaXQnbGwg
bmVlZAp0aGUgdGFnLgotLS0KIGRyaXZlcnMvcGh5L3BoeS1nb29nbGUtdXNiLmMgfCAyMCArKysr
KysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKykKCmRpZmYg
LS1naXQgYS9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jIGIvZHJpdmVycy9waHkvcGh5LWdv
b2dsZS11c2IuYwppbmRleCAyYWNkYjJiMGU1MzQuLjRkNzBiMmYxY2ZlMyAxMDA2NDQKLS0tIGEv
ZHJpdmVycy9waHkvcGh5LWdvb2dsZS11c2IuYworKysgYi9kcml2ZXJzL3BoeS9waHktZ29vZ2xl
LXVzYi5jCkBAIC04LDYgKzgsNyBAQAogI2luY2x1ZGUgPGxpbnV4L2JpdGZpZWxkLmg+CiAjaW5j
bHVkZSA8bGludXgvY2xlYW51cC5oPgogI2luY2x1ZGUgPGxpbnV4L2Nsay5oPgorI2luY2x1ZGUg
PGxpbnV4L2RlbGF5Lmg+CiAjaW5jbHVkZSA8bGludXgvaW8uaD4KICNpbmNsdWRlIDxsaW51eC9p
b3BvbGwuaD4KICNpbmNsdWRlIDxsaW51eC9rZXJuZWwuaD4KQEAgLTM2Niw2ICszNjcsMjUgQEAg
c3RhdGljIGludCBnb29nbGVfdXNiM19waHlfaW5pdChzdHJ1Y3QgcGh5ICpfcGh5KQogCQlyZXR1
cm4gMDsKIAl9CiAKKwkvKgorCSAqIFRoZSBQSFkgbWlnaHQgYmUgcnVubmluZyBhbHJlYWR5LCBl
LmcuIGJlY2F1c2UgdGhlIGJvb3QgbG9hZGVyIGhhcworCSAqIHVzZWQgVVNCLiBTdGFydCBmcm9t
IHRoZSBzdGF0ZSBnb29nbGVfdXNiM19waHlfZXhpdCgpIGxlYXZlcyBpdCBpbi4KKwkgKi8KKwly
ZXQgPSByZXNldF9jb250cm9sX2J1bGtfYXNzZXJ0KGluc3QtPm51bV9yc3RzLCBpbnN0LT5yc3Rz
KTsKKwlpZiAocmV0KQorCQlyZXR1cm4gcmV0OworCXNldF9wbWd0X3JlZl9jbGtfcmVxX24oZ3Bo
eSwgZmFsc2UpOworCXVzbGVlcF9yYW5nZSgxMDAwLCAyMDAwKTsKKworCS8qCisJICogUmVxdWVz
dCB0aGUgdHJhbnNpdGlvbiB0byAnbm8gY29ubmVjdGlvbicgdGhlIFRDQSBkb2VzIGJ5IGl0c2Vs
ZgorCSAqIGFmdGVyIGEgcG93ZXItb24gcmVzZXQsIGFuZCBjbGVhciB0aGUgZXZlbnRzIG9mIHdo
YXQgaGFwcGVuZWQKKwkgKiBiZWZvcmU6IGdvb2dsZV91c2IzX3BoeV9wb3dlcl9vbigpIHdhaXRz
IGZvciBpdCB0byBjb21wbGV0ZS4KKwkgKi8KKwlyZWcgPSByZWFkbChncGh5LT51c2IzX3RjYV9i
YXNlICsgVENBX0lOVFJfU1RTX09GRlNFVCk7CisJd3JpdGVsKHJlZywgZ3BoeS0+dXNiM190Y2Ff
YmFzZSArIFRDQV9JTlRSX1NUU19PRkZTRVQpOworCXdyaXRlbChUQ0FfVENQQ19WQUxJRCwgZ3Bo
eS0+dXNiM190Y2FfYmFzZSArIFRDQV9UQ1BDX09GRlNFVCk7CisKIAlyZWcgPSByZWFkbChncGh5
LT51c2IzX3RjYV9iYXNlICsgVENBX0NUUkxTWU5DTU9ERV9DRkcxX09GRlNFVCk7CiAJcmVnICY9
IH5UQ0FfQ1RSTFNZTkNNT0RFX0NGRzFfWEFfVElNRU9VVF9WQUw7CiAJcmVnIHw9IEZJRUxEX1BS
RVAoVENBX0NUUkxTWU5DTU9ERV9DRkcxX1hBX1RJTUVPVVRfVkFMLAoKLS0tCmJhc2UtY29tbWl0
OiA5NTA2OTU5YmQ4YjMxOTI2ZTI5ZGU5NGViNGVkYWRmNGZmMmIxNjUzCmNoYW5nZS1pZDogMjAy
NjExMTktbGdhLXVzYnBoeS1pbml0LWE2MjQ4MzZlZmYyNgoKQmVzdCByZWdhcmRzLAotLSAKQW5k
csOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KCgotLSAKbGludXgtcGh5IG1h
aWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
