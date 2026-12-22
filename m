Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE2F606A683
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 11:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Trz7aNw5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kLP+JuLX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UhAhr+SunWVxAEi856eQWcHQ0WHK+kpb0rrGkR+xs+E=; b=Trz7aNw5XuVAGOmsIOpkYfPHDV
	2nuXqVjhe9kh6R+KF17AjX1uZR3C8kDwaaSKWj7uYfHboo10TwX3Xt1ZR2UlKj0pNkHab9vQVQ9H1
	tS4CzrE2GqJYzD5TmKYF0Gy3pIr5JOjm+xNYhUX3fLZbrgnsJblo9JeSD6rr+snXyLGpjqY3U9LfO
	xfVqnzeINhKYjUMfn7Cv+R72sYMJIUK5RpN30zFxI1nZxj3dNmWx6mB//dFBU3szE8s+iM3XQGf/j
	x6XRkRJZOC9ygeAcDYm84shiu3FLMQRWbOTRlVVaXJXSR2JgMm9Lvd3BmJIzUmF1cj1uU/LiR/VON
	sw5G6tyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyJK-0000000AZyS-2uK2;
	Tue, 22 Dec 2026 11:45:42 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyJG-0000000AZxH-1DA4
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 11:45:41 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c59da68672dso115806066b.3
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 03:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797939936; x=1798544736; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
        b=kLP+JuLXF8wW34CYsXrHTNH42iuIJ5ZMX7K7RXsOkqoxOyQyixaHEnEd/FNYwWCo0D
         cBEzk8tiROPxhQMB8Q374t9NZ45jEHhTF+G38MoEb8E34Onf0zSnSzpeftN64GO6bcJ6
         Sbm2yCOiPSV7t63WBGtAaM170pK9VjU0J4gR7y58Lt0Y6fz8qAFjDvb7J0GUfl4ZMCIZ
         7KWGzsO4E/HvTt9pTLgQQaxy23rNgBRNRxfTj2B/E7pgkZYCHrnjDjGa4mmMTb6qFclY
         R3TE2sW83sU0oi/knvXncxejw/4Sol/c2TBmp9Pm0wuYiKZm2KlCLxyBgbRZGYI4GpQR
         N/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939936; x=1798544736;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
        b=kyl6GgWgD+ww151Fr8ZzluZ5DUWnvlzJoHaewlIoNo5abY8Ng9sw4cyQa54KV+pkuV
         3L8IS3Kno6996PGJ/LHRrbauRxqbPZkgouZNFUqQENV4nwTvx0iKc3okk550gYtT/QdG
         5Aa5phXx9qbsz8PoHpf21Zv2Ri7kYfLc+QUmLY9ezk7QoC7xWDkF64Xl4mKpM0DJ6fEI
         IaxyTpRsghgMmMCYyXzpDDGCy3PIw4m/50V7emn4MBMyy/uiR0a35LK3k82ONXGZpmJM
         6PFdRpbShNUWvxWUzVW6hmQTU2NtRHbDZt6QTh0B8z0qrxqzDKZuCZeBnsjKmSqRfjmW
         bjvA==
X-Forwarded-Encrypted: i=1; AL+hErHrDi2ULjrD1ZMzojn3ys3xgzaCwsBOeBBpIdmbf003CCGOwX8nUnqZjQcLegMGkIHYdBgWvbC06c4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEdn/+i+Z5awFB3+4O3omiGKQ6i17m5ce9nVXYJqMPdPOlSzUMG
	LrPN91hGCK+a6/HAwlik8rm2vAHmqgR1DWFL26JgnwG+wKypbqGZfR1/zaR5UaN3eSI=
X-Gm-Gg: AZFdTZfMEWOBwLX81c1Uw5RPzylbR0IGShNEsCWQRImI+bb5LOE1SIJtEWGFjJFpykd
	6i9VXVYqRE72b/yqCDl4Gywsb8bDBNyMjC7xnkiEgTCgs0Eoo9XSBla3z6fc4Sr7SLO/Wi0J3wf
	7IX9H9kdBXp+NKFvPUUZ7I7YWnwuR92kVz6aHWHTnfFO+ewK7mUoa2Cn3p6bYJRBT7+pSh/emrB
	TDWmBOVwPBbbOGMV5zvmUmwqBCxGEkrJZXCnm4YsbEwD+n8nKpWj6EtGeey4PkN0JglG8q8C6KG
	JFLT/QSVUgSno0VTwRgkgotKMsiAI5H02LyTLegZSIXxoWESqKS4BxloS4cEpNkGiDu9NzMZ19g
	Arw2scaEvdr8zxsg8ccs4tG75Lk2KqiAiXWt5XHVN3ps/mjlekv4QtBBzgfccv/JolUmAqUIgdH
	JuLPmRiVOpZ+Qd0ZXSr5IMnqKWvco7cccJn4JpwyuPWKodKkqucMrANYL6DGUHZZsH7BIa2VUXB
	zqJkyBo12SZq34hP17PbQu3NlvpRgRSkRmhaCPkM9uAn4DGVh7bbTDVE0bkp7PIKLYnIBjrNPBJ
	L8gLj80tsuOZCY6fDSeAp7E2akcHpnB0iWdRgctIgQ2Pmh1F8+dRTG+fhR5nVOv1P10gC7nH4n6
	xaM1lp1p80Z/Bs9ABfx05uaJ0UM7oSsycO9PbeD8=
X-Received: by 2002:a17:907:60d0:b0:c59:1ffd:98a3 with SMTP id a640c23a62f3a-c59ea9393bamr121506766b.46.1797939936018;
        Tue, 22 Dec 2026 03:45:36 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a773964sm239603666b.85.2026.12.22.03.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:45:35 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 11:45:34 +0000
Subject: [PATCH] phy: phy-google-usb: skip continuous RX adaptation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-lga-usbphy-rx-cca-v1-1-52555e5411ef@linaro.org>
X-B4-Tracking: v=1; b=H4sIAN5iKmsC/yXMQQqDQAxA0atI1gY6oVjtVcTFTEw1RaxMnGIR7
 96pXb7F/zuYRBWDe7FDlLeavuYMVxbAo58HQe2zgS5UOXI1ToPHZGEZPxg3ZPZIHG7XqqbehwZ
 yt0R56HY+2+5vS+EpvP5GcBxf2oBkGHUAAAA=
X-Change-ID: 20261218-lga-usbphy-rx-cca-2cb74682dab9
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, 
 RD Babiera <rdbabiera@google.com>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, stable@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_034538_368451_3038F250 
X-CRM114-Status: GOOD (  13.01  )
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

T24gR29vZ2xlIFRlbnNvciBHNSAoUGl4ZWwgMTAsIFJPTSBmaXJtd2FyZSB2Mi4xOC4wKSwgYSBT
dXBlclNwZWVkIGxpbmsKZHJvcHMgaW50byBTUy5JbmFjdGl2ZSAoIkVycmF0aWMgRXJyb3IgW1Uw
XSIpIGFmdGVyIH43NS04MCBzZWNvbmRzIGluIFUwCmJlY2F1c2UgdGhlIENvbWJvUEhZIFJPTSBm
aXJtd2FyZSdzIG1pc3Npb24tbW9kZSBSWCBjb250aW51b3VzCmNhbGlicmF0aW9uIGFuZCBhZGFw
dGF0aW9uIChDQ0EpIGxvb3AgcmFtcHMgVkdBX0FEUFRfQ09ERSBmcm9tIDB4MGEwIHRvCjB4MWUw
LCB0cmlnZ2VyaW5nIFJYIDhiMTBiIGRlY29kZSBlcnJvcnMgaW4gR0RCR0xOTUNDIHVudGlsIExU
U1NNClJlY292ZXJ5IGZhaWxzLgoKTWFwIHRoZSAidXNiM19jb3JlIiByZWdpc3RlciBibG9jayBh
bHJlYWR5IHJlcXVpcmVkIGJ5IHRoZQpnb29nbGUsbGdhLXVzYi1waHkgYmluZGluZyBhbmQsIG9u
Y2UgdGhlIFBIWSBleGl0cyByZXNldCBpbgpnb29nbGVfdXNiM19waHlfaW5pdCgpLCBzZXQgdGhl
IG1pc3Npb24tbW9kZSBza2lwIGJpdHMgZm9yIFJYIHBoYXNlL0RGRQpzbGljZXIgY2FsaWJyYXRp
b24sIFZHQS9ERkUgY29udGludW91cyBhZGFwdGF0aW9uLCBhbmQgZmlndXJlLW9mLW1lcml0CmV2
YWx1YXRpb24gaW4gUkFXTEFORUFPTlhfRElHX1JYX0NPTlRfQUxHT19DVEwuIFRoZSBza2lwcGVk
IHN0YWdlcyBtYXRjaAp0aGUgd29ya2Fyb3VuZCBpbiBTeW5vcHN5cyBjYXNlcyAwMTY5ODA3MiBh
bmQgMDE3MDY0MTAgKHNsaWNlcgpjYWxpYnJhdGlvbiBhbmQgVkdBL0RGRSBhZGFwdGF0aW9uKSB0
b2dldGhlciB3aXRoIHRoZSBmaWd1cmUtb2YtbWVyaXQKc2tpcCBpbiBDb21ib1BIWSBmaXJtd2Fy
ZSB2Mi4yNy4gVGhlIGJyb2FkY2FzdCBhbHdheXMtb24gcmVnaXN0ZXIgY292ZXJzCmJvdGggVHlw
ZS1DIG9yaWVudGF0aW9ucyBhbmQgcGVyc2lzdHMgYWNyb3NzIFAzIHBvd2VyIGdhdGluZywgd2hp
bGUKc3RhcnQtdXAgUlggYWRhcHRhdGlvbiBhbmQgY29udGludW91cyBBRkUsIGR1dHktY3ljbGUt
Y29ycmVjdGlvbiwgYW5kCnJlZmVyZW5jZS1sZXZlbCBzdGFnZXMgcmVtYWluIGVuYWJsZWQuCgpE
V0MzIGhvbGRzIEdVU0IzUElQRUNUTC5TVVNQSFkgY2xlYXIgd2hpbGUgdGhlIFRDQSB0cmFuc2l0
aW9ucyB0bwpOby1Db25uZWN0aW9uLCBrZWVwaW5nIHRoZSBQSFkgaW4gUDIgc28gdXNiM19jb3Jl
IEFQQiBhY2Nlc3NlcyBhdm9pZApzdGF0aWMgcG93ZXItZ2F0aW5nIHRpbWVvdXRzLgoKRml4ZXM6
IDhjMmIzMzFlNjMyNyAoInBoeTogQWRkIFVTQjMgUEhZIHN1cHBvcnQgdG8gR29vZ2xlIFRlbnNv
ciBTb0MgVVNCIFBIWSBkcml2ZXIiKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpTaWduZWQt
b2ZmLWJ5OiBBbmRyw6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8ub3JnPgotLS0KVGVz
dGVkIG9uIEdvb2dsZSBQaXhlbCAxMCAoZnJhbmtlbCkgYW5kIFBpeGVsIDEwIFBybyAoYmxhemVy
KSBhdApTdXBlclNwZWVkICg1IEdiaXQvcyk6CgotIFRoZSBza2lwIGJpdHMgYXBwbHkgYXQgZXZl
cnkgbGluayByYXRlOyB0ZXN0aW5nIGNvdmVyZWQgU3VwZXJTcGVlZAogICg1IEdiaXQvcykgb25s
eS4KLSBBIDE1MCBzIGNvbnRpbnVvdXMtVTAgQURCIHN0cmVhbSBzb2FrIGhvbGRzIFUwIHdpdGgg
Y29uc3RhbnQgUlggVkdBCiAgY29kZSBhbmQgemVybyBHREJHTE5NQ0MgZXJyb3JzIChwcmV2aW91
c2x5IGRyb3BwZWQgaW50byBTUy5JbmFjdGl2ZQogIGFmdGVyIH43NS04MCBzKS4KLSBBcHBsaWVz
IGNsZWFubHkgb24gbmV4dC0yMDI2MTIxNyBhbmQgaW5kZXBlbmRlbnRseSBvZgogICJwaHk6IHBo
eS1nb29nbGUtdXNiOiByZXNldCBVU0IzIFBIWSBiZWZvcmUgaW5pdCIuCi0tLQogZHJpdmVycy9w
aHkvcGh5LWdvb2dsZS11c2IuYyB8IDM5ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDM5IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9k
cml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jIGIvZHJpdmVycy9waHkvcGh5LWdvb2dsZS11c2Iu
YwppbmRleCAyYWNkYjJiMGU1MzQuLmU4ZTNlZmNjMmU5MyAxMDA2NDQKLS0tIGEvZHJpdmVycy9w
aHkvcGh5LWdvb2dsZS11c2IuYworKysgYi9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jCkBA
IC02LDggKzYsMTAgQEAKICAqLwogCiAjaW5jbHVkZSA8bGludXgvYml0ZmllbGQuaD4KKyNpbmNs
dWRlIDxsaW51eC9iaXRzLmg+CiAjaW5jbHVkZSA8bGludXgvY2xlYW51cC5oPgogI2luY2x1ZGUg
PGxpbnV4L2Nsay5oPgorI2luY2x1ZGUgPGxpbnV4L2Vyci5oPgogI2luY2x1ZGUgPGxpbnV4L2lv
Lmg+CiAjaW5jbHVkZSA8bGludXgvaW9wb2xsLmg+CiAjaW5jbHVkZSA8bGludXgva2VybmVsLmg+
CkBAIC0yMCw2ICsyMiw3IEBACiAjaW5jbHVkZSA8bGludXgvcG1fcnVudGltZS5oPgogI2luY2x1
ZGUgPGxpbnV4L3JlZ21hcC5oPgogI2luY2x1ZGUgPGxpbnV4L3Jlc2V0Lmg+CisjaW5jbHVkZSA8
bGludXgvdHlwZXMuaD4KICNpbmNsdWRlIDxsaW51eC91c2IvdHlwZWNfbXV4Lmg+CiAKIC8qIFVT
Ql9DRkdfQ1NSICovCkBAIC00OSw2ICs1MiwxNSBAQAogI2RlZmluZSBVUENTX1BJUEVfQ09ORklH
X1BHX01PREVfU1RBVElDIEJJVCg2KQogI2RlZmluZSBVUENTX1BJUEVfQ09ORklHX0xBTkVfUkVT
RVRfTk9fUEdfRVhJVCBCSVQoOSkKIAorLyogVVNCM19DT1JFICovCisjZGVmaW5lIFJBV0xBTkVB
T05YX0RJR19SWF9DT05UX0FMR09fQ1RMX09GRlNFVCAweGUyMDYKKyNkZWZpbmUgUlhfQ09OVF9B
TEdPX0NUTF9TS0lQX1JYX1BIU19DQUxfQ09OVCBCSVQoMSkKKyNkZWZpbmUgUlhfQ09OVF9BTEdP
X0NUTF9TS0lQX1JYX0RGRV9DQUxfQ09OVCBCSVQoMikKKyNkZWZpbmUgUlhfQ09OVF9BTEdPX0NU
TF9TS0lQX1JYX1ZHQV9BREFQVF9DT05UIEJJVCg1KQorI2RlZmluZSBSWF9DT05UX0FMR09fQ1RM
X1NLSVBfUlhfREZFX0FEQVBUX1RBUDFfQ09OVCBCSVQoNikKKyNkZWZpbmUgUlhfQ09OVF9BTEdP
X0NUTF9TS0lQX1JYX0RGRV9BREFQVF9UQVAyNV9DT05UIEJJVCg3KQorI2RlZmluZSBSWF9DT05U
X0FMR09fQ1RMX1NLSVBfUlhfRk9NX0NPTlQgQklUKDgpCisKIC8qIFVTQjNfVENBICovCiAjZGVm
aW5lIFRDQV9JTlRSX1NUU19PRkZTRVQgMHg4CiAjZGVmaW5lIFRDQV9JTlRSX1NUU19YQV9BQ1Rf
RVZUIEJJVCgwKQpAQCAtMTU3LDYgKzE2OSw3IEBAIHN0cnVjdCBnb29nbGVfdXNiX3BoeSB7CiAJ
c3RydWN0IHJlZ21hcCAqdXNiX2NmZ19yZWdtYXA7CiAJdW5zaWduZWQgaW50IHVzYjJfY2ZnX29m
ZnNldDsKIAl2b2lkIF9faW9tZW0gKnVzYmRwX3RvcF9iYXNlOworCXZvaWQgX19pb21lbSAqdXNi
M19jb3JlX2Jhc2U7CiAJdm9pZCBfX2lvbWVtICp1c2IzX3RjYV9iYXNlOwogCXN0cnVjdCBnb29n
bGVfdXNiX3BoeV9pbnN0YW5jZSAqaW5zdHM7CiAJLyoKQEAgLTM1NSw2ICszNjgsNyBAQCBzdGF0
aWMgaW50IGdvb2dsZV91c2IzX3BoeV9pbml0KHN0cnVjdCBwaHkgKl9waHkpCiAJc3RydWN0IGdv
b2dsZV91c2JfcGh5X2luc3RhbmNlICppbnN0ID0gcGh5X2dldF9kcnZkYXRhKF9waHkpOwogCXN0
cnVjdCBnb29nbGVfdXNiX3BoeSAqZ3BoeSA9IGluc3QtPnBhcmVudDsKIAlpbnQgcmV0ID0gMDsK
Kwl1MTYgcmVnMTY7CiAJdTMyIHJlZzsKIAogCWRldl9kYmcoZ3BoeS0+ZGV2LCAiaW5pdGlhbGl6
aW5nIHVzYjMgcGh5XG4iKTsKQEAgLTQxMCw2ICs0MjQsMjUgQEAgc3RhdGljIGludCBnb29nbGVf
dXNiM19waHlfaW5pdChzdHJ1Y3QgcGh5ICpfcGh5KQogCQlyZXR1cm4gcmV0OwogCX0KIAorCS8q
CisJICogT24gVGVuc29yIEc1IFJPTSBmaXJtd2FyZSAodjIuMTguMCksIG1pc3Npb24tbW9kZSBS
WCBjb250aW51b3VzCisJICogY2FsaWJyYXRpb24gYW5kIGFkYXB0YXRpb24gKENDQSkgZHJpdmVz
IFZHQSBnYWluIHVwIGFmdGVyIH43NXMgaW4KKwkgKiBVMCwgY2F1c2luZyA4YjEwYiBkZWNvZGUg
ZXJyb3JzIGFuZCBkcm9wcGluZyB0aGUgbGluayBpbnRvCisJICogU1MuSW5hY3RpdmUuIFNraXAg
dGhlIG1pc3Npb24tbW9kZSBSWCBzbGljZXIgY2FsaWJyYXRpb24sIFZHQS9ERkUKKwkgKiBhZGFw
dGF0aW9uLCBhbmQgRk9NIHN0YWdlcyB3aGlsZSBrZWVwaW5nIHN0YXJ0LXVwIGFkYXB0YXRpb24g
YW5kCisJICogY29udGludW91cyBBRkUsIERDQywgYW5kIHJlZmVyZW5jZS1sZXZlbCBzdGFnZXMg
ZW5hYmxlZC4KKwkgKi8KKwlyZWcxNiA9IHJlYWR3KGdwaHktPnVzYjNfY29yZV9iYXNlICsKKwkJ
ICAgICAgUkFXTEFORUFPTlhfRElHX1JYX0NPTlRfQUxHT19DVExfT0ZGU0VUKTsKKwlyZWcxNiB8
PSBSWF9DT05UX0FMR09fQ1RMX1NLSVBfUlhfUEhTX0NBTF9DT05UIHwKKwkJIFJYX0NPTlRfQUxH
T19DVExfU0tJUF9SWF9ERkVfQ0FMX0NPTlQgfAorCQkgUlhfQ09OVF9BTEdPX0NUTF9TS0lQX1JY
X1ZHQV9BREFQVF9DT05UIHwKKwkJIFJYX0NPTlRfQUxHT19DVExfU0tJUF9SWF9ERkVfQURBUFRf
VEFQMV9DT05UIHwKKwkJIFJYX0NPTlRfQUxHT19DVExfU0tJUF9SWF9ERkVfQURBUFRfVEFQMjVf
Q09OVCB8CisJCSBSWF9DT05UX0FMR09fQ1RMX1NLSVBfUlhfRk9NX0NPTlQ7CisJd3JpdGV3KHJl
ZzE2LCBncGh5LT51c2IzX2NvcmVfYmFzZSArCisJCSAgICAgIFJBV0xBTkVBT05YX0RJR19SWF9D
T05UX0FMR09fQ1RMX09GRlNFVCk7CisKIAlncGh5LT5waHlfc3RhdGUgPSBDT01CT19QSFlfSU5J
VF9ET05FOwogCiAJcmV0YWluX2FuZF9udWxsX3B0cihyc3RfZGV2KTsKQEAgLTU3MCw2ICs2MDMs
MTIgQEAgc3RhdGljIGludCBnb29nbGVfdXNiX3BoeV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2
aWNlICpwZGV2KQogCQlyZXR1cm4gZGV2X2Vycl9wcm9iZShkZXYsIFBUUl9FUlIoZ3BoeS0+dXNi
ZHBfdG9wX2Jhc2UpLAogCQkJCSAgICAiaW52YWxpZCB1c2JkcCB0b3BcbiIpOwogCisJZ3BoeS0+
dXNiM19jb3JlX2Jhc2UgPSBkZXZtX3BsYXRmb3JtX2lvcmVtYXBfcmVzb3VyY2VfYnluYW1lKHBk
ZXYsCisJCQkJCQkJCSAgICAgInVzYjNfY29yZSIpOworCWlmIChJU19FUlIoZ3BoeS0+dXNiM19j
b3JlX2Jhc2UpKQorCQlyZXR1cm4gZGV2X2Vycl9wcm9iZShkZXYsIFBUUl9FUlIoZ3BoeS0+dXNi
M19jb3JlX2Jhc2UpLAorCQkJCSAgICAgImludmFsaWQgdXNiMyBjb3JlXG4iKTsKKwogCWdwaHkt
PnVzYjNfdGNhX2Jhc2UgPSBkZXZtX3BsYXRmb3JtX2lvcmVtYXBfcmVzb3VyY2VfYnluYW1lKHBk
ZXYsCiAJCQkJCQkJCSAgICAidXNiM190Y2EiKTsKIAlpZiAoSVNfRVJSKGdwaHktPnVzYjNfdGNh
X2Jhc2UpKQoKLS0tCmJhc2UtY29tbWl0OiA0ZWM2YmM4MGNjZTE1MzRmZTAyYWQxMGYwMzFhNDc5
NTJiN2FmZmE3CmNoYW5nZS1pZDogMjAyNjEyMTgtbGdhLXVzYnBoeS1yeC1jY2EtMmNiNzQ2ODJk
YWI5CgpCZXN0IHJlZ2FyZHMsCi0tICAKQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGlu
YXJvLm9yZz4KCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1waHkK
