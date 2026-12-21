Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8B8606A334
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 21:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=buXXalUb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0R8ON4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EGcXFeGFCZt2ZlBdbab4xlvWIAy679igVxmKu2YfEiE=; b=buXXalUb2x5w98aD6Pe9lLmEAh
	A/bJSOhydjeq25sAQrbL706bQ4nQxSTbLy8NHRPrlTxuSUoF2XQjCxGiqUdIUSA31aitqSsRDetTL
	NRiMz9X9GKY1u+bmtLDE58/XMMhET8A3gEC6PeW2KbGNDdQ4orGpCeqyY/VArKderaKXLqq43LC3q
	656tkw8DMqMFvb44pBXoiwrXpAg5tS1DY1Oe5OKnyjCyFK4RKt9FdGfhhXvDieh09Aoyjj/mneJ/r
	Q6kJRpL/L1tBIG+PMPE6p0zpQaxzvl2jcM09p5I5MpylPacBHSDS/WEDqalSzP2ROKVMpvzS2WMVh
	+UU2B7cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIt-00000009GUl-3Dxw;
	Mon, 21 Dec 2026 21:52:23 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIr-00000009GSo-11Oc
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 21:52:22 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-15ea896ddc8so221595c88.0
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 13:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889940; x=1798494740; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
        b=R0R8ON4UDjKWfx1Q0MPElvgb3XlJRVor1u8ZI8VTP1anqA756i/ZzkQ1ROvJIxbgKM
         GcNdkJfhGSZj78vXgbPoHFaoLufYwYCzXe0dUhprI/uqqk4tQZpj+VMzfne9NhTXfO5t
         jfpMELFC1RBGQLy17WDQd4hmdeB7X+AVCDyBctZWKIwjT24eByPF+/tl96V7zVmrNlPs
         q17Fe2ehb0IhkACSt8M1ZpNclbV5laDgfvb1DlsmORn00dT9xtfq6bRHGng9K6qfx3gW
         7HyMmoedL/8e3RZmcpieyv7DdUb/aeKaWARRsr8PQhPXwq5SfI+Lyd4AIDMdWaJVePRm
         43vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889940; x=1798494740;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
        b=VIZEEhESO3rZvl+t5q7gmSoohBD22Y9j2w/jOiyXtn+SEnNNIVSGkWs9apCgKfJ6p0
         KYozxEDqJp4wManiwtds2PONui2YxEaIejL5n9XAg1WLVFyTs3WaZhM6l+c3ul8nKmrs
         9Rrhnt7ZcdV/Si+noNadU3D7Q5dyip4uYUkE/YjC1c+BA756stmQiCrhzg+TEkXIgA5S
         r3hUjHsOjdmYReGWSoLgvo+dHZiaZS4lXRzW/y7mxe9FiAH4Vv971ghI2VIAHbAhAdzW
         HPpl3NrYJfXC+63/9bNJ4YqOR49Ak6zKfm6JTjuar/H3ZBqdkkxOl3wlaA8nnsTnuMR0
         VwYA==
X-Forwarded-Encrypted: i=1; AL+hErH5mhCgGwrkhXZYJ/rBuydRGUdXnr9jDU7/u/92CxgEyQmEkqwi8v6LmKIK/hHgpOld4sZ0M2DAbP4=@lists.infradead.org
X-Gm-Message-State: AB4q+uE4sbiujggF0T+XsQmrf8zHDpfI3KQ8Pors/SfSLvPmcMreDVAN
	FJvLqpPQcZRXotBffFG2MptDi+vMG8wSt5jVilV+loh1LERfmOjO8K3s
X-Gm-Gg: AZFdTZfXghEOrQYdoNcassCgvFtgHaKiWU4sBuBjmupWqF242396/Qcqt9gypImXK2h
	7RY8kJvg/5yPGX3opHdOF0zQwCKM0RS76UywHzM9tLrLTzG7t0YZKIo6OB9UwSN2r7v6UHTE2lS
	t0AbIQBATsvRQ5MWf1ziSlk1QSzJBrsCN52Sog0Sg9PGiP97S12sSAnXYf5uYVY6QijczKcrupI
	7kq5K2dzzjgQ7IcmAuxcGxpDe/5vTt/TIRhzhiiJJ+aA++dIcmUh8VaM9u2FPcdkYlsBI4eMezG
	ywcmdqWHIZRFsH7P9UG7qFF04JySzhnvK/5slXquDE4g0DzP8SlRwRgUQECObUqUj3usFGOAX10
	w0M2GrMBU5zA7c4H9PCplmPTXFPXyRl53iqqnv2L1Eo5t8blIVdt6+NHJXqfcZHMlWL/9e6mW+B
	jIQW2CkmD3ToHZmwPWURyVHx+l7HLV8HCdyS65M+cyg/grXqUMmtuDF91BMO2UQFCFpgO2d7cag
	FwCjfnJwfk0x5Mp/w5oOIDoBRu063FDki4Hh6dKxQ6e4UxJvhabyckd0qWVv1a+6Nvw+V818eiC
	ZvmyGpjRyd/gYSPciPiPCKNRM6YAPExa25D/okoIcmhfj+KlCUrN1AiNNfE=
X-Received: by 2002:a05:7022:b158:20b0:1b5:e38d:302b with SMTP id a92af1059eb24-1c150c80830mr7630777c88.27.1797889940172;
        Mon, 21 Dec 2026 13:52:20 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:52:19 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:06 +0300
Subject: [PATCH v2 6/6] ARM: dts: zte: Declare the HSIC controller node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-zx29usb-v2-6-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1349;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=ShJdMtJccnJuS9VlQL1+Bdgxlkv6uh6Giop1oqviKs0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8d09fezunJkCY0MCvfB81HgXp1iNB6stqGJ
 e82vcGKjEKJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLxYw//fAiZzWBRQvT9MbGMBmNsbPBr4WnbdOQ
 iLtn8wO/Yog1tKfMri0K1oDSyFc4PJj/lIGzf3A5bG2gIzqt3Zp+WAQqQ7DUErM7PZuYfPZnPIT
 KINoc1U0gSm8unHVEWekAsfTYYvdDO/RdJ2ISdjuRGVXvxpotN4DNJYuC3uD7uIFChW5NcoDJCX
 XIY7cEQAG6/qIriJnb/bVY1jHiI4/4bYesA+AQXLiPzLDS/1+qfIUTgcyjkOokIOYBfiJYyAtpT
 Erl3/goJOy3+Y7DKSCq3U4Ol/4SojKqZWFI2iq9Hf6XlEte/GmqCWPUurOkyU5xxDii2Vk3iIly
 UENxnP+t/kJR+7an1bNJs036zMxwbVX9jSYiLd8M8haxaXaRKiq5DfKxgSeh/L6wvOKe7f5fXwF
 kpSU7q9DWeEDgq4yeAa0QMmdjCok503bMiZ+zmhoPuw9Af37UqmmoQ1EALDPvdbFEGCi1AI2DeV
 hBgr3YOhK8MDQDGdnc+edFrAteH4lD3TWpe/IKpaJoWYwDlAeNm+PYK9oEI/efOPLc7nTNXgv6N
 jDOfKQzSbjR4O5N7yGE30MXKCXnVQoT7iRMnKti3NGRJGiHYm4mysCaQ05vvLAEjw3kSHcGPxSQ
 grBqa1iXLnNiEoF8R3bVP0ooa/d9cBk5FNsGxfyyHpDBPj3RA60s=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135221_286708_D413927E 
X-CRM114-Status: GOOD (  10.10  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBpcyBmb3IgZG9jdW1lbnRhdGlvbiBwdXJwb3Nlcy4gSSBoYXZlIG5vdCBzZWVuIGFueSBi
b2FyZCB5ZXQgdGhhdAphY3R1YWxseSBjb25uZWN0cyBhbnl0aGluZyB0byBpdC4gT24gbmV3ZXIg
Ym9hcmRzIGl0IHNlZW1zIHRvIGJlIHJlbW92ZWQKZW50aXJlbHkuCgpTaWduZWQtb2ZmLWJ5OiBT
dGVmYW4gRMO2c2luZ2VyIDxzdGVmYW5kb2VzaW5nZXJAZ21haWwuY29tPgotLS0KIGFyY2gvYXJt
L2Jvb3QvZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kgfCAxOSArKysrKysrKysrKysrKysrKysrCiAx
IGZpbGUgY2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2FyY2gvYXJtL2Jv
b3QvZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kgYi9hcmNoL2FybS9ib290L2R0cy96dGUvengyOTc1
MjB2My5kdHNpCmluZGV4IDJmYzg4OGIxMDAwNi4uNTZkNmI0NmE4ZWQxIDEwMDY0NAotLS0gYS9h
cmNoL2FybS9ib290L2R0cy96dGUvengyOTc1MjB2My5kdHNpCisrKyBiL2FyY2gvYXJtL2Jvb3Qv
ZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kKQEAgLTE5OSw1ICsxOTksMjQgQEAgdXNiQDE1MDAwMDAg
ewogCQkJcGh5cyA9IDwmdG9wY3JtIFpYMjk3NTIwVjNfVVNCX1BIWT47CiAJCQlwaHktbmFtZXMg
PSAidXNiMi1waHkiOwogCQl9OworCisJCS8qIFRoZSBIU0lDIGNvbnRyb2xsZXIgZXhpc3RzIHBy
aW1hcmlseSBvbiBvbGRlciBoYXJkd2FyZSwgYnV0IEkgaGF2ZW4ndCBzZWVuIGFueQorCQkgKiBk
ZXZpY2UgdGhhdCBpcyBhY3R1YWxseSBjb25uZWN0ZWQgdG8gaXQgb24gYW55IGJvYXJkLgorCQkg
Ki8KKwkJdXNiQDE2MDAwMDAgeworCQkJY29tcGF0aWJsZSA9ICJzbnBzLGR3YzIiOworCQkJcmVn
ID0gPDB4MDE2MDAwMDAgMHg0MDAwMD47CisJCQlpbnRlcnJ1cHRzID0gPEdJQ19TUEkgNDQgSVJR
X1RZUEVfTEVWRUxfSElHSD47CisJCQljbG9ja3MgPSA8JnRvcGNybSBaWDI5NzUyMFYzX0hTSUNf
V0NMSz4sIDwmdG9wY3JtIFpYMjk3NTIwVjNfSFNJQ19QQ0xLPjsKKwkJCWNsb2NrLW5hbWVzID0g
Im90ZyIsICJ1dG1pIjsKKwkJCWRyX21vZGUgPSAiaG9zdCI7CisJCQlyZXNldHMgPSA8JnRvcGNy
bSBaWDI5NzUyMFYzX0hTSUNfUkVTRVQ+OworCQkJcmVzZXQtbmFtZXMgPSAiZHdjMiI7CisJCQlw
b3dlci1kb21haW5zID0gPCZzb2NzeXMgWlgyOTc1MjBWM19QRF9VU0I+OworCQkJcGh5cyA9IDwm
dG9wY3JtIFpYMjk3NTIwVjNfSFNJQ19QSFk+OworCQkJcGh5LW5hbWVzID0gInVzYjItcGh5IjsK
KworCQkJc3RhdHVzID0gImRpc2FibGVkIjsKKwkJfTsKIAl9OwogfTsKCi0tIAoyLjU2LjEKCgot
LSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
