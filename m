Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FF960A2623
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LxbL2MyU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nuQo2F66;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZiDd/Hh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ANLtg3/8hsYP26kWttDYG1+fr8C95cQwkYB9JNv6m3I=; b=LxbL2MyU/AeIlU3eXYt2Md7zGu
	op1ilOHrHfNARFhstXcFuMEqhjMi2J3xadNZ3r6ZE4RK3OBkxGSqcmoVeayJ3Cb6IIykZ3TNT9Yki
	6iZvD6Ycr4Sqg9yJiRTP0DwOUFr1Ahn/X8cD9ccBvGtw1wbtWlBVZ/EKmKKHwejuNs2YbjwueCHQ3
	2yTbY95iKQ9y+KLr4pSgtE73zguEuxJMbThT1OM91vwCztFxvaAB84eL3x7UeCiCvbV+4FeK9405k
	SN/UGa2K93YPd3XskUXF9hNh55aDEV5p/sEi0Jpn6D5jNcpP6ySxdS0HT7+pdsIcnAU7m0k8tGBNP
	AzyHf88A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhGl-0000000B2vQ-0gY9;
	Wed, 02 Dec 2026 10:08:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhGc-0000000B2oP-2AaZ
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:08:57 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2j7854614
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:08:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8aw
	whRXIEMs=; b=nuQo2F66u9Z/yQuU82P6DqIRJzWSDNUMqk2zzgChIp/scpzI704
	b1e+oWvrn23VcpQnqwYEgDk3a16LShUSy70HQZNJKm/poF4IJHEWBg4qK0u18XOB
	w5PnstJmBpisYaE3yOUaXV/peeRgeN9YR32c1Mb8bYWaZdxBQ+oxgjpktw7Out1s
	Egx03jrwXRL8doRW7eT0JiOsppqwEhcgySCowcZ9ma8KQ3gk6zr07yigPa1343dZ
	SrHjQB38vFhjv1NKk3nRL2vS42Ox3B5miudQBZe4wgp34YLS1dSFebBmCL6n1/IK
	wtfM+UYYADUxRlRwZJRPB0ktC44YuJAHSEQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb30r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:08:49 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f052777c7cso133806275ad.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206129; x=1796810929; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8awwhRXIEMs=;
        b=ZZiDd/Hh/rp+Xd9Xn8aEszgINC+j4lP7WK0xhBtacMDz/lv4Q59dptR8WLDX1TW4I9
         ArDiI8C2dBvbQy3TpLuA4hwATLvXG4uOFBnNNAbWJOSaTojh8iyCyRZZkvg8dP9ZD/79
         KEW9wPGzCq7ynI3a817Vc2BGemqBUphMQEXcqy3TLwAldLuARsfcbnIvsDUlgUd8axKU
         ENMP+XOSMFNqVY89Aeg98BttOA8zRD4Dc5Kdc3GVlYzb23dSKuEysfAAzvNgkdQ8cR6v
         SWPo7wBFb5GIAOQPXLIdSJqxN1HBkcB3HebY7MMD2Yt+xEyj5c1PlP8xCtwju7dO4uCE
         HZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206129; x=1796810929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8awwhRXIEMs=;
        b=iAOB7U9vPucijjEfTHNS0HoFJJDi/If3XDFCZqPrMWUmbNJwO1sIFZizFDOOwTlaIl
         HfkVhNPYuwQb7MdDWFdUF/xOZkcV62dcAzWkhf/CRl8Lzay+IQcGUDDezdFr13tUTIp6
         /rfh9FLwzR7ZPJE6gU1XJMG8/+ngtg08j3urPd8g8JwnYLM1fQjnM0VDG1VsMbzz+n3P
         5DspEkQ2Ily0XipDjIMWN5AuJKQgQh6gpnlhP7YMDhzKcwdkoWbUqvh9m5YpqkpvRHyk
         K4vh/bfQjq6YsAbE5zvQRwQjwQyVVXRZUoAHPN7wXlKmBjhI5gcU/muCbQc2uzsWJJk3
         4CeA==
X-Forwarded-Encrypted: i=1; AL+hErHfOz+50U74X30TEPxnNV6WkLu+P90Z0AL4NssGbxDoudwusoJP1Ee2Qx5M2xtt6Fa3Rfg+RLCOb3g=@lists.infradead.org
X-Gm-Message-State: APuU4Z8UGGDQiPSkLtvYT16dB0rwN6YO+iS3k/JI4KO9IR/LSxMvKN3M
	Pu/wtn9UXni4/9ANM5hTA7S5CfikJyAWKFI7u7WuJ3/8WiETR68iC43KEOEs6gSgC1owKg4G0Or
	1nPIhrfSy/O0py9/xR9sqt+OwsEsnj7weHy0X5RSAJ3Moxxp5L1FiBBi/4hqINAflcnB4
X-Gm-Gg: AZFdTZceGINIfFbUp5KYipJcK/9UXs/37BR51/gTeSMiT1W6ylTDiIaknlaT1qxhu8A
	SAArvkDme7SQn6lfPmzD86/g/43tLZNU02f7+KTO/gEpQqbyYaEIWxcc8HdZ7O0MqiIPMtp/qo7
	RFbPl3PPnh0xTmSbuDdxKajaMpjWWYj0eRITLgY/KhOKkKSIS4qq2TnwaGWMM5gvK1NGp8behD1
	U0zTaj/Pu2d0Hf1Fto+8zNXUkSD+fgtGAEF7JlHwDLrwh6ZUKE9nHpuINCGMYw2+ZqakkhRQ5AZ
	/bLJRrQTOYYqtGcVSknqmQ44vr1Q0SrvtpH0i8cdy9z8lfCetEwyG+0LXl1IoYG4sDQSPSnxz6D
	0LV9iFjheL509nuN7ojC9hx9zEEmoMWVHmmEfgORYjOTWP9Kj8Y6TJIJN6jK3x692VC/S6/k5Bn
	6++Q==
X-Received: by 2002:a17:903:2308:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f03f1cd81amr384323695ad.20.1796206128811;
        Wed, 02 Dec 2026 02:08:48 -0800 (PST)
X-Received: by 2002:a17:903:2308:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f03f1cd81amr384323425ad.20.1796206128331;
        Wed, 02 Dec 2026 02:08:48 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm204391955ad.2.2026.12.02.02.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:47 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Subject: [PATCH v3 0/2] Add the PM suspend/resume callbacks for qmp phys
Date: Wed,  2 Dec 2026 15:38:13 +0530
Message-Id: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fee31 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XTiyaUTlGyA9VQMz9osA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX9/zrDhQMSiKi
 ol/gZUi7DxeGlkXUCWL1pJKhiwYWGYGKp4OF/EtpYo8T5H2s0FHciqEwghIBWIF2P2vCvd1fg7E
 nlbmlTc9LNQDdqFo5bkOQSmXK0LNGyk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX2NGmwXCF39dT
 asjHdyOUGl8sKkSfEf+ozKQZvvRw2ZTWm3SrZcJj3oX/L1o66W6uCZ6gR37SbaflyzfbGl3txXI
 wk399PVg3Y45iUuSfJ2tarSzBeJ2YY2ow2uVjuuGYIZ16YJSiMyJ8BpkhUt7mwfS/j9oU2SUYkH
 BOz6ZZJCTPMcJpb78V7tUxRuinNtPpL9u9uxsJ4FLSzx1WRAYMtReuPDlaaw+lisOHBkecCSil/
 nIjnCcWG2R5slDEbEeXBCUfu+9Q5f28oFLjhKjUcwpYLriSRIh91xvEe+/tcIpVvdm80LbZV3ue
 UQqeBv9q9uELnfqWVxiaudpPOJnJ4femIUt3sTiB30PPtp8fNUPlIQOvMjtvOCP4GydY6o8mwJ2
 vv7u3lXxMLBguToIR8a+TioYhyn992v4CUydiY68X1Xyb36cFFPwsdFuz2k4ZSIrgOKDKV/QbJb
 xHwgBRxB5UbTYwhOMKg==
X-Proofpoint-ORIG-GUID: 11mXSnM66pvQvjk8efmfNkH-EEvFlwua
X-Proofpoint-GUID: 11mXSnM66pvQvjk8efmfNkH-EEvFlwua
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020850_582774_96C3E6A1 
X-CRM114-Status: UNSURE (   9.61  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the phy clocks are left ON during system suspend, this leading to
power leakages. Prevent this by disabling the phy clocks during PM suspend.
Achieve this by reusing the RT suspend/resume callbacks for PM operations.

Changes in v3:
 - Use DEFINE_RUNTIME_DEV_PM_OPS macro for the dev_pm_ops.
 - Line to v2: https://lore.kernel.org/all/20261113103111.156476-1-prashanth.k@oss.qualcomm.com/

Changes in v2:
 - Added pm_runtime_force_suspend for pm callbacks.
 - Added mutex to prevent race between typec/mux callbacks with suspend/resume.
 - Link to v1: https://lore.kernel.org/all/20261022104321.306679-1-prashanth.k@oss.qualcomm.com/



Prashanth K (2):
  phy: qcom: qmp-usb: Add PM suspend/resume callbacks
  phy: qcom: qmp-combo: Add PM suspend/resume callbacks

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 13 ++++++++-----
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c   |  9 ++++-----
 2 files changed, 12 insertions(+), 10 deletions(-)

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
