Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E569A606A321
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 16:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TYEU6Tvh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBujPVlg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SAJOnrYh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gZyNwzmQXSAqAqR06WKrl5fg9rszHWKrgnMptCr3Mlg=; b=TYEU6Tvh5437V3CSEOm8idyKz0
	5PfbiypjrowhCBts1r3lyFM6vs5abIhEewZ+4itkzTQ8CJm7KWtm4+DnzHt4Zev53tXaOPz7xUkGF
	yNR5LrB89aDMF6YsSpEppHgRI3L245ZOXJD51UU6QE4n4X+eeaj7NTd3lfqTyL12lAIOuMQB+KxQf
	pq9j4OIn+wX8AL2LtnF//8LId3uohOPvyBxS7fyTwky2XHQj0aax55qFtkoUnWjVnAC81jjd8qwnt
	KjhyiEi0h68oeWjbF5kPJb38tjk6HyJAik8swqltRgEoYdhdKLK9yw/u6Upd3jGjZBrW6m4I3b1cB
	DCb7xg8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVQM-0000000BAnW-2hoy;
	Tue, 15 Dec 2026 16:30:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVQH-0000000BAl8-3ZCi
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 16:30:43 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18wP1238280
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:30:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lcTh0NDyTkl3t6wUcVuDU2
	4hdwlndydPBjm1cmkM3lI=; b=UBujPVlgPklg/J2PQPfMBhFXDlHZyuj5CjBOgL
	rQ4GM92Q+9xjKrF2KCIUtM9uZ2oJclruL6vHsBMzrsYRlpyPFbAqJRsHEhXuIKMt
	dvB/V5hCiwxrtYquVwsqpTAOzT7QkD/h+ZRt44p2MfKe8hRGOXGoTu9wkk3W0yYK
	03qla2DLOLY0xH0RnjAoO32bCjbJVKmJWjsmb9UeakhtNiXmpYj5kpIhp2BF+OP4
	j7goJNUDd0QDKG35WhklcVYvH3HVxBd42M60QY/+3bxFFOwEgLFXDHCoTtBlyk9P
	3UFDM4/eKLKC1HWfPwumcNq9+aUP/rWt0pOMMXoKLqq7AGMA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjwx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:30:39 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d8f1605f88so110101137.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 08:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352238; x=1797957038; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lcTh0NDyTkl3t6wUcVuDU24hdwlndydPBjm1cmkM3lI=;
        b=SAJOnrYhrBAq+/NCShsmGI5TQSaJMIqnmqWOMDf9Q/iogfiNfxPQlYbIFqCKddtblW
         mS2jUNFXB0mTkI4+OLb31gnYtCdk2gDuFOMyt1vDb2iCHykGcNFKHbi+6BWE79x1JH4Z
         zJVe1jN7xtsOAVbBp007BBfiaC9hZGELeUou0MRwqeuQrgYh6vBaUccvtSMGUmz5cW3n
         EDyeHaOz/GbZscyso5MFBpIcUEdnd3ONE/2tZGXhqWlkFHUN/IpO25Vv2btL0/KC1BT+
         kbYbxKcJpt0LV+4KsyVl5l53u40NJ9EcIYPX4tVhjF1dgAjfDIxrft3f52MhC8wxeUfe
         UrWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352238; x=1797957038;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lcTh0NDyTkl3t6wUcVuDU24hdwlndydPBjm1cmkM3lI=;
        b=YdfYujIFwtr94ILv8DXUMn0zDJ/1dC/ex1qj8WX4nEuTgYUOncyYCAxr7TB2zWplSu
         clmHJAW01xOrkeqJ+5c5a3zkHaAvmrdGjlqgbs/BPC5jaNO/8YespMwMW8oNL3VYyqhL
         asM7PHKyZJcEq0kiBf7fmt10h+HgQI4op2INqKD4dTKGufigks9qdxrZUYv7zYX8Flzp
         S6iF6ChWbWEKEcx/LBCVV44YOQ2aD1CZ1UW/3V5j1b9INrw2eEmLjUdJZlUhPgl09GBM
         y8EH8GazuAXuUJ85ApIZJ2pekJ97RshYf/y8hwuP9tsnJl/St5Lpbcg/hIIhqVrMRWET
         +uVA==
X-Forwarded-Encrypted: i=1; AL+hErHT/V1/ssQ5Q2XKFzQEXDAuQ5BUkqULemEe4wPQ0FzRqrooxBDPm5E9ZO46jnLh6hPjby5FPfATZqM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFcM8iYS/uAFFilHPT7ZE894+XW0LAEsEYaNvvzN7GUAcmPN9gi
	ZIJ1MB2ziBTxJj2eb9I5MHzbcGz6k5aAlWhPJtPTuMxXZvCW6V6tHp5HZUbpmBjVH6Oca+3LPcX
	SMgImPhKiAj7vegWlF5MG5CUoQti79DUD8098s4TvaAle71Hwj4ff9FVGUGtnSuNxJwx3
X-Gm-Gg: AZFdTZe0QOBNfA4S1DO9tT7GTQpphi6anc/YewCUbWYPQSGioT65t3gUbX5HyqIbJln
	4g1P/iv7G6NeXAbMP2NTOfGuWFl5l87pAFLMNZTIFzKPwldlwfdrZKy61ikkpNLQspzORstX+p5
	4SPVW957dN79b/uw2gR0vPDxoYh/uXSKRpwbOfvoKiuyUbhHObSMsyeMjKT0JcOuHvqLNygEfqb
	La3pd1ox9OJXz06CIwLMApZnwqRx6/htgNAaP6k04bgowyKFGlYpQyAqNRCm8CsRpZJXBsmD8Gd
	h4dEOJzOKy0BMbHLll6piQIKZIkgZskIw3N4s+NMas+Ykxcz4Rz8/w8CUw+7KMTMXjKiD2IB7dt
	S9tLyK223KEBi4nwW9ZSzw/Pvx9+sWKzglLktiYWbCLNllpsiU7yUhHr2YmOuj3c9/qltt7qx6I
	9hh1yXh1kf0Zv4tYi6E7CtUURzsZzM3J1BE36Ar+BaqUxZSg3uauncovWznup/BKlXA03DI+z7
X-Received: by 2002:a05:6102:5494:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7dbbf304ee1mr1141198137.18.1797352238215;
        Tue, 15 Dec 2026 08:30:38 -0800 (PST)
X-Received: by 2002:a05:6102:5494:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7dbbf304ee1mr1141128137.18.1797352237584;
        Tue, 15 Dec 2026 08:30:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 0/3] phy: qcom-qusb2: sort out register layouts
Date: Tue, 15 Dec 2026 18:30:16 +0200
Message-Id: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABhrIWsC/3XNQQ6CMBAF0KuQri0pU9qKK+9hXLSlSI1QodBoC
 He34EIWuJnk5/+8mZA3vTUenZIJ9SZYb10bQ35IkK5lezPYljEjIMCJIIAr+8Ld6BVgygmRnKl
 KS4Pi/tmbWK7W5frNflR3o4cFWBa19YPr3+uzkC27PTdkmGDFdMUYh4xBfnbep90oH9o1TRoPW
 vgAW4BvAYjAsSx0KajKSiX+APQHFEC2AI2ABkGNYLqodoF5nj+Qjm4mPQEAAA==
X-Change-ID: 20260702-fix-qusb2-3600a65bfcae
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        stable@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1572;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/DNVw8SLmI74M9q9F1nta0Ki8mXexB43l2n/QdkbQ3c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWsaAjLthVsXJjo+lY8g8yznvtqYcm3qc3pQj
 BQhgkBpFm2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrGgAKCRCLPIo+Aiko
 1U0FB/93zZqRnCtYkSqgalQqdLBW1lbJKgKDZmmuiO/MQzzvshE8gVvLvWnwlSsWitLmUJbyYq1
 zi9O0lqtm+pz0uQgh1VQ5JUPZ54cYOV4gJJfq4gO1JNTfkLnVOy4OBsyieXXLmtK/qXmWp36FNs
 kz9EQoO4zXw3xzRvqsAFgBozZs2bygwoUmi3uAn1CDffvoLwLCk6jTlZZdoL2liL8idlCIs+VQP
 2TYwyhAA41SspdKN7kpdnIVmbxxt5Qo/IwFX8VbE+srL5w0jY9x/f7B/94xVXod7ISfwuSMp1aZ
 KgQ1T5pndAGWyjJFUuAT0Ybjz+243uiUcYqhLYRVLX4F1I4t
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: xFsl4om54C23UV6-qF7yZDajSUjbm5DF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX6+0xv7gcxS8i
 odxbzjDOHUWmEO1DkkFHSRZwYfMipJYgLIbr0eAvhhvONdLvmGU7TCj3c3QwiJOy/89fktt8BLf
 8t6hKxaMU5Q3Yah1WG/EPSQbz1DQlk1YdzMP+U/xqI1pgWlrYPb3NUP8SKKNJy1iJKEb2ZOCWbp
 5p11jCu9GrzLxnOufgrxcB2BUXB5JrrWWwDK6JZ/g3z4s0Js0GuI4eDcKPxh46KtHbP54yNvtkn
 zV8u4xyep+TKMSFTv3dNMd4vK9B8oYHciVKyETvjktDDmKqsOIzYG8d7s0uhpjFUuI3do0+hkkX
 mstXid3vsy0fGK6m+1OTApXVX3EP9X7XDDcsRSNTrWWol2WfAISKSAfxqNRUca26dzHDyoJD6rQ
 ZJNcj6V+R3SbobmMeEtsYlJ8y1Zcdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX+94CWZ6qpSh+
 Sz6f3Krge7pQomDCEGeTkqc7e6ayYH2vzLjgu5Qgs+2LCx7SBjnZ4R5NJszDOiU766AewpLSKwK
 QzKZ2i0/a08deYPF6a5uDdIsC2CJ3r0=
X-Proofpoint-ORIG-GUID: xFsl4om54C23UV6-qF7yZDajSUjbm5DF
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b216b2f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=vLZ8uGs2IYTldnpWfJ0A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_083042_014922_10B0A7B9 
X-CRM114-Status: UNSURE (   9.62  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

IPQ6018 and MSM8996 use the same register layout, however for historical
reasons ipq6018_regs_layout ended up correctly defining TEST1 register at
0x98 (because platforms using that layout didn't use autoresume), while
msm8996_regs_layout used TEST_CTRL offset (0xb8) for the TEST1 layout
entry. Fix handling of the autoresume register and definitions of those
regs layouts.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- Rebased on next
- Mentioned enabling autoresume on Shikra in the commit message (Mani)
- Fixed typos
- Link to v3: https://patch.msgid.link/20260920-fix-qusb2-v3-0-c273e75c9fb7@oss.qualcomm.com

Changes in v3:
- Rebased on next (Vinod)
- Link to v2: https://patch.msgid.link/20260706-fix-qusb2-v2-0-8d9cd73b1db7@oss.qualcomm.com

Changes in v2:
- Reworked the series to enable autoresume on Talos
- Moved autoresume description to the regs layout, it is a property of
  the regs rather than a platform.
- Link to v1: https://patch.msgid.link/20260702-fix-qusb2-v1-0-b5cf55621524@oss.qualcomm.com

---
Dmitry Baryshkov (3):
      phy: qcom-qusb2: enable autoresume on Talos platforms
      phy: qcom-qusb2: correct PHY description for IPQ6018
      phy: qcom-qusb2: describe autoresume bit

 drivers/phy/qualcomm/phy-qcom-qusb2.c | 55 ++++++++++++++++-------------------
 1 file changed, 25 insertions(+), 30 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260702-fix-qusb2-3600a65bfcae

Best regards,
--  
With best wishes
Dmitry


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
