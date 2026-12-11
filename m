Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9006606A6BD
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 12:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yHiuNfbt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzclvxvq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fFbmmAbY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=G01KfnJi01XSCDa1SSiBjSj8gpSsk+tKO92R5jtgTDk=; b=yHiuNfbtyNytKUzQ6ycaas1ofq
	pn6xT3LJpUhncFjDMLZVCtWYIABYNNZizSWCXszLXIrXVu1yUsGGi7A78sOOnarx3A6mScNg/VRoY
	HPGBKCRGSIe8mZXyJxr0eDMYZMlbc6CLbn/Bdx1cnLEt0sMhzMwKOaCsvPdtKklxUVB94+Bkt4eea
	vexE7uTT8Iws6lxk8odWc6+Yufpd6dfo+XrzJ6pMzkodE18YXrB4fZU1w8BMb1jDqYGDpYgHFuxSx
	3QHvhG6a4WnKkkDUg7y35TZv3Qgp2/IegvQ4qyri7Vm5hjurNG8aHQzYNFNqqjra/Mlb5iBmYBKC6
	5jI/Xw8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzrY-00000000hiS-2VoZ;
	Fri, 11 Dec 2026 12:36:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzrV-00000000hhU-3WlC
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 12:36:35 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGvq3882442
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:36:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UamJhJQShdA1q8tbrdyi4W
	nrwbVFwHaQ8hxh/0dDJ2k=; b=gzclvxvqjtknq+6/C9aEzEwjHANRdh7bSoaM3J
	ChL/USDRSRoxnhEg7SO4CFFapf3jUxtNLbm0X0mfToyio6pHDcbGoGVS6CxTQ1l5
	GXGYmeVhgzdijVSlLm9JPUP8ggvttyW/lxOke4NB/eWv1PLRMKqPDtcxjQPQQ3dl
	OXWUk0xZqkWbhuCtZdDf3vZjjQydPnc+7V03XkHVA0PbpkpzTs3/MG+sTMzCphDB
	5w7Bz+FkH5GF2c8KUMh+AeXFN+yaQlXcuYYZmIWO89h3EhQPT4xBm7TBf14/QAC/
	GjM0V6/u8daaDCPXL4vE9idWmqCQGYne6MVFMjVM7mI2r/UA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1a2u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:36:33 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f95aadso7545575ad.2
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992593; x=1797597393; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UamJhJQShdA1q8tbrdyi4WnrwbVFwHaQ8hxh/0dDJ2k=;
        b=fFbmmAbYAOVBevM0pK3zzlOoFoepmHCEx59ixANAb/ER+mzjgrpQr05xdUv2t/JhqC
         fKDCjtBVK/z/4b/bUHxdq2bXgjoUlCvnKAoSjHlhu9FfhG5PUQcbbZiBIHIt+aQ37/WR
         6UfzeOjDHkr3dSLIWsSC7HxebJV7Sl5HkE+kHMcaUnFMlFF2mJ/3HGn2KI6FAUT0fgTH
         q1pANR5hnXH/0EjqqJID04OgfreLvKPmehjE90ajqDEUkwYumrnr+aZb8BOSB4jXUl48
         UjjKPgaNJtGBeFlTlbRZTvFn4gxOh8uS+vujhmEbDtYa4IDY/VCgUapPaSkStSwj8V+U
         14aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992593; x=1797597393;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UamJhJQShdA1q8tbrdyi4WnrwbVFwHaQ8hxh/0dDJ2k=;
        b=jzc2IveyoBtwkZsf4Ad8vC7+h2qZC+IzrDb9rJjtU84q4HobC8d39ZJHvts69++l0p
         UmmJg+aEWPl4+I2fo/3Fg/xO+UeCUjYgJpIDNIYG0Vp8oo5GQLbybkSWHLz7hbWH2WDQ
         afZPD9a3NUhxGEoXDhfIvQwfa9QbnYf7XFTrLFTzBUJLfuR4TKiEWV+CKmzvTVORwKDM
         D1GTmTrioQN7eFlgrYdEscG4XVBLRvP50yGdDeX31XBWQZ0C4ZOBMXBqaa6UN9GIyvXC
         wdpK+Za5co/E4KbrvjKxO+gxFyOyEyEABZLdj03Uk7/kBZl6omDRCrHMexrFjvungikI
         eAvQ==
X-Forwarded-Encrypted: i=1; AL+hErET7pMnHR6eSCI29BQ7185P47olhgYxLggzquD8XnLFDNGitJwouVDc3byxmEaQdst5Nlh8Z/NH3MY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEh0tPHmxpVodXqNjQW2yThHsCgACEOO4aJ6crBFAAxP8LZ27ss
	KtcaEYu64G6gpv8l8fkbBFCKQSBZS/ZQXfBSeU061WFJEBUosu7a6XNZ5ZAMmoL46vZSiL0GCr4
	XCqd3Lc5t42nDJKHT/lr6K0Po08T8QQZIhO6csWapA5UVgRSBynvjiy4owYKgVyJa9m6/
X-Gm-Gg: AZFdTZc07sS8XyW8Wx6Br6tZ7+OnMuSgPEAmSheeTgzEZe4XVKbwQTjjDb1BCueTNYC
	Is1GSBDbOR3LJZWdVAsRkjmtrk+LwWov5cs8HoqBZh4Wb3wzjWfudcwUKzbOfFF5Ny2QIFJMZIg
	zF3LhtFpUovedKrcPeJErxPst+tqIKvuCCC0v4/OZCPa12zp8BNx+m6KWzjDFHJiJ0DJSqJJ8Fx
	3h7U0MFF0PnYGLKAmonXkMK0wMFHD9EW5KIb/lgHniy7O3Gvl853KEL5ozjZloq4qMmDgl3eLHj
	X7OpJ2rSI3XXIQ30jV2DMwh8kF5eIB5gamDnLyYCdy5dXk+7mtmrdjiKsaj6CfpKGLC0GLPSg7Q
	jjPsQIU9CLm4a8HxbPrmKkBU0RkOw0+yXOUpqyQC8M3gHpYgjxT2oP9sSMq2Cn9KwM7Ycpm84MS
	f/CrHa
X-Received: by 2002:a17:902:e950:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f47bb20765mr25412695ad.14.1796992592496;
        Fri, 11 Dec 2026 04:36:32 -0800 (PST)
X-Received: by 2002:a17:902:e950:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f47bb20765mr25412285ad.14.1796992592019;
        Fri, 11 Dec 2026 04:36:32 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:31 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v7 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2 PHY
 support
Date: Fri, 11 Dec 2026 18:06:20 +0530
Message-Id: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAETuG2sC/33SzU7DMAwH8FeZciZT4nyWE++BOOTDoZHWlTVbA
 U19d7KBoIeUi6W/Jf98sK+k4JSxkMfdlUw455LHYw3mYUdC746vSHOsmQADzToQtHfvmQ4uHzI
 NbiiFehWDFI4xjEDq2NuEKX/cyeeXmvtczuP0ed8w81v3H2zmlNHgvZeASkhMT2Mp+9PFHcI4D
 PtayM2c4dfhjLccqE4KnQCA6GwXNhyxcgRrOKI6nZHgg7MBE2w48s/hTDccWZ2owAbjTGe83HD
 UygHVcFR1uLTCm6RtDLjh6LVjGo6uDkvSSoleCy8azvJ9zAlPl/oW55+LLssXY7cZqjQCAAA=
X-Change-ID: 20260923-hawi-maili-camss-b5dc43a00ed2
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=5775;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=KgVmiUKbq6dzUecp8BzOMHM9oNzWcf/9kBLu5WYBeAQ=;
 b=yMdFMsZILpqe5XtfG3pPcXxMdmowxS7iCRY+9ssNPTGb9ICIrDbeD4vQI3WBn2+XCo/pB+L76
 3rr921zFk9HDdmWr/t0SarXvCAFVjXtXPEeQWhCSJMgTqrK0xeHfo8F
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: QsOCPVxZ8I-Ew1keTi3DAmpBQDb3_w9J
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bee51 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MdiNbCTM_Z-SUpbbCTEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX3uqVbZh4KBxF
 ZLHz+o6Wxpn0KmR4jGak3TSAkZEl8IFvoBditW3xZweGnoZv21DukiaNf8zvwUvbMT/fzJKP3d4
 /RAMePBeC/IGKNft+kpevPU3zggLdI5zto9G4yro5kDXhMWFFPjnZMh+khnIfjfH+limnsxtrIT
 jHWsSGTpVGYNMzxTTHXoLNhUm8MqbNI+Vh3dAwNiLS8QZedbow+lD5eyY9PMmyEhjXTf7yketNS
 99CEl0GVxTZdmeXaMSxNdrlaDKH9JVYxZgAcai8803aOKVzQA/qpHnAIOV1ClFER3Enrt4HWMv6
 uBaN5dxc/wTpB/BLQjDPHJbAKxb1mDpwz+h+igW7jaS9GaKNSYPNd5vZ9zN84YV9+4fn62QUxqo
 wcVl5OLSVzRBoExhM8myE+ts69jcP4Rv3rv8JpF+mjZ39T6XMRAoUxO8O2EhkTRRIiLqnEZ9mpi
 btZdhKP6r11RbgmCmqg==
X-Proofpoint-ORIG-GUID: QsOCPVxZ8I-Ew1keTi3DAmpBQDb3_w9J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXzyCd60csV391
 TwynM7eZL11o9KfkRL2GjvPQOX6BT1RW4wRiXF7ChvH8vkehnzZINmtmNbx5oKvR7zxmy/MKoBT
 oJDHJZ1lK+ln3CHvy4GEebmmYs6HLVI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_043633_910386_E02FB53C 
X-CRM114-Status: GOOD (  21.01  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
This series adds the I2C CCI binding for Qualcomm Hawi and CSI-2 PHY
support for Qualcomm Hawi and Maili.

This is a continuation of the previous combined CAMSS series, now split by
subsystem. This series carries only the I2C CCI binding and CSI-2 PHY
patches, which do not depend on the Kaanapali/KNP CAMSS media patches.

The CAMSS/media patches from the previous series will be posted separately
against the media tree where the required KNP CAMSS prerequisites are present.

[1] https://www.qualcomm.com/smartphones/products/8-series/snapdragon-8-elite-gen-6-mobile-platform

Used following tools for the sanity check of these changes.
- make -j32 W=1
- checkpatch.pl
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=i2c/qcom,i2c-cci.yaml dt_binding_check
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=phy/qcom,x1e80100-csi2-phy.yaml dt_binding_check

Patch grouping
------------
I2C CCI bindings part for maintainer Loic/Andi (1):
[1] dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible

PHY driver part for maintainer Vinod Koul (2):
[2] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles
[3] phy: qcom-mipi-csi2: Add Hawi support

CAMSS changes will be posted separately because they depend on Kaanapali
media patches.

---
Changes in v7:
- Rebased on Andi's i2c/i2c branch.
- Adjusted to the new base where Kaanapali CSI2 PHY context is absent.
- Picked up common_status_offset from linux-next to keep the PHY driver building.
- Link to v6: https://lore.kernel.org/r/20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com

Changes in v6:
- Renamed Hawi lane register table to lane_regs_hawi_dphy - Konrad
- Link to v5: https://lore.kernel.org/r/20261125-hawi-maili-camss-v5-0-1483b7f68dce@oss.qualcomm.com

Changes in v5:
- Fix correct patch history in commits - Krzysztof
- Rebased on next-20261124
- Split the I2C/PHY patches out from the CAMSS/media patches.
- Drop the Kaanapali CAMSS media dependency for this I2C/PHY series.
- No functional changes in the I2C/PHY patches since v4.
- Collected Wolfram Sang RB
- CAMSS changes will be posted separately because they depend on Kaanapali
  media patches.
- Link to v4: https://lore.kernel.org/r/20261106-hawi-maili-camss-v4-0-d528c7a797b4@oss.qualcomm.com

Changes in v4:
- Rebase on next-20261104
- Collected Krzysztof, Loic RB's tags
- Added Loic patch to Scale the CSID clocks with the CSI-2 link rate
- Use 8775p TPG resources instead of x1e resources
- Align tpgX and csiphy_rx clock names with the 8775p platform - Vladimir
- Remove redundant CSIPHY resource definitions by introducing
  compatible-specific code and keeping .csiphy_num instead in the
  resource list to denotes the CSIPHY number - Vladimir
- Example Address should match your first reg addr in Hawi bindings - Loic
- Link to v3: https://lore.kernel.org/r/20261030-hawi-maili-camss-v3-0-9742bca8cef2@oss.qualcomm.com

Changes in v3:
- Rebase on next-20261029
- Squash Hawi and Maili CAMSS binding as a whole - Krzysztof
- Add description for IFE and IFE_LITE IOMMU in CAMSS binding - bod
- Correct the lane count variable fallback path - Sashiko
- Add CAMSS top region to binding and DT - Loic
- Use split addr_update/reg_update in CSID and VFE 1190 - Loic/bod
- Add SOF and EOF enable bits with top level RDI status offset to
  allow their corresponding interrupts but not configured on - bod
- Move the common CPAS/GCC AHB and AXI clocks to the pm_clks array
  drop them from the VFE clock lists - Loic
- Use the GPIO function with bias disabled for CCI sleep states - Loic
- Collect RBs from Loic, Krzysztof and bod
- Link to v2: https://lore.kernel.org/r/20261013-hawi-maili-camss-v2-0-fc93222da89c@oss.qualcomm.com

Changes in v2:
- Not an RFC anymore
- Rebase on next-20261012 and drop the external CSI2 PHY series dependency.
- Drop DTS patches; they will be posted separately with Maili DTS dependency.
- Collect Reviewed-by from Konrad, Abel, Bryan
- Split CSID and VFE 1190 into individual files rather than in separate
  combined Gen4 files - bod
- Remove reduandant is_lite condition in CAMSS CSID and VFE resources - bod
- Replace bias-pull-up and bias-pull-down with bias-disable for the
  SCL/SDA pins of CCI nodes in TLMM, as internal weak pull is inproper
  with existing board level pull up resistors - Loic
- Drop the unused reg_update_after_csid_config flag
- Add lane count fallback path for CSID RX configuration
- Add Hawi DPHY support by tuning register table, which prevents
  potential stream stalls and SMMU faults.
- Add a standalone Hawi CSI2 PHY compatible and make Maili fall back to it.
- Resolve conflicts introduced by Glymur in CSI2 PHY binding.
- Link to v1: https://lore.kernel.org/r/20260923-hawi-maili-camss-v1-0-cbbb42e534ef@oss.qualcomm.com

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Hangxiang Ma (2):
      dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
      phy: qcom-mipi-csi2: Add Hawi support

Nihal Kumar Gupta (1):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles

 .../devicetree/bindings/i2c/qcom,i2c-cci.yaml      |   2 +
 .../bindings/phy/qcom,x1e80100-csi2-phy.yaml       |   8 +-
 drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c | 135 +++++++++++++++++++++
 drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c     |   1 +
 drivers/phy/qualcomm/phy-qcom-mipi-csi2.h          |   2 +
 5 files changed, 147 insertions(+), 1 deletion(-)
---
base-commit: 143f66d58bc403e3dc36acb86b023c87e2809a64
change-id: 20260923-hawi-maili-camss-b5dc43a00ed2

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
