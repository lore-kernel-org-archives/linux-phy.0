Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62071606A680
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 01:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AnuuTIzD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1oG+8nM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YpO1AXFH4tT+ESL4QB/Wzo/Ta5B2pcruTHLaKQOA+5Y=; b=AnuuTIzDX8JMXC7cigMLxv3dpL
	TdQw9IsVu+P+I5RXQrgrum7/o5dofxee88Of+bl0GyTxTHyztQZ6rKLHhcMPb9elzuG1Kzn7HaVMI
	n+ucjjUgypsESe51Ikf20JT/wqgl5m2lJ6aBf5JmK3CTFjkq1cxmFimDzak0xurXpZbWOGoj/VrTi
	LGumFEmlcLZLUYUMF78fcQH0BLPmA6tyrhNPv3cKxgb09fGt+JEcyu9uLL2sXPJMWnJPJpZe44DfT
	kGlUvuXJIzaYAuuTrDurktlQMzyuyTYAKylZCOZmwgNOIttb9AEkND985OVxx6yknATf51xsN80Mo
	cm25dYzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0LY-0000000FUoK-3pvW;
	Thu, 17 Dec 2026 01:31:52 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0LW-0000000FUn1-37La
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 01:31:52 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so1632355e9.2
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 17:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471109; x=1798075909; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=m1oG+8nMgxD1+77osVo3IIPwApKV2lT2N7aD7OKPMRdaM1bW0BneByhtyKhfAg4Zue
         LJ+EBGdBXcOe90vMeab5LJNNjbM9OyxgjrZ+EFq5sbShFNnJJv9oaBSc/fROTwIwtkRS
         i2nXhgJCJqdRqpSi51y9LhkIxOKyGRjQ5qnmHdrINMDoW1Cqv3uJWBUfMfTTR+29iB7v
         ttUqXPS64ejCSkw2ie/hlvsdZWruVkpABToImaICJ63jtQd4VwxjHZBtLqgpIEFvOut9
         +Ngdkami11CXtJeyEVlkWSkCPgCasulK/QRvsC+0vuSaGqEXaiO+i3jpjO2hPfpkS13W
         ZQEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471109; x=1798075909;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=sevucLZ+6bjQLZWqLCzHxJzLIT6DryA+ZN1+c6n2wfOlsOwlxF7mArI0DuEAaAQg9d
         E9T8eA4/4/T+fWYAmygf6B1nKtiE/nuUNn2Z0dXM7IVTG+itHpAfkugo974snEoMu5Zd
         y4iisIt2ogrROomgvKYbo8Lm3nwqZhD/pvGLGM6oumlk+Fh9TyY4fhQi/F8j0uJRGuJn
         EnFkXuY6BRTaMhRC1l41XNNJY9AcrzXDZZKFWWyT7NbOHqc1Kg34p09TV9qa6fBxQHKk
         RJz0DMvHxTq4oO5wBZL5tC+ReawSXzisCOqefR6np20WgfDhrYsy43X5l0F2aUjRqzfI
         PAHw==
X-Forwarded-Encrypted: i=1; AL+hErGXRnYmDDAxL+py5v0F+O1DjwzmvMbKDRUxgltvWk+f+xIdfUVhw0tZdFpKUutmWMWJRecQLp67/m4=@lists.infradead.org
X-Gm-Message-State: AB4q+uHngr7vHumRJ6I5+uvUdHistPj4wQXQdbZgKwyOYOx0J4rMSUGI
	3+wlpbwwbRBjjhzt4cQI2UEBo1Ks/9j/a1lwhD6lJZs2GuX1h40sa+u7
X-Gm-Gg: AZFdTZfj5AWZIBN+fp4p3gu6tCKAnNJyXH0Zislb5lSxnZ48roEosiWs+htmqp/1en/
	J+qZJyGb5XWhDxMU/7pVvfgRGFRJf4s/iNSTmR7qA9UmWbIiAJEk2NAQ4R8Yb5OXUXZ47LAgbei
	Kfe+0exUyMHRI7/0h3LD6SAeMhSjMeiMfBvcpeo57n7TPuj9xQttetpthTV2iapc9M7nyHZ2D7Q
	cTHyUa/zniBPicLQGqqK5O9dw3dMok0hkHHxzYpOa5B3RJuwAxY0EYqDEGiESG6wNYSD24KTzMY
	sVKfAl5fjRWYXDUKDddKyAEC72BBMw5hMxu9ObXcWF0tmPC6UaWRAeJI7Lf/iAnQRaXKuh8srM8
	1swJgYU6ZTKTY7rY4f97H1YuWsKLox+4mfSBSvBdNlRFZZQYlLESdTcfyiaFXATuZtjvL+A4YTT
	luCsiLOJUHPCSjzF5oWeMz7OfUn2SXOEawD+LJ6upcIV3/6BAvxlfs8wK7uUKLU7H74zMlbYrIB
	acPBWtGladgpAotfwlQ/lwojFsViRitjjICKaAxlT6DMpekSWYGeAGzjmmyh6cevWgjW+pnZJle
	6pTcHhfX20dZmCVNY8+xeQxv3mRhLLEgTY8w1Cf7qudyf82cSWZVZGQdRqaYAK2M+WPYtmBCIjB
	wGydauE4OWIx7TUyjC0AzWAHPzgzrinN2VFM40T0m4+rrlODO0w==
X-Received: by 2002:a05:600c:6308:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bd9e0df38dmr4416655e9.31.1797471108750;
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Subject: [PATCH v4 0/2] Add USB PHY support to Exynos7885
Date: Thu, 17 Dec 2026 02:30:31 +0100
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDsQ05+EXqWIGJ3UKSWVjCkp4
 t0bdfm9xVtAKDIJ3KsFIn1Z+BMKLqcK+rELT0IeikErfat1bfDNIWWcxh8GyjMaa69tEtdu5ez
 8YDujPCmCcpgiec77/dEcluRe1M/bEtb1D++HH6h/AAAA
X-Change-ID: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_173150_833522_011470ED 
X-CRM114-Status: GOOD (  13.11  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This set of patches adds support for the USB PHY on the Exynos7885 SoC.

It was split from a set consisting of DWC3, PHY, and DT patches to
support USB on the Exynos7885 SoC [1].

The Exynos7885 has a DWC3 compatible USB controller and an Exynos USB
PHY that theoretically supports USB3 SuperSpeed, but is not implemented
in any known device. The vendor kernel also stubs out USB3 functions, so
we do not support it.

Changelog is filtered to the changes relevant to the split out changes.

Changes in v2:
- Use unsigned long for set_ref_clk_rate
- (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
  error.

Changes in v3:
- Add Tested-by and Acked-by tags to phy driver support patch.

Changes in v4:
- Split out PHY changes to separate patchset
- Rebase on, and fix compatibility with current linux-phy next tree,
  and fix typo in commit message as suggested by Paul Menzel
- Add Tested-by tag

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

---
David Virag (2):
      dt-bindings: phy: samsung,usb3-drd-phy: Add Exynos7885 support
      phy: exynos5-usbdrd: support Exynos7885 USB PHY

 .../bindings/phy/samsung,usb3-drd-phy.yaml         |  2 ++
 drivers/phy/samsung/phy-exynos5-usbdrd.c           | 27 ++++++++++++++++++++++
 include/linux/soc/samsung/exynos-regs-pmu.h        |  3 +++
 3 files changed, 32 insertions(+)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e

Best regards,
--  
David Virag <virag.david003@gmail.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
