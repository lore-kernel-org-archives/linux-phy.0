Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06558606A322
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 10:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RyJuSk6P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=m+kkEUaj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=j99k92BSB8RBtxt6XCzOPvnh+95lMKghZP7DurmNlm0=; b=RyJuSk6PivkxaQx8gZTaqI1Lu/
	e25Sz6+VxgVfQOGeNsU7CDXAvP3rUrk7b/jEDKAWUnddYu2xLpi3WRoj0L864s3FqDQSAr8y6ksuX
	JsJrGSOcjJ4hh1C5QnHde49+QeVS7AMt36czpO5id3Zt4DxSQJ0jL6gZy1jrzgC73kKZ5pxcF9qJu
	0ChbVMtUdaw8t4KVBBkcABh7LBh41P3oxCzzKCD4sX8ERSt5mDp5FgM5nCxeHU3GN7gl8CHouOQNY
	kBUXeOb/iU++2XwBLrrhHAsNrP0Wz7QG6/IU/P4GVV+fSDt7IpUSkl2jNl/hLxOkVDV4oBclcnVKh
	Z2dGeg3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmJZ-0000000DOlP-32aC;
	Wed, 16 Dec 2026 10:32:53 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmJX-0000000DOje-0uPj
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 10:32:52 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2020064a12.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 02:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417169; x=1798021969; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
        b=m+kkEUajYanMfkRxF5s1vZ76/5KhGjom65AgtwWjtFm7pU4memDeP0UJbu8/ooXRLT
         RW2b7gTDkkg2TpXUuiKrg7qDFS+XTo/vzKfLs/h/T+IUyjIkhitOneTaDxkg1cRU4FDh
         zqdMF24ksvHkRI8QPr6ibAHsAsf0vqyMgcNi6Ye6D13WwpdlJCE0hxjQkcdiuVPuuqqM
         jt1pDoBW6HKeKAMOtzGn/hex08X7rVQUM4mZulYgpDAI1wktt5FrHKkCqYH7GcngLGNQ
         pXzfFoeH9Zgt21EjRAF48kvaBytdT6drhHeq8OtpGhPG9G6FfJRaS6qOcWwtEiDAhFxG
         cYCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417169; x=1798021969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
        b=wCKy1E6s2WewFQX9ARDpsqioXKDNoTK6JauRIlyHc3+zPdfno9pkEbR/vB0nrjcC3O
         /uK6x2uKxo3LdveD/K0VqDYJ6qTwzj0AHFIAiQSPOgt0OVYlLKngwFHoZvlxqSg7g5G6
         mcOauJYId9ASYLb72XvQYVe9dQzlCMl5To+IPrJ8tWk26lnlDyrjl4hbD2G1NX06CJRk
         km68uKriBORtwqivSgXLX5B5PLI5GIL2G2JSqZAO3HZ1A8tyVmWV/eB9oC2DvsrqQfHD
         Y6uU8G/EkPz518elkO8TUmkS0nizBjnowqPbUPr50nvKc1NBYyiNMdqLuNu6i9bf7PoL
         COYA==
X-Forwarded-Encrypted: i=1; AL+hErE+svpmNRRN+kvgAD02E/A5ioueedHoHmWF70LNkskqwqUAjwckq6fxlQvj7wEW/abj7JhVlCmiPsc=@lists.infradead.org
X-Gm-Message-State: AB4q+uExz2mO+hWIwZmGQfB+41AW3KgMaXPp7hmym4S2FpcmjFZAEWJy
	xJrIw6lhJ2pmm1DtCQ4RaGu9aUmDQyqIjgjl39JHmNTzeyjjpiE9yNwdHgAxqJNL+Kk=
X-Gm-Gg: AZFdTZdPSGlNDsRPagiLqztcc+DuQIxygOz1PLHLDWFCGNF/3myG77eR05Oq5VRxTvZ
	TM+eXiGpBeVLUb8a6+49cvQd7vcsxqJm2GLUuhajnVD53TstBp3U/uN0wMcUnWqowZ4/+jvUiV8
	/95b0sY7+xhiiFauY6PTImFq5ZJwJqth+WzG9hU15ByP27mjlhbxwEn60PYgiEF93ue5Fp0/pYS
	wzE1ePd2gU8yNpke+sTjBcRpVc0iVKYpqWBwWb3IfR1islr+zDjK2dnSCrF70PrGj/YebEQIp8u
	B6q46s/gzJOXMng7dgvGEygHQrJ7pLCpawjDeJKs1Sc8Mt2XEctObQpctJaAnzq5fMaSR3UOe0a
	ejW/sIYKRljblfn45pybwG5fgvbez9oWrQVOiq/Pr0AHdEzjqZxUe1kXJ7CSkilm+u/hW79m8y0
	Uad6VXorFv24WFQSBn5UpJEgCZ+qNbTckzW9vkDebmkEOtBKtDdZNA4KE4gWPcuDiC2PccKLcN1
	Urhw56QofVD2PPWUDjxrFyA/XpO6ugpbcPkDFrg99KEcpDRr2rn8xtDX2WsRC5EGmOAGH05fo/A
	uljLtT6X/zc3JK4USfMSEjCYCTOvJ+qU0y9zMw==
X-Received: by 2002:a05:6402:3646:b0:6c9:11c2:3baa with SMTP id 4fb4d7f45d1cf-6c9616da309mr1148114a12.23.1797417167654;
        Wed, 16 Dec 2026 02:32:47 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:46 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 0/3] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Wed, 16 Dec 2026 13:32:40 +0300
Message-ID: <20261216103243.345527-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023251_325901_B1C47C44 
X-CRM114-Status: GOOD (  12.82  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
the CRTC was active, but the panel showed noise. The downstream
SDMshrike device tree describes both PHYs as v4.0. Switching from the
v4.1 settings to the SM8150 v4.0 settings restored readable output.

I know of no working SC8180X DSI user of the old compatible. The two
in-tree boards, Qualcomm Primus and Lenovo Flex 5G, use eDP and leave
both DSI PHYs disabled. The series does not change driver matching
for old DTBs. A board using DSI needs an updated DTB to get the fix.

Patch 1 documents the SC8180X PHY with an SM8150 fallback. Patch 2
requires the SC8180X compatible in the MDSS binding. Patch 3 updates
both PHYs without enabling them. Can the series go through the
Qualcomm tree after PHY, DT and DRM/MSM review?

On the tablet, the visual comparison used a local board DT on v7.4-rc3
at 1600x2560, 60 Hz. A probe-time PLL warning remained. A separate
boot on linux-qclaptops b46f2b89ca3d confirmed the live DT and active
DRM mode with the board PHY overrides removed. Both runs used
qcom,dsi-phy-7nm-8150 alone for the working case.

In an arm64 QEMU guest running linux-qclaptops b46f2b89ca3d, the MSM
driver selected the same v4.0 configuration for both PHYs with the v3
pair as with the SM8150 compatible alone. This checked matching on
detached device trees, not PHY programming or panel output. The v3
pair has not been booted on the tablet.

An OpenAI coding assistant compared the sources and trial records,
ran the earlier automated follow-up boot, prepared this revision from
the review comments and ran the QEMU test. Host checks covered both
bindings and the Primus, Flex 5G and local gaokun2 DTBs.

Changes in v3:
- Add a PHY binding patch for the SC8180X compatible with an SM8150
  fallback, as suggested by Krzysztof Kozlowski.
- Use that pair in the MDSS examples and DTSI. Drop the deprecated
  alternative and explain the impact on existing DTS users.
- Link to v2 here rather than threading the series under it.

Changes in v2:
- Lead with the PHY revision in the DTS commit message and move the
  tool disclosures below the separators. No diff changes.

v2: https://lore.kernel.org/r/20261215115827.1302369-1-admin@mswin.me
v1: https://lore.kernel.org/r/20261213102549.870390-1-admin@mswin.me

Roman Linev (3):
  dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
  dt-bindings: display/msm: Fix SC8180X DSI PHY selection
  arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs

 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml   | 9 ++++++---
 Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml  | 4 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi                        | 6 ++++--
 3 files changed, 14 insertions(+), 5 deletions(-)

base-commit: 457855803966543b2fa0d6407e87df50820ec572

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
