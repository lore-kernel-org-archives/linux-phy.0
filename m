Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED39B606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 21:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1T3rvVDK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn6KDY/u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ev44nlHKOEEjiWnsLwhiBdZ6OnQnemITwS/uP4awf+o=; b=1T3rvVDK4FfTOExayC+GsjDv9p
	q0X8B3Q8fnKFYmlCnec4xWC2gCxk1imYb/BRsIoAUd1BNAUOJ9sRyNBdKYBOVBPKjJ7hNun7dCIQ2
	B+vUOjhS5kt0UcH57crTu1fH8wRaxovV1Bj/QhMsF8Qv6qgg+FI/adMM4gEMK5rFV+PT6yi7+iLiw
	ikQGzKcwzuAt+Cz8J4v1RiNWnUJNWcXsj3YyOfgFOzwqGt4EhcT3o14GlfDOqAm8CfRWwYplz2VX9
	JimIxnOOeBPjaYWApStsIhtGIqA0WSLZ4fcJFpTbTmrnZqdBFC6/dERa0P7Qqr2CBPPG8GMyZTJh8
	ua42cK8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIE-00000009G8C-2vFh;
	Mon, 21 Dec 2026 21:51:42 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIB-00000009G6F-1sTu
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 21:51:41 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b7839816d1so277049c88.1
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 13:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889898; x=1798494698; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=pn6KDY/uib2L9ytXqVfQw+15hv0TAYtg6uCRI9gan/48kVzS8bfbi9lDZkMO+XjpLK
         RAjKGnjpHwfmYp/Qf7LPR0ZuBqIIjtsavi+4Mwn/g2cZNMMYn/a8RdB2BxrIXAe1w9dU
         U0ydqQtM9LYW9hY8Cbl/QLzdETpocsuARD/Z5f6l/UhO97q6njhEHgWEEokXLDNyh5QY
         D94mLkqFqwwDv/vhZRVbJslk1bE438ZZk15uGYHGElreJJoWArNFm9aYCT3hsX6NHJEH
         VOjGpZRQw8RGHhWoFe8xaHHas9kBGCLT5TrZBdDkGzkuRBhWvFzDH+/kSHzCkL937jkT
         LrBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889898; x=1798494698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=2sH25RSiTBIeVugJVGO12udIimQAYvjU0IRTALU+qPfPKGaXOV9FrxCFTn84dfX9C1
         FsbYZKUsYnRxuMkfmC8FvYBObYbHfJ04pbyjWewbQF4eyZ/v7EGk3HiPdtfp6uMi+0G4
         3nrOopguzkqk7STYqIz0Jy8fHv101HyEi36xtj0hag2dIPRHWGh5LOiXdMfT4yCyKC3F
         CMT95rT10LmkZ2GGKo1scoM2tOpk1lhBjOJmHy2PL86xpfEPS+FLSjnyub+uuTb56+zS
         MvaDxuBZOgsVipi+ge5Nha/21qMv2KAXJAS5Qj24J6ZlbQn7REEcKhbwh8g2COJo6I5o
         PlZA==
X-Forwarded-Encrypted: i=1; AL+hErFBDa8cmAOFTmb2BBSEOpZy2oCQ+tChX4jRVN+Xekk6DHYjlUAcYdm8675yqEzUsXTJqhCVMZOvl9M=@lists.infradead.org
X-Gm-Message-State: AB4q+uF1Ps3TesG8dc6HsQaVTbQww6htSaGmrrHoj12iZe+c43sA5m3N
	OOcWoIlnf0F/XIpeq+jXnT77cQPmJ3j8XXLvvvi73FCzKWGF7i0TJBc/
X-Gm-Gg: AZFdTZeZy/Thu+eCpjJTnPbs5yKjLWDdjGhOpDVH6Sd5dQXW61wyOzV5At0rApCPncI
	LeBdJmlnDr3CCCs8KQAH+kRYdpngDBrI1nmTZ8Ecaz8vic8iGbgCA+UmYJhShA8BmwpBP6vJHRc
	CH+LbQ2rrPupqsYNgtkPshbVPteNAbi+KgWON3kvMEHm+pP4nZg617FY5DA4diAzzZ5Zq00wdfq
	nhaLUDPjna5HGVVxIWcLFq+hoc4N3xvmJ+PoAJMfVj+kvjaa4HXqZlXNQOH1Tn1wODbxRL5Wovd
	mlDqCdHXpLNQhXNf4tLOR1cNoCXC0oJi5cQRH4hFYoL1cSzGxatwbZAbkcyZWAG8+iNz1Wx+U89
	yXFHNG8DWGupRYsKu1//mkP6ATUadzRSLK3GMBtuSmj+hajcXQGnjAh17DyCYZ31HPIoSySQapc
	ZaND5+oOsc+ux4THsvHbIoKjof3HYhzin/t+iazVvQq0Ht8mraWH2ymSIx3KFniu0L1HBkZhga9
	Mn0RCSd697OOEWSxxNrSotdKhlhbcPh+9AlVOl3tnWlbavX/V5aH1gnQzfu2HHt/q9b55f17RdJ
	znDd4yGmQPdbbKqR5YKO2QGIeOLaw7ZzUkG5Ymi7X2E2IcE4fvWKezYIKpA=
X-Received: by 2002:a05:7023:e5c:20b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c7592a5501mr2712734c88.23.1797889898431;
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:02 +0300
Subject: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2283;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=HgSZJqEBsRffV/BGAs7vERANn2+/pLnv1LelUvGSqn0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8cI8aas/z+f35Rb01HSBYHy43UTBSf56Ian
 z3peTVAzUWJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiKDTBAAqlpB7PSxJOkaVV9J07GU4iih3JVuHvC
 8O9vnW06KLD95OnxRmnciuVmWZg52r/RDu0fz7i0GbZVr/1nf5HTCwFlzS0P3LNOcEcgpweF5wj
 /gtfy5tAwz4KrXfKa+FEvCBIx00uFzhobHkJQbS5004sVXflXfue/UdoC9eXiKZbT56AWWVeA6J
 0cvcfBmiiAktnKV/fuUw+llIIsQOKj+2KopAW0wpgtZaKLbB8MheeoQZYTM0V6Tyn7j4nQSbK3U
 +tXyZ9qrkC6va0DurG3Qvc6VlmMJSRB0lu++V0OG3euf1ZixWNbmhVZypMwBdAIG04p9nX83Bg9
 fbMUMkStSqmDRCuohKcjjGfgVmLXeq5F9zB1GsXmIB4iaOsRmgXOeMl3ALcDVe4PCQUFIIkISN4
 J6kggJVDR0reo/g6u0PLJGIvcnkIervegoQatREyKwN5nKG+xvdB/QH/P3t1rKjnYICqsXt8gSi
 FyvNjMnJQRC++GJ2T4Zek4B+/lv/Ey2IXwGt4J7yzTKCv/XY2q/cYpOcouL93uJMY+wQ07I2R01
 MECOWhJQUSDv5aGYudhsIdedpRaOWf1Oau4QLp61M5hrPArMmDAmRFf/FRpESlcuZO8wNOXzDj0
 iTa84fLEXbbcBxmZJ/fZzG+cidGTud/zQnl8ivVsD8i+1P+PsWek=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135139_490908_6FB0D684 
X-CRM114-Status: GOOD (  13.12  )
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

VGhpcyBwYXRjaCBhZGRzIHRoZSBwYXJ0cyBvZiB0aGUgengyOTc1MjB2MyBzb2NzeXMgY29udHJv
bGxlciwgdGhhdCBjYW4KYmUgZXhwb3NlZCB2aWEgZXN0YWJsaXNoZWQgZHJpdmVyIEFQSXMgdG8g
dGhlIE1GRCBob3N0IGRyaXZlciwgc28gdGhhdApkcml2ZXJzIGluIHRoZSByZXNwZWN0aXZlIHN1
YnN5c3RlbXMgY2FuIGNvbnN1bWUgdGhlbS4gRm9yIG5vdyB0aGlzIGlzCm9ubHkgYSBwb3dlciBk
b21haW4gY29udHJvbGxlciwgd2hpY2ggY29udHJvbHMgcG93ZXIgZm9yIFVTQiwgR1NNIGFuZApw
b3NzaWJseSBhIGNyeXB0b2dyYXBoaWMgZW5naW5lLgoKVGhlIHNvY3N5cyByZWdpc3RlcnMgYWxz
byBjb250YWluIHJlc2V0IGNvbnRyb2xzIGZvciB0aGUgZXRoZXJuZXQgUEhZCmFuZCBzd2l0Y2gu
IFRoaXMgcGF0Y2ggZG9lcyBub3QgeWV0IGFkZCBpdCwgaXQgd2lsbCBjb21lIGxhdGVyLgoKU2ln
bmVkLW9mZi1ieTogU3RlZmFuIETDtnNpbmdlciA8c3RlZmFuZG9lc2luZ2VyQGdtYWlsLmNvbT4K
Ci0tLQoKdjI6IFJlbW92ZWQgdGhlIHJlc2V0IGNoaWxkIGZvciBub3csIGFzIG5vIGRyaXZlciBp
cyBzdWJtaXR0ZWQgaW4gdGhpcwpwYXRjaCBzZXJpZXMuIEknbGwgYWRkIGl0IGxhdGVyIHdoZW4g
aW1wbGVtZW50aW5nIGV0aGVybmV0IHN1cHBvcnQgZm9yCnRoaXMgU29DLgotLS0KIGRyaXZlcnMv
bWZkL3p0ZS16eDI5NzUyMHYzLWNybS5jIHwgMTEgKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCAxMSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tZmQvenRlLXp4Mjk3NTIw
djMtY3JtLmMgYi9kcml2ZXJzL21mZC96dGUtengyOTc1MjB2My1jcm0uYwppbmRleCA3YzI5YTg2
MGJlM2YuLjJkYjk4NWJjMGE0YSAxMDA2NDQKLS0tIGEvZHJpdmVycy9tZmQvenRlLXp4Mjk3NTIw
djMtY3JtLmMKKysrIGIvZHJpdmVycy9tZmQvenRlLXp4Mjk3NTIwdjMtY3JtLmMKQEAgLTIzLDYg
KzIzLDcgQEAgZW51bSB6eF9kZXZpY2VfdHlwZSB7CiAJVFlQRV9UT1BDUk0sCiAJVFlQRV9NQVRS
SVhDUk0sCiAJVFlQRV9MU1BDUk0sCisJVFlQRV9TT0NTWVMsCiB9OwogCiBzdGF0aWMgY29uc3Qg
c3RydWN0IG1mZF9jZWxsIHp4Mjk3NTIwdjNfdG9wY3JtX2NlbGxzW10gPSB7CkBAIC00Miw2ICs0
MywxMCBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG1mZF9jZWxsIHp4Mjk3NTIwdjNfbHNwY3JtX2Nl
bGxzW10gPSB7CiAJTUZEX0NFTExfTkFNRSgiengyOTc1MjB2My1sc3ByZXNldCIpLAogfTsKIAor
c3RhdGljIGNvbnN0IHN0cnVjdCBtZmRfY2VsbCB6eDI5NzUyMHYzX3NvY3N5c19jZWxsc1tdID0g
eworCU1GRF9DRUxMX05BTUUoInp4Mjk3NTIwdjMtc29jc3lzLXBvd2VyIiksCit9OworCiBzdGF0
aWMgaW50IHp4Mjk3NTIwdjNfY3JtX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYp
CiB7CiAJc3RydWN0IGRldmljZSAqZGV2ID0gJnBkZXYtPmRldjsKQEAgLTc3LDYgKzgyLDExIEBA
IHN0YXRpYyBpbnQgengyOTc1MjB2M19jcm1fcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAq
cGRldikKIAkJCQkJICAgICAiRmFpbGVkIHRvIGRlYXNzZXJ0IHJlc2V0IGNvbnRyb2xcbiIpOwog
CQlicmVhazsKIAorCWNhc2UgVFlQRV9TT0NTWVM6CisJCWNlbGxzID0gengyOTc1MjB2M19zb2Nz
eXNfY2VsbHM7CisJCW51bV9jZWxscyA9IEFSUkFZX1NJWkUoengyOTc1MjB2M19zb2NzeXNfY2Vs
bHMpOworCQlicmVhazsKKwogCWRlZmF1bHQ6CiAJCXJldHVybiAtRU5PREVWOwogCX0KQEAgLTg4
LDYgKzk4LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZpY2VfaWQgb2ZfbWF0Y2hfengy
OTc1MjB2M19jcm1bXSA9IHsKIAl7IC5jb21wYXRpYmxlID0gInp0ZSx6eDI5NzUyMHYzLXRvcGNy
bSIsIC5kYXRhID0gKHZvaWQgKilUWVBFX1RPUENSTSB9LAogCXsgLmNvbXBhdGlibGUgPSAienRl
LHp4Mjk3NTIwdjMtbWF0cml4Y3JtIiwgLmRhdGEgPSAodm9pZCAqKVRZUEVfTUFUUklYQ1JNIH0s
CiAJeyAuY29tcGF0aWJsZSA9ICJ6dGUsengyOTc1MjB2My1sc3Bjcm0iLCAuZGF0YSA9ICh2b2lk
ICopVFlQRV9MU1BDUk0gfSwKKwl7IC5jb21wYXRpYmxlID0gInp0ZSx6eDI5NzUyMHYzLXNvY3N5
cyIsIC5kYXRhID0gKHZvaWQgKilUWVBFX1NPQ1NZUyB9LAogCXsgfQogfTsKIE1PRFVMRV9ERVZJ
Q0VfVEFCTEUob2YsIG9mX21hdGNoX3p4Mjk3NTIwdjNfY3JtKTsKCi0tIAoyLjU2LjEKCgotLSAK
bGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
czovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
